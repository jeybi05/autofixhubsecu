
import sys

def check_braces(filename):
    with open(filename, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # We only care about braces inside <script> tags
    import re
    scripts = re.findall(r'<script>(.*?)</script>', content, re.DOTALL)
    
    for i, script in enumerate(scripts):
        stack = []
        lines = script.split('\n')
        for j, line in enumerate(lines):
            for char in line:
                if char == '{':
                    stack.append((j + 1, char))
                elif char == '}':
                    if not stack:
                        print(f"Extra closing brace in script {i+1} at line {j+1}")
                    else:
                        stack.pop()
        if stack:
            print(f"Unclosed braces in script {i+1}: {stack}")

if __name__ == "__main__":
    check_braces(sys.argv[1])
