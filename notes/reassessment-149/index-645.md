# 第 645 轮　差室数与间隙谱的二择一

[643](second-643.md) · [641](gap-641.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

沿用 643 符号。只固定 \(a,J\)，不预设 \(\lambda_2\) 的谱隙。存在 \(C,\varepsilon_0>0\)，使 \(0<\varepsilon<\varepsilon_0\) 时，若有不同同测件，且 \(I\) 侧有至少 \(m\) 个非空差室，则
\[
          \boxed{\quad \Delta_+\le C\varepsilon^{3/2}
                    \quad\text{或}\quad\lambda_{2m}\le k^2.\quad}
\]
这里 \(\Delta_+\) 仍从严格高于 \(k^2\) 的第一根算起。由 [解析接触](touch-643.md) 总能取 \(m=1\)。尤其若 \(\lambda_2>k^2+C\varepsilon^{3/2}\)，则必有 \(0<\lambda_1-k^2\le C\varepsilon^{3/2}\)。这消去 643 的固定谱隙要求。没有把本结论用于需要补空间一致强制的 [全窗结论](window-645.md)。

**证明。** 反设第一项不成立，\(C\) 下面取足够大。在 [643 式 (2)](second-643.md) 以 \(L^2\le|E|Y^2\) 吸收最后一项，得 \(Y=O(\varepsilon)\)，\(L=O(\varepsilon^{3/2})\)。故填充体 \(K\) 在球外的体积一致趋零，由 638 的球外避零路径作子列反证即可。

从各室取其两实模，归一补零。不同室的体积和梯度内积都零。对任意实线性组合 \(w\)，全空间能量差 \(E_{\mathbb R^3}(w,w)=0\)，这里 \(E_\Omega=\int_\Omega(|\nabla w|^2-k^2|w|^2)\)。在球外固定光滑域上，Sobolev 给
\[
 \|w\|_{L^2(A^c)}^2\le C_a|K\setminus A|^{2/3}\|w\|_{H^1(A^c)}^2 .
\]
因此球外能量差非负，在球外非零时严格正。

若 \(\lambda_{2m}>k^2\)，取一个非零组合使 \(w|_A\) 与前 \(2m-1\) 个间隙模正交。写 \(w|_A=l+z\)，其中 \(l\) 是 641 的调和提升，\(z\in{\cal V}_0\)。这里 \(w\) 不一定在整个间隙满足 Helmholtz 方程，故直接配方。前 \(2m-1\) 项 \(z_j=-l_j\)，贡献 \(\lambda_j|l_j|^2\ge0\)。余项的
\(\lambda_j|z_j|^2-k^2|l_j+z_j|^2\) 以下式中的负项为下界，故
\[
 E_A(w,w)\ge\|\nabla l\|_2^2-k^2\sum_{j\ge2m}
                          \frac{\lambda_j}{\lambda_j-k^2}|l_j|^2 .
\]
重用 643 §3 中基于 \(L^\infty\) 模界及球谐低阶质量的估计。置 \(Y_w=\|\gamma w\|_2\)，上式至少为
\[
        (c\varepsilon^{-1/2}-C_1-C_2\varepsilon/\Delta_+)Y_w^2.
\]
常数不依赖 \(m\)，因只需控制 \(k^2+1\) 以下的整球计数。把命题的 \(C\) 取大，对非零迹严格正。零迹时直接由正交得
\(E_A\ge(\lambda_{2m}-k^2)\|w\|_{L^2(A)}^2\)。加上球外能量必严格正，矛盾。
