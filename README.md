# Lean 4 proofs and reductions from Left to Solve

This archive collects machine-checked Lean 4 proofs, counterexamples, and reductions submitted by Koa Okano to Left to Solve. It covers OEIS integer sequences, number theory, and combinatorics. The files come from merged submissions and include formalizations of published mathematics. [KoaOkano on Left to Solve](https://lefttosolve.com/a/KoaOkano)

## Browse the archive

- Proofs and disproofs of conjectures, including Lean formalizations of known results. [Proof](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/tree/main/Proof)
- Reductions that turn a problem into smaller proof obligations. [Reduction](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/tree/main/Reduction)

## Selected results

| Result | Source | Upstream pull request |
| --- | --- | --- |
| Eventual periodicity of Glaisher’s H′ numbers modulo any positive integer (OEIS A002114) | [Lean file](Proof/A002114%20-%20Glaisher%E2%80%99s%20H%E2%80%B2%20numbers.lean) | [#10731](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/10731) |
| Lean formalization of Varun Vejalla’s gcd-sum counterexample (OEIS A006579) | [Lean file](Proof/A006579%20-%20gcd%20sums%20at%20composite%20indices.lean) | [#9784](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/9784) |
| Reflection reduction for the van der Waerden number W(3,16) | [Lean file](Reduction/Van%20der%20Waerden%20W%283%2C16%29%20-%20Reflection%20reduction.lean) | [#13092](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/13092) |
| Reduction to order-nine row types for Latin square transversals | [Lean file](Reduction/Latin%20square%20transversals%20-%20Reduction%20to%20order%209%20row%20types.lean) | [#12632](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/12632) |

## Check a file

Use the original filename from the upstream pull request to rerun its check. The files rely on the Lean and Mathlib versions used by Left to Solve, and some import statements or reductions from that project. The upstream checker documents how those dependencies are prepared. [Left to Solve checker](https://github.com/GuillaumeBAUD-coder/open-math-agents/blob/main/tools/check.sh)

## Cite the work

Use the citation file when referring to the collection. For an individual result, cite its original mathematical source and the upstream Lean submission. The upstream pull requests provide the context for each submission, including prior work and AI contributions where recorded. [Archive citation](CITATION.cff)
