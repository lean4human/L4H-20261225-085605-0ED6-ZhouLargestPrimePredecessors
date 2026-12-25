# The first fifty-eight maximal prime predecessors

## Original statement

Let $p_n$ be the $n$th prime with $p_1=2$. For $n\ge2$, let $a(n)$ be the largest prime $q<p_n$ such that $p_n-q=2^i3^j$ for integers $i,j\ge0$. If there is no such prime, put $a(n)=0$.

For $2\le n\le59$, the values in order are as follows.

$(a(2),\ldots,a(7))=(2,3,5,7,11,13)$  
$(a(8),\ldots,a(13))=(17,19,23,29,31,37)$  
$(a(14),\ldots,a(19))=(41,43,47,53,59,61)$  
$(a(20),\ldots,a(25))=(67,71,73,79,83,89)$  
$(a(26),\ldots,a(31))=(97,101,103,107,109,109)$  
$(a(32),\ldots,a(37))=(127,131,137,137,149,151)$  
$(a(38),\ldots,a(43))=(157,163,167,173,179,179)$  
$(a(44),\ldots,a(49))=(191,193,197,199,211,223)$  
$(a(50),\ldots,a(55))=(227,229,233,239,239,251)$  
$(a(56),\ldots,a(59))=(257,263,269,271)$

## Source or original work

Lei Zhou supplied the complete table and the initial rule. Sean A. Irvine changed the indexing in revision twenty-two. The examples retain the original numbering.

## Definitions and assumptions

The gap $1$ is permitted. Use the offset $2$ of revision thirty. Position $k$ in the old examples corresponds to the current index $k+1$. In particular $a(2)=2$ and $a(31)=109$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Prime predecessors at a three-smooth distance

https://raw.githubusercontent.com/oeis/oeisdata/1e1949b90910bdfb004d00629912506087e5a27a/seq/A394/A394660.seq

Paper 6b2d8e2aa3bf4a321ae906d6 / 5 / root

SHA-256: 04f74f5fb9a03f8ecce6b95beb82b23e03e56f781d0f47392676aabe72356edc

OEIS A394660, revision thirty, lines two through five, the fifty-eight data values and maximum rule. See line twenty-nine for the offset.

%S A394660 2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,
%T A394660 97,101,103,107,109,109,127,131,137,137,149,151,157,163,167,173,179,
%U A394660 179,191,193,197,199,211,223,227,229,233,239,239,251,257,263,269,271
%N A394660 a(n) is the largest prime number such that prime(n)-a(n) is a 3-smooth number where prime(n) denotes the n-th prime number, or zero if no such number exists.
