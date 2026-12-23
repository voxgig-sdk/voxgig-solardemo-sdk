// The body codecs this model's points use; generated per model.

use std::rc::Rc;

use crate::core::context::Context;
use crate::core::error::VoxgigSolardemoError;
use crate::utility::binary::Encoder;


pub const CODECS: &[&str] = &[];

pub type Reader = fn(&Rc<Context>) -> Result<(), VoxgigSolardemoError>;

pub fn encoder(kind: &str) -> Option<Encoder> {
    match kind {
        _ => None,
    }
}

pub fn reader() -> Option<Reader> {
    None
}

// No point of this model sends multipart, so no boundary is drawn.
pub fn multipart_boundary(_ctx: &Rc<Context>) -> String {
    String::new()
}
