# lean-canvas

Product discovery from the problem up. Claude coaches you through the nine boxes of the
Lean Canvas, ranks the riskiest assumptions and writes the problem-interview plan. It does
not read your current product unless you ask it to `reconcile`.

| Intent | Does |
|---|---|
| `create` | New canvas, assumptions register and experiment plan |
| `update` | Applies interview results or metrics |
| `validate` | Critiques a canvas |
| `reconcile` | Maps a tested canvas onto the existing product |

## Install in Claude Code

```
/plugin marketplace add siddiqian-developer/claude-plugins
/plugin install lean-canvas@siddiqian-plugins
```

Then `/lean-canvas:run`.

## Install in a BMad Method project

```
npx bmad-method install --custom-source https://github.com/siddiqian-developer/claude-plugins/tree/main/plugins/lean-canvas/skills
```

Then `/lean-canvas`. Built for the BMad v6 custom module format.

Output goes to BMad's planning folder, or to `docs/lean/` without BMad.

## Credits and licence

MIT, except `skills/lean-canvas/assets/lean-canvas-template.md`, which is
[CC BY-SA 3.0](skills/lean-canvas/assets/lean-canvas-template.LICENSE.md).

The method is Ash Maurya's *Running Lean*. The interview script is adapted from it. The
plugin also uses terms from Eric Ries (*The Lean Startup*) and Dave McClure (Pirate
Metrics). This project is not affiliated with or endorsed by any of them, or by BMad Code,
LLC. BMad is a trademark of BMad Code, LLC.
