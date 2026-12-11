# Fresh read: style

You read one style doc before its assets go into the game. Your scope is that doc. The
question names a subject that the pilot or the takes did not make.

## Do

From the doc alone, say how you would make the subject: give that recipe first, then the
findings. Each place where you had to guess is a finding, and in this read each guess is
a Major finding, whatever the hand-off says of severity.

- `docs/art-style.md`: the prompt and the settings: the sizes, the palette, the outline
  and shading rules, the style reference files (`--ref`), the model and the route
  (`docs/assets.md`).
- `docs/ui-style.md`: the colours from `src/theme/palette.rs`, the font, the shapes of
  the button or the panel, and a prompt when the element is an image.
- `docs/audio-style.md`: the prompt, the mood, the tempo, the key, the length
  (`--seconds`), the levels, and the voice id for a voice line.

Use the doc, the files that it names, and `docs/assets.md`. A value that only a sidecar
JSON file, a review page or another file holds is a guess.

## Do not

- Generate or spend anything: run no generation tool.
- Judge the look or the sound. They are the owner's.
- Suggest a look or a sound. When the missing line is a choice of the look or the sound,
  what you would change is the question to ask the owner.
