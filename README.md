# Independence probability in a binary permutation gadget

## Original statement

Label each of $m$ positions independently with one of two equally likely labels. Put the first label below the second in value, with decreasing values inside each label class. For a fixed position subset $I$, the probability that $I$ is independent in the permutation cover graph is $(|I|+1)2^{-|I|}$.

## Source or original work

István Tomon, Box-Delaunay graphs of large chromatic number, arXiv fixed edition, Section 2, Lemma 3, page 3.

## Definitions and assumptions

Sample uniformly from all Boolean assignments to the ordered positions. Interpret the false class as the first class in the paper.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Box-Delaunay graphs of large chromatic number

https://arxiv.org/pdf/2609.01439v1

File SHA-256: 2f71a41348e37191a6a6d6c2fa227c2aa94f1bd3d7e3cb8ae43cdce0dc8a53b2

Section 2, Lemma 3, page 3

Lemma 3. For $I\subset[m]$, the probability that $I$ is independent in the Hasse diagram of $\alpha$ is $(|I|+1)2^{-|I|}$.
