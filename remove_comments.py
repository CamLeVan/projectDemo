import os
import re

directory = r"c:\Users\camle\AndroidStudioProjects\Luyen_tap\demo\lib\project"
pattern = re.compile(r'(?<!:)//.*$')
block_pattern_start = re.compile(r'/\*')
block_pattern_end = re.compile(r'\*/')

for root, dirs, files in os.walk(directory):
    for file in files:
        if file.endswith(".dart"):
            filepath = os.path.join(root, file)
            with open(filepath, "r", encoding="utf-8") as f:
                lines = f.readlines()
            
            new_lines = []
            in_block = False
            for line in lines:
                if '/*' in line:
                    in_block = True
                
                if in_block:
                    if '*/' in line:
                        in_block = False
                        line = line.split('*/')[1] # Keep the rest of the line
                    else:
                        continue # Skip block comment line
                
                new_line = pattern.sub('', line).rstrip()
                
                # if original line wasn't empty, but new_line is, it means it was a comment line
                is_comment_line = line.strip().startswith('//')
                if not is_comment_line:
                    if new_line != '' or line.strip() == '':
                        new_lines.append(new_line + "\n")
            
            with open(filepath, "w", encoding="utf-8") as f:
                f.writelines(new_lines)

print("Comments removed.")
