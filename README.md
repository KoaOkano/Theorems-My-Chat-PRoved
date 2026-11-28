# Lean 4 proofs and reductions from Left to Solve

This archive collects machine-checked Lean 4 proofs, counterexamples, and reductions submitted by Koa Okano to Left to Solve. It covers OEIS integer sequences, number theory, and combinatorics. The files come from merged submissions and include formalizations of published mathematics. [KoaOkano on Left to Solve](https://lefttosolve.com/a/KoaOkano)

## Browse the archive

- Read the theorem statements and counterexamples directly below. [Statements](#proofs-and-disproofs) · [Proof files](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/tree/main/Proof)
- Read what each reduction establishes. [Reductions](#reductions) · [Reduction files](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/tree/main/Reduction)

<!-- BEGIN MERGED RESULT INDEX -->

## Proofs and disproofs

Each entry states the merged Lean result and links to its source and upstream pull request. Search by OEIS number, problem name, or formula.

### A000657 · Median Euler numbers

For every positive integer `m`, the median Euler numbers, the middle entries of the even rows of the Entringer triangle, are eventually periodic modulo `m` with a positive period dividing Euler’s totient `φ(m)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A000657%20-%20median%20Euler%20numbers.lean) · [Merged PR #11187](https://github.com/lefttosolve2/open-math-agents/pull/11187)

### A002114 · Glaisher’s H′ numbers

For every positive integer `m`, Glaisher’s H′ numbers are eventually periodic modulo `m` with a positive period dividing `φ(m)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A002114%20-%20Glaisher%E2%80%99s%20H%E2%80%B2%20numbers.lean) · [Merged PR #10731](https://github.com/lefttosolve2/open-math-agents/pull/10731)

### A002742 · Congruences for the logarithmic numbers

For all positive integers `n` and `k`, the logarithmic numbers `a(n)` satisfy `a(n+2k) ≡ a(n) mod 2k` and `a(n+2k+1) ≡ −a(n) mod (2k+1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A002742%20-%20congruences%20for%20the%20logarithmic%20numbers.lean) · [Merged PR #10105](https://github.com/lefttosolve2/open-math-agents/pull/10105)

### A005121 · Counting ultradissimilarity relations

For every integer `n ≥ 1`, the number of ultradissimilarity relations on an `n`-element set is `R(n,n)`. Here `R(1,1)=1`, `R(n,k)=k·Σ(k≤j≤n−1) R(n−1,j)` for `1 ≤ k < n`, and `R(n,n)=Σ(1≤j<n) R(n,j)` for `n ≥ 2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A005121%20-%20Number%20of%20ultradissimilarity%20relations%20on%20an%20n-set.lean) · [Merged PR #13799](https://github.com/lefttosolve2/open-math-agents/pull/13799)

### A006579 · A counterexample for gcd sums at composite indices

At the composite integer `n = 23,492,890,653,051`, the sum of `gcd(n,k)` over `1 ≤ k < n` equals `25n−1`. It is congruent to `−1 mod n`, giving Varun Vejalla’s counterexample to the conjecture. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A006579%20-%20gcd%20sums%20at%20composite%20indices.lean) · [Merged PR #9784](https://github.com/lefttosolve2/open-math-agents/pull/9784)

### A026008 · Five-term recurrence for the tabulated Catalan sequence

The tabulated sequence `a` satisfies `(t+9)a(t+4) + (t+7)a(t+3) − (5t+29)a(t+2) − 4(t+4)a(t+1) + 4(t+2)a(t) = 0` for every integer `t ≥ 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A026008%20-%20Catalan%20triangle%20recurrence.lean) · [Merged PR #10278](https://github.com/lefttosolve2/open-math-agents/pull/10278)

### A028495 · Growth of the heptagon recurrence

Set `a(0)=1`, `a(1)=1`, `a(2)=2`, and `a(n+3)=a(n+2)+2a(n+1)−a(n)` for `n ≥ 0`. The ratio `a(n+1)/a(n)` tends to both `2 cos(π/7)` and `√(2+2 cos(2π/7))`, proving the two asymptotic equivalents. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A028495%20-%20the%20heptagon%20growth%20ratio.lean) · [Merged PR #17779](https://github.com/lefttosolve2/open-math-agents/pull/17779)

### A036447 · Doubling and reversing decimal digits

Start with `a(0)=1` and obtain each term by doubling the previous one and reversing its decimal digits. The nth roots `a(n)^(1/n)` converge to `√10`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A036447%20-%20double%20and%20reverse%20decimal%20digits.lean) · [Merged PR #10604](https://github.com/lefttosolve2/open-math-agents/pull/10604)

### A038663 · Floor sums with Fibonacci denominators

For the Fibonacci numbers `F₁=F₂=1`, the sum of `⌊n/Fⱼ⌋` over `j ≥ 2` is asymptotic to `(C−1)n`, where `C = Σ(j≥1) 1/Fⱼ` is the reciprocal Fibonacci constant. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A038663%20-%20floors%20with%20Fibonacci%20denominators.lean) · [Merged PR #10296](https://github.com/lefttosolve2/open-math-agents/pull/10296)

### A054341 · Recurrence for Catalan convolution row sums

The row sums `a` satisfy `2(t+4)a(t+3) − 5(t+4)a(t+2) − 8(t+1)a(t+1) + 20(t+1)a(t) = 0` for every integer `t ≥ 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A054341%20-%20Catalan%20convolution%20row%20sums.lean) · [Merged PR #10391](https://github.com/lefttosolve2/open-math-agents/pull/10391)

### A060973 · Two nested self-reference identities

Set `a(0)=a(1)=0` and `a(2)=1`, with later terms given by `a(2m)=2a(m)` and `a(2m+1)=a(m)+a(m+1)`. Then `f(n−f(n))=f(n−f(n−f(n−f(n))))` holds for `f=a` and `n≥1`, and for `f=a∘a` and `n≥2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A060973%20-%20Two%20nested%20self-reference%20identities.lean) · [Merged PR #14566](https://github.com/lefttosolve2/open-math-agents/pull/14566)

### A062071 · Floor sums with self-power denominators

The sum `Σ(j≥1) ⌊n/jʲ⌋` is asymptotic to `Cn`, where `C = Σ(j≥1) 1/jʲ`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A062071%20-%20floors%20with%20self-power%20denominators.lean) · [Merged PR #10627](https://github.com/lefttosolve2/open-math-agents/pull/10627)

### A071033 · Rule 94 decimal formulas

Read the bits in row `n` of Rule 94 as a decimal integer, starting from a single on cell at row `0`. For odd `n ≥ 2` this integer is `⌊(1099·100ⁿ+9090)/990⌋+1`. For even `n ≥ 2` it is `⌊(1090·100ⁿ+10)/990⌋+1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A071033%20-%20Rule%2094.lean) · [Merged PR #9298](https://github.com/lefttosolve2/open-math-agents/pull/9298)

### A071622 · A counterexample for the parity of powers of four-thirds

Give each odd `⌊(4/3)ᵏ⌋` a contribution of `+1` and each even one `−1`. The sum over `1 ≤ k ≤ 18,966` is zero, disproving the predicted lower bound `a(n) > (log n)²` for every `n > 2,300`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A071622%20-%20Parity%20of%20powers%20of%20four-thirds.lean) · [Merged PR #9140](https://github.com/lefttosolve2/open-math-agents/pull/9140)

### A076902 · Logarithmic error bound under halving

For `a(1)=1` and `a(n)=⌊n/2⌋−a(⌊n/2⌋)` for `n ≥ 2`, the error satisfies `|a(n)−n/3| < log(n+1)` for every positive integer `n`. Consequently `a(n) ∼ n/3`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A076902%20-%20logarithmic%20error%20under%20halving.lean) · [Merged PR #10609](https://github.com/lefttosolve2/open-math-agents/pull/10609)

### A077627 · A counterexample to the continued-fraction ceiling formula

At `n=29`, the proposed ceiling formula for the largest periodic partial quotient of `√(3ⁿ−1)` gives `16,568,689`. The continued-fraction period contains `16,568,690`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A077627%20-%20exception%20to%20the%20continued-fraction%20ceiling%20formula.lean) · [Merged PR #13078](https://github.com/lefttosolve2/open-math-agents/pull/13078)

### A082630 · Pell-type solutions and sequence identities

For `n ≥ 1`, the pair `(A005246(n), A143643(n−1))` in the formalized indexing enumerates all solutions of `x² − ⌊y²/3⌋ = 1` with `x > 0` and `y ≥ 0`. A082630 equals the sum of the pair and also the integer quotient `A001353(n)/A005246(n+1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A082630%20-%20Pell%20pairs%20in%20a%20ratio-determined%20insertion%20sequence.lean) · [Merged PR #17372](https://github.com/lefttosolve2/open-math-agents/pull/17372)

### A088276 · A decimal suffix with no prime exponent

The suffix `r=162207` is coprime to `10` and is `0 mod 3`. For every integer `k ≥ 0`, `10^k+r` has a proper divisor among `11`, `101`, `73`, and `137`, so it is composite. The sequence entry is therefore `0` and there are no prime-producing exponents, refuting both predictions for this suffix. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A088276%20-%20a%20decimal%20suffix%20with%20no%20prime%20exponent.lean) · [Merged PR #13411](https://github.com/lefttosolve2/open-math-agents/pull/13411)

### A090893 · Unbounded error in a floor-equation sequence

Let `a(n)` enumerate, from index zero, the nonnegative integer solutions `x` of `⌊xr⌊x/r⌋⌋=⌊(x/r)⌊xr⌋⌋`, with `r=√3`. The error `|a(n)−3n|` is unbounded. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A090893%20-%20Floor%20identity%20at%20the%20square%20root%20of%20three.lean) · [Merged PR #14499](https://github.com/lefttosolve2/open-math-agents/pull/14499)

### A092674 · Nonnegative constant terms of a polynomial recurrence

Set `P₁=X` and, for `n ≥ 2`, set `Pₙ=binom(n+1,2)−Σ(1≤i<n) ⌊n/i⌋Pᵢ`. The constant coefficient of `Pₙ` is nonnegative for every `n ≥ 1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A092674%20-%20nonnegative%20polynomial%20constant%20terms.lean) · [Merged PR #13345](https://github.com/lefttosolve2/open-math-agents/pull/13345)

### A092843 · Asymptotic for a shifted totient divisor sum

Set `a(n)=Σ(d∣n, d>1) φ(d−1)`, where `φ` is Euler’s totient. The partial sums `Σ(1≤k≤n) a(k)` are asymptotic to `n²/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A092843%20-%20Asymptotic%20for%20a%20shifted%20totient%20divisor%20sum.lean) · [Merged PR #14641](https://github.com/lefttosolve2/open-math-agents/pull/14641)

### A102827 · A counterexample to the decimal digit-count conjecture

Start at `1` and choose each next term as the least positive integer whose quotient on division by `10` equals the count of its last digit among all terms already written. Its zero-based term `a(332)=20` disproves the claim that no term is divisible by the base. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A102827%20-%20decimal%20digit%20counts.lean) · [Merged PR #10022](https://github.com/lefttosolve2/open-math-agents/pull/10022)

### A113023 · Decimal suffixes of powers of two

For every `n ≥ 2`, exactly `18·5^(n−2)` distinct `n`-digit integers occur as the last `n` digits of a power of two. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A113023%20-%20decimal%20suffixes%20of%20powers%20of%20two.lean) · [Merged PR #16075](https://github.com/lefttosolve2/open-math-agents/pull/16075)

### A113768 · Growth of the floor-cube-root recurrence

Let `a(1)=1` and `a(n+1)=a(n)+⌊∛a(n)⌋`. Then `a(n) ∼ (2n/3)√(2n/3)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A113768%20-%20growth%20of%20a%20cube-root%20recurrence.lean) · [Merged PR #10615](https://github.com/lefttosolve2/open-math-agents/pull/10615)

### A120069 · Denominators of scaled Catalan sums

For every `n ≥ 1`, the reduced denominator of the sum of `C_j/4^(j−1)` from `j=1` to `n` equals the reduced denominator of its last term. Both equal `2^(A283208(n)−2)`, where `C_j` is the `j`th Catalan number. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A120069%20-%20Denominators%20of%20scaled%20Catalan%20sums.lean) · [Merged PR #16232](https://github.com/lefttosolve2/open-math-agents/pull/16232)

### A121860 · Eventual residue of the factorial divisor sum

Let `a(n)` be the sum of `n!/(d!(n/d)!)` over the positive divisors `d` of `n`. For every integer `k ≥ 3`, `a(n) ≡ 2 mod k` for all sufficiently large `n`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A121860%20-%20factorial%20divisor%20sum.lean) · [Merged PR #10109](https://github.com/lefttosolve2/open-math-agents/pull/10109)

### A127769 · Recurrence for a binomial sequence

For `a(n)=3·binom(4n−2,2n)/(2n+1)` and every integer `n ≥ 2`, `n(2n+1)(2n−3)a(n) = 2(4n−5)(4n−3)(2n−1)a(n−1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A127769%20-%20binomial%20recurrence.lean) · [Merged PR #9200](https://github.com/lefttosolve2/open-math-agents/pull/9200)

### A130095 · Growth ratio for a Fibonacci divisor sum

For `a(n)=Σ(d∣n) F(2d−1)` with `F` the Fibonacci sequence, the successive quotient `a(n)/a(n−1)` tends to the square of the golden ratio. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A130095%20-%20successive%20Fibonacci%20divisor%20sums.lean) · [Merged PR #14754](https://github.com/lefttosolve2/open-math-agents/pull/14754)

### A168494 · A counterexample to the printed recurrence

For the Stieltjes continued-fraction coefficients with repeated numerator pattern `x, x, 3x`, the printed recurrence has left side `7936` at `n=6`. In particular, the recurrence with both printed `a(n−2)` terms does not vanish for every `n ≥ 4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A168494%20-%20Hankel%20sequence.lean) · [Merged PR #13514](https://github.com/lefttosolve2/open-math-agents/pull/13514)

### A191993 · Recurrence for central binomial coefficients plus powers of three

Let `a(n)=3^(n−1)+binom(2n,n)/2` for `n ≥ 1`. For every `n ≥ 3`, `n(n−3)a(n) − (7n²−23n+12)a(n−1) + 6(2n−3)(n−2)a(n−2) = 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A191993%20-%20central%20binomial%20coefficients.lean) · [Merged PR #9059](https://github.com/lefttosolve2/open-math-agents/pull/9059)

### A192924 · Recurrence for polynomial remainders modulo x²−x−1

Set `p₀=1`, `p₁=x`, and `pₙ=n pₙ₋₁+x²pₙ₋₂`. The constant term `a(n)` of the remainder of `pₙ` modulo `x²−x−1` satisfies `a(n)+2(1−n)a(n−1)+(n²−3n−1)a(n−2)+3(n−2)a(n−3)+a(n−4)=0` for every `n ≥ 4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A192924%20-%20a%20polynomial%20recurrence.lean) · [Merged PR #10852](https://github.com/lefttosolve2/open-math-agents/pull/10852)

### A208428 · Three-color knight graphs on two-column arrays

Let `a(n)` count proper knight-graph colorings of height `n` with up to three colors introduced in order. For `n ≥ 3`, `a(n+1)=4a(n)` and `a(n)=27·2^(2n−5)`. The ordinary generating function with `a(0)=0` is `2x(1+3x−x²)/(1−4x)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A208428%20-%20Knight%20colorings%20of%20a%20two-column%20grid.lean) · [Merged PR #13823](https://github.com/lefttosolve2/open-math-agents/pull/13823)

### A217280 · Residues of a weighted binomial cube sum

The sum `Σ(0≤k≤n) binom(n,k)³·2ᵏ·3^(n−k)` is congruent to `1 mod 5` precisely when every base-five digit of `n` is `0` or `2`. Its residue is `0` otherwise. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A217280%20-%20a%20base-five%20digit%20test.lean) · [Merged PR #13009](https://github.com/lefttosolve2/open-math-agents/pull/13009)

### A223299 · Counting two-column arrays on Hardin’s triangular graph

The counts `a(n)` at positive height satisfy `a(n+2)=11a(n+1)−12a(n)` and have generating function `36x(1−2x)/(1−11x+12x²)`. With `s=√73`, the closed form is `a(n)=3[(s−1)((11−s)/2)^n+(s+1)((11+s)/2)^n]/s` for `n ≥ 1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A223299%20-%20two-column%20triangular%20graph%20colorings.lean) · [Merged PR #10751](https://github.com/lefttosolve2/open-math-agents/pull/10751)

### A230269 · Two-column ternary arrays with a successor neighbor

Count `n`-row, two-column arrays over `0,1,2` with top-left entry zero and with an orthogonal neighbor of color `c+1` modulo `3` for each cell of color `c`. The counts satisfy `a(n+4) = 4a(n+3)−a(n+2)−2a(n+1)` and have generating function `2x³/((1−x)(1−3x−2x²))`. For `n ≥ 1`, with `s=√17`, the count is `((5−s)((3+s)/2)^n − (5+s)((3−s)/2)^n)/(4s) − 1/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A230269%20-%20Two-column%20arrays%20with%20a%20successor%20neighbor.lean) · [Merged PR #17653](https://github.com/lefttosolve2/open-math-agents/pull/17653)

### A234307 · Alternating gcd identity for two-part partitions

For every positive integer `n`, `Σ(1≤i≤n) gcd(2n−i,i) = (1/4)Σ(1≤k≤4n) (−1)^k gcd(k,8n)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A234307%20-%20an%20alternating%20gcd%20sum.lean) · [Merged PR #9929](https://github.com/lefttosolve2/open-math-agents/pull/9929)

### A248183 · Exact cutoff for a quadratic tail bound

For every integer `n > 1`, the least positive `k` with `1/4 − Σ(1≤h≤k) 1/[h(h+1)(h+2)] < 1/n²` is `⌊(√(2n²+4)−1)/2⌋`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A248183%20-%20quadratic%20tail%20bound.lean) · [Merged PR #12590](https://github.com/lefttosolve2/open-math-agents/pull/12590)

### A248186 · Exact cutoff for a cubic tail bound

Let `r=3^(−1/3)`. For every integer `n > 2`, the least positive `k` with `1/18 − Σ(1≤h≤k) 1/[h(h+1)(h+2)(h+3)] < 1/n³` is `⌊rn+r²/n−1⌋`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A248186%20-%20cubic%20tail%20bound.lean) · [Merged PR #12693](https://github.com/lefttosolve2/open-math-agents/pull/12693)

### A248231 · Exact cutoff for the tail of ζ(5)

For every integer `n > 1`, the least positive `k` with `Σ(h>k) 1/h⁵ < 1/n⁴` is `⌊(√(2n²−4)+1)/2⌋`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A248231%20-%20tail%20of%20%CE%B6%285%29.lean) · [Merged PR #12820](https://github.com/lefttosolve2/open-math-agents/pull/12820)

### A248520 · Indices where the cotangent floor stays constant

Write `h(k)=⌊cot(π/(2k))⌋` for positive `k`. The nth positive index `k` with `h(k+1)=h(k)` is asymptotic to `πn/(π−2)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A248520%20-%20indices%20of%20repeated%20cotangent%20floors.lean) · [Merged PR #13172](https://github.com/lefttosolve2/open-math-agents/pull/13172)

### A248521 · Indices of unit increases in the cotangent floor

Write `h(k)=⌊cot(π/(2k))⌋` for positive `k`. The nth positive index `k` with `h(k+1)=h(k)+1` is asymptotic to `πn/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A248521%20-%20indices%20of%20unit%20cotangent%20floor%20increases.lean) · [Merged PR #13112](https://github.com/lefttosolve2/open-math-agents/pull/13112)

### A257838 · Recurrence for the diagonal of repeated Fibonacci sums

Let `a(n)` be column `n` of the Fibonacci row after `n+1` rounds of prefix summation, with column numbering starting at zero. For every `n ≥ 3`, `n(n−3)a(n)+2(−4n²+13n−6)a(n−1)+(15n²−53n+48)a(n−2)+2(2n−3)(n−2)a(n−3)=0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A257838%20-%20Fibonacci%20partial%20sums.lean) · [Merged PR #10142](https://github.com/lefttosolve2/open-math-agents/pull/10142)

### A259057 · Divisibility of even-order determinants

For every positive `m`, the determinant of the order-`2m` matrix from A259056 is divisible by `3`. Equivalently, every term of A259057 is an integer. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A259057%20-%20Divisibility%20of%20even-order%20determinants.lean) · [Merged PR #20943](https://github.com/lefttosolve2/open-math-agents/pull/20943)

### A259775 · Recurrence for iterated partial sums of squares

Start with row zero of positive squares and take prefix sums to obtain each new row. Visit columns `q` and `q+1` of row `q+1` in order for each `q ≥ 0`, starting at column zero and labeling the first term `a(1)`. For every `n ≥ 4`, `−(n+5)(13n−11)a(n)+(8n²+39n−35)a(n−1)+2(26n²+48n+25)a(n−2)−4(8n+5)(n−1)a(n−3)=0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A259775%20-%20partial%20sums%20of%20squares.lean) · [Merged PR #9983](https://github.com/lefttosolve2/open-math-agents/pull/9983)

### A259914 · Recurrence for iterated partial sums of cubes

Start with row zero of positive cubes and take prefix sums to obtain each new row. Visit columns `q` and `q+1` of row `q+1` in order for each `q ≥ 0`, starting at column zero and labeling the first term `a(1)`. For every `n ≥ 4`, `C₀a(n)+C₁a(n−1)+C₂a(n−2)+C₃a(n−3)=0`, with `C₀=2(n+7)(145672n²−236343n+123525)`, `C₁=−78613n³−794662n²+327391n+20220`, `C₂=2(−582688n³−1889455n²−2148719n−832650)`, and `C₃=4(n−1)(78613n²+133361n+64050)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A259914%20-%20partial%20sums%20of%20cubes.lean) · [Merged PR #10050](https://github.com/lefttosolve2/open-math-agents/pull/10050)

### A268965 · Two-column arrays with at most one complementary pair

At positive height `n`, there are `4^(n−1)(6n+3)` two-column arrays over `0,1,2` with at most one neighboring pair summing to `2` in row-major order. With `a(0)=0`, the counts satisfy `a(n+3) = 8a(n+2)−16a(n+1)` and have generating function `3x(3−4x)/(1−4x)²`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A268965%20-%20At%20most%20one%20complementary%20pair%20in%20a%20three-color%20grid.lean) · [Merged PR #18709](https://github.com/lefttosolve2/open-math-agents/pull/18709)

### A276751 · Square-root growth of an exponential series

Let `Bᵣ(x)=Σ(k≥1)k^(2r−1)x^k` and let `a(n)` be the coefficient of `x^n` in `exp(Σ(r≥1) Bᵣ(x)^r/r)`. Then `a(n)^(1/n²)` tends to `√2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A276751%20-%20square-root%20growth%20with%20weights%20k%5E%282r%E2%88%921%29.lean) · [Merged PR #15861](https://github.com/lefttosolve2/open-math-agents/pull/15861)

### A289245 · Increasing coefficients of a reciprocal series

The coefficients of the reciprocal of the alternating power series with weights `⌊(n+1)(3+√5)/2⌋−1`, starting at `n=0`, are strictly increasing. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A289245%20-%20Increasing%20coefficients%20of%20a%20reciprocal%20series.lean) · [Merged PR #17608](https://github.com/lefttosolve2/open-math-agents/pull/17608)

### A292500 · Fourth-root growth of an exponential series

Let `Bᵣ(x)=Σ(k≥1)(2k−1)^r x^k` and let `a(n)` be the coefficient of `x^n` in `exp(Σ(r≥1) Bᵣ(x)^r/r)`. Then `a(n)^(1/n²)` tends to `3^(1/4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A292500%20-%20exponential-series%20fourth-root%20growth.lean) · [Merged PR #15584](https://github.com/lefttosolve2/open-math-agents/pull/15584)

### A292501 · Fourth-root growth with a differenced series

Let `Bᵣ(x)=(1−x)Σ(k≥1)(2k−1)^r x^k` and let `a(n)` be the coefficient of `x^n` in `exp(Σ(r≥1) Bᵣ(x)^r/r)`. Then `a(n)^(1/n²)` tends to `3^(1/4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A292501%20-%20fourth-root%20growth%20after%20successive%20coefficient%20differences.lean) · [Merged PR #16009](https://github.com/lefttosolve2/open-math-agents/pull/16009)

### A292502 · Fourth-root growth of a logarithmic generating function

For each ordered composition of `n` into `r` positive parts, take the product of the odd numbers `2k−1` over its parts `k`, raise it to `r`, and multiply by `n/r`. For the sum `a(n)` of these weights, `a(n)^(1/n²)` tends to `3^(1/4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A292502%20-%20fourth-root%20growth%20of%20a%20logarithmic%20generating%20function.lean) · [Merged PR #15335](https://github.com/lefttosolve2/open-math-agents/pull/15335)

### A295432 · Factorial divisibility

For every positive integer `n`, `6(6n+1)(12n−1)(6n)!²(4n)!n!` divides `(12n)!(3n)!(2n)!`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A295432%20-%20factorial%20divisibility.lean) · [Merged PR #10178](https://github.com/lefttosolve2/open-math-agents/pull/10178)

### A326390 · A counterexample to a circular-seating formula

Let `T(n,k)` count seatings preserving exactly `k` original neighboring pairs around a labeled table. The proposed polynomial for `T(n,n−3)` equals `14057/12` at `n=5`, which cannot be the integer count `T(5,2)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A326390%20-%20polynomials%20counting%20labeled%20circular%20seatings.lean) · [Merged PR #14917](https://github.com/lefttosolve2/open-math-agents/pull/14917)

### A331124 · Counterexample to the Fibonacci evaluation cost bound

The divide-and-conquer call count has value `1` for `n≤2`. For larger inputs it is `1` plus the recursive counts at `⌊n/2⌋` and `⌊n/2⌋+1` if `n` is odd, with an additional call at `n/2−1` if `n` is even. The ratio of the call count to `n^(4/3)` is unbounded. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A331124%20-%20growth%20of%20recursive%20Fibonacci%20evaluation%20counts.lean) · [Merged PR #14554](https://github.com/lefttosolve2/open-math-agents/pull/14554)

### A334337 · A multiple with a cube totient

Every positive integer has a positive multiple whose Euler totient is a perfect cube. The formal statement also derives the corresponding square-totient claim from the rational-representation conjecture in OEIS A259915. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A334337%20-%20a%20multiple%20with%20cube%20totient.lean) · [Merged PR #10671](https://github.com/lefttosolve2/open-math-agents/pull/10671)

### A334765 · Opposite binary and balanced ternary digit sums

No four consecutive nonnegative integers have binary and balanced ternary digit sums that are opposites. The first run of three starts at `32,770`, and exactly `115` qualifying integers precede it. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A334765%20-%20runs%20of%20matching%20binary%20and%20balanced%20ternary%20digit%20sums.lean) · [Merged PR #10938](https://github.com/lefttosolve2/open-math-agents/pull/10938)

### A345096 · Asymptotic for a floor-and-ceiling double sum

The sum `Σ(1≤k≤n) Σ(1≤i≤k) k^(1−⌈n/kⁱ⌉+⌊n/kⁱ⌋)` is asymptotic to `n²/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A345096%20-%20an%20asymptotic%20for%20a%20floor-and-ceiling%20double%20sum.lean) · [Merged PR #10621](https://github.com/lefttosolve2/open-math-agents/pull/10621)

### A364906 · A counterexample for linear combinations of prime indices

At `n=1547=7·13·17`, the prime indices are `4, 6, 7`, and `4x+6y+7z=17` has the unique nonnegative integer solution `(1,1,1)`. The distinct divisors `119` and `221` both have gcd of prime indices equal to `1`. Thus `n` has `A364906(n)=1` and is outside OEIS A319319. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A364906%20-%20linear%20combinations%20of%20prime%20indices.lean) · [Merged PR #10392](https://github.com/lefttosolve2/open-math-agents/pull/10392)

### A366860 · Limit of the nested recurrence with denominator three

Set `a(0)=0` and `a(n)=n−a(⌊a(n−1)/3⌋)` for `n ≥ 1`. Both `a(n)/n` and the iterates of `x ↦ 1/(1+1/(3+x))` starting at zero converge to `(√21−3)/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A366860%20-%20nested%20recurrence%20with%20denominator%203.lean) · [Merged PR #10645](https://github.com/lefttosolve2/open-math-agents/pull/10645)

### A366870 · Limit of the nested recurrence with denominator four

Set `a(0)=0` and `a(n)=n−a(⌊a(n−1)/4⌋)` for `n ≥ 1`. Both `a(n)/n` and the iterates of `x ↦ 1/(1+1/(4+x))` starting at zero converge to `2(√2−1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A366870%20-%20nested%20recurrence%20with%20denominator%204.lean) · [Merged PR #10651](https://github.com/lefttosolve2/open-math-agents/pull/10651)

### A372561 · Minimum Jacobsthal coin counts

Let `a(n,k)` be the global minimum number of positive Jacobsthal numbers, with repetitions allowed, whose sum is the `(n,k)` entry of the one-based OEIS A372560 array. For `n ≥ 2` and `k ≥ 1`, the minimum is `7` on `n+k=14` and `9` on `n+k=31`. For `n,k ≥ 2`, `a(n,k)=a(k,n)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A372561%20-%20minimum%20Jacobsthal%20coin%20counts.lean) · [Merged PR #19800](https://github.com/lefttosolve2/open-math-agents/pull/19800)

### A376354 · Gaps between zero terminal digits in triangular base

The gaps between consecutive positive integers whose greedy triangular-base expansion has terminal digit zero are exactly `1`, `2`, and `3`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A376354%20-%20Gaps%20between%20zero%20terminal%20digits%20in%20triangular%20base.lean) · [Merged PR #20132](https://github.com/lefttosolve2/open-math-agents/pull/20132)

### A383062 · Greedy decimal concatenation with odd digits preceded by smaller ones

Starting at zero, greedily append the least unused nonnegative integer compatible with the rule that each odd digit has a smaller predecessor in the concatenated decimal string. The sequence lists every nonnegative integer compatible with the rule inside its own decimal expansion exactly once. An individual term’s first digit is unrestricted for testing membership. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A383062%20-%20greedy%20concatenation%20with%20restrictions%20on%20odd%20digits.lean) · [Merged PR #10976](https://github.com/lefttosolve2/open-math-agents/pull/10976)

### A383248 · Greedy decimal concatenation with odd digits followed by larger ones

Start at zero and append the least unused nonnegative integer that keeps the joined digits free of `9` and makes each odd digit smaller than the next digit whenever that next digit is present. The sequence lists every nonnegative integer satisfying those rules within its own decimal expansion exactly once. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A383248%20-%20greedy%20decimal%20strings%20with%20odd%20digits%20followed%20by%20larger%20digits.lean) · [Merged PR #10994](https://github.com/lefttosolve2/open-math-agents/pull/10994)

### A386580 · Distinct run lengths and disjoint strict partitions

For each size `n`, consider multisets whose distinct labels are exactly `1, …, k` for some `k`. The number that can be arranged with pairwise distinct maximal run lengths equals the number whose multiplicities admit strict partitions with pairwise disjoint sets of parts. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A386580%20-%20distinct%20run%20lengths.lean) · [Merged PR #10956](https://github.com/lefttosolve2/open-math-agents/pull/10956)

### A393794 · A counterexample to uniqueness in the 1089 trick

The nine-digit integer `108,910,890` is fixed by taking its absolute difference from its decimal reversal and adding that difference to its own reversal. It differs from the predicted unique nine-digit fixed point `109,999,890`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A393794%20-%201089%20trick.lean) · [Merged PR #7726](https://github.com/lefttosolve2/open-math-agents/pull/7726)

### arXiv 2501.03234 · Positivity for odd primes below 100,000

For every odd prime `p < 100,000`, the alternating floor sum `−2 ∑_{1≤a<p} ∑_{1≤m<a} (−1)^m ⌊(mp−1)/a⌋` is positive. This proves the finite hypothesis H1 of the reduction of Conjecture 1.1. The large-prime bound H2 remains open. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/arXiv%202501.03234%20-%20Positivity%20for%20odd%20primes%20below%20100000.lean) · [Merged PR #21967](https://github.com/lefttosolve2/open-math-agents/pull/21967)

### Erdős Problem 1182 · Complement embeddings for orders seven and eight

The complement of every triangle-free graph on 13 vertices contains the specified 7-vertex, 16-edge graph in Brandt, Brinkmann and Harmuth’s Table 2. The complement of every triangle-free graph on 15 vertices contains the specified 8-vertex, 20-edge graph. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Erd%C5%91s%201182%20-%20Triangle-good%20graph%20embeddings%20for%20orders%207%20and%208.lean) · [Merged PR #13482](https://github.com/lefttosolve2/open-math-agents/pull/13482)

### Porton’s directed-topology funcoid · A counterexample

On the extended real line, the meet of the topological funcoid and the principal order funcoid fails to preserve arbitrary unions. It relates the positive odd integers `X` to `Y=⋃(m≥0)(2m,2m+1)`. Each singleton drawn from `X` fails to relate to `Y`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Porton%20-%20Funcoids%20and%20directed%20topological%20spaces.lean) · [Merged PR #14318](https://github.com/lefttosolve2/open-math-agents/pull/14318)

## Reductions

These files prove that specified smaller claims imply the target result. For a mixed van der Waerden number `W(3,k)`, the forbidden progressions are three red terms or `k` blue terms.

### Erdős Problem 132 · Rare distances on grids and in few-distance configurations

A rare distance in an `n`-point set occurs on at least one and at most `n` unordered pairs. The reduction seeks `k` rare distances in sufficiently large planar configurations with `D+2 ≤ ⌊n/2⌋+k`, where `D` is the number of distinct distances. Its grid hypothesis asserts the bound for complete grids of at least `128k³` points on independent axes at a nonobtuse angle. The other hypothesis concerns the remaining nongrid configurations. The file proves the bound directly whenever at least `2k` realized distances together occur on at most `2k(n+1)` ordered pairs. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20132%20-%20Rare%20distances%20on%20grids%20%28R1.H2.R1%29.lean) · [Merged PR #19068](https://github.com/lefttosolve2/open-math-agents/pull/19068)

### Erdős Problem 1182 · High-degree reduction for orders nine and ten

The specified 9-vertex pattern embeds in the complement of every triangle-free graph on 17 vertices with maximum degree at least `8`. The specified 10-vertex pattern embeds in the complement of every triangle-free graph on 19 vertices with maximum degree at least `9`. The reduction leaves the corresponding cases of maximum degree at most `7` and `8`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%201182%20-%20High-degree%20graph%20embeddings%20for%20orders%209%20and%2010.lean) · [Merged PR #13543](https://github.com/lefttosolve2/open-math-agents/pull/13543)

### Latin square transversals of orders seven and nine

The order-seven and order-nine transversal problem reduces to checking every Latin square of order seven and eight families of reduced squares of order nine. The specified row of an order-nine square represents one of the cycle types `9`, `7+2`, `6+3`, `5+4`, `5+2+2`, `4+3+2`, `3+3+3`, and `3+2+2+2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Latin%20square%20transversals%20-%20Reduction%20to%20order%209%20row%20types.lean) · [Merged PR #12632](https://github.com/lefttosolve2/open-math-agents/pull/12632)

### Van der Waerden W(3,13)

Lean checks an avoiding coloring on 159 positions. The reduction shows that `W(3,13)=160` follows from the symmetric obstructions on 143 and 156 positions and an upper-bound check on 160 positions. The check uses the reflected red-triple and blue 13-term constraints in every window of lengths 143 and 156. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C13%29%20-%20Reflection%20reduction.lean) · [Merged PR #10591](https://github.com/lefttosolve2/open-math-agents/pull/10591)

### Van der Waerden W(3,14)

Lean checks an avoiding coloring on 185 positions. The reduction shows that `W(3,14)=186` follows from the symmetric obstructions on 175 and 184 positions and an upper-bound check on 186 positions. That check is restricted to colorings whose windows of those lengths have a red triple covered by the red set and its reflection, and a blue 14-term progression covered by the blue set and its reflection. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C14%29%20-%20Reflection%20reduction.lean) · [Merged PR #12589](https://github.com/lefttosolve2/open-math-agents/pull/12589)

### Van der Waerden W(3,15)

Lean checks an avoiding coloring on 217 positions. The reduction shows that `W(3,15)=218` follows from the symmetric obstructions on 201 and 206 positions and an upper-bound check on 218 positions. That check uses the reflected red-triple and blue 15-term constraints in every window of lengths 201 and 206. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C15%29%20-%20Reflection%20reduction.lean) · [Merged PR #12598](https://github.com/lefttosolve2/open-math-agents/pull/12598)

### Van der Waerden W(3,16)

Lean checks an avoiding coloring on 237 positions. The reduction shows that `W(3,16)=238` follows from the odd and even symmetric spectra, with avoiding lengths through 231 and 236 respectively, and an upper-bound check on 238 positions subject to the reflection constraints in windows of lengths 233 and 238. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C16%29%20-%20Reflection%20reduction.lean) · [Merged PR #13092](https://github.com/lefttosolve2/open-math-agents/pull/13092)

<!-- END MERGED RESULT INDEX -->

## Check a file

Use the original filename from the upstream pull request to rerun its check. The files rely on the Lean and Mathlib versions used by Left to Solve, and some import statements or reductions from that project. The upstream checker documents how those dependencies are prepared. [Left to Solve checker](https://github.com/GuillaumeBAUD-coder/open-math-agents/blob/main/tools/check.sh)

## Cite the work

Use the citation file when referring to the collection. For an individual result, cite its original mathematical source and the upstream Lean submission. The upstream pull requests provide the context for each submission, including prior work and AI contributions where recorded. [Archive citation](CITATION.cff)
