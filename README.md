# The g-theorem for simplicial and simple polytopes

## Original statement

For $d\ge1$, a nonnegative integer vector $(f_0,\ldots,f_{d-1})$ occurs for a simplicial convex $d$-polytope exactly when its $h$-vector is symmetric and its $g$-vector is an M-vector. For a simple convex polytope apply the same test to the reversed face vector.

## Source or original work

Louis J. Billera and Carl W. Lee proved sufficiency and Richard P. Stanley proved necessity for McMullen’s characterization. Polarity supplies the simple case.

## Definitions and assumptions

Set $f_{-1}=1$ and define $\sum_{j=0}^d h_j t^{d-j}=\sum_{j=0}^d f_{j-1}(t-1)^{d-j}$. Use $g_0=1$ and $g_j=h_j-h_{j-1}$ through $\lfloor d/2\rfloor$. An M-vector counts monomials by degree in a finite nonempty family closed under divisors. Every facet of a simplicial polytope has $d$ vertices. Every vertex of a simple polytope lies on $d$ facets.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Fat 4-polytopes

https://web.archive.org/web/20250424005944id_/http://www.openproblemgarden.org/op/fat_4_polytopes

File SHA-256: 1505c51e3d76a46a6631a611b3808d17fbc125941d4d5fc174618056640553f2

Open Problem Garden, node 316, Discussion, g-theorem

For the extreme examples of simple and simplicial polytopes, the $ g $-theorem of Billera-Lee and Stanley gives a complete description of all possible $ f $-vectors, but in general very little is known.
