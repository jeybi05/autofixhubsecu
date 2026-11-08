import re
import os

file_path = 'c:/Users/JB/Documents/multitenant/tenant-dashboard.php'
with open(file_path, 'r', encoding='utf-8') as f:
    lines = f.readlines()

for i, line in enumerate(lines):
    if 'onclick="' in line:
        # Check if it has a closing quote on the same line
        if line.count('"') % 2 != 0:
            # Potentially broken
            print(f"Line {i+1} might have a broken onclick: {line.strip()}")
        # Check for literal newlines if we were to parse the whole file
        # But let's just use a simpler check for now
