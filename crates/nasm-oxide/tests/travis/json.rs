//! A small JSON reader for the test descriptors. It panics on malformed text.

#[derive(Clone, Debug, PartialEq)]
pub enum Json {
    /// `null`, numbers and booleans, as they are written.
    Word(String),
    Text(String),
    List(Vec<Json>),
    Map(Vec<(String, Json)>),
}

impl Json {
    pub fn text(&self) -> &str {
        match self {
            Json::Text(text) | Json::Word(text) => text,
            other => panic!("not a text: {other:?}"),
        }
    }

    pub fn list(&self) -> &[Json] {
        match self {
            Json::List(items) => items,
            other => panic!("not a list: {other:?}"),
        }
    }

    pub fn map(&self) -> &[(String, Json)] {
        match self {
            Json::Map(items) => items,
            other => panic!("not a map: {other:?}"),
        }
    }

    /// The last value of the key, as in Python.
    pub fn get(&self, key: &str) -> Option<&Json> {
        let mut items = self.map().iter().rev();
        items.find(|(name, _)| name == key).map(|(_, value)| value)
    }
}

pub fn parse(text: &str) -> Json {
    let mut reader = Reader { rest: text };
    let value = reader.value();
    assert_eq!(reader.peek(), None, "text after the value");
    value
}

struct Reader<'a> {
    rest: &'a str,
}

impl Reader<'_> {
    fn peek(&mut self) -> Option<char> {
        self.rest = self.rest.trim_start_matches([' ', '\t', '\r', '\n']);
        self.rest.chars().next()
    }

    fn next(&mut self) -> char {
        let c = self.rest.chars().next().expect("more text");
        self.rest = &self.rest[c.len_utf8()..];
        c
    }

    fn expect(&mut self, wanted: char) {
        self.peek();
        assert_eq!(self.next(), wanted, "before {:.40}", self.rest);
    }

    fn value(&mut self) -> Json {
        match self.peek().expect("a value") {
            '"' => Json::Text(self.string()),
            '[' => Json::List(self.items('[', ']', Self::value)),
            '{' => Json::Map(self.items('{', '}', |reader| {
                reader.peek();
                let key = reader.string();
                reader.expect(':');
                (key, reader.value())
            })),
            _ => {
                let end = self
                    .rest
                    .find(|c: char| !c.is_ascii_alphanumeric() && !"+-.".contains(c))
                    .unwrap_or(self.rest.len());
                assert!(end > 0, "no value before {:.40}", self.rest);
                let (word, rest) = self.rest.split_at(end);
                self.rest = rest;
                Json::Word(word.to_string())
            }
        }
    }

    fn items<T>(&mut self, open: char, close: char, item: impl Fn(&mut Self) -> T) -> Vec<T> {
        self.expect(open);
        let mut items = Vec::new();
        if self.peek() == Some(close) {
            self.next();
            return items;
        }
        loop {
            items.push(item(self));
            self.peek();
            match self.next() {
                ',' => {}
                c if c == close => return items,
                c => panic!("unexpected {c:?} before {:.40}", self.rest),
            }
        }
    }

    fn string(&mut self) -> String {
        self.expect('"');
        let mut text = String::new();
        loop {
            match self.next() {
                '"' => return text,
                '\\' => text.push(match self.next() {
                    'n' => '\n',
                    't' => '\t',
                    'r' => '\r',
                    c @ ('"' | '\\' | '/') => c,
                    c => panic!("unknown escape \\{c}"),
                }),
                c => text.push(c),
            }
        }
    }
}
