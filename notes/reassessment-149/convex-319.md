# 第 319 轮　凸填充体的统一比例间隔及细长极限

[下游投影](projection-319.md) · [全壁相位式](phase-314.md) · [有界源强](separation-315.md) · [非凸稀释反查](dilution-317.md) · [局部质量](local-318.md)

## 1　结论

取一组原题真同测对，\(H\) 为填充并体，\(C=\operatorname{cap} H\)。任选一件，\(S=(4\pi)^{-1}\int_{\partial D}|\partial_\nu U_D|\,dS\)。以下同样适用于单件 \(H=\bar D\)。对每个 \(v_0>0\)，存在 \(\eta(v_0)>0\) 使
\[
           H\text{ 凸},\quad k^3|H|\ge v_0
           \quad\Longrightarrow\quad S/C\ge1+\eta(v_0).                       \tag{1}
\]
原题不同同测时由[第 97 轮](../audit-20261212/round-ninety-seven.md)可直接取 \(v_0=1\)。尤其允许严格嵌套的内件完全一般、任意近接、任意陷获。这里只要求填充体凸，未要求源测度就在填充壁上。没有要求雅可比、曲率或平衡测度的局部下界。

精确到大尺度的结论更强。令 \(L=\operatorname{diam}H\)，取一条直径，\(a\) 为到其所在直线的最大距离。对满足上述条件的任何序列，允许 \(k,d\) 和两件都变化，
\[
 \begin{array}{ll}
 L/a\to\infty &: \displaystyle\liminf S/C\ge3/2,\\
 kL\to\infty,\quad a/L\ge c>0 &: S/C\to\infty .
 \end{array}                                                                \tag{2}
\]
第一行若再有 \(ka\) 有正下界，常数可换成 \(2\)。对任意不同同测对这项下界自动满足，故只要 \(kL\to\infty\) 就有 \(\liminf S/C\ge 2\)。本稿不宣称最优性。已知第 317 轮真非凸单件使 \(S/C\to1\)；第 318 轮固定尺度的平衡密度条件即使在凸类也可能全面失效。

以下缩放到 \(k=1\)。由[第 314 轮](phase-314.md)，在填充壁上完整复等式为
\[
         1=\int e^{i(|x-y|-d\cdot x)} |x-y|^{-1}\,\alpha(y)\,d\mu(y),
         \qquad |\alpha|=1,\quad \|\mu\|=S,\quad \operatorname{supp}\mu\subset H.
                                                                            \tag{3}
\]
在下面每块壁图上均按投影平面面积积分 (3)。因 \(1/|x-y|\) 可被二维投影距离的倒数控制，Fubini 合法。下述标量估计其实适用于满足 (3) 的任意复源。最终整段 (1) 还使用有界源强时的物理 Kato 输入。

## 2　沿长轴的反向振荡

取直径端点 \(0,Le\)，选正向使 \(d\cdot e\ge0\)。坐标写成 \(x=ze+uw+fn\)，其中最远横向点为 \(z_*e+aw\)，\(n\) 为余下正交方向。所有点的纵坐标在 \([0,L]\)，其余两坐标的模至多 \(a\)。投影含三点张成的三角形，故任取 \(0<\epsilon<1/8\)，包含矩形
\[
 R_\epsilon=[\epsilon L,(1-\epsilon)L]\times
                    [\epsilon a/4,\epsilon a/2].
\]
记横向区间宽度为 \(b=\epsilon a/4\)。在每条固定 \(u\) 的线上，投影至少还延伸至 \(\epsilon L/2\) 及 \((1-\epsilon/2)L\)。顶面 \(f(z,u)\) 凹且绝对值至多 \(a\)，因而 \(|f_z|\le4a/(\epsilon L)\)，沿 \(z\) 的右导数单调。顶图在真实外壁上。固定 \(\epsilon\)，在 \(L/a\to\infty\) 中斜率趋零。

固定一个源点 \(y\in H\)，置 \(s=z-y\cdot e,\ r=|x-y|\)。将核积分除以 \(b\)，分四段估计其模。

1. \(|s|\le10a\)。不计相位，二维投影的 \(1/\text{距离}\) 在面积至多 \(20ab\) 的集合上积分至多 \(2\sqrt{20\pi ab}\)，故归一后 \(O_\epsilon(1)\)。
2. \(s>10a\)。由 \(r\ge s\)，归一后至多 \(\log(L/a)\)。
3. \(10a<-s\le1\)。同理，至多 \(\log_+(1/a)\)，其中 \(\log_+ t=\max(0,\log t)\)。
4. \(-s>\max(10a,1)\)。在每条固定 \(u\) 线上，相位 \(\phi=r-d\cdot x\) 的导数在几乎处处满足
\[
          \phi_z=\frac{s}{r}-d\cdot e+
                   \left(\frac{f-y\cdot n}{r}-d\cdot n\right) f_z\le-1/2
\]
当 \(L/a\) 足够大时成立，因为横向差至多 \(2a\)。该导数在本段的总变差一致有界。具体地，记 \(v=(x-y)/r\)，则
\[
                 |\partial_z v|\le 2a/s^2+|f_z|/|s|.
\]
这是把 \(e+f_z n\) 垂直投影于 \(v^\perp\) 再除以 \(r\)。第一项可积且积分有界；第二项用 \(\int |f_z|\,dz\le4a\)。\(f_z\) 的单调代表有界变差，故 \((v-d)\cdot(e+f_z n)\) 也是如此。幅度 \(1/r\le1\) 的总变差用 \(|\partial_z(1/r)|\le2/s^2\) 控制。以 \(1/(r\phi_z)\) 乘 \(\partial_z e^{i\phi}/i\) 作 BV 分部积分，所得界为 \(O_\epsilon(1)\)。在此段取反向半轴非常重要，正向并无同样的导数界。

相加再对 (3) 使用三角不等式给
\[
 (1-2\epsilon)L\le
    S\big[\log(L/a)+\log_+(1/a)+O_\epsilon(1)\big].                            \tag{4}
\]
另一方面，将 \(N\sigma\le1\) 沿稍长的轴段 \([-\epsilon L,(1+\epsilon)L]\) 积分。每个平衡源点离轴至多 \(a\)，纵向两边都至少有 \(\epsilon L\)，故
\[
       2C\,\operatorname{arsinh}(\epsilon L/a)\le (1+2\epsilon)L .              \tag{5}
\]
二者合用即可比较比例。由 \(v_0\le\pi a^2L\)，有
\(\log_+(1/a)\le\frac13\log(L/a)+O_{v_0}(1)\)。
先取序列下极限，再令 \(\epsilon\downarrow0\)，得 (2) 第一行。若 \(a\) 有正下界，就只剩一个对数。

对不同同测体，至少有一侧非空差室，其中有波数一的真实非零 Dirichlet 模态，其补零属于 \(H^1(\mathbb R^3)\) 且支撑于 \(H\)，见[第 97 轮 §1](../audit-20261212/round-ninety-seven.md)。在任一横向宽 \(2a\) 的包围平行板上作一维 Poincaré 不等式，得 \(1\ge\pi^2/(2a)^2\)。恢复尺度为 \(ka\ge\pi/2\)。这一点只用 \(H\) 的包围宽度，即使后续用于非凸体也成立。因此 (4) 中反向的短距离对数可完全去掉。结合下一节，在 \(kL\to\infty\) 的任意子列再对 \(a/L\) 取极限，就有前述全序列的下极限二。

## 3　两个横向尺度有一个不小

现在 \(a/L\ge c>0,\ L\to\infty\)。保留同一坐标和最远横点。令 \(b_3=\max_{x\in H}|x\cdot n|\)。分两种子列即可。

若 \(b_3/L\) 有正下界，取到它的点与前三点张成的四面体体积为 \(Lab_3/6\)，表面积至多 \(2L^2\)，故内接球半径至少为 \(ab_3/(4L)\)。投影到 \(d^\perp\) 含相应圆盘且纵向宽度至多 \(L\)。由[下游投影 §4](projection-319.md)得 \(S\gtrsim L^2\)。\(C\le L\)，结论成立。

若 \(b_3/L\to0\)，在三角形内取半径 \(\rho L\) 的闭圆盘 \(A\)，同心两倍盘仍在三角形内，\(\rho>0\) 只依赖 \(c\)。例如三角形内切圆半径为 \(La/\text{周长}\ge a/3\)，缩至四分之一即可。此时在 \(A\) 上 \(|\nabla f|\le2 b_3/(\rho L)=o(1)\)。在投影平面取单位向量 \(v\perp d\)。对每个源点 \(y\) 及固定 \(0<\gamma<\rho\)，去掉圆盘内的细带 \(|(x-y)\cdot v|\le\gamma L\)，其核积分模由等面积圆盘比较至多 \(O(\sqrt\gamma\,L)\)。

余下沿 \(v\) 的直线段上 \(r\in[\gamma L,L]\)，
\[
 \partial_v\phi=\frac{(x-y)\cdot v}{r}
                 +\left(\frac{(x-y)\cdot n}{r}-d\cdot n\right)\partial_v f .
\]
每线最多两段，各有定号且模至少 \(\gamma/2\)，因为后一项一致趋零。单位方向向量导数模至多 \(2/(\gamma L)\)，\(\partial_v f\) 单调有界。于是 \(\partial_v\phi\) 总变差为 \(O_\gamma(1)\)，幅度与其总变差均为 \(O_\gamma(1/L)\)。按 §2 分部积分再沿另一坐标积分，余段贡献 \(O_\gamma(1)\)。故整盘核积分模除以 \(L\)，先令 \(L\to\infty\) 再令 \(\gamma\downarrow0\)，对所有源点一致趋零。由 (3) 有 \(\pi\rho^2 L^2\le S\,o(L)\)，证明 \(S/L\to\infty\)。这一步允许入射几乎平行于薄片，即下游投影很小。

## 4　固定实验和极限的界线

若 (1) 不成立，取 \(S/C\to1\) 的一列。若有 \(L\) 有界子列，则 \(C\le L\) 使 \(S\) 有界。第 315 轮适用，把其中体积一的 \(F\) 换成体积 \(\min(v_0,1)\) 的集合即可，局部质量下界仍为正。若 \(L\to\infty\)，对 \(a/L\) 取收敛子列，两种可能均与 (2) 矛盾。由此得到固定各真件统一的 (1)。未假定孤立同测对能变形，反设序列只用来检验统一常数。

本定理不排除容量与源强本就相差很大的匹配，且对于无下游面积控制的非凸体，§2、§3 所选图可能在人工凸包上。它没有证明一般唯一性。证据为纸笔推导，未作全链形式化或外部同行评审。
