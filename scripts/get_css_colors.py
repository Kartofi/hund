import json
import sys
from pathlib import Path

path = None

if len(sys.argv) >= 2:
    path = Path(sys.argv[1])
else:
    path = Path.home().joinpath(".config/amber-colors/colors.lua")
    if not path.exists():
        sys.exit()


content = path.read_text().split("\n")

json_output = {}
for item in content:
    parts = item.replace('"', "").split("=")
    json_output[parts[0]] = parts[1]

output_str = json.dumps(json_output)
print(output_str)
