# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strict monotonicity of the Wallis gamma-ratio remainders (Mahmoud–Mortici §4)

## Original statement

    For a positive real number $x$, let $\Gamma$ denote Euler’s Gamma function and set
    
    $$L(x)=\ln\!\left(\frac{\sqrt{x}\,\Gamma(x+\tfrac12)}{\Gamma(x+1)}\right).$$
    
    Define the three normalized remainders by
    
    $$
    \begin{aligned}
    \mu(x)&=-x^2-\left(\frac{3}{x}L(x)^{-1}+24\right)^{-1},\\
    \theta(x)&=\frac{23040x^5}{31}\left(\frac{3x}{24x^2+1}+L(x)\right),\\
    \chi(x)&=\frac{358400x^7}{257}\left(\frac{120x^2+31}{96x(10x^2+3)}+L(x)\right).
    \end{aligned}
    $$
    
    Are $\mu$ and $\chi$ strictly increasing and $\theta$ strictly decreasing on $(0,\infty)$? For every pair $0<x<y$, do we have
    
    $$\mu(x)<\mu(y),\qquad \theta(x)>\theta(y),\qquad \chi(x)<\chi(y)?$$
    
    The reciprocals in $\mu$ require $L(x)\ne 0$ and $\frac{3}{x}L(x)^{-1}+24\ne 0$ at every $x>0$. The Lean target includes both nonvanishing conditions as conclusions.

## Source or original work

    Mansour Mahmoud and Cristinel Mortici, Structural Properties, Complete Monotonicity, Bounds, and Analytic Approximations with Bounded Remainders for a Wallis-Type Gamma Ratio, Results in Mathematics 81 (2026), article 141. DOI 10.1007/s00025-026-02697-2. Published online June 30, 2026. §4, “Open Question”, article p. 9 (PDF p. 9).

## Definitions and assumptions

    The domain is the positive real ray $x>0$. No integrality or auxiliary representation is assumed.
