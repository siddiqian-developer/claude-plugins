---
name: specialization
description: Save, show or clear the user's specialization for the industry standards rule. Use when the user says /industry-standards-rule:specialization, with a field (e.g. "software and AI engineering", "dermatology"), "none" to go generic, or nothing to show the current value.
disable-model-invocation: true
argument-hint: <field> | none
---

The argument is: `$ARGUMENTS`

- **Empty:** run `cat ~/.claude/industry-standards-rule.json 2>/dev/null || echo '{}'` and reply with one line: "Specialization: <value, or generic>."
- **`none`:** save it as generic by running
  `python3 -c 'import json,os;p=os.path.expanduser("~/.claude/industry-standards-rule.json");json.dump({"specialization":None,"asked":True},open(p,"w"))'`
  and reply with one line: "Specialization cleared: the rule is generic from the next session or /clear."
- **Anything else:** save the field by running the command below, with the field passed as the
  single argument and quoted for the shell, then reply with one line: "Specialization
  saved: <field>. It applies from the next session or /clear."

```
python3 -c 'import json,os,sys;p=os.path.expanduser("~/.claude/industry-standards-rule.json");json.dump({"specialization":sys.argv[1],"asked":True},open(p,"w"))' '<field>'
```
