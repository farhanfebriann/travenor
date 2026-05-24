import re
import os

def fix_consts():
    with open('analyze.txt', 'r', encoding='utf-16le') as f:
        content = f.read()
    
    # We will also try utf-8 if utf-16le fails
    
    errors = re.findall(r'error - Invalid constant value - (.*\.dart):(\d+):\d+ - invalid_constant', content)
    
    if not errors:
        # try utf-8
        with open('analyze.txt', 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
        errors = re.findall(r'error - Invalid constant value - (.*\.dart):(\d+):\d+ - invalid_constant', content)
        
    print(f"Found {len(errors)} errors")
    
    changes_made = 0
    for filepath, linenum_str in errors:
        linenum = int(linenum_str) - 1 # 0-indexed
        
        try:
            with open(filepath, 'r', encoding='utf-8') as f:
                lines = f.readlines()
                
            if 0 <= linenum < len(lines):
                original_line = lines[linenum]
                # Try to replace const 
                if 'const ' in original_line:
                    lines[linenum] = original_line.replace('const ', '')
                    changes_made += 1
                else:
                    # check previous 5 lines for const
                    for i in range(linenum-1, max(-1, linenum-5), -1):
                        if 'const ' in lines[i]:
                            lines[i] = lines[i].replace('const ', '')
                            changes_made += 1
                            break
                            
            with open(filepath, 'w', encoding='utf-8') as f:
                f.writelines(lines)
        except Exception as e:
            print(f"Error processing {filepath}: {e}")
            
    print(f"Made {changes_made} changes.")

if __name__ == '__main__':
    fix_consts()
