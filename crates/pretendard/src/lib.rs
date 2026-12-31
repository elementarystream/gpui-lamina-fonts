//! The font [Pretendard](https://github.com/orioncactus/pretendard) 1.3.9, as its
//! authors release it: one variable file with all weights from 100 to 900.
//! It has Latin, Greek, Cyrillic and Korean, and is 6.7 MB.
//!
//! The font is under the SIL Open Font License 1.1, which is in
//! `LICENSE-PRETENDARD`. An app that has the font in it must ship that text.

#![no_std]

/// The name of the font family in [`FILE`].
pub const FAMILY: &str = "Pretendard Variable";

/// The TrueType file.
pub const FILE: &[u8] = include_bytes!("../PretendardVariable.ttf");

/// What an app has to ship with the font.
pub const LICENSE: &str = include_str!("../LICENSE-PRETENDARD");
