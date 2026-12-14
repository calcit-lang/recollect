# Recollect

Closed static-core structural diff, atomic validated patch, and Cirru EDN wire synchronization library for Calcit (`0.62+`) across **Native**, **JS**, and **WASM**.

## 0.4.0 Architecture

Starting in `0.4.0`, Recollect retires legacy dynamic reflection (`recollect.diff` / `recollect.patch` / `recollect.schema` / `recollect.memo`) and unifies on the closed algebraic data model in `recollect.edn-diff`:

- `TwigKey`: `(:tag String) (:string String) (:number Number)`
- `TwigEntry`: `(:key TwigKey) (:val TwigVal)`
- `TwigVal`: `(:nil) (:bool Bool) (:number Number) (:string String) (:tag String) (:list (List TwigVal)) (:map (List TwigEntry))`
- `TwigChange`: `(:replace TwigVal) (:assoc TwigKey TwigVal) (:map-splice (List TwigKey) (List TwigEntry)) (:update TwigKey TwigChange) (:vec-append (List TwigVal)) (:vec-drop Number)`
- `TwigPatchError`: `(:type-mismatch String String) (:missing-key TwigKey) (:invalid-index Number Number) (:invalid-drop Number Number)`

All public definitions compile with zero `Dynamic` and zero `unsafe-coerce` across Native, Typed Core JS, and Perceus WASM.

## Usage

```cirru
ns demo.recollect
  :require
    recollect.edn-diff :refer $ TwigVal twig-entry-tag diff-twig-val format-patch-frame parse-patch-frame patch-twig-val twig-val=

let
    old-tree $ TwigVal :map $ []
      twig-entry-tag |count $ TwigVal :number 1
      twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :string |a)
    new-tree $ TwigVal :map $ []
      twig-entry-tag |count $ TwigVal :number 2
      twig-entry-tag |items $ TwigVal :list $ [] (TwigVal :string |a) (TwigVal :string |b)
    changes $ diff-twig-val old-tree new-tree
    wire $ format-patch-frame changes
    decoded $ .unwrap $ parse-patch-frame wire
    patched $ patch-twig-val old-tree decoded
  assert= true $ twig-val= new-tree patched
```

## `EdnValue` Bridge

Use `parse-twig-val`, `format-twig-val`, `edn->twig-val`, and `twig-val->edn` to convert cleanly between `calcit.core/EdnValue` and `TwigVal`:

```cirru
ns demo.edn-bridge
  :require
    recollect.edn-diff :refer $ parse-twig-val format-twig-val twig-val=

let
    v $ .unwrap $ parse-twig-val "|{} (:name |Ada) (:scores ([] 1 2))"
    back $ .unwrap $ parse-twig-val $ format-twig-val v
  assert= true $ twig-val= v back
```

## Validated Patching

See [docs/validated-patch.md](docs/validated-patch.md) for atomic `try-patch-twig-val` error handling.

## Development

```bash
caps --strict --ci && yarn install --immutable
calcit calcit.cirru --check-only --all-defs
calcit calcit.cirru test --require-match
calcit calcit.cirru --entry test js && node test.mjs
calcit wasm calcit.cirru --entry test --check-only
```

## License

MIT
