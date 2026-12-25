# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first fifty-eight maximal prime predecessors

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
