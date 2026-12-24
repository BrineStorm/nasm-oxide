//! A threaded left-leaning red-black tree with the shape that it has in the original. The shape
//! decides which one of several symbols with the same address is found.

use crate::budget::Meter;

const BLACK: u8 = 1;
/// The left link leads to the previous node.
const PRED: u8 = 2;
/// The right link leads to the next node.
const SUCC: u8 = 4;
const NONE: usize = usize::MAX;

#[derive(Clone, Copy)]
struct Node {
    key: u64,
    value: u32,
    left: usize,
    right: usize,
    flags: u8,
}

const MISSING: Node = Node {
    key: 0,
    value: 0,
    left: NONE,
    right: NONE,
    flags: BLACK | PRED | SUCC,
};

pub(super) struct RbTree {
    nodes: Vec<Node>,
    root: usize,
}

impl RbTree {
    pub(super) fn new() -> RbTree {
        RbTree {
            nodes: Vec::new(),
            root: NONE,
        }
    }

    fn node(&self, number: usize) -> Node {
        self.nodes.get(number).copied().unwrap_or(MISSING)
    }

    fn set(&mut self, number: usize, node: Node) {
        if let Some(place) = self.nodes.get_mut(number) {
            *place = node;
        }
    }

    fn has(&self, number: usize, flags: u8) -> bool {
        self.node(number).flags & flags != 0
    }

    /// The entry with the greatest key up to this one.
    pub(super) fn search(&self, key: u64, meter: &Meter) -> Option<(u64, u32)> {
        let mut best = None;
        let mut tree = self.root;
        let mut depth = 0usize;
        while let Some(node) = self.nodes.get(tree) {
            depth = depth.wrapping_add(1);
            if node.key > key {
                if node.flags & PRED != 0 {
                    break;
                }
                tree = node.left;
            } else {
                best = Some((node.key, node.value));
                if node.key == key || node.flags & SUCC != 0 {
                    break;
                }
                tree = node.right;
            }
        }
        // The steps grow with the depth of the tree.
        meter.step(depth >> 2);
        best
    }

    pub(super) fn insert(&mut self, key: u64, value: u32, meter: &Meter) {
        let number = self.nodes.len();
        let mut new = Node {
            key,
            value,
            left: NONE,
            right: NONE,
            flags: PRED | SUCC,
        };
        // The way down.
        let mut path = Vec::new();
        let mut tree = self.root;
        while tree < number {
            if self.is_red_both(tree) {
                self.color_flip(tree);
            }
            let node = self.node(tree);
            let go_left = key < node.key;
            path.push((tree, go_left));
            let (link, thread) = if go_left {
                new.right = tree;
                (node.left, PRED)
            } else {
                new.left = tree;
                (node.right, SUCC)
            };
            if node.flags & thread != 0 {
                if go_left {
                    new.left = link;
                } else {
                    new.right = link;
                }
                let flags = node.flags & !thread;
                self.set(tree, Node { flags, ..node });
                break;
            }
            tree = link;
        }
        self.nodes.push(new);
        meter.step(path.len() >> 2);

        let mut child = number;
        while let Some((mut tree, go_left)) = path.pop() {
            let mut node = self.node(tree);
            if go_left {
                node.left = child;
            } else {
                node.right = child;
            }
            self.set(tree, node);
            if !self.has(tree, SUCC) && !self.has(self.node(tree).right, BLACK) {
                tree = self.rotate_left(tree);
            }
            if self.is_red_left_left(tree) {
                tree = self.rotate_right(tree);
            }
            child = tree;
        }
        self.root = child;
    }

    fn is_red_left_left(&self, tree: usize) -> bool {
        let left = self.node(tree).left;
        !self.has(tree, PRED)
            && !self.has(left, BLACK | PRED)
            && !self.has(self.node(left).left, BLACK)
    }

    /// One red node is enough.
    fn is_red_both(&self, tree: usize) -> bool {
        let node = self.node(tree);
        node.flags & (PRED | SUCC) == 0
            && self.node(node.left).flags & self.node(node.right).flags & BLACK == 0
    }

    fn color_flip(&mut self, tree: usize) {
        let node = self.node(tree);
        for number in [tree, node.left, node.right] {
            if let Some(node) = self.nodes.get_mut(number) {
                node.flags ^= BLACK;
            }
        }
    }

    fn rotate_left(&mut self, tree: usize) -> usize {
        let mut h = self.node(tree);
        let top = h.right;
        let mut x = self.node(top);
        let flags = h.flags;
        if x.flags & PRED != 0 {
            h.flags = (flags & PRED) | SUCC;
        } else {
            h.right = x.left;
            h.flags = flags & PRED;
        }
        x.flags = (flags & BLACK) | (x.flags & SUCC);
        x.left = tree;
        self.set(tree, h);
        self.set(top, x);
        top
    }

    fn rotate_right(&mut self, tree: usize) -> usize {
        let mut h = self.node(tree);
        let top = h.left;
        let mut x = self.node(top);
        let flags = h.flags;
        if x.flags & SUCC != 0 {
            h.flags = (flags & SUCC) | PRED;
        } else {
            h.left = x.right;
            h.flags = flags & SUCC;
        }
        x.flags = (flags & BLACK) | (x.flags & PRED);
        x.right = tree;
        self.set(tree, h);
        self.set(top, x);
        top
    }
}

#[cfg(test)]
mod tests {
    use super::RbTree;
    use crate::budget::Meter;

    #[test]
    fn finds_the_nearest_key() {
        for step in [1u64, 7, 61] {
            let meter = Meter::default();
            let mut tree = RbTree::new();
            assert_eq!(tree.search(5, &meter), None);
            for i in 0..100u64 {
                let key = i * step % 101;
                tree.insert(key * 10 + 10, key as u32, &meter);
            }
            assert_eq!(tree.search(9, &meter), None);
            for i in 0..100u64 {
                let key = i * step % 101;
                let found = Some((key * 10 + 10, key as u32));
                assert_eq!(tree.search(key * 10 + 10, &meter), found);
                assert_eq!(tree.search(key * 10 + 19, &meter), found);
            }
        }
    }
}
