"""Làm sạch HTML nội dung bài viết (chạy ở bước sinh trang, trước khi đưa ra công khai).

Nguyên tắc: danh sách cho phép (allow-list). Mọi thứ không nằm trong danh sách đều bị loại bỏ:
script/iframe/object/form, thuộc tính on*, URL javascript:/data:, class lạ, style nguy hiểm.
"""
import re
import nh3

ALLOWED_TAGS = {
    "p", "br", "hr", "strong", "b", "em", "i", "u", "s", "a", "ul", "ol", "li",
    "h2", "h3", "h4", "blockquote", "figure", "figcaption", "img", "div", "span",
}
ALLOWED_ATTRS = {
    "*": {"class", "style"},
    "a": {"href", "title", "target"},
    "img": {"src", "alt", "width", "height", "loading"},
}
ALLOWED_SCHEMES = {"http", "https", "mailto", "tel"}

# class được phép: tiền tố tiện ích/thành phần của site + các class của trình soạn thảo
CLASS_OK = re.compile(
    r"^(u-[a-z0-9-]+|article-[a-z-]+|prize-box|notice-box|callout-[a-z]+|schedule-list|grid-2|"
    r"ql-align-(center|right|justify)|ql-indent-[1-8]|img-caption|figure-[a-z]+)$"
)

# style: chỉ giữ thuộc tính hiển thị vô hại, giá trị chỉ gồm ký tự an toàn (không url(), không expression)
STYLE_PROPS = {
    "color", "background", "background-color", "font-weight", "font-style", "font-size", "text-align",
    "line-height", "margin", "margin-top", "margin-bottom", "margin-left", "margin-right",
    "padding", "padding-top", "padding-bottom", "padding-left", "padding-right",
    "border-left", "border", "border-radius", "list-style", "text-decoration",
    "display", "gap", "grid-template-columns", "align-items", "justify-content",
}
DISPLAY_OK = {"block", "flex", "grid", "inline", "inline-block"}
SAFE_VALUE = re.compile(r"^[#a-zA-Z0-9 .,%()\-!]+$")


def _clean_style(value: str):
    out = []
    for decl in value.split(";"):
        if ":" not in decl:
            continue
        prop, val = (x.strip() for x in decl.split(":", 1))
        prop = prop.lower()
        if prop == "display" and val.lower() not in DISPLAY_OK:
            continue
        low = val.lower()
        if prop in STYLE_PROPS and SAFE_VALUE.match(val) and "url(" not in low and "expression" not in low \
                and "javascript" not in low and (("(" not in val) or re.fullmatch(r"[^()]*(var|rgb|rgba|calc|repeat|minmax)\([^()]*\)[^()]*", val.lower())):
            out.append(f"{prop}: {val}")
    return "; ".join(out) or None


def _attribute_filter(tag, attr, value):
    if attr == "class":
        kept = [c for c in value.split() if CLASS_OK.match(c)]
        return " ".join(kept) or None
    if attr == "style":
        return _clean_style(value)
    if attr == "target":
        return "_blank" if value == "_blank" else None
    if attr == "src" and tag == "img":
        # ảnh: chỉ https hoặc đường dẫn gốc của site (không // giao thức tương đối, không data:)
        local = re.match(r"^http://(localhost|127\.0\.0\.1)[:/]", value)   # chỉ để chạy thử Supabase cục bộ
        return value if (value.startswith("https://") or (value.startswith("/") and not value.startswith("//")) or local) else None
    if attr == "loading":
        return value if value in ("lazy", "eager") else None
    if attr in ("width", "height"):
        return value if value.isdigit() else None
    return value


def clean_html(html: str) -> str:
    return nh3.clean(
        html or "",
        tags=ALLOWED_TAGS,
        attributes={k: set(v) for k, v in ALLOWED_ATTRS.items()},
        url_schemes=ALLOWED_SCHEMES,
        link_rel="noopener noreferrer",
        attribute_filter=_attribute_filter,
        strip_comments=True,
    )
