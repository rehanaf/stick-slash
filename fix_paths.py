import re
with open('c:/reyyxile/godot/projects/stick-slash/src/characters/base/stickman_base.tscn', 'r') as f:
    text = f.read()

def fix_path(match):
    path = match.group(1)
    parts = path.split(':')
    if len(parts) > 2:
        nodes = []
        for p in parts[:-1]:
            nodes.extend(p.split('/'))
        nodes = [n for n in nodes if n]
        new_path = "/".join(nodes) + ":" + parts[-1]
        return f'NodePath("{new_path}")'
    return match.group(0)

text = re.sub(r'NodePath\("(.*?)"\)', fix_path, text)

with open('c:/reyyxile/godot/projects/stick-slash/src/characters/base/stickman_base.tscn', 'w') as f:
    f.write(text)

print("Paths fixed!")
