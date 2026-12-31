import json
import sys
from pathlib import Path
import os

print(os.getenv("NOTES_PATH"))
sys.exit()
# usage notes.py [action] [id] [content (not req)]

# 0 List all
# 1 Read Specific
# 2 Create New
# 3 Edit
# 4 Delete

action = 0
id = None
content = None


action = int(sys.argv[1])

if action > 0:
    id = sys.argv[2]
if action > 1:
    content = sys.argv[3]


print(123)

