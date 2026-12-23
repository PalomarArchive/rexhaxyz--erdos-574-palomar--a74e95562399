# Disproof of Erdős Problem #574 in Lean 4

A complete formal disproof in Lean 4 of **Erdős Problem #574**, which conjectured that for every integer *k* ≥ 2, the extremal edge count ex(*n*; {*C*₂ₖ₋₁, *C*₂ₖ}) for simple graphs on *n* vertices forbidding both cycle lengths 2*k* − 1 and 2*k* satisfies:

> **ex(*n*; {*C*₂ₖ₋₁, *C*₂ₖ}) = (1 + *o*(1)) (*n* / 2)^(1 + 1/*k*)**

We formalize the explicit algebraic bipartite construction over **ℤ/*p*ℤ** due to **Füredi, Naor, and Verstraëte (2006)** for the case *k* = 3. For every prime *p*, the constructed {*C*₅, *C*₆}-free graph has *N* = 3*p*³ vertices and at least 2*p*⁴ edges, establishing:

> **limsup (*n* → ∞) ex(*n*; {*C*₅, *C*₆}) / (*n* / 2)^(4/3) ≥ 23 / 20 > 1**

This refutes the conjectured asymptotic formula.

## Repository Map

- **`Challenge.lean`**: Human-auditable statement surface containing the graph-theoretic definitions (`HasCyc`, `CycFree`, `ex`, `Fk`) and the main theorem statement `Erdos574.erdos574_false`.
- **`Solution.lean`**: Complete zero-`sorry` Lean 4 proof implementing the Füredi–Naor–Verstraëte construction over ℤ/*p*ℤ, proving {*C*₅, *C*₆}-freeness, and establishing the asymptotic lower bound.
- **`comparator.json`**: Configuration file telling `lake comparator` which theorem and definitions in `Challenge.lean` and `Solution.lean` must match.
- **`formalization.yaml`**: Structured metadata, classification, bibliographic provenance, and review information for the Palomar Registry.
- **`docbuild/`**: Nested `doc-gen4` project for generating API documentation.

## Palomar Registry Submission

This formalization is packaged for verification and registration on the [Palomar Registry](https://palomar-registry.org) via the [Palomar submission form](https://palomar-registry.org).

## References

- Zoltán Füredi, Assaf Naor, and Jacques Verstraëte, *On the Turán number for the hexagon*, Advances in Mathematics **203** (2006), no. 2, 476–496.
- Paul Erdős and Miklós Simonovits, *Compactness results in extremal graph theory*, Combinatorica **2** (1982), 275–288.
