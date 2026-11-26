---
marp: true
theme: govstack
paginate: true
footer: GovStack theme for Marp
---

<!-- _class: lead -->
<!-- _paginate: skip -->
<!-- _footer: "" -->

<mark>Demo</mark>

# GovStack theme for Marp

Colours, typography, logo and illustrations from the GovStack style guide

---

## Type scale

# Heading 1
## Heading 2
### Heading 3
#### Heading 4
##### Heading 5
###### Heading 6

---

## Body text

Open Sans for running text. **Bold** for emphasis, *italic* where needed, and [links](https://govstack.global) in electric blue.

- First point, with `inline code`
- Second point
- Third point

> A blockquote for callouts and quoted requirements.

---

## Tables

| Class | Use it for |
|---|---|
| `lead` | Title and closing slides |
| `blue` | Section breaks |
| `invert` | Slides that need to stand out |
| `illustration-<name>` | An illustration beside the text |

---

## Code

```yaml
- id: '30'
  level: REQUIRED
  statement: The Wallet adds credentials of at least one type.
  options:
    - id: '30.1'
      key: pass
      level: OPTION
      statement: The Wallet adds a pass from a PKPASS file.
```

---

<!-- _class: illustration-wallet -->

## Illustrations

Add `illustration-<name>` to a slide's class to place an illustration in a right-hand column.

Available: `catalogue`, `chat`, `documents`, `high-five`, `layers`, `map`, `shapes` and `wallet`.

---

<!-- _class: invert illustration-chat -->

## Dark blue slide

Text on dark blue, with a [link](https://govstack.global) and `code`.

- Accent markers switch to yellow
- Classes combine: this slide is `invert illustration-chat`

---

<!-- _class: blue -->

<mark>Section</mark>

# Electric blue slide

For section breaks, with the cube stack
