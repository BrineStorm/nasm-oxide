//! Places where an instruction has to start, and regions to skip.

/// A heap with the first place on top.
#[derive(Debug, Default)]
pub(super) struct Sync {
    points: Vec<(u64, u64)>,
}

impl Sync {
    pub(super) fn add(&mut self, position: u64, length: u64) {
        self.points.push((position, length));
        let mut child = self.points.len();
        while child > 1 {
            let parent = child >> 1;
            if self.position(parent) > self.position(child) {
                self.swap(parent, child);
            }
            child = parent;
        }
    }

    /// The first region that ends after this position, with its length. Zeros mean none.
    pub(super) fn next(&mut self, position: u64) -> (u64, u64) {
        while let Some((start, length)) = self.points.first().copied() {
            if start.wrapping_add(length) > position {
                return (start, length);
            }
            self.points.swap_remove(0);
            let mut parent = 1usize;
            loop {
                let left = parent.wrapping_mul(2);
                let right = left.wrapping_add(1);
                let here = self.position(parent);
                let (first, second) = (self.position(left), self.position(right));
                let child = match (first, second) {
                    (Some(first), second)
                        if here > Some(first) && second.is_none_or(|second| second > first) =>
                    {
                        left
                    }
                    (_, Some(second)) if here > Some(second) => right,
                    _ => break,
                };
                self.swap(parent, child);
                parent = child;
            }
        }
        (0, 0)
    }

    /// The places count from 1.
    fn position(&self, place: usize) -> Option<u64> {
        let point = self.points.get(place.wrapping_sub(1))?;
        Some(point.0)
    }

    fn swap(&mut self, a: usize, b: usize) {
        self.points.swap(a.wrapping_sub(1), b.wrapping_sub(1));
    }
}

#[cfg(test)]
mod tests {
    use super::Sync;

    #[test]
    fn in_order() {
        let mut sync = Sync::default();
        for position in [9, 3, 7, 1, 8, 2, 7] {
            sync.add(position, 0);
        }
        sync.add(4, 2);
        assert_eq!(sync.next(0), (1, 0));
        assert_eq!(sync.next(1), (2, 0));
        assert_eq!(sync.next(3), (4, 2));
        assert_eq!(sync.next(5), (4, 2));
        assert_eq!(sync.next(6), (7, 0));
        assert_eq!(sync.next(8), (9, 0));
        assert_eq!(sync.next(9), (0, 0));
    }
}
