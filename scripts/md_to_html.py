# USED LLM FOR THIS. Yea i was sleepy and tired.

import re
from pathlib import Path
from urllib.parse import unquote

import markdown
from PIL import Image

IMAGE_EXTENSIONS = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".bmp", ".svg"}
MAX_WIDTH = 420


def find_image(target, notes_path):
    path = Path(unquote(target)).expanduser()

    for candidate in (path, notes_path / path):
        if candidate.is_file():
            return candidate.resolve()

    for candidate in notes_path.rglob(path.name):
        if candidate.is_file():
            return candidate.resolve()

    return None


def parse_size(size):
    match = re.fullmatch(r"(\d+)(?:x(\d+))?", size.strip().lower())
    if not match:
        return None, None

    width = int(match.group(1))
    height = int(match.group(2)) if match.group(2) else None
    return width, height


def make_img_tag(target, notes_path, width=None, height=None):
    path = find_image(target, notes_path)
    if path is None:
        return None

    try:
        with Image.open(path) as image:
            orig_width, orig_height = image.size
    except OSError:
        orig_width = orig_height = None

    if orig_width:
        if width is None and height is None and orig_width > MAX_WIDTH:
            width = MAX_WIDTH

        if width is not None and height is None:
            height = round(orig_height * width / orig_width)
        elif height is not None and width is None:
            width = round(orig_width * height / orig_height)

    attrs = [f'src="{path.as_uri()}"']
    if width is not None:
        attrs.append(f'width="{width}"')
    if height is not None:
        attrs.append(f'height="{height}"')

    return f'<img {" ".join(attrs)} />'


def replace_obsidian_embeds(text, notes_path):
    def convert_embed(match):
        target, _, size = match.group(1).partition("|")
        if Path(target).suffix.lower() not in IMAGE_EXTENSIONS:
            return match.group(0)

        width, height = parse_size(size)
        return make_img_tag(target, notes_path, width, height) or match.group(0)

    return re.sub(r"!\[\[([^\]]+)\]\]", convert_embed, text)


def fix_html_images(html, notes_path):
    def fix_src(match):
        tag = match.group(0)
        src_match = re.search(r'src="([^"]+)"', tag)
        if not src_match:
            return tag

        src = src_match.group(1)
        if src.startswith(("http://", "https://", "data:", "file://")):
            return tag

        return make_img_tag(src, notes_path) or tag

    return re.sub(r"<img[^>]*>", fix_src, html)


def convert(text, notes_path):
    text = replace_obsidian_embeds(text, notes_path)
    html = markdown.markdown(text, extensions=["fenced_code", "tables", "nl2br"])
    return fix_html_images(html, notes_path)
