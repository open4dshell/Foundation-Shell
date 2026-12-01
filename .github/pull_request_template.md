## What this changes

## Why

## Checks

- [ ] Read [CONTRIBUTING.md](../CONTRIBUTING.md): no shared method made private or removed, and no signature narrowed
- [ ] Compiles with no errors on the oldest target it touches (4D 20 LTS for shared code)
- [ ] The module's `Test_Fnd_*` tests pass, and new behaviour has a test where it can run without a form
- [ ] Method headers updated, so the generated documentation stays right
- [ ] Host-visible changes noted in `Release/UPGRADING.md` as Breaking, Behavioural or Additive
