//! Labels.

use crate::generated::directives::Directive;

/// Text that is added to the names of labels in the output.
#[derive(Default)]
pub(crate) struct Mangle {
    pub(crate) gprefix: Option<Vec<u8>>,
    pub(crate) gsuffix: Option<Vec<u8>>,
    pub(crate) lprefix: Option<Vec<u8>>,
    pub(crate) lsuffix: Option<Vec<u8>>,
}

#[derive(Default)]
pub(crate) struct Labels {
    pub(crate) mangle: Mangle,
}

impl Labels {
    pub(crate) fn set_mangle(&mut self, how: Directive, what: &[u8]) {
        let mangle = &mut self.mangle;
        let place = match how {
            Directive::D_PREFIX | Directive::D_GPREFIX => &mut mangle.gprefix,
            Directive::D_SUFFIX
            | Directive::D_GSUFFIX
            | Directive::D_POSTFIX
            | Directive::D_GPOSTFIX => &mut mangle.gsuffix,
            Directive::D_LPREFIX => &mut mangle.lprefix,
            Directive::D_LSUFFIX | Directive::D_LPOSTFIX => &mut mangle.lsuffix,
            _ => return,
        };
        // The first one stays.
        place.get_or_insert_with(|| what.to_vec());
    }
}
