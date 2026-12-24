# Recollect

Closed static-core structural diff, atomic validated patch, and Cirru EDN wire synchronization library for Calcit (`0.78.0`) across **Native**, **JS**, and **WASM / WASI**.

Browse source in <a href="https://repo.calcit-lang.org/calcit-viewer/?repo=calcit-lang/recollect" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>.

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

## `ToTwigKey` / `ToTwigVal` 名义类型投影

应用中的名义 `defstruct` / `defenum` 可直接实现 `ToTwigVal`（键类型实现 `ToTwigKey`），配合 `twig-fields`、`twig-field`、`twig-opt`、`twig-list`、`twig-set`、`twig-map`、`twig-map-tag`、`twig-map-str`、`twig-map-num` 与标量转换函数在 `--static-core` 下零反射构造 `TwigVal`：

```cirru
ns demo.nominal-twig
  :require
    recollect.edn-diff :refer $ ToTwigVal TwigVal twig-field twig-fields str->twig-val num->twig-val twig-opt-str twig-list twig-val=

defstruct MemberView (:name String) (:score Number) (:bio (Option String)) (:impls ToTwigVal)

defimpl MemberView ToTwigVal
  .to-twig-val $ fn (self)
    twig-fields $ []
      twig-field :name $ str->twig-val $ :name self
      twig-field :score $ num->twig-val $ :score self
      twig-field :bio $ twig-opt-str $ :bio self

defn main! ()
  let
      m $ MemberView :name |Ada :score 10 :bio None
      projected $ twig-list $ [] m
    assert= true $ twig-val= projected $ TwigVal :list $ [] $ .to-twig-val m
```

## `EdnValue` Bridge

使用 `parse-twig-val`、`format-twig-val`、`edn->twig-val`、`edn-value->twig-val`、`EdnTwig` 与 `twig-val->edn` 在 `calcit.core/EdnValue` 和 `TwigVal` 之间进行纯模式匹配转换：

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
