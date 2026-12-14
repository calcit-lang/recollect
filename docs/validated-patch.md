# Validated Patching (`try-patch-twig-val`)

`recollect.edn-diff/try-patch-twig-val` applies a `List TwigChange` atomically to a closed `TwigVal` tree and returns `Result TwigVal TwigPatchError`.

If any change in the batch fails validation, the original `TwigVal` remains unchanged and the first structured `TwigPatchError` is returned:

- `TwigPatchError :type-mismatch expected actual`
- `TwigPatchError :missing-key key`
- `TwigPatchError :invalid-index index len`
- `TwigPatchError :invalid-drop drop-len len`

## Example

```cirru
ns demo.validated-patch
  :require
    recollect.edn-diff :refer $ TwigVal TwigKey TwigChange TwigPatchError twig-entry-tag try-patch-twig-val

let
    base $ TwigVal :map $ []
      twig-entry-tag |count $ TwigVal :number 1
    res $ try-patch-twig-val base $ []
      TwigChange :assoc (TwigKey :tag |count) (TwigVal :number 2)
      TwigChange :update (TwigKey :tag |missing) (TwigChange :replace (TwigVal :number 0))
  assert= (Result :err (TwigPatchError :missing-key (TwigKey :tag |missing))) res
```
