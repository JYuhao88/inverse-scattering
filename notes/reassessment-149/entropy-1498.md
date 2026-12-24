# 第 1498 轮　二维实相的壁压对数积分与局部小跳

[两相乘积](acf-1498.md) · [小面源](smalljump-1497.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选。** 在局部有界盘中，面积任意幂范数小跳加零迹方程给出足够的低压对数积分界。于是局部跳源的总变差趋零，幂指数可以逐件改变。不要求双倍柱，也不把靠近底边的无穷多尺度上的局部估计直接相加。

## 一　局部结论

沿用 [两相稿第一节](acf-1498.md)，参数盘 \(B_4\)，实势 \(|Q|\le K\)，两开侧 \(D_\pm\) 上的实或复值场 \(f_\pm\) 各满足
\((\Delta+Q)f_\pm=0,\ |f_\pm|\le A\)，在光滑界面 \(\Gamma\) 上取零。逐件光滑至边。法导 \(q_\pm\) 取同一方向，弧长元 dl。对 \(1<p\le\infty\) 设
\[
        b=\|q_--q_+\|_{L^p(\Gamma\cap B_2,dl)}\le1,\qquad
        \eta=1-1/p .
\]
则
\[
       \sum_{\pm}\int_{\Gamma\cap B_1}
            |q_\pm|\big|\log |q_\pm|\big|\,dl\le C_{K,A}/\eta .       \tag{1}
\]
乘积在零处取零。特别在 K、A 有界且 \(b\to0\) 时，
\[
       \int_{\Gamma\cap B_1}|q_--q_+|\,dl\to0                         \tag{2}
\]
一致于全部 \(1\le p\le\infty\)，\(p=1\) 的结论直接成立。各盘内弧长可无界。估计不要求统一曲率、最小到达半径或内外两侧符号条件。

由 [两相稿 (1)](acf-1498.md)，有 \( |q_- q_+|\le C_K A^2\)，且两侧绝对积分之和至多 \(C_K A\)，两项均在 \(\Gamma\cap B_2\) 上。取依 \(K,A\) 的固定 \(L_0>2\) 足够大，在 \(|q_\pm|>L_0\) 时，另一侧的模至多本侧的一半，故
\[
       |q_\pm|\log^+|q_\pm|\le C\eta^{-1}|q_--q_+|^{\min(p,2)}
\]
（无穷指数时右端用平方）。这里 \(\log t\le t^\beta/\beta,\ \beta=\min(1,p-1)\ge\eta\)。当 \(p\ge2\) 只在差的模超过一处用平方，它在此处的积分至多一；当 \(p=\infty\) 该集为零测。其余低于 \(L_0\) 处的正对数项由绝对积分控制。故
\[
          \int_{\Gamma\cap B_2}|q_\pm|\log^+|q_\pm|\,dl
                               \le C_{K,A}/\eta .                   \tag{3}
\]
不需要在无限增大的弧长上从高幂全局嵌入二次幂。

## 二　复向量导数商

固定一侧 D，取任一单位实投影 u，记 \(a=\partial_\nu u\)。在 D 中令 \(\partial=(\partial_x-i\partial_y)/2,\ \bar\partial=(\partial_x+i\partial_y)/2\)，取复列
\[
       G=(u_x-i u_y,\ u,\ \varepsilon)^t,\quad
       R=G^*G,\quad L=\tfrac12\log R,\qquad 0<\varepsilon\le1 .
\]
则
\[
 \bar\partial G=(-Q u/2,\ (u_x+i u_y)/2,\ 0)^t,\quad
                    |\bar\partial G|\le C_K |G|.                  \tag{4}
\]
保留 u 分量使 \(u L\) 可控，即使梯度远小于场值。第三分量保证无须在临界点解释奇异商。

置 \(P=GG^*/R\) 为 Hermitian 正交投影，\(a_1=G^*\partial G/R,\ a_2=G^*\bar\partial G/R\)。有
\[
 \bar\partial a_1-\partial a_2
        =\frac{|(1-P)\partial G|^2-|(1-P)\bar\partial G|^2}{R}.
\]
确实分子二阶导相消，分母项为
\(-a_1(\bar a_1+a_2)+a_2(a_1+\bar a_2)\)，恰去掉两个平行分量的差。又 \(\partial\log R=a_1+\bar a_2\)，所以
\[
 \begin{split}
 \Delta L
   &=2\,\frac{|(1-P)\partial G|^2-|(1-P)\bar\partial G|^2}{R}
       +\operatorname{div}X,\\
 X&=2(\Re a_2,\Im a_2),\qquad
 \Delta L\ge-C_K+\operatorname{div}X,\quad |X|\le C_K .             \tag{5}
 \end{split}
\]
这里 \(4\Re\partial a_2=\operatorname{div}X\)。全部计算逐件在开侧完成，未把法导不连续的拼合场当作光滑函数。

## 三　正对数与负对数同时传到壁上

向另一侧补零。实节点测度
\[
          \lambda=(\Delta+Q)|u|\ \ge0,\qquad
          \lambda(B_2)\le C_K A
\]
由 Kato 和固定截断得出。它在 \(\Gamma\) 上恰为 \(|a|\,dl\)，在开侧内只支于 \(\{u=0\}\)。界面项可在单个光滑壁片用内距 \(h>0\) 截断分部，令 \(h\downarrow0\)。沿法线 \(|u|\) 的内导在 \(a\ne0\) 处趋于 \(|a|\)，在 \(a=0\) 处由梯度趋零得同一结论。取梯度迹存在的几乎处处 h，由逐件光滑主控取极限即可。内部测度不要求节点全规则。由 [两相稿第五节](acf-1498.md)，每个内部零点的 \(|\nabla u|\le C_K A\)，这一界使用同一实相的两符号域。因此
\[
       \int_{B_2} L^+\,d\lambda\le C_{K,A}/\eta .                   \tag{6}
\]
确实开侧内只需用 \(\lambda\) 总量，界面上用 \(L^+\le C+\log^+|a|\) 和 (3)。

现取固定非负 \(\chi\in C_c^\infty(B_2)\)，在 \(B_1\) 为一且不超过一。将 \(\chi L\) 测入 \(\lambda\)，L 可从 D 一侧逐件光滑延长，积分只用 D 的值。移去截断交叉项中的 \(\nabla L\) 后得到
\[
 \begin{split}
 \int\chi L\,d\lambda
   ={}&\int_D |u|\chi\Delta L
      +\int_D |u|L(Q\chi-\Delta\chi)
      -2\int_D L\,\nabla|u|\cdot\nabla\chi \ \ge\ -C_{K,A}.         \tag{7}
 \end{split}
\]
首项由 (5) 下界及 \(|u|\chi\) 零迹得到，分部一次即可，\(X\) 自身有界。后两项用
\((|u|+|\nabla u|)|L|\le C(1+|u|^2+|\nabla u|^2)\)，由 t 乘 \(|\log t|\) 的增长直接得出。所有能量由平方截断自测控制。下界与 \(\varepsilon\) 及界面几何无关，没有要求全侧 \(\nabla u\) 有一致上界。

联用 (6)(7) 得 \(\int_{B_1} L^-d\lambda\le C_{K,A}/\eta\)。在壁上令 \(\varepsilon\downarrow0\) 得
\[
     \int_{\Gamma\cap B_1}|a|\log^-|a|\,dl\le C_{K,A}/\eta .
\]
特别对复压力取两个正交实分量 \(a_1',a_2'\)。因 \(|q|\le |a_1'|+|a_2'|\) 且各分量模至多 \(|q|\)，负对数项可由两个分量的相应项之和控制，遂得 (1)。

这部分实际还给出**单侧结论**。若只知 D 一侧有界、该侧壁零迹、其压力正对数积分有界，则同一压力在较小盘的负对数积分有界。另一侧只用来通过 (3) 提供正项。对单侧场的正负部作内部零点估计时，微小圆的两号由小盘 Poincaré 保证，不要求另一侧存在非平凡场。

## 四　指数可变的删集及面源

取固定 \(H>1\)。在双方模都低于 \(e^{-H/\eta}\) 的部分，由 (1) 得跳量绝对积分至多 \(C_{K,A}/H\)。其余部分弧长至多 \(C_{K,A} e^{H/\eta}\)，由 Kato 一次积分即得。故
\[
       \int_{\Gamma\cap B_1}|q_--q_+|\,dl
               \le C_{K,A}\left(H^{-1}+b e^H\right).                 \tag{8}
\]
这里 Hölder 的幂恰为 \(\eta\)，即使 \(p\downarrow1\) 亦无损失。先取 \(b\to0\)，再取 \(H\to\infty\) 得 (2)。若 \(p=1\) 直接使用 b 即可。

回到 [两相稿第三节](acf-1498.md) 的保角盘。写 \(\Xi\) 为单位盘参数到物理子午面，\(D_0=\sup|\Xi'|\)，实际压力差为 \(q_{\rm diff}\)，半密度场除归一量 N。对 \(p<\infty\) 有
\[
  \int_{\Gamma\cap B_2}|q_--q_+|^p\,dl
    =\frac1{2\pi N^p}\int_{\mathrm{旋转像}}
              \rho^{p/2-1}|\Xi'|^{p-1}|q_{\rm diff}|^p\,dS.
\]
因物理范围有界离轴，
\(b\le C N^{-1} D_0^{1-1/p}\|q_{\rm diff}\|_{L^p(dS)}\)
一致于 \(1\le p\le\infty\)，无穷指数用点态式。故物理盘、内件外图单尺度盘和极值点放大盘在已有相应归一场上界时均得所需局部面源小量。对小面源稿的放大反证，可在归一极值周围每个固定重缩放盘上直接使用 (8)，因为此时 \(N\to\infty\)，势一致有界，场上界来自屏障。原盘上不需要事先有场的统一上界。

**范围。** (8) 是单个有界势盘的局部结论。并未据此断言跨所有趋近底边的尺度，整条外圈的面源变差趋于零。若欲在物理盘上只对外场用单侧结论，必须先给该盘的场上界和其内真实外压力正对数控制，不能把仅在 D 外内紧集上的场界延伸到可能共振的孔。
