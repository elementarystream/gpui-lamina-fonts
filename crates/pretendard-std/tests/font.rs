use gpui_lamina_pretendard_std::{FAMILY, FILE, LICENSE};
use ttf_parser::{Face, Tag, name_id};

#[test]
fn the_file_is_what_the_crate_says() {
    let face = Face::parse(FILE, 0).unwrap();
    let mut names = face.names().into_iter();
    let family = names.find(|it| it.name_id == name_id::FAMILY && it.is_unicode());
    assert_eq!(family.unwrap().to_string().as_deref(), Some(FAMILY));
    let mut axes = face.variation_axes().into_iter();
    let weight = axes.find(|it| it.tag == Tag::from_bytes(b"wght")).unwrap();
    assert!(weight.min_value <= 100. && weight.max_value >= 900.);
    let has = |it| face.glyph_index(it).is_some();
    assert!("AzßŁЖΩ0→".chars().all(has));
    assert!(!"가힣".chars().any(has));
    assert!(LICENSE.contains("SIL OPEN FONT LICENSE Version 1.1"));
}
