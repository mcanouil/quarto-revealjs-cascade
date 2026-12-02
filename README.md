# Reveal.js Cascade

A Quarto extension that automatically repeats the heading chain when you use `---` to create new slides in reveal.js presentations.

Follow the DRY principle: write each heading once and let the filter handle the rest.

## Installation

```bash
quarto add mcanouil/quarto-revealjs-cascade@2.1.4
```

This will install the extension under the `_extensions` subdirectory.
If you are using version control, you will want to check in this directory.

## Turning the extension off

Set `enabled: false` under `extensions.cascade` in the front matter of a page.
The extension then leaves that page as it is.
Every `---` stays in the page and no heading is repeated.

```yaml
extensions:
  cascade:
    enabled: false
```

## Documentation

The full documentation lives at <https://m.canouil.dev/quarto-revealjs-cascade/>: every option, the per-heading attribute and class, how divs are split, and a Reveal.js deck you can step through.

[`example.qmd`](example.qmd) is a short, standalone starting point you can copy.

## Licence

[MIT](https://github.com/mcanouil/quarto-revealjs-cascade?tab=MIT-1-ov-file#readme).
