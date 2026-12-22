# Recollect

Closed static-core structural diff, atomic validated patch, and Cirru EDN wire synchronization library for Calcit (`0.74.4`) across **Native**, **JS**, and **WASM / WASI**.

## Pure Static Core & Entry Layout

- **Pure library namespaces** (`recollect.edn-diff`, `recollect.util`): zero runtime dependencies (`:dependencies $ {}`), certified with `--static-core` and definition `:tests` across `native`, `js`, and `wasm`.
- **Browser Demo entry** (`--entry demo`, `recollect.app.*`): UI dependencies (`respo.calcit`, `respo-ui.calcit`, `respo-value.calcit`, `js-ffi`) live in `:dev-dependencies` so library consumers (including Native and WASI targets) do not pull browser packages.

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
caps --strict --ci && yarn install --immutable && caps verify --toolchain
calcit calcit.cirru --check-only --all-defs --include-tests
calcit calcit.cirru --check-only --ns recollect.edn-diff --ns recollect.util --static-core
calcit calcit.cirru test --ns recollect.edn-diff --backend native,js,wasm --require-match
calcit calcit.cirru test --ns recollect.util --backend native,js,wasm --require-match
calcit calcit.cirru --entry test js && node test.mjs
calcit wasm calcit.cirru --check-only
yarn build:js
```

## License

MIT
