import json
import sys
from pathlib import Path
import os

EXTENSIONS = {".md", ".txt"}

raw_path = os.getenv("NOTES_PATH", "").strip()
notes_path = Path(raw_path).expanduser() if raw_path else Path("./notes")

# usage notes.py [action] [id] [content (not req)]

# 0 List all
# 1 Read Specific
# 2 Create New
# 3 Edit
# 4 Delete
# 5 Rename
# 6 Render Markdown to HTML

notes_files = [
    file
    for file in notes_path.iterdir()
    if file.is_file() and file.suffix.lower() in EXTENSIONS
]

action = 0
id = None
content = None


action = int(sys.argv[1])

if action > 0 and len(sys.argv) > 2:
    id = sys.argv[2]
if action > 1 and len(sys.argv) > 3:
    content = sys.argv[3]


if action == 0:
    file_names = [note.name for note in notes_files]
    json_file = json.dumps(file_names)
    print(json_file)
elif action == 1:
    print((notes_path / Path(id).name).read_text(), end="")
elif action == 2:
    stem = Path(id).stem if id else "Untitled"
    suffix = (Path(id).suffix if id else "") or ".md"
    name = stem + suffix
    i = 1
    while (notes_path / name).exists():
        name = f"{stem} {i}{suffix}"
        i += 1
    (notes_path / name).touch()
    print(name)
elif action == 3:
    (notes_path / Path(id).name).write_text(content)
elif action == 4:
    (notes_path / Path(id).name).unlink()
elif action == 5:
    old = notes_path / Path(id).name
    new = notes_path / Path(content).name
    if new.suffix.lower() not in EXTENSIONS:
        new = new.with_name(new.name + ".md")
    if new != old and not new.exists():
        old.rename(new)
elif action == 6:
    from md_to_html import convert
    print(convert(id or "", notes_path), end="")

