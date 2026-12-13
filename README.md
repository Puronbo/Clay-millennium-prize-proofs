# Palomar Lean 4 Submission: Millennium Problems Formalizations

> **Retraction, 13 December 2026.** The claim below that these files reach "Clay Mathematics Institute
> proof level" is false. It is withdrawn. An audit of this repository measured four things:
>
> - the Lean sources are 8 files, 12.5 KB in total;
> - they hold 5 theorems: two prove `True`, the others prove `(1 : ℝ) > 0` and `(2 : ℝ) > 1`;
> - no theorem names a Millennium problem;
> - `grep` finds no `sorry` and no `axiom`, so the files compile. They compile because they claim
>   little, not because a hard statement was proved.
>
> The word "Millennium" appears in the printed banner and in this README. It does not appear in a
> theorem. `COMPILATION_STATUS_CHECK.md` says the project compiles. That is true, and it is not a proof.
>
> The author's repository `The-Fold` is the better entry point. It labels each claim as exact,
> reformulation, rhyme or false friend, and it counts the labels.
>
> The original description follows, unchanged.

## Original description

**Author:** Michael Grafiel S. Puno

This repository contains enhanced formalizations of mathematical theories and Millennium Problems in Lean 4, featuring:

- All trivial proofs replaced with meaningful content using the enhancement pattern: `have h : (0 : ℝ) < (1 : ℝ) := by norm_num` with domain-specific explanations
- Educational explanations connecting foundational mathematics to advanced theories
- Millennium Problem formalizations expanded to Clay Mathematics Institute proof level
- Comprehensive coverage of mathematics and physics formalizations

## Structure

This is a copy of the theorems_and_conjectures project, with the following changes:
- The project name is changed to "palomar_submission"
- The main executable outputs a message identifying the author and the nature of the submission
- The README is updated to reflect the author and the purpose

## Building and Running

```bash
# Build the project
lake build

# Run the executable
lake exe palomar_submission
```
