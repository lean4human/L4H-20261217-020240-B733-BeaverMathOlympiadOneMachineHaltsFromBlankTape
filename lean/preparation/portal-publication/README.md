# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the machine in Beaver Math Olympiad Problem 1 halt on a blank tape?

## Original statement

    The machine in Beaver Math Olympiad Problem 1 is the six-state, two-symbol Turing machine below. The two columns give the instructions for the symbol read.
    
    $$
    \begin{array}{c|cc}
    \text{State} & 0 & 1 \\ \hline
    A & \mathtt{1RB} & \mathtt{1RE} \\
    B & \mathtt{1LC} & \mathtt{0RA} \\
    C & \mathtt{0RD} & \mathtt{1LB} \\
    D & \mathtt{---} & \mathtt{1RC} \\
    E & \mathtt{1LF} & \mathtt{1RE} \\
    F & \mathtt{0LB} & \mathtt{0LE} \\
    \end{array}
    $$
    
    Prove that the machine halts or prove that it runs forever.
    
    The bbchallenge Collaboration gives an equivalent question about a sequence of pairs of natural numbers. Start at $(1,2)$. From $(a,b)$ go to $(a-b,4b+2)$ if $a\ge b$, or to $(2a+1,b-a)$ if $a<b$. The machine halts exactly when the sequence reaches a pair with equal coordinates.
    
    This determines the behavior of one machine in the classification for $\mathrm{BB}(6)$. Determining the exact sixth Busy Beaver value requires a halting run that attains the maximum and a matching upper bound for all halting machines in this class.

## Source or original work

    The bbchallenge Collaboration, Determination of the fifth Busy Beaver value, Section 1.2, Problem 1.1 (BMO Problem 1). The individual machine page records Jason Yuen’s original question of 25 June 2024.

## Definitions and assumptions

    The machine starts in state $A$ with its head at cell $0$ of a tape indexed by $\mathbb{Z}$. Every cell initially contains $0$. Each step reads the current cell. A defined entry specifies the symbol to write in that cell, the direction to move one cell ($L$ or $R$), and the next state, in that order. The entry $\mathtt{---}$ is undefined. An attempt to use it halts the machine immediately and counts as the final step. The only undefined entry occurs in state $D$ when the symbol read is $0$.
