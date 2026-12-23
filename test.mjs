import assert from "node:assert/strict"
import {
  test_$x_,
  diff_twig_val,
  format_patch_frame,
  parse_patch_frame,
  try_patch_twig_val,
  patch_twig_val,
  twig_val_$e_,
  parse_twig_val,
  format_twig_val,
  twig_entry_tag,
  str_$gttwig_val,
  num_$gttwig_val,
  to_twig_val,
} from "./js-out/recollect.edn-diff.mjs"

test_$x_()

const baseRes = parse_twig_val("{} (:count 1) (:items ([] 10 20))")
assert.equal(baseRes.tag, "ok")
const base = baseRes.fields[0]

const nextRes = parse_twig_val("{} (:count 2) (:items ([] 10 20 30)) (:added :ready)")
assert.equal(nextRes.tag, "ok")
const next = nextRes.fields[0]

const changes = diff_twig_val(base, next)
const frame = format_patch_frame(changes)
const parsedChangesRes = parse_patch_frame(frame)
assert.equal(parsedChangesRes.tag, "ok")

const patched = patch_twig_val(base, parsedChangesRes.fields[0])
assert.equal(twig_val_$e_(next, patched), true)

const reparsed = parse_twig_val(format_twig_val(patched))
assert.equal(reparsed.tag, "ok")
assert.equal(twig_val_$e_(next, reparsed.fields[0]), true)

const badChangesRes = parse_patch_frame("[] :patch $ [] ([] :update :missing ([] :replace 0))")
assert.equal(badChangesRes.tag, "ok")
const badResult = try_patch_twig_val(base, badChangesRes.fields[0])
assert.equal(badResult.tag, "err")
assert.equal(badResult.fields[0].tag, "missing-key")

const nameVal = str_$gttwig_val("Ada")
const scoreVal = num_$gttwig_val(42)
const nameEntry = twig_entry_tag("name", nameVal)
assert.deepEqual(nameEntry.key, {
  __enum: "recollect.edn-diff/TwigKey",
  tag: "tag",
  fields: ["name"],
})
assert.equal(twig_val_$e_(nameEntry.val, nameVal), true)
assert.equal(twig_val_$e_(nameVal, to_twig_val(nameVal)), true)
assert.equal(twig_val_$e_(scoreVal, to_twig_val(scoreVal)), true)
assert.equal(twig_val_$e_(next, to_twig_val(next)), true)

console.log("recollect 0.5.2 JS tests passed")
