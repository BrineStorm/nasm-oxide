//! Tokens of the preprocessor. They live in one arena and form singly linked lists.

use crate::bytes::from;
use crate::token::*;
use std::cell::Cell;
use std::collections::VecDeque;
use std::num::NonZeroU32;

/// The number of a token in the arena.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct TokId(NonZeroU32);

/// The first token of a list, or a place after its end.
pub(crate) type List = Option<TokId>;

/// Longer texts are an error.
const MAX_TEXT: usize = (i32::MAX >> 2) as usize;

/// The type of tokens that are free.
const FREE: i32 = i32::MIN;

/// With debug assertions a token that was freed gets no new contents until so many others are free
/// too. A use of it is a panic until then.
const WAITING: usize = 4096;

const SHORT: usize = 22;

/// The text of a token. Short texts need no allocation.
#[derive(Clone, Debug)]
enum Text {
    Short(u8, [u8; SHORT]),
    Long(Box<[u8]>),
}

impl Text {
    const EMPTY: Text = Text::Short(0, [0; SHORT]);

    fn new(text: &[u8]) -> Text {
        let mut short = [0; SHORT];
        match (short.get_mut(..text.len()), u8::try_from(text.len())) {
            (Some(buffer), Ok(len)) => {
                buffer.copy_from_slice(text);
                Text::Short(len, short)
            }
            _ => Text::Long(text.into()),
        }
    }

    /// The memory besides the token.
    fn memory(&self) -> u64 {
        match self {
            Text::Short(..) => 0,
            Text::Long(text) => text.len() as u64,
        }
    }

    fn get(&self) -> &[u8] {
        match self {
            Text::Short(len, text) => text.get(..usize::from(*len)).unwrap_or_default(),
            Text::Long(text) => text,
        }
    }
}

#[derive(Clone, Debug)]
struct Token {
    next: List,
    kind: i32,
    text: Text,
}

static NOTHING: Token = Token {
    next: None,
    kind: TOKEN_EOS,
    text: Text::EMPTY,
};

#[derive(Default)]
pub(crate) struct Tokens {
    /// The first one is never used.
    all: Vec<Token>,
    free: List,
    /// The tokens that were freed last, with debug assertions only.
    waiting: VecDeque<TokId>,
    /// Set by a text that is longer than the limit.
    pub(crate) too_long: bool,
    /// The bytes of the long texts.
    long: u64,
    /// The tokens made so far, in all passes, and a part of those that were only read.
    work: Cell<u64>,
}

pub(crate) fn tok_smac_param(param: usize) -> i32 {
    TOKEN_SMAC_START_PARAMS.wrapping_add(i32::try_from(param).unwrap_or(i32::MAX))
}

/// The number of the parameter that a token of a macro stands for.
pub(crate) fn smac_nparam(kind: i32) -> usize {
    usize::try_from(kind.wrapping_sub(TOKEN_SMAC_START_PARAMS)).unwrap_or(0)
}

pub(crate) fn is_smac_param(kind: i32) -> bool {
    kind >= TOKEN_SMAC_START_PARAMS
}

impl Tokens {
    /// Forgets all tokens.
    pub(crate) fn clear(&mut self) {
        self.all.clear();
        self.free = None;
        self.waiting.clear();
        self.long = 0;
    }

    pub(crate) fn memory(&self) -> u64 {
        let tokens = self.all.len().saturating_sub(self.waiting.len());
        let tokens = tokens.saturating_mul(size_of::<Token>());
        self.long.saturating_add(tokens as u64)
    }

    pub(crate) fn work(&self) -> u64 {
        self.work.get()
    }

    /// Counts tokens that were only read, which is faster than to make them.
    pub(crate) fn walk(&self, count: usize) {
        self.work
            .set(self.work.get().saturating_add((count >> 3) as u64));
    }

    /// Counts a text that gets a place in the arena.
    fn count_text(&mut self, text: &Text) {
        let size = text.memory();
        self.long = self.long.saturating_add(size);
        let work = self.work.get().saturating_add(1);
        self.work.set(work.saturating_add(size >> 6));
    }

    fn get(&self, token: impl Into<List>) -> &Token {
        let index = token.into().map_or(0, |token| token.0.get() as usize);
        let token = self.all.get(index).unwrap_or(&NOTHING);
        debug_assert!(token.kind != FREE, "a token is read after its end");
        token
    }

    fn get_mut(&mut self, token: impl Into<List>) -> Option<&mut Token> {
        let index = token.into()?.0.get() as usize;
        let token = self.all.get_mut(index)?;
        debug_assert!(token.kind != FREE, "a token is changed after its end");
        Some(token)
    }

    fn insert(&mut self, token: Token) -> TokId {
        self.count_text(&token.text);
        if let Some(id) = self.free {
            if let Some(place) = self.all.get_mut(id.0.get() as usize) {
                let next = place.next;
                *place = token;
                self.free = next;
                return id;
            }
        }
        if self.all.is_empty() {
            self.all.push(NOTHING.clone());
        }
        let number = u32::try_from(self.all.len()).ok().and_then(NonZeroU32::new);
        let Some(number) = number else {
            // Four billion tokens do not fit into memory.
            self.too_long = true;
            return TokId(NonZeroU32::MIN);
        };
        self.all.push(token);
        TokId(number)
    }

    fn make_text(&mut self, text: &[u8]) -> Text {
        if text.len() > MAX_TEXT {
            self.too_long = true;
            return Text::EMPTY;
        }
        Text::new(text)
    }

    pub(crate) fn new_token(&mut self, next: List, kind: i32, text: &[u8]) -> TokId {
        let text = if kind == TOKEN_WHITESPACE {
            Text::new(b" ")
        } else {
            self.make_text(text)
        };
        self.insert(Token { next, kind, text })
    }

    pub(crate) fn new_white(&mut self, next: List) -> TokId {
        self.new_token(next, TOKEN_WHITESPACE, b" ")
    }

    /// A token with the text of a single character.
    pub(crate) fn new_char(&mut self, next: List, char: u8) -> TokId {
        self.new_token(next, i32::from(char), &[char])
    }

    pub(crate) fn dup_token(&mut self, next: List, token: TokId) -> TokId {
        let mut copy = self.get(token).clone();
        copy.next = next;
        self.insert(copy)
    }

    /// Frees a token and returns the next one.
    pub(crate) fn free_token(&mut self, token: TokId) -> List {
        let place = self.get_mut(token)?;
        if place.kind == FREE {
            return None;
        }
        let next = place.next;
        let size = place.text.memory();
        *place = Token {
            kind: FREE,
            ..NOTHING.clone()
        };
        self.long = self.long.saturating_sub(size);
        let ready = if cfg!(debug_assertions) {
            self.waiting.push_back(token);
            let full = self.waiting.len() > WAITING;
            full.then(|| self.waiting.pop_front()).flatten()
        } else {
            Some(token)
        };
        if let Some(ready) = ready {
            if let Some(place) = self.all.get_mut(ready.0.get() as usize) {
                place.next = self.free;
                self.free = Some(ready);
            }
        }
        next
    }

    pub(crate) fn free_list(&mut self, mut list: List) {
        while let Some(token) = list {
            list = self.free_token(token);
        }
    }

    pub(crate) fn next(&self, token: impl Into<List>) -> List {
        self.get(token).next
    }

    pub(crate) fn set_next(&mut self, token: TokId, next: List) {
        if let Some(token) = self.get_mut(token) {
            token.next = next;
        }
    }

    /// The type of a token, `TOKEN_EOS` at the end of a list.
    pub(crate) fn kind(&self, token: impl Into<List>) -> i32 {
        self.get(token).kind
    }

    pub(crate) fn set_kind(&mut self, token: TokId, kind: i32) {
        if let Some(token) = self.get_mut(token) {
            token.kind = kind;
        }
    }

    pub(crate) fn text(&self, token: impl Into<List>) -> &[u8] {
        self.get(token).text.get()
    }

    /// The text without its first bytes.
    pub(crate) fn text_from(&self, token: impl Into<List>, start: usize) -> &[u8] {
        from(self.text(token), start)
    }

    pub(crate) fn set_text(&mut self, token: TokId, text: &[u8]) {
        let text = self.make_text(text);
        if self.get_mut(token).is_some() {
            self.count_text(&text);
        }
        if let Some(token) = self.get_mut(token) {
            let old = std::mem::replace(&mut token.text, text);
            self.long = self.long.saturating_sub(old.memory());
        }
    }

    pub(crate) fn is(&self, token: impl Into<List>, kind: i32) -> bool {
        self.kind(token) == kind
    }

    /// Whether there is a token and it has another type.
    pub(crate) fn isnt(&self, token: List, kind: i32) -> bool {
        token.is_some() && self.kind(token) != kind
    }

    pub(crate) fn white(&self, token: impl Into<List>) -> bool {
        self.is(token, TOKEN_WHITESPACE)
    }

    pub(crate) fn string(&self, token: List) -> bool {
        matches!(self.kind(token), TOKEN_STR | TOKEN_INTERNAL_STR)
    }

    /// Whether this can be the name of a single-line macro.
    pub(crate) fn macro_id(&self, token: List) -> bool {
        matches!(self.kind(token), TOKEN_ID | TOKEN_LOCAL_MACRO)
    }

    pub(crate) fn macro_or_func_id(&self, token: List) -> bool {
        self.macro_id(token) || self.is(token, TOKEN_PREPROC_ID)
    }

    pub(crate) fn skip_white(&self, mut list: List) -> List {
        while self.white(list) {
            list = self.next(list);
        }
        list
    }

    /// Skips a token and the blanks after it.
    pub(crate) fn skip_tok_white(&self, list: List) -> List {
        self.skip_white(self.next(list))
    }

    /// Frees the blanks at the start of a list.
    pub(crate) fn zap_white(&mut self, mut list: List) -> List {
        while let Some(token) = list.filter(|token| self.white(*token)) {
            list = self.free_token(token);
        }
        list
    }

    pub(crate) fn reverse(&mut self, mut list: List) -> List {
        let mut prev = None;
        while let Some(token) = list {
            list = self.next(token);
            self.set_next(token, prev);
            prev = Some(token);
        }
        prev
    }

    pub(crate) fn last(&self, list: List) -> List {
        let mut last = list?;
        let mut walked = 0usize;
        while let Some(next) = self.next(last) {
            last = next;
            walked = walked.wrapping_add(1);
        }
        self.walk(walked);
        Some(last)
    }

    /// Copies up to `count` tokens to the end `tail` of a list. Returns the new end.
    pub(crate) fn dup_listn(&mut self, mut list: List, mut count: usize, tail: TokId) -> TokId {
        let mut end = tail;
        while let Some(token) = list.filter(|_| count > 0) {
            let copy = self.dup_token(None, token);
            self.set_next(end, Some(copy));
            end = copy;
            list = self.next(token);
            count = count.wrapping_sub(1);
        }
        end
    }

    pub(crate) fn dup_list(&mut self, list: List) -> List {
        let head = self.anchor(None);
        self.dup_listn(list, usize::MAX, head);
        self.unanchor(head)
    }

    /// Copies a list in the reverse order in front of `tail`.
    pub(crate) fn dup_reverse(&mut self, mut list: List, mut tail: List) -> List {
        while let Some(token) = list {
            tail = Some(self.dup_token(tail, token));
            list = self.next(token);
        }
        tail
    }

    /// Appends a list after the token `tail` and returns the last token.
    pub(crate) fn append(&mut self, list: List, tail: TokId) -> TokId {
        self.set_next(tail, list);
        self.last(list).unwrap_or(tail)
    }

    /// Cuts the list after a token and returns the rest.
    pub(crate) fn cut(&mut self, token: TokId) -> List {
        let rest = self.next(token);
        self.set_next(token, None);
        rest
    }

    /// Makes an empty token before a list. The original has pointers to pointers for the places
    /// where a list changes. Here such a place is the token before it, and the start of a list
    /// needs a token as well.
    pub(crate) fn anchor(&mut self, list: List) -> TokId {
        self.new_token(list, TOKEN_EOS, b"")
    }

    /// Frees the token of [`Tokens::anchor`] and returns the list.
    pub(crate) fn unanchor(&mut self, anchor: TokId) -> List {
        self.free_token(anchor)
    }

    /// Moves the contents of a token into another one.
    pub(crate) fn steal(&mut self, to: TokId, donor: TokId) {
        let Some(donor) = self.get_mut(donor) else {
            return;
        };
        let kind = std::mem::replace(&mut donor.kind, TOKEN_EOS);
        let text = std::mem::replace(&mut donor.text, Text::EMPTY);
        if let Some(to) = self.get_mut(to) {
            to.kind = kind;
            to.text = text;
        }
    }
}
