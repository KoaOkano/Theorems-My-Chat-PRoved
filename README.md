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

### A001254 · Reciprocal series of squared Lucas numbers

For each positive odd `m`, the series `Σ(n≥1) 1/(Lₙ²−5(−1)ⁿFₘ²)` converges to `1/(2Lₘ²)`, where `Lₙ` and `Fₙ` are the Lucas and Fibonacci numbers. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A001254%20-%20Reciprocal%20series%20of%20squared%20Lucas%20numbers.lean) · [Merged PR #20231](https://github.com/lefttosolve2/open-math-agents/pull/20231)

### A002114 · Glaisher’s H′ numbers

For every positive integer `m`, Glaisher’s H′ numbers are eventually periodic modulo `m` with a positive period dividing `φ(m)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A002114%20-%20Glaisher%E2%80%99s%20H%E2%80%B2%20numbers.lean) · [Merged PR #10731](https://github.com/lefttosolve2/open-math-agents/pull/10731)

### A002742 · Congruences for the logarithmic numbers

For all positive integers `n` and `k`, the logarithmic numbers `a(n)` satisfy `a(n+2k) ≡ a(n) mod 2k` and `a(n+2k+1) ≡ −a(n) mod (2k+1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A002742%20-%20congruences%20for%20the%20logarithmic%20numbers.lean) · [Merged PR #10105](https://github.com/lefttosolve2/open-math-agents/pull/10105)

### A005121 · Counting ultradissimilarity relations

For every integer `n ≥ 1`, the number of ultradissimilarity relations on an `n`-element set is `R(n,n)`. Here `R(1,1)=1`, `R(n,k)=k·Σ(k≤j≤n−1) R(n−1,j)` for `1 ≤ k < n`, and `R(n,n)=Σ(1≤j<n) R(n,j)` for `n ≥ 2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A005121%20-%20Number%20of%20ultradissimilarity%20relations%20on%20an%20n-set.lean) · [Merged PR #13799](https://github.com/lefttosolve2/open-math-agents/pull/13799)

### A005430 · Inverse binomial transform and Motzkin prefixes

For every `n≥0`, the inverse binomial transform of `a(n)=n·binom(2n,n)` equals `2·A132894(n)`. Here `A132894(n)=Σ(k=0 to n)k·binom(n,k)·binom(n−k,⌊(n−k)/2⌋)` counts horizontal steps in length-`n` Motzkin prefixes. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A005430%20-%20Inverse%20binomial%20transform%20and%20Motzkin%20prefixes.lean) · [Merged PR #42987](https://github.com/lefttosolve2/open-math-agents/pull/42987)

### A006579 · A counterexample for gcd sums at composite indices

At the composite integer `n = 23,492,890,653,051`, the sum of `gcd(n,k)` over `1 ≤ k < n` equals `25n−1`. It is congruent to `−1 mod n`, giving Varun Vejalla’s counterexample to the conjecture. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A006579%20-%20gcd%20sums%20at%20composite%20indices.lean) · [Merged PR #9784](https://github.com/lefttosolve2/open-math-agents/pull/9784)

### A011257 · Odd divisor sum with a square totient product

The integer `k=39385284125460068378888` has odd divisor sum `σ(k)=80238418648671308738895`, while `φ(k)σ(k)=38133385684419294884160²`. It disproves the claim that `σ(k)` is even whenever `k>1` and `φ(k)σ(k)` is a square. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A011257%20-%20Odd%20divisor%20sum%20with%20a%20square%20totient%20product.lean) · [Merged PR #21234](https://github.com/lefttosolve2/open-math-agents/pull/21234)

### A024162 · Primitive scalene triangles at odd and even perimeters

For every `k≥1`, there are at least as many incongruent primitive scalene integer triangles of perimeter `2k−1` as of perimeter `2k`. Primitive means the three sides have greatest common divisor `1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A024162%20-%20Primitive%20scalene%20triangles%20at%20odd%20and%20even%20perimeters.lean) · [Merged PR #13780](https://github.com/lefttosolve2/open-math-agents/pull/13780)

### A025482 · Maximum of a ternary recurrence

Set `a(0)=0`. For positive `n`, take `a(n)=a(n/3)/3` if both `n` and `a(n/3)` are divisible by `3`, and `a(n)=a(n−1)+1` otherwise. Every term is at most `17`, and `a(257)=17`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A025482%20-%20Maximum%20of%20a%20ternary%20recurrence.lean) · [Merged PR #20336](https://github.com/lefttosolve2/open-math-agents/pull/20336)

### A026008 · Five-term recurrence for the tabulated Catalan sequence

The tabulated sequence `a` satisfies `(t+9)a(t+4) + (t+7)a(t+3) − (5t+29)a(t+2) − 4(t+4)a(t+1) + 4(t+2)a(t) = 0` for every integer `t ≥ 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A026008%20-%20Catalan%20triangle%20recurrence.lean) · [Merged PR #10278](https://github.com/lefttosolve2/open-math-agents/pull/10278)

### A028495 · Growth of the heptagon recurrence

Set `a(0)=1`, `a(1)=1`, `a(2)=2`, and `a(n+3)=a(n+2)+2a(n+1)−a(n)` for `n ≥ 0`. The ratio `a(n+1)/a(n)` tends to both `2 cos(π/7)` and `√(2+2 cos(2π/7))`, proving the two asymptotic equivalents. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A028495%20-%20the%20heptagon%20growth%20ratio.lean) · [Merged PR #17779](https://github.com/lefttosolve2/open-math-agents/pull/17779)

### A036447 · Doubling and reversing decimal digits

Start with `a(0)=1` and obtain each term by doubling the previous one and reversing its decimal digits. The nth roots `a(n)^(1/n)` converge to `√10`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A036447%20-%20double%20and%20reverse%20decimal%20digits.lean) · [Merged PR #10604](https://github.com/lefttosolve2/open-math-agents/pull/10604)

### A038663 · Floor sums with Fibonacci denominators

For the Fibonacci numbers `F₁=F₂=1`, the sum of `⌊n/Fⱼ⌋` over `j ≥ 2` is asymptotic to `(C−1)n`, where `C = Σ(j≥1) 1/Fⱼ` is the reciprocal Fibonacci constant. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A038663%20-%20floors%20with%20Fibonacci%20denominators.lean) · [Merged PR #10296](https://github.com/lefttosolve2/open-math-agents/pull/10296)

### A049473 · Zeta tails and Beatty positions

Let `a(n)` be the nearest integer to `n/√2` and `T(m)=Σ(j>m)1/j³`. For `n≥1`, `T(a(n))<1/n²<T(a(n)−1)`. The forward differences are `0` precisely at positions `⌊(k+1/2)(2+√2)⌋` and `1` precisely at positions `⌊(k+1/2)√2⌋`, for integers `k≥0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A049473%20-%20Zeta%20tails%20and%20Beatty%20positions.lean) · [Merged PR #22051](https://github.com/lefttosolve2/open-math-agents/pull/22051)

### A054341 · Recurrence for Catalan convolution row sums

The row sums `a` satisfy `2(t+4)a(t+3) − 5(t+4)a(t+2) − 8(t+1)a(t+1) + 20(t+1)a(t) = 0` for every integer `t ≥ 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A054341%20-%20Catalan%20convolution%20row%20sums.lean) · [Merged PR #10391](https://github.com/lefttosolve2/open-math-agents/pull/10391)

### A057030 · Two pointwise limits of successive block reversals

Start from `1,2,3,…` and at stage `m=2,3,…` reverse successive blocks of length `m` after an initial fixed prefix. The fixed prefix has length `m−1` for A057030 and `m` for A007062. The stabilized values satisfy `A057030(n)=A007062(n+1)−1` for every `n≥1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A057030%20-%20Two%20pointwise%20limits%20of%20successive%20block%20reversals.lean) · [Merged PR #36039](https://github.com/lefttosolve2/open-math-agents/pull/36039)

### A059099 · An incomplete-gamma moment formula

Let `a(n)` be the `n`th derivative at zero of `exp(exp(x)−1)/(2−exp(x))`. For every `n≥1`, the series `Σ(k≥0)k^n Γ(k+1,2)/(2^(k+1)k!)` converges, and `a(n)` equals `e` times that sum. Here `Γ` is the upper incomplete gamma function. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A059099%20-%20An%20incomplete-gamma%20moment%20formula.lean) · [Merged PR #39908](https://github.com/lefttosolve2/open-math-agents/pull/39908)

### A060014 · Periodicity of permutation-order sums

For every positive integer `m`, the sum of the orders of the permutations of `n` letters is eventually periodic modulo `m` as `n` varies. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A060014%20-%20Periodicity%20of%20permutation-order%20sums.lean) · [Merged PR #14114](https://github.com/lefttosolve2/open-math-agents/pull/14114)

### A060973 · Two nested self-reference identities

Set `a(0)=a(1)=0` and `a(2)=1`, with later terms given by `a(2m)=2a(m)` and `a(2m+1)=a(m)+a(m+1)`. Then `f(n−f(n))=f(n−f(n−f(n−f(n))))` holds for `f=a` and `n≥1`, and for `f=a∘a` and `n≥2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A060973%20-%20Two%20nested%20self-reference%20identities.lean) · [Merged PR #14566](https://github.com/lefttosolve2/open-math-agents/pull/14566)

### A062071 · Floor sums with self-power denominators

The sum `Σ(j≥1) ⌊n/jʲ⌋` is asymptotic to `Cn`, where `C = Σ(j≥1) 1/jʲ`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A062071%20-%20floors%20with%20self-power%20denominators.lean) · [Merged PR #10627](https://github.com/lefttosolve2/open-math-agents/pull/10627)

### A067873 · A Pell-equation counterexample

The even integer `x=170` satisfies `x²−Dy²=1` for `(D,y)=(3211,3)` and `(171,13)`. Its `x²−1=3²·13²·19` has `Ω(x²−1)−ω(x²−1)=2`, disproving the strict lower bound `>2` for even terms. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A067873%20-%20A%20Pell-equation%20counterexample.lean) · [Merged PR #20237](https://github.com/lefttosolve2/open-math-agents/pull/20237)

### A071033 · Rule 94 decimal formulas

Read the bits in row `n` of Rule 94 as a decimal integer, starting from a single on cell at row `0`. For odd `n ≥ 2` this integer is `⌊(1099·100ⁿ+9090)/990⌋+1`. For even `n ≥ 2` it is `⌊(1090·100ⁿ+10)/990⌋+1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A071033%20-%20Rule%2094.lean) · [Merged PR #9298](https://github.com/lefttosolve2/open-math-agents/pull/9298)

### A071536 · A category whose composition has no associative extension

A small category with two objects and four arrows from the first object to the second is a counterexample. Each object has an involution that swaps a different pair of those arrows. The resulting category has no total associative operation on its arrows that agrees with composition on composable pairs. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A071536%20-%20A%20category%20whose%20composition%20has%20no%20associative%20extension.lean) · [Merged PR #14192](https://github.com/lefttosolve2/open-math-agents/pull/14192)

### A071622 · A counterexample for the parity of powers of four-thirds

Give each odd `⌊(4/3)ᵏ⌋` a contribution of `+1` and each even one `−1`. The sum over `1 ≤ k ≤ 18,966` is zero, disproving the predicted lower bound `a(n) > (log n)²` for every `n > 2,300`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A071622%20-%20Parity%20of%20powers%20of%20four-thirds.lean) · [Merged PR #9140](https://github.com/lefttosolve2/open-math-agents/pull/9140)

### A072612 · A lower bound for cumulative distances to divisor sums

Let `a(n)=min(k≥1)|n−σ(k)|`, where `σ(k)` is the sum of the positive divisors of `k`, and let `S(N)=Σ(n=1 to N)a(n)`. Lean proves `10S(N)≥11N` for all sufficiently large `N`, disproving the conjectured upper bound `N−(3/2)√N`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A072612%20-%20A%20lower%20bound%20for%20cumulative%20distances%20to%20divisor%20sums.lean) · [Merged PR #20719](https://github.com/lefttosolve2/open-math-agents/pull/20719)

### A073883 · An omitted term in a prime-average sequence

Start with `1` and choose each subsequent term as the least unused positive integer that makes the average so far prime. The terms start `1,3,2,6`, and every term from the fifth onward is odd. In particular, `4` never occurs. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A073883%20-%20An%20omitted%20term%20in%20a%20prime-average%20sequence.lean) · [Merged PR #20212](https://github.com/lefttosolve2/open-math-agents/pull/20212)

### A076902 · Logarithmic error bound under halving

For `a(1)=1` and `a(n)=⌊n/2⌋−a(⌊n/2⌋)` for `n ≥ 2`, the error satisfies `|a(n)−n/3| < log(n+1)` for every positive integer `n`. Consequently `a(n) ∼ n/3`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A076902%20-%20logarithmic%20error%20under%20halving.lean) · [Merged PR #10609](https://github.com/lefttosolve2/open-math-agents/pull/10609)

### A077627 · A counterexample to the continued-fraction ceiling formula

At `n=29`, the proposed ceiling formula for the largest periodic partial quotient of `√(3ⁿ−1)` gives `16,568,689`. The continued-fraction period contains `16,568,690`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A077627%20-%20exception%20to%20the%20continued-fraction%20ceiling%20formula.lean) · [Merged PR #13078](https://github.com/lefttosolve2/open-math-agents/pull/13078)

### A082630 · Pell-type solutions and sequence identities

For `n ≥ 1`, the pair `(A005246(n), A143643(n−1))` in the formalized indexing enumerates all solutions of `x² − ⌊y²/3⌋ = 1` with `x > 0` and `y ≥ 0`. A082630 equals the sum of the pair and also the integer quotient `A001353(n)/A005246(n+1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A082630%20-%20Pell%20pairs%20in%20a%20ratio-determined%20insertion%20sequence.lean) · [Merged PR #17372](https://github.com/lefttosolve2/open-math-agents/pull/17372)

### A084759 · Gaps in a greedy sequence of composites

Start at `4` and always choose the least larger composite whose gap from the previous term has never occurred. Every positive integer occurs as a gap, so the consecutive gaps form a permutation of the positive integers. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A084759%20-%20Gaps%20in%20a%20greedy%20sequence%20of%20composites.lean) · [Merged PR #20242](https://github.com/lefttosolve2/open-math-agents/pull/20242)

### A085928 · Infinitely many nonzero terms in a digit-reversal recurrence

Start with `1,2`, then concatenate each pair of successive terms and take the absolute difference from its decimal reversal to obtain the next term. Every pair of consecutive terms at positive indices contains a nonzero term. This disproves the claim that there are finitely many nonzero terms. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A085928%20-%20Infinitely%20many%20nonzero%20terms%20in%20a%20digit-reversal%20recurrence.lean) · [Merged PR #20305](https://github.com/lefttosolve2/open-math-agents/pull/20305)

### A088276 · A decimal suffix with no prime exponent

The suffix `r=162207` is coprime to `10` and is `0 mod 3`. For every integer `k ≥ 0`, `10^k+r` has a proper divisor among `11`, `101`, `73`, and `137`, so it is composite. The sequence entry is therefore `0` and there are no prime-producing exponents, refuting both predictions for this suffix. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A088276%20-%20a%20decimal%20suffix%20with%20no%20prime%20exponent.lean) · [Merged PR #13411](https://github.com/lefttosolve2/open-math-agents/pull/13411)

### A088538 · A complex iteration converging to 4/π

Starting at `u₀=1+i` and iterating `uₙ₊₁=(uₙ+|uₙ|)/2`, the real part tends to `4/π`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A088538%20-%20Limit%20of%20a%20complex%20half-angle%20iteration.lean) · [Merged PR #14451](https://github.com/lefttosolve2/open-math-agents/pull/14451)

### A089001 · Primality and triangular-number representations

For every positive integer `k`, the number `2k²+1` is composite exactly when `k=d+T/d` for a positive triangular number `T` and a positive divisor `d` of `T`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A089001%20-%20Primality%20and%20triangular-number%20representations.lean) · [Merged PR #20182](https://github.com/lefttosolve2/open-math-agents/pull/20182)

### A089587 · A counterexample at the fifth Fermat number

At modulus `4,294,967,297=2^(2^5)+1`, base `2` produces `2,147,483,648` descents among the transitions from `k^m mod n` to `k^(m+1) mod n` for `1≤m<n`. Base `2,787,373,473` produces `2,576,980,378`, disproving the claim that base `2` maximizes descents at every Fermat number. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A089587%20-%20A%20counterexample%20at%20the%20fifth%20Fermat%20number.lean) · [Merged PR #20200](https://github.com/lefttosolve2/open-math-agents/pull/20200)

### A090072 · Twelve palindromic steps in a reverse-and-add orbit

The decimal reverse-and-add orbit of `10001·(10²⁶+1)` contains palindromes at steps `0,1,2,3,5,8,9,10,11,15,17,52`. The starting number differs from `10000` and `10001`, disproving the joint claim that every orbit has at most twelve palindromic steps and that precisely those two starts attain twelve. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A090072%20-%20Twelve%20palindromic%20steps%20in%20a%20reverse-and-add%20orbit.lean) · [Merged PR #20253](https://github.com/lefttosolve2/open-math-agents/pull/20253)

### A090893 · Unbounded error in a floor-equation sequence

Let `a(n)` enumerate, from index zero, the nonnegative integer solutions `x` of `⌊xr⌊x/r⌋⌋=⌊(x/r)⌊xr⌋⌋`, with `r=√3`. The error `|a(n)−3n|` is unbounded. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A090893%20-%20Floor%20identity%20at%20the%20square%20root%20of%20three.lean) · [Merged PR #14499](https://github.com/lefttosolve2/open-math-agents/pull/14499)

### A091351 · Symmetry of subdiagonals in powers of a triangle

Let `T` be the lower triangular matrix whose entry `T(n,k)` for `n≥k` is row `n−k`'s sum in `T^k`. Then `T^p[n+q−1,q−1]=T^q[n+p−1,p−1]` for all `p,q≥1` and `n≥0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A091351%20-%20Symmetry%20of%20subdiagonals%20in%20powers%20of%20a%20triangle.lean) · [Merged PR #20293](https://github.com/lefttosolve2/open-math-agents/pull/20293)

### A092517 · Bases for a sum of powers

For every `n≥1`, there are exactly `τ(n)τ(n+1)` positive integer bases `b` for which `(n+1)²` is a sum of `n+1` powers of `b` with nonnegative exponents. The bases are `d+1` for the positive divisors `d` of `n(n+1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A092517%20-%20Bases%20for%20a%20sum%20of%20powers.lean) · [Merged PR #20325](https://github.com/lefttosolve2/open-math-agents/pull/20325)

### A092674 · Nonnegative constant terms of a polynomial recurrence

Set `P₁=X` and, for `n ≥ 2`, set `Pₙ=binom(n+1,2)−Σ(1≤i<n) ⌊n/i⌋Pᵢ`. The constant coefficient of `Pₙ` is nonnegative for every `n ≥ 1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A092674%20-%20nonnegative%20polynomial%20constant%20terms.lean) · [Merged PR #13345](https://github.com/lefttosolve2/open-math-agents/pull/13345)

### A092843 · Asymptotic for a shifted totient divisor sum

Set `a(n)=Σ(d∣n, d>1) φ(d−1)`, where `φ` is Euler’s totient. The partial sums `Σ(1≤k≤n) a(k)` are asymptotic to `n²/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A092843%20-%20Asymptotic%20for%20a%20shifted%20totient%20divisor%20sum.lean) · [Merged PR #14641](https://github.com/lefttosolve2/open-math-agents/pull/14641)

### A093454 · When triangular blocks have an LCM divisible by n factorial

Let `L(n)` be the least common multiple of the `n` consecutive integers from `n(n−1)/2+1` through `n(n+1)/2`. For positive `n`, the quotient `L(n)/n!` is an integer exactly at `n=1,2,3,4,6`. Thus infinitely many indices give a noninteger quotient. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A093454%20-%20When%20triangular%20blocks%20have%20an%20LCM%20divisible%20by%20n%20factorial.lean) · [Merged PR #20316](https://github.com/lefttosolve2/open-math-agents/pull/20316)

### A094470 · A totient divisibility counterexample

For `k=48,787,256,780,937,500`, Euler’s totient `φ(k)` divides the sum `σ₂(k)` of squared divisors. For every positive multiple `m` of six, `σₘ(k)≡5 mod 7` and `7∣φ(k)`, so `φ(k)` fails to divide `σₘ(k)`. In particular, this disproves the claimed inclusion at exponent `18` and the general claim for exponents `4j+2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A094470%20-%20A%20totient%20divisibility%20counterexample.lean) · [Merged PR #20166](https://github.com/lefttosolve2/open-math-agents/pull/20166)

### A095720 · Limit of even-to-odd quotients

Start at `a(1)=1`. At each even index `n` add `⌊3n/4⌋` to the previous term, and at odd indices take the least unused positive integer. The quotient `a(2k+2)/a(2k+1)` tends to `2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A095720%20-%20Limit%20of%20even-to-odd%20quotients.lean) · [Merged PR #20248](https://github.com/lefttosolve2/open-math-agents/pull/20248)

### A102827 · A counterexample to the decimal digit-count conjecture

Start at `1` and choose each next term as the least positive integer whose quotient on division by `10` equals the count of its last digit among all terms already written. Its zero-based term `a(332)=20` disproves the claim that no term is divisible by the base. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A102827%20-%20decimal%20digit%20counts.lean) · [Merged PR #10022](https://github.com/lefttosolve2/open-math-agents/pull/10022)

### A103225 · A Gaussian totient bound counterexample

There are `120,879,728` Gaussian integers coprime to `6203` in the open disc of radius `6203` centered at zero. This count exceeds `π·6203²`, disproving the proposed bound. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A103225%20-%20A%20Gaussian%20totient%20bound%20counterexample.lean) · [Merged PR #13787](https://github.com/lefttosolve2/open-math-agents/pull/13787)

### A103528 · Binary congruence sums and downward rounding

Let `a(n)` sum `2^(k−1)` over `1≤k<n` with `n≡k mod 2^k`. Let `b(n)` sum `n−k` rounded down to a multiple of `2^k` over `0≤k≤⌊log₂(n)⌋`. Then `a(1)=0` and `2a(n)=b(n)−b(n−1)−1` for all `n>1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A103528%20-%20Binary%20congruence%20sums%20and%20downward%20rounding.lean) · [Merged PR #14489](https://github.com/lefttosolve2/open-math-agents/pull/14489)

### A111869 · First central binomial coefficient divisible by a prime square

For every odd prime `p`, the least positive `k` such that `p²` divides `binom(2k,k)` is `(p²+1)/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A111869%20-%20First%20central%20binomial%20coefficient%20divisible%20by%20a%20prime%20square.lean) · [Merged PR #14572](https://github.com/lefttosolve2/open-math-agents/pull/14572)

### A112290 · Limit of reciprocal Stirling row sums

For the Stirling numbers `S(n,k)` of the second kind, the row sum `Σ(1≤k≤n)1/S(n,k)` tends to `2`. This is the limit of the quotient `A112290(n)/A112291(n)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A112290%20-%20Limit%20of%20reciprocal%20Stirling%20row%20sums.lean) · [Merged PR #14605](https://github.com/lefttosolve2/open-math-agents/pull/14605)

### A113023 · Decimal suffixes of powers of two

For every `n ≥ 2`, exactly `18·5^(n−2)` distinct `n`-digit integers occur as the last `n` digits of a power of two. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A113023%20-%20decimal%20suffixes%20of%20powers%20of%20two.lean) · [Merged PR #16075](https://github.com/lefttosolve2/open-math-agents/pull/16075)

### A113768 · Growth of the floor-cube-root recurrence

Let `a(1)=1` and `a(n+1)=a(n)+⌊∛a(n)⌋`. Then `a(n) ∼ (2n/3)√(2n/3)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A113768%20-%20growth%20of%20a%20cube-root%20recurrence.lean) · [Merged PR #10615](https://github.com/lefttosolve2/open-math-agents/pull/10615)

### A116863 · Row sums of type A quadratic Casimir coefficients

For rank `n≥1`, the coefficients of the polynomial `(n+1)(a+2)ᵀC⁻¹a`, with `C` the type A Cartan matrix and `2` added to each coordinate of `a`, sum to `3·A002415(n+1)=(n+1)²((n+1)²−1)/4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A116863%20-%20Row%20sums%20of%20type%20A%20quadratic%20Casimir%20coefficients.lean) · [Merged PR #34625](https://github.com/lefttosolve2/open-math-agents/pull/34625)

### A120069 · Denominators of scaled Catalan sums

For every `n ≥ 1`, the reduced denominator of the sum of `C_j/4^(j−1)` from `j=1` to `n` equals the reduced denominator of its last term. Both equal `2^(A283208(n)−2)`, where `C_j` is the `j`th Catalan number. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A120069%20-%20Denominators%20of%20scaled%20Catalan%20sums.lean) · [Merged PR #16232](https://github.com/lefttosolve2/open-math-agents/pull/16232)

### A121860 · Eventual residue of the factorial divisor sum

Let `a(n)` be the sum of `n!/(d!(n/d)!)` over the positive divisors `d` of `n`. For every integer `k ≥ 3`, `a(n) ≡ 2 mod k` for all sufficiently large `n`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A121860%20-%20factorial%20divisor%20sum.lean) · [Merged PR #10109](https://github.com/lefttosolve2/open-math-agents/pull/10109)

### A127769 · Recurrence for a binomial sequence

For `a(n)=3·binom(4n−2,2n)/(2n+1)` and every integer `n ≥ 2`, `n(2n+1)(2n−3)a(n) = 2(4n−5)(4n−3)(2n−1)a(n−1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A127769%20-%20binomial%20recurrence.lean) · [Merged PR #9200](https://github.com/lefttosolve2/open-math-agents/pull/9200)

### A130095 · Growth ratio for a Fibonacci divisor sum

For `a(n)=Σ(d∣n) F(2d−1)` with `F` the Fibonacci sequence, the successive quotient `a(n)/a(n−1)` tends to the square of the golden ratio. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A130095%20-%20successive%20Fibonacci%20divisor%20sums.lean) · [Merged PR #14754](https://github.com/lefttosolve2/open-math-agents/pull/14754)

### A138467 · A floor formula for a nested recurrence

For integer `p>2`, define `a(0)=0` and `a(n)=n−⌊a(a(n−1))/p⌋` for `n≥1`. Then `a(n)=⌊(n+1)(√(p(p+4))−p)/2⌋` for every positive `n`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A138467%20-%20A%20floor%20formula%20for%20a%20nested%20recurrence.lean) · [Merged PR #15099](https://github.com/lefttosolve2/open-math-agents/pull/15099)

### A141135 · A counterexample to the pentagon-packing generating function

A packing of `24` interior-disjoint regular pentagons with at most `90` distinct edges disproves Barker’s generating function for the minimum edge count, which predicts `91` at that index. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A141135%20-%20A%20counterexample%20to%20the%20pentagon-packing%20generating%20function.lean) · [Merged PR #33584](https://github.com/lefttosolve2/open-math-agents/pull/33584)

### A147792 · An order-18 recurrence for a denominator sequence

Let `a(n)` be the reduced denominator of `1/16−1/(4n+4)²`. For `n≥18`, `a(n)=Σ(j=1 to 9)cⱼa(n−2j)` with coefficients `(3,−6,10,−12,12,−10,6,−3,1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A147792%20-%20An%20order-18%20recurrence%20for%20a%20denominator%20sequence.lean) · [Merged PR #33737](https://github.com/lefttosolve2/open-math-agents/pull/33737)

### A156100 · Fourth-root growth of an exponential generating expression

Let `a(n)` be the coefficient of `x^n` in `exp(Σ(r≥1)x^r(1+2^r x)^r/r)`. Then `a(n)^(1/n²)` tends to `2^(1/4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A156100%20-%20Fourth-root%20growth%20of%20an%20exponential%20generating%20expression.lean) · [Merged PR #17455](https://github.com/lefttosolve2/open-math-agents/pull/17455)

### A159596 · Fourth-root growth from iterated Euler derivatives

Put `B(x)=x/(1−x)²` and `D=x·d/dx`. For the coefficients `a(n)` of `exp(Σ(r≥1)(D^rB(x))^r/r)`, the quantity `a(n)^(1/n²)` tends to `2^(1/4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A159596%20-%20Fourth-root%20growth%20from%20iterated%20Euler%20derivatives.lean) · [Merged PR #17568](https://github.com/lefttosolve2/open-math-agents/pull/17568)

### A159881 · Absolute row sums of a signed Stirling-type triangle

For the triangle with `T(n,0)=n+1`, zero entries outside its rows, and `T(n,k)=kT(n−1,k)−T(n−1,k−1)` for `1≤k≤n`, the row sum `Σ(0≤k≤n)|T(n,k)|` equals `Σ(0≤m≤n)(n+1−m)Bₘ`, where `Bₘ` is the `m`th Bell number. This gives A029761. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A159881%20-%20Absolute%20row%20sums%20of%20a%20signed%20Stirling-type%20triangle.lean) · [Merged PR #34367](https://github.com/lefttosolve2/open-math-agents/pull/34367)

### A160389 · A heptagon limit for a quotient of two sequences

The quotient `A060557(n)/A052975(n)` tends to `2cos(π/7)`. The two sequences have generating functions `(1−x)²/(1−5x+6x²−x³)` and `(1−2x)(1−x)/(1−5x+6x²−x³)`, respectively. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A160389%20-%20A%20heptagon%20limit%20for%20a%20quotient%20of%20two%20sequences.lean) · [Merged PR #18455](https://github.com/lefttosolve2/open-math-agents/pull/18455)

### A165886 · Ratios of normalized Hirzebruch numbers

Let `B(n)=A165641(n)` be the `n`th Hirzebruch number divided by `2` raised to the number of ones in the binary expansion of `n`. For every `n≥0`, `B(n+1)/B(n)` is the product of the highest power of two dividing `n+1` and the odd primes `p` with `p−1∣n+1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A165886%20-%20Ratios%20of%20normalized%20Hirzebruch%20numbers.lean) · [Merged PR #21030](https://github.com/lefttosolve2/open-math-agents/pull/21030)

### A168494 · A counterexample to the printed recurrence

For the Stieltjes continued-fraction coefficients with repeated numerator pattern `x, x, 3x`, the printed recurrence has left side `7936` at `n=6`. In particular, the recurrence with both printed `a(n−2)` terms does not vanish for every `n ≥ 4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A168494%20-%20Hankel%20sequence.lean) · [Merged PR #13514](https://github.com/lefttosolve2/open-math-agents/pull/13514)

### A187170 · Nine-site self-avoiding walks in a cubic box

Let `a(n)` count oriented nearest-neighbor walks visiting nine distinct vertices of an `n×n×n` cubic lattice box. Its generating function is `x³(167016+1345296x+1176408x²−224016x³−197424x⁴+27456x⁵+27750x⁶+5016x⁷+294x⁸)/(1−x)^4`. For `n≥12`, `a(n)=4a(n−1)−6a(n−2)+4a(n−3)−a(n−4)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A187170%20-%20Nine-site%20self-avoiding%20walks%20in%20a%20cubic%20box.lean) · [Merged PR #33623](https://github.com/lefttosolve2/open-math-agents/pull/33623)

### A191993 · Recurrence for central binomial coefficients plus powers of three

Let `a(n)=3^(n−1)+binom(2n,n)/2` for `n ≥ 1`. For every `n ≥ 3`, `n(n−3)a(n) − (7n²−23n+12)a(n−1) + 6(2n−3)(n−2)a(n−2) = 0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A191993%20-%20central%20binomial%20coefficients.lean) · [Merged PR #9059](https://github.com/lefttosolve2/open-math-agents/pull/9059)

### A192924 · Recurrence for polynomial remainders modulo x²−x−1

Set `p₀=1`, `p₁=x`, and `pₙ=n pₙ₋₁+x²pₙ₋₂`. The constant term `a(n)` of the remainder of `pₙ` modulo `x²−x−1` satisfies `a(n)+2(1−n)a(n−1)+(n²−3n−1)a(n−2)+3(n−2)a(n−3)+a(n−4)=0` for every `n ≥ 4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A192924%20-%20a%20polynomial%20recurrence.lean) · [Merged PR #10852](https://github.com/lefttosolve2/open-math-agents/pull/10852)

### A195068 · Sixth-root growth of a recursive generating function

Let `a(n)` be the coefficients of `A(x)=Σ(r≥0)x^r A(rx)^r`, with constant coefficient `1`. Then `a(n)^(1/n²)` tends to `3^(1/6)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A195068%20-%20Sixth-root%20growth%20of%20a%20recursive%20generating%20function.lean) · [Merged PR #16104](https://github.com/lefttosolve2/open-math-agents/pull/16104)

### A208428 · Three-color knight graphs on two-column arrays

Let `a(n)` count proper knight-graph colorings of height `n` with up to three colors introduced in order. For `n ≥ 3`, `a(n+1)=4a(n)` and `a(n)=27·2^(2n−5)`. The ordinary generating function with `a(0)=0` is `2x(1+3x−x²)/(1−4x)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A208428%20-%20Knight%20colorings%20of%20a%20two-column%20grid.lean) · [Merged PR #13823](https://github.com/lefttosolve2/open-math-agents/pull/13823)

### A210445 · Bounds for the least practical multiple

Write `a(n)` for the least positive `k` for which `kn` is practical, meaning every positive integer at most `kn` is a sum of distinct divisors of `kn`. Then `a(n)<n` for `n>1` and `a(n)<n/2` for `n>47`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A210445%20-%20Bounds%20for%20the%20least%20practical%20multiple.lean) · [Merged PR #14193](https://github.com/lefttosolve2/open-math-agents/pull/14193)

### A212836 · Length-three words avoiding adjacent extremes

For `n≥1`, there are `a(n)=n³+3n²−n−1` words of length three over `0,…,n` in which `0` and `n` never occur next to each other. With zero constant term the generating function is `x(2+9x−6x²+x³)/(1−x)^4`, and `a(n)=4a(n−1)−6a(n−2)+4a(n−3)−a(n−4)` for `n>4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A212836%20-%20Length-three%20words%20avoiding%20adjacent%20extremes.lean) · [Merged PR #34570](https://github.com/lefttosolve2/open-math-agents/pull/34570)

### A217280 · Residues of a weighted binomial cube sum

The sum `Σ(0≤k≤n) binom(n,k)³·2ᵏ·3^(n−k)` is congruent to `1 mod 5` precisely when every base-five digit of `n` is `0` or `2`. Its residue is `0` otherwise. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A217280%20-%20a%20base-five%20digit%20test.lean) · [Merged PR #13009](https://github.com/lefttosolve2/open-math-agents/pull/13009)

### A218459 · A least-coefficient counterexample for x² plus dy²

For the prime `102047063`, the least positive `d` for which `102047063=x²+dy²` has an integer solution is `779`, with `x=7278` and `y=251`. The least prime factor of `779=19·41` is `19≡3 mod 4`, disproving the claimed residue of the least prime factor. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A218459%20-%20A%20least-coefficient%20counterexample%20for%20x%C2%B2%20plus%20dy%C2%B2.lean) · [Merged PR #14194](https://github.com/lefttosolve2/open-math-agents/pull/14194)

### A219520 · Incompatible formulas for minima of sorted binary arrays

For the counts of neighborhood-minimum arrays obtained from lexicographically sorted three-row binary grids, Barker’s generating function gives coefficient `−4` at degree `8` after multiplication by `(1−x)^5`. His proposed recurrence forces this coefficient to be zero. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A219520%20-%20Incompatible%20formulas%20for%20minima%20of%20sorted%20binary%20arrays.lean) · [Merged PR #38911](https://github.com/lefttosolve2/open-math-agents/pull/38911)

### A219687 · Incompatible formulas for neighborhood minima of sorted ternary arrays

For the counts of distinct neighborhood-minimum outputs from sorted three-row ternary arrays, Barker’s generating function and recurrence are incompatible. Multiplying the proposed series by `(1−x)^10` gives coefficient `−1` at degree `16`. The proposed recurrence forces that coefficient to be zero. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A219687%20-%20Incompatible%20formulas%20for%20neighborhood%20minima%20of%20sorted%20ternary%20arrays.lean) · [Merged PR #39381](https://github.com/lefttosolve2/open-math-agents/pull/39381)

### A222058 · A harmonic-geometric series identity

For every `n≥0`, the series `Σ(k≥0) k^n(Hₖ−log 2)/2^(k+1)` converges to `Σ(j=0 to n) S(n,j)c(j+1,2)`. Here `Hₖ` is the `k`th harmonic number, `S` denotes Stirling numbers of the second kind, and `c` denotes unsigned Stirling numbers of the first kind. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A222058%20-%20A%20harmonic-geometric%20series%20identity.lean) · [Merged PR #33553](https://github.com/lefttosolve2/open-math-agents/pull/33553)

### A223299 · Counting two-column arrays on Hardin’s triangular graph

The counts `a(n)` at positive height satisfy `a(n+2)=11a(n+1)−12a(n)` and have generating function `36x(1−2x)/(1−11x+12x²)`. With `s=√73`, the closed form is `a(n)=3[(s−1)((11−s)/2)^n+(s+1)((11+s)/2)^n]/s` for `n ≥ 1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A223299%20-%20two-column%20triangular%20graph%20colorings.lean) · [Merged PR #10751](https://github.com/lefttosolve2/open-math-agents/pull/10751)

### A229013 · Distinct triples of medians from length-five words

Let `a(n)` count the distinct triples of successive length-three medians produced by length-five words over `0,…,n` with unequal neighbors. For `n≥1`, `a(n)=n³+3n²−3n+1`. Its generating function is `x(2−x)(1+4x+x²)/(1−x)^4`, and `a(n)=4a(n−1)−6a(n−2)+4a(n−3)−a(n−4)` for `n>4`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A229013%20-%20Distinct%20triples%20of%20medians%20from%20length-five%20words.lean) · [Merged PR #36970](https://github.com/lefttosolve2/open-math-agents/pull/36970)

### A230269 · Two-column ternary arrays with a successor neighbor

Count `n`-row, two-column arrays over `0,1,2` with top-left entry zero and with an orthogonal neighbor of color `c+1` modulo `3` for each cell of color `c`. The counts satisfy `a(n+4) = 4a(n+3)−a(n+2)−2a(n+1)` and have generating function `2x³/((1−x)(1−3x−2x²))`. For `n ≥ 1`, with `s=√17`, the count is `((5−s)((3+s)/2)^n − (5+s)((3−s)/2)^n)/(4s) − 1/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A230269%20-%20Two-column%20arrays%20with%20a%20successor%20neighbor.lean) · [Merged PR #17653](https://github.com/lefttosolve2/open-math-agents/pull/17653)

### A232896 · Positions of odd numbers in Kimberling’s tree

Read the tree with roots `1,2` in breadth-first order, using children `x+2,2x` in that order, and retain only first occurrences. The `n`th odd number appears at position `n−1+F(n+1)` for `n≥1`, where `F` is the Fibonacci sequence. The positions start `1,3,5,8` and satisfy `a(n)=3a(n−1)−2a(n−2)−a(n−3)+a(n−4)` for `n≥5`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A232896%20-%20Positions%20of%20odd%20numbers%20in%20Kimberling%E2%80%99s%20tree.lean) · [Merged PR #39106](https://github.com/lefttosolve2/open-math-agents/pull/39106)

### A233123 · Two-column grids with six colors

Count two-column grids over colors `0` through `5` with top row `(0,1)`, where a `3` may occur only after a `2` in row-major order, and with orthogonal neighbors unequal and never summing to `5`. The count satisfies `6a(n+1)=4^n(3^(n+1)+3)` and `a(n+3)+48a(n+1)=16a(n+2)`. With `a(0)=0`, its generating function is `x(1−8x)/((1−4x)(1−12x))`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A233123%20-%20Two-column%20grids%20with%20six%20colors.lean) · [Merged PR #13972](https://github.com/lefttosolve2/open-math-agents/pull/13972)

### A234307 · Alternating gcd identity for two-part partitions

For every positive integer `n`, `Σ(1≤i≤n) gcd(2n−i,i) = (1/4)Σ(1≤k≤4n) (−1)^k gcd(k,8n)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A234307%20-%20an%20alternating%20gcd%20sum.lean) · [Merged PR #9929](https://github.com/lefttosolve2/open-math-agents/pull/9929)

### A237666 · Partitions with two consecutive part sizes

For every `n≥1`, the number of partitions of `n` having two consecutive part sizes equals the total number of partitions minus the number in which every part size smaller than the largest has multiplicity at least `2`. Equivalently, `A237666(n)=A000041(n)−A116931(n)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A237666%20-%20Partitions%20with%20two%20consecutive%20part%20sizes.lean) · [Merged PR #38132](https://github.com/lefttosolve2/open-math-agents/pull/38132)

### A238977 · A congruence for ballot numbers

Let `I(n)` count involutions on `n` elements and define `a(n+3)=(I(n+3)−I(n))/3`. For positive `n`, `a(n+3)≡1 mod n` holds exactly when `gcd(n,6)=1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A238977%20-%20A%20congruence%20for%20ballot%20numbers.lean) · [Merged PR #17145](https://github.com/lefttosolve2/open-math-agents/pull/17145)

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

### A252782 · A growth bound for the Euler transform of nth powers

Let `a(n)` be the coefficient of `x^n` in `∏(k≥1)(1−x^k)^(−k^n)`. The upper limit of `a(n)^(1/n²)` is at most `3^(1/3)`, strictly below the conjectured `exp(1/e)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A252782%20-%20A%20growth%20bound%20for%20the%20Euler%20transform%20of%20nth%20powers.lean) · [Merged PR #17237](https://github.com/lefttosolve2/open-math-agents/pull/17237)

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

### A269270 · Two-column arrays with exactly one complementary pair

At positive height `n`, the count of two-column arrays over `0,1,2,3` with exactly one adjacent pair summing to `3` in row-major order is `9^(n−1)(8n−4)`. With `a(0)=0`, it obeys `a(n+3)+81a(n+1)=18a(n+2)` and has generating function `4x(1+9x)/(1−9x)²`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A269270%20-%20Two-column%20arrays%20with%20exactly%20one%20complementary%20pair.lean) · [Merged PR #13634](https://github.com/lefttosolve2/open-math-agents/pull/13634)

### A270917 · Growth bound for a binomial product

Let `a(n)` be the coefficient of `x^n` in `∏(k≥1)(1+x^k)^(k^n)`. The upper limit of `a(n)^(1/n²)` is at most `3^(1/3)`, which is strictly less than the conjectured `exp(1/e)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A270917%20-%20Growth%20bound%20for%20a%20binomial%20product.lean) · [Merged PR #17085](https://github.com/lefttosolve2/open-math-agents/pull/17085)

### A270923 · Growth bound for a numerator-denominator product

Let `a(n)` be the coefficient of `x^n` in `∏(k≥1)((1+x^k)/(1−x^k))^(k^n)`. The upper limit of `a(n)^(1/n²)` is at most `3^(1/3)`, which is strictly less than the conjectured `exp(1/e)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A270923%20-%20Growth%20bound%20for%20a%20numerator-denominator%20product.lean) · [Merged PR #17308](https://github.com/lefttosolve2/open-math-agents/pull/17308)

### A276751 · Square-root growth of an exponential series

Let `Bᵣ(x)=Σ(k≥1)k^(2r−1)x^k` and let `a(n)` be the coefficient of `x^n` in `exp(Σ(r≥1) Bᵣ(x)^r/r)`. Then `a(n)^(1/n²)` tends to `√2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A276751%20-%20square-root%20growth%20with%20weights%20k%5E%282r%E2%88%921%29.lean) · [Merged PR #15861](https://github.com/lefttosolve2/open-math-agents/pull/15861)

### A276752 · Square-root growth of an exponential series

Put `Bᵣ(x)=Σ(k≥1)k^(2r)x^k`. For the coefficient `a(n)` of `x^n` in `exp(Σ(r≥1) Bᵣ(x)^r/r)`, the quantity `a(n)^(1/n²)` tends to `√2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A276752%20-%20Square-root%20growth%20of%20an%20exponential%20series.lean) · [Merged PR #15723](https://github.com/lefttosolve2/open-math-agents/pull/15723)

### A277548 · Rank and the rightmost nonzero digit in base five

List the positive integers whose rightmost nonzero base-five digit is `4`. The `n`th entry equals `4n` exactly when the base-five expansion of `n` uses only `0` and `1`, for every `n≥1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A277548%20-%20Rank%20and%20the%20rightmost%20nonzero%20digit%20in%20base%20five.lean) · [Merged PR #38150](https://github.com/lefttosolve2/open-math-agents/pull/38150)

### A288233 · Increasing coefficients of an alternating floor reciprocal

Put `r=√(8/3)`. The coefficients of the reciprocal of `Σ(k≥0)(−1)^k⌊(k+1)r⌋x^k` are strictly increasing. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A288233%20-%20Increasing%20coefficients%20of%20an%20alternating%20floor%20reciprocal.lean) · [Merged PR #44366](https://github.com/lefttosolve2/open-math-agents/pull/44366)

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

### A299017 · Incompatible formulas for triangular diagonal-packing counts

For the increasing list of triangular numbers attained as maximum counts of nonintersecting grid diagonals, the proposed polynomial `6−7n+2n²` and the proposed recurrence `a(n)=3a(n−1)−3a(n−2)+a(n−3)` cannot both hold from `n=4`. At `n=5` and `6` they force `a(2)=0`, contradicting strict increase from `a(0)=0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A299017%20-%20Incompatible%20formulas%20for%20triangular%20diagonal-packing%20counts.lean) · [Merged PR #38634](https://github.com/lefttosolve2/open-math-agents/pull/38634)

### A322600 · Incompatible formulas for rank-three lattices with five coatoms

For the counts of unlabelled rank-three lattices with `n` atoms and five coatoms, Barker’s generating function and recurrence are incompatible. At degree `16`, multiplying the proposed series by its denominator gives coefficient `7`, while the recurrence would make that coefficient zero. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A322600%20-%20Incompatible%20formulas%20for%20rank-three%20lattices%20with%20five%20coatoms.lean) · [Merged PR #38647](https://github.com/lefttosolve2/open-math-agents/pull/38647)

### A326390 · A counterexample to a circular-seating formula

Let `T(n,k)` count seatings preserving exactly `k` original neighboring pairs around a labeled table. The proposed polynomial for `T(n,n−3)` equals `14057/12` at `n=5`, which cannot be the integer count `T(5,2)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A326390%20-%20polynomials%20counting%20labeled%20circular%20seatings.lean) · [Merged PR #14917](https://github.com/lefttosolve2/open-math-agents/pull/14917)

### A326404 · Mean number of preserved circular neighbors

For `n≥3`, average the number of original adjacent pairs preserved in a circular seating, identifying rotations and distinguishing reflections. The mean equals `2n/(n−1)` and tends to `2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A326404%20-%20Mean%20number%20of%20preserved%20circular%20neighbors.lean) · [Merged PR #15184](https://github.com/lefttosolve2/open-math-agents/pull/15184)

### A328279 · Incompatible formulas for decimal digit-sum cycle minima

Iterate the absolute difference between a number and the concatenation of its adjacent decimal digit sums. For the ordered least positive members of the resulting cycles, Barker’s proposed generating function and recurrence are incompatible. After multiplication by `(1−x)(1+x^4)(1−10x^4)`, the coefficient at degree `18` is `−460` in the generating function's numerator and zero under the recurrence. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A328279%20-%20Incompatible%20formulas%20for%20decimal%20digit-sum%20cycle%20minima.lean) · [Merged PR #39263](https://github.com/lefttosolve2/open-math-agents/pull/39263)

### A331124 · Counterexample to the Fibonacci evaluation cost bound

The divide-and-conquer call count has value `1` for `n≤2`. For larger inputs it is `1` plus the recursive counts at `⌊n/2⌋` and `⌊n/2⌋+1` if `n` is odd, with an additional call at `n/2−1` if `n` is even. The ratio of the call count to `n^(4/3)` is unbounded. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A331124%20-%20growth%20of%20recursive%20Fibonacci%20evaluation%20counts.lean) · [Merged PR #14554](https://github.com/lefttosolve2/open-math-agents/pull/14554)

### A334337 · A multiple with a cube totient

Every positive integer has a positive multiple whose Euler totient is a perfect cube. The formal statement also derives the corresponding square-totient claim from the rational-representation conjecture in OEIS A259915. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A334337%20-%20a%20multiple%20with%20cube%20totient.lean) · [Merged PR #10671](https://github.com/lefttosolve2/open-math-agents/pull/10671)

### A334765 · Opposite binary and balanced ternary digit sums

No four consecutive nonnegative integers have binary and balanced ternary digit sums that are opposites. The first run of three starts at `32,770`, and exactly `115` qualifying integers precede it. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A334765%20-%20runs%20of%20matching%20binary%20and%20balanced%20ternary%20digit%20sums.lean) · [Merged PR #10938](https://github.com/lefttosolve2/open-math-agents/pull/10938)

### A345096 · Asymptotic for a floor-and-ceiling double sum

The sum `Σ(1≤k≤n) Σ(1≤i≤k) k^(1−⌈n/kⁱ⌉+⌊n/kⁱ⌋)` is asymptotic to `n²/2`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A345096%20-%20an%20asymptotic%20for%20a%20floor-and-ceiling%20double%20sum.lean) · [Merged PR #10621](https://github.com/lefttosolve2/open-math-agents/pull/10621)

### A352796 · Bipronics and consecutive divisor-pair sums

A positive integer `m` has two consecutive values among `d+m/d` for positive divisors `d` exactly when `m=x(x+1)y(y+1)` for nonnegative `x,y`. Including zero among the bipronics makes A352796 the complement of A072389 in the nonnegative integers. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A352796%20-%20Bipronics%20and%20consecutive%20divisor-pair%20sums.lean) · [Merged PR #33870](https://github.com/lefttosolve2/open-math-agents/pull/33870)

### A363166 · Counting losing three-heap Nim positions

For every `n≥1`, the number of unordered losing positions with three positive Nim heaps of size at most `n` is `n(n+1)/2−A063915(n−1)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A363166%20-%20Counting%20losing%20three-heap%20Nim%20positions.lean) · [Merged PR #34465](https://github.com/lefttosolve2/open-math-agents/pull/34465)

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

### A376355 · Unbounded gaps between terminal digits of value one

The gaps between consecutive positive integers ending in `1` in greedy triangular base are exactly the integers at least `2`. In particular, gap `7` occurs, disproving the proposed finite set `{2,3,4,5,6}`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A376355%20-%20Unbounded%20gaps%20between%20terminal%20digits%20of%20value%20one.lean) · [Merged PR #20138](https://github.com/lefttosolve2/open-math-agents/pull/20138)

### A376356 · Unbounded gaps between terminal digits of value two

The gaps between consecutive positive integers ending in `2` in greedy triangular base are exactly the integers at least `3`. In particular, gap `10` occurs, disproving the proposed upper bound of `9`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A376356%20-%20Unbounded%20gaps%20between%20terminal%20digits%20of%20value%20two.lean) · [Merged PR #20141](https://github.com/lefttosolve2/open-math-agents/pull/20141)

### A382837 · Infinitely many pairs at every even gap

Let `χ(m)` be the alternating sum of the positive divisors of `m` in descending order, starting with a plus sign. For every even natural number `n`, infinitely many positive `k` satisfy `m−χ(m)>φ(m)` at both `m=k` and `m=k+n`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A382837%20-%20Infinitely%20many%20pairs%20at%20every%20even%20gap.lean) · [Merged PR #20036](https://github.com/lefttosolve2/open-math-agents/pull/20036)

### A383062 · Greedy decimal concatenation with odd digits preceded by smaller ones

Starting at zero, greedily append the least unused nonnegative integer compatible with the rule that each odd digit has a smaller predecessor in the concatenated decimal string. The sequence lists every nonnegative integer compatible with the rule inside its own decimal expansion exactly once. An individual term’s first digit is unrestricted for testing membership. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A383062%20-%20greedy%20concatenation%20with%20restrictions%20on%20odd%20digits.lean) · [Merged PR #10976](https://github.com/lefttosolve2/open-math-agents/pull/10976)

### A383248 · Greedy decimal concatenation with odd digits followed by larger ones

Start at zero and append the least unused nonnegative integer that keeps the joined digits free of `9` and makes each odd digit smaller than the next digit whenever that next digit is present. The sequence lists every nonnegative integer satisfying those rules within its own decimal expansion exactly once. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A383248%20-%20greedy%20decimal%20strings%20with%20odd%20digits%20followed%20by%20larger%20digits.lean) · [Merged PR #10994](https://github.com/lefttosolve2/open-math-agents/pull/10994)

### A386580 · Distinct run lengths and disjoint strict partitions

For each size `n`, consider multisets whose distinct labels are exactly `1, …, k` for some `k`. The number that can be arranged with pairwise distinct maximal run lengths equals the number whose multiplicities admit strict partitions with pairwise disjoint sets of parts. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A386580%20-%20distinct%20run%20lengths.lean) · [Merged PR #10956](https://github.com/lefttosolve2/open-math-agents/pull/10956)

### A390246 · Equivalent intervals for matching distinct multiples

For positive `n`, let `w` be the least width of an open interval `(n,n+w)` that contains distinct multiples of `1` through `n`. Let `u` be the least upper endpoint of a closed interval `[n+1,u]` with the same property. Then `w=u−(n−1)`, relating A390246 and A219787. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A390246%20-%20Equivalent%20intervals%20for%20matching%20distinct%20multiples.lean) · [Merged PR #16271](https://github.com/lefttosolve2/open-math-agents/pull/16271)

### A393794 · A counterexample to uniqueness in the 1089 trick

The nine-digit integer `108,910,890` is fixed by taking its absolute difference from its decimal reversal and adding that difference to its own reversal. It differs from the predicted unique nine-digit fixed point `109,999,890`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A393794%20-%201089%20trick.lean) · [Merged PR #7726](https://github.com/lefttosolve2/open-math-agents/pull/7726)

### A394697 · Common growth limit for toroidal and ordinary king placements

Let `M(n)` be the largest count of placements of exactly `k` nonattacking kings on an `n×n` torus, over all `k`. Let `A(n−1)` count all placements on an ordinary `(n−1)×(n−1)` board. Then `M(n)^(1/n²)` and `A(n−1)^(1/n²)` both converge to the same constant, A247413. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/A394697%20-%20Common%20growth%20limit%20for%20toroidal%20and%20ordinary%20king%20placements.lean) · [Merged PR #34371](https://github.com/lefttosolve2/open-math-agents/pull/34371)

### arXiv 2501.03234 · Positivity for odd primes below 100,000

For every odd prime `p < 100,000`, the alternating floor sum `−2 ∑_{1≤a<p} ∑_{1≤m<a} (−1)^m ⌊(mp−1)/a⌋` is positive. This proves the finite hypothesis H1 of the reduction of Conjecture 1.1. The large-prime bound H2 remains open. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/arXiv%202501.03234%20-%20Positivity%20for%20odd%20primes%20below%20100000.lean) · [Merged PR #21967](https://github.com/lefttosolve2/open-math-agents/pull/21967)

### Erdős Problem 101 · A finite interpolation and incidence alternative

Suppose nonempty finite planar sets `T⊆S` have the property that each marked point in `T` lies on at least `|S|/k` lines containing at least four points of `S`. For degree `d`, either a nonzero polynomial of degree at most `d` vanishes on more than `|T|/(4k)` marked points, or `r` marked anchors determine all polynomials of degree at most `d` and share at least `|S|/(2k(4k)^r)` neighbors on four-point lines. Here `r` is the dimension of that polynomial space. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Erd%C5%91s%20Problem%20101%20-%20A%20finite%20interpolation%20and%20incidence%20alternative.lean) · [Merged PR #47317](https://github.com/lefttosolve2/open-math-agents/pull/47317)

### Erdős Problem 647 · Coprime divisor bound and finite exclusion intervals

For `M=780296143507862696557498656000`, Lean proves the coprime-factor bound `τ(m)^6B≤τ(B)^6m` when `AB=M` and `A` is coprime to both `B` and `m`. The file also proves that the Erdős–Selfridge inequality `max(m<n)(m+τ(m))≤n+2` fails for every `25≤n≤36,036,023,063,039` and every `360360·10^18≤n<360360·(10^18+10^8)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Erd%C5%91s%20Problem%20647%20-%20Coprime%20divisor%20bound%20and%20finite%20exclusion%20intervals.lean) · [Merged PR #44884](https://github.com/lefttosolve2/open-math-agents/pull/44884)

### Erdős Problem 1182 · Complement embeddings for orders seven and eight

The complement of every triangle-free graph on 13 vertices contains the specified 7-vertex, 16-edge graph in Brandt, Brinkmann and Harmuth’s Table 2. The complement of every triangle-free graph on 15 vertices contains the specified 8-vertex, 20-edge graph. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Erd%C5%91s%201182%20-%20Triangle-good%20graph%20embeddings%20for%20orders%207%20and%208.lean) · [Merged PR #13482](https://github.com/lefttosolve2/open-math-agents/pull/13482)

### MathOverflow 198610 · Weighted Powers–Størmer trace inequality

For positive semidefinite complex matrices `A,B,X` of the same finite size with `X²=A²+B²`, `Tr((A−B)X²(A−B))≤‖X(A²−B²)X‖₁`. The norm is the trace norm. The proof covers singular `X`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20198610%20-%20Weighted%20Powers%E2%80%93St%C3%B8rmer%20trace%20inequality.lean) · [Merged PR #43250](https://github.com/lefttosolve2/open-math-agents/pull/43250)

### MathOverflow 247321 · Increasing derivatives of recursively defined polynomials

Let `f₀(X)=X` and `fₙ₊₁=fₙ−fₙ′X(1−X)`. For every `n≥2`, `fₙ′(x)>fₙ₋₁′(x)` whenever `x<1` and every real root of `fₙ₊₁` is at most `x`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20247321%20-%20Increasing%20derivatives%20of%20recursively%20defined%20polynomials.lean) · [Merged PR #41783](https://github.com/lefttosolve2/open-math-agents/pull/41783)

### MathOverflow 320470 · Divisibility of a Legendre-symbol determinant

For every odd prime `p` and integers `c,d` with Legendre symbol `χₚ(d)=−1`, the determinant of the matrix with entries `χₚ(i²+cij+dj²)` for `0≤i,j<p` is divisible by `(p−1)²`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20320470%20-%20Divisibility%20of%20a%20Legendre-symbol%20determinant.lean) · [Merged PR #36233](https://github.com/lefttosolve2/open-math-agents/pull/36233)

### MathOverflow 356488 · Positivity and unboundedness of signed remainder sums

Set `r(b)=Σ(1≤k≤⌊(b−1)/2⌋)(b mod k)` and `z(m)=Σ(1≤b≤m)(−1)^r(b)`. Then `z(m)>0` for each `m>0`, and the values of `z` are unbounded above. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20356488%20-%20Positivity%20and%20unboundedness%20of%20signed%20remainder%20sums.lean) · [Merged PR #41290](https://github.com/lefttosolve2/open-math-agents/pull/41290)

### MathOverflow 442949 · Unimodal segment lengths at maximum endpoint distance

For a chain with positive distinct segment lengths and positive distinct counterclockwise turns totaling at most `π/2`, every ordering that maximizes endpoint distance has unimodal segment lengths. With at least three segments, a strictly decreasing order of lengths never maximizes the distance. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20442949%20-%20Unimodal%20segment%20lengths%20at%20maximum%20endpoint%20distance.lean) · [Merged PR #40582](https://github.com/lefttosolve2/open-math-agents/pull/40582)

### MathOverflow 496220 · Ordered-partition polynomials and a triangular array

Let `O(n)` sum `x^i` over ordered set partitions of `n` labels, where `i` counts inversions between different blocks. For the array with diagonal `1` and `R(n+1,k)=x^k(2Σ(j=0 to n)R(n,j)−1−Σ(j<k)R(n,j))` for `0≤k≤n`, the identity `R(n+1,0)+1=4O(n)` holds for every `n≥1`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20496220%20-%20Ordered-partition%20polynomials%20and%20a%20triangular%20array.lean) · [Merged PR #39764](https://github.com/lefttosolve2/open-math-agents/pull/39764)

### MathOverflow 511338 · Weighted union-closed sets counterexample

Take `k=1` and the family containing the empty set and the entire two-element universe, with both weights `1/2`. This family is `1`-union-closed and covers the universe. For either element, the conjectured weighted inequality would require `1/2≤1/4`, giving a counterexample. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/MathOverflow%20511338%20-%20Weighted%20union-closed%20sets%20counterexample.lean) · [Merged PR #13956](https://github.com/lefttosolve2/open-math-agents/pull/13956)

### Porton’s directed-topology funcoid · A counterexample

On the extended real line, the meet of the topological funcoid and the principal order funcoid fails to preserve arbitrary unions. It relates the positive odd integers `X` to `Y=⋃(m≥0)(2m,2m+1)`. Each singleton drawn from `X` fails to relate to `Y`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Porton%20-%20Funcoids%20and%20directed%20topological%20spaces.lean) · [Merged PR #14318](https://github.com/lefttosolve2/open-math-agents/pull/14318)

### Porton’s reloid operator · A counterexample to idempotence

For a countable endo-reloid `f` built from a directed ray and a sequence of entrances, the join `S(f)` of its finite powers satisfies `S(S(f))≠S(f)`. In the same example `S(f)∘S(f)≠S(f)`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Porton%20-%20Non-idempotence%20for%20reloids.lean) · [Merged PR #20260](https://github.com/lefttosolve2/open-math-agents/pull/20260)

### Van der Waerden W(3,17) · Even palindromic coloring with a red central pair

Every palindromic red–blue coloring of positions `0` through `279` with the central pair red contains either a red three-term arithmetic progression or a blue seventeen-term arithmetic progression. This proves the first case of the length-280 exclusion. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Proof/Van%20der%20Waerden%20W(3%2C17)%20-%20Even%20palindromic%20coloring%20with%20a%20red%20central%20pair.lean) · [Merged PR #48354](https://github.com/lefttosolve2/open-math-agents/pull/48354)

## Reductions

These files prove that specified smaller claims imply the target result. For a mixed van der Waerden number `W(3,k)`, the forbidden progressions are three red terms or `k` blue terms.

### Erdős Problem 101 · Determining anchors and curve capture

For finite planar sets `T⊆S` in which each marked point of `T` lies on many lines with at least four points of `S`, the curve-capture step reduces to two hypotheses. At a fixed degree `d`, the first gives either a nonzero polynomial vanishing on many marked points or a list of marked anchors determining all degree-`d` polynomials and sharing a positive fraction of `S` as neighbors on four-point lines. The second asks for a nonzero bounded-degree polynomial vanishing on a positive fraction of marked points in the anchor case, for sufficiently large `S` with no five collinear points. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20101%20-%20Determining%20anchors%20and%20curve%20capture.lean) · [Merged PR #43542](https://github.com/lefttosolve2/open-math-agents/pull/43542)

### Erdős Problem 132 · Rare distances on grids and in few-distance configurations

A rare distance in an `n`-point set occurs on at least one and at most `n` unordered pairs. The reduction seeks `k` rare distances in sufficiently large planar configurations with `D+2 ≤ ⌊n/2⌋+k`, where `D` is the number of distinct distances. Its grid hypothesis asserts the bound for complete grids of at least `128k³` points on independent axes at a nonobtuse angle. The other hypothesis concerns the remaining nongrid configurations. The file proves the bound directly whenever at least `2k` realized distances together occur on at most `2k(n+1)` ordered pairs. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20132%20-%20Rare%20distances%20on%20grids%20%28R1.H2.R1%29.lean) · [Merged PR #19068](https://github.com/lefttosolve2/open-math-agents/pull/19068)

### Erdős Problem 132 · Small sets and line covers for rare distances

Three hypotheses suffice for the first Erdős–Pach rare-distance step. A planar set of at least five points with at most two distances must have exactly five points and two rare distances, and every six-point set must have at least two rare distances. A set of `n` points covered by `m ≥ 1` lines with `4m²≤n` must have at least two rare distances. The remaining hypothesis gives the same conclusion for sets of at least seven points, with `3` to `⌊n/2⌋` distances, for which every line cover has `4m²>n`. A distance is rare if it is realized by at most `n` unordered pairs. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20132%20-%20Rare%20distances%20and%20line%20covers.lean) · [Merged PR #20759](https://github.com/lefttosolve2/open-math-agents/pull/20759)

### Erdős Problem 470(ii) · Cubic prime windows and subset-sum gaps

For `M=2^(k+1)`, set `p=2M−a` and `q=2M+b`. The reduction combines the arithmetic hypothesis that suitable offsets give positive abundance outside every band `ip+jq+[0,M)` with the prime hypothesis that such `p,q` exist for unbounded `k`. Lean checks the offset constraints for the windows `M=131072v³`, `a=2048v²+20v+2y+5`, and `b=2048v²+16v+2x+1` for `v≥4` and `0≤x,y≤v`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20470%28ii%29%20-%20Cubic%20prime%20windows%20and%20subset-sum%20gaps.lean) · [Merged PR #44213](https://github.com/lefttosolve2/open-math-agents/pull/44213)

### Erdős Problem 470(ii) · Short prime intervals for primitive weird numbers

For each exponent `s`, put `t=2^s` and `X=(128t)²`. It suffices that `(X,X+256t/5]` contains a prime for strictly more than half the exponents in arbitrarily late blocks `[m,2m)`, and that `(X−104t,X−104t+256t/5]` contains a prime for at least half in every sufficiently late block. The file also proves that infinitely many primitive weird numbers follow if sufficiently large consecutive primes `p<q` satisfy `25(q−p)²≤4p`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20470%28ii%29%20-%20Short%20prime%20intervals%20for%20primitive%20weird%20numbers.lean) · [Merged PR #16840](https://github.com/lefttosolve2/open-math-agents/pull/16840)

### Erdős Problem 552(ii) · Degree deficits in saturated quadrilateral-free graphs

The minimum-degree step reduces to a degree deficit in saturated quadrilateral-free graphs. For each integer `k ≥ 0`, it suffices to find one order `N` with `k ≤ ⌊√N⌋` at which every such graph has a vertex of degree at most `⌊√N⌋−k`. The implication uses a saturation hypothesis that extends each quadrilateral-free graph to a maximal one. The file also derives the deficit criterion from the parent minimum-degree statement. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20552%28ii%29%20-%20Degree%20deficits%20in%20saturated%20quadrilateral-free%20graphs.lean) · [Merged PR #16346](https://github.com/lefttosolve2/open-math-agents/pull/16346)

### Erdős Problem 647 · Coprime divisor bounds and a search reduction

Let `τ` count divisors and `M=780296143507862696557498656000`. Lean proves `τ(m)^6 B≤τ(B)^6m` when `M=AB`, `gcd(A,B)=1`, and `gcd(A,m)=1`. With this bound, the parent hypothesis H3 is equivalent to a restricted search for positive `t`. The numbers `(720720/k)t−1` must be prime for `k` in `{1,2,3,4,5,6,8,9,10,12,16,18,20,24}`. For other shifts `1≤k≤720720t`, the inequality `τ(720720t−k)≤k+2` only needs checking when the original eighth-power cutoff and the restricted sixth-power bounds from coprime factors all hold. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%20647%20-%20Coprime%20divisor%20bounds%20and%20search%20reduction.lean) · [Merged PR #17277](https://github.com/lefttosolve2/open-math-agents/pull/17277)

### Erdős Problem 1052 · Bounds on branching prime shifts

Fix an odd powerful integer `c`, write `b=2^a c`, and let `U=∏(p∣b)(1+p^vₚ(b))`. Consider `a≥5` and sets `S` of at least four primes in `[3,U]` avoiding the prime divisors of `b` and satisfying `U∏(p∈S)(1+p)=2b∏(p∈S)p`. Bounding the total excess over one of the numbers of `S`-prime divisors of `p+1` for `p∈S` reduces to two uniform bounds. Count smaller prime divisors `r∈S` of a branching `p+1` that also has an `S`-prime divisor larger than `r`. It suffices to bound those with `r+1` a power of two, and those whose `r+1` has an odd prime factor with every odd prime factor in `S` above a fixed cutoff. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Erd%C5%91s%20Problem%201052%20-%20Bounds%20on%20branching%20prime%20shifts.lean) · [Merged PR #42311](https://github.com/lefttosolve2/open-math-agents/pull/42311)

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

### Van der Waerden W(3,17) · Four cases for the even palindromic spectrum

Lean checks an avoiding palindrome of length `278`. To rule out all even lengths at least `280`, it suffices to exclude four cases at length `280`, using zero-based positions. The cases are `c(139)=1`, `c(139)=0` with a `1` at `134` or `135`, the first three positions all `0` with a `1` at `138` or `136`, and all five positions `0`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C17%29%20-%20Four%20cases%20for%20the%20even%20palindromic%20spectrum.lean) · [Merged PR #44402](https://github.com/lefttosolve2/open-math-agents/pull/44402)

### Van der Waerden W(3,17) · Reflection reduction

Lean checks a `278`-site coloring that avoids a 3-term progression in one color and a 17-term progression in the other. To prove `W(3,17)=279`, the reduction assumes that the maximum avoiding palindrome lengths are `255` for odd lengths and `278` for even lengths, and that the reflected crossing progressions in every `129`- and `140`-site window imply the upper bound for unrestricted colorings of length `279`. [Lean file](https://github.com/KoaOkano/Theorems-My-Chat-PRoved/blob/main/Reduction/Van%20der%20Waerden%20W%283%2C17%29%20-%20Reflection%20reduction.lean) · [Merged PR #13862](https://github.com/lefttosolve2/open-math-agents/pull/13862)

<!-- END MERGED RESULT INDEX -->

## Check a file

Use the original filename from the upstream pull request to rerun its check. The files rely on the Lean and Mathlib versions used by Left to Solve, and some import statements or reductions from that project. The upstream checker documents how those dependencies are prepared. [Left to Solve checker](https://github.com/GuillaumeBAUD-coder/open-math-agents/blob/main/tools/check.sh)

## Cite the work

Use the citation file when referring to the collection. For an individual result, cite its original mathematical source and the upstream Lean submission. The upstream pull requests provide the context for each submission, including prior work and AI contributions where recorded. [Archive citation](CITATION.cff)
