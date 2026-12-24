# 第 1363 轮　用一片观察方向的远幅控制可达零壁的加权径向投影面积

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1358 Legendre 守恒流](legendre-1358.md) · [1341 逐矩式](transfer-1341.md)

## 一　角窗不等式

设固定一件合法 I，\(\bar I\subset B_a(0)\)，入射为题中指定的一束。V 是其散射波，A 是以同一原点计算的远幅，归一化 \(V(rn)=e^{ikr}A(n)/r+O(r^{-2})\)。无星形、凸性或可达半径要求。在单位球点 n 取任意正交切标架，\(e_\pm=e_1\pm i e_2\)，写
\[
 D_\pm^j A(n)=\left.\left(\frac{d}{dz}\right)^j A(n+ze_\pm)\right|_{z=0},
 \qquad
 F_a(n)=\frac12\sum_{\pm}\sum_{j\ge0}
       \frac{\binom{2j}{j}}{(2ka)^{2j}} |D_\pm^j A(n)|^2 .             \tag{1}
\]
复直线满足 \((n+ze_\pm)\cdot(n+ze_\pm)=1\)，无须选择离开复单位球的延拓。只需实球面上 n 的完整解析芽。换标架不改 \(F_a\)。

定义对 \(r>a\)
\[
 q(r)=2(r/a)^2-1,\quad
 v(r)=\frac{2\sqrt q}{q-1},\quad
 \Theta(r)=\operatorname{arctanh}(1/\sqrt q)+\arctan(1/\sqrt q).
\]
记球面测地距离为 \(\delta\)。设 \(E\subset S^2\) 紧，在 E 上指定连续半径 \(b(n)>a\)，且
\[
                 |\Theta(b(n))-\Theta(b(m))|\le\delta(n,m)
                                  \quad(n,m\in E).                  \tag{2}
\]
只要求 \(|V(b(n)n)|=1\) 在 E 上成立。例如可以从任何若干个假想同测件的公开壁上各取一部分，在不同候选间合并，只要合并后满足 (2)。确实在各自无界公共外域中 Rellich 与唯一延拓给等场，故可达的真壁点有这一模长。也可直接取 I 外总场的零点。

置
\[
 \begin{split}
   \mathcal W(E)&=\{m\in S^2:\ \exists n\in E,\ 
                                    \delta(m,n)\le\Theta(b(n))\},\\
   \xi&=|\nabla_S\log b|,\quad
   M=\frac{q-1-\sqrt{(q-1)^2-4q\xi^2}}{2q},\qquad q=q(b(n)).
 \end{split}
\]
在 E 的密度点读切导数，等价于任取 Lipschitz 延伸的几乎处处导数。则有
\[
 \boxed{\quad
    \int_E b(n)^2(1-M)\,dn
         \ \le\ \int_{\mathcal W(E)}F_a(m)\,dm,\qquad
    \int_{S^2}F_a=\int_{\partial B_a}|V|^2\,dS .\quad}                \tag{3}
\]
这里 \(0\le M<1/2\)。当 E 限在一小片远端壳上，右边只计该角片外扩 \(\Theta(\min b)\) 以内的质量；同一组远幅读数可同时对每个子集使用。它把只在整球上比较面积的做法改成角距离约束。只有完整数据下的精确条件，未声称从带噪角窗稳定读取无限导数。

## 二　守恒流所能偏离的方向

在 \(r\ge a\) 使用[1358 第二节](legendre-1358.md)的标量守恒流 J，长度按 a 缩放。可把 V 在半径 \(a_*<a\) 球内作光滑截断，取紧光滑源 \(\lambda=(-\Delta-k^2)V_{\rm cut}\)。在球外 \(V=\int \Phi_y\,d\lambda(y)\)，其中 \(\Phi_y=e^{ik|x-y|}/(4\pi|x-y|)\)。令
\[
 \zeta_\pm=\frac{-e_\pm\cdot y}{|rn-y|+r-n\cdot y},\qquad
 L_j^\pm=\int\Phi_y\zeta_\pm^j\,d\lambda(y),\qquad b_j=P_j(q).
\]
这里 \(P_j\) 为 Legendre 多项式。按该稿的两套切向复坐标取平均，\(b_{-1}=0\)，有
\[
 \operatorname{div}J=0,\qquad J_r=\tfrac12\sum_{\pm}\sum_{j\ge0}
      (b_j-b_{j-1})|L_j^\pm|^2,\qquad
 |J_T|\le\tfrac12\sum_{\pm}2\sum_{j\ge0} b_j|L_j^\pm L_{j+1}^\pm|.
\]
由生成函数或概率矩公式，\(b_{j+1}\ge q b_j\)。若 \(\xi\le1/v\)，以上 M 满足 \(M(q-1-qM)=\xi^2\)。用
\(2\xi |L_j L_{j+1}|\le M |L_j|^2+(q-1-qM)|L_{j+1}|^2\)
逐项相加得
\[
           J_r-\xi |J_T|\ \ge\ (1-M)|V|^2 .
\]
取 \(\xi=1/v\) 得 \(|J_T|\le v J_r\)。直接求导给
\(-r\Theta'(r)=v(r)\)。故在任一满足 \(|\nabla_S\Theta(b)|\le1\) 的 Lipschitz 径向图上，
\[
               b^2(J_r-J_T\cdot\nabla_S\log b)
                    \ge b^2(1-M)|V|^2\ge0.                         \tag{4}
\]
左侧乘单位球面积元就是通量。

## 三　无穷远与曲面延伸

在球面上固定 j，有
\[
 \lim_{r\to\infty} r^{j+1}e^{-ikr} L_j^\pm
                     =(2ik)^{-j} D_\pm^j A(n).
\]
将 \(r\zeta_\pm\to-e_\pm\cdot y/2\) 代入并用
\(A(n)=(4\pi)^{-1}\int e^{-ikn\cdot y}\,d\lambda(y)\) 即得。又 \(r^{-2j} b_j\to\binom{2j}j a^{-2j}\)。这些极限可在 \(r^2J_r\) 的级数中一致通过。确实令
\(\rho(u)=(u+\sqrt{u^2-1})^2\)，有 \(b_j\le \rho(r/a)^j\) 及
\(|\zeta_\pm|^2\le \rho(r/a_*)^{-1}\)。两比值之商趋于 \(a_*^2/a^2<1\)，且 \(r|\Phi_y|\) 一致有界。由有限局部标架得到
\[
                       r^2J_r\to F_a\quad\text{一致}.
\]
在 \(r=a\) 每项 \(b_j=1\)，故 \(J_r=|V|^2\)。守恒给 (3) 第二式。

现在取 \(R>\max_E b\)，在整球上令
\[
 T_R(m)=\max\big\{\Theta(R),\ \max_{n\in E}
                         (\Theta(b(n))-\delta(n,m))\big\},\qquad
 b_R=\Theta^{-1}(T_R).
\]
因 \(\Theta\) 从正无穷严格减至零，\(b_R\) 定义良好，为 Lipschitz 函数。\(T_R\) 的 Lipschitz 常数至多一，且由 (2) 在 E 上 \(b_R=b\)，从而也证明了 M 根式的合法性。将 (4) 用在整张新图。它的总通量等于半径 R 球通量，在 \(\mathcal W(E)\) 外与该球逐点相同。这部分积分完全消掉，余下曲面仅保留 E 上的非负下界，得到
\[
         \int_E b^2(1-M)\ \le\ \int_{\mathcal W(E)} R^2 J_r(Rm)\,dm .
\]
先在稍大球积分即可避免两面接触的分部问题。令 R 趋于无穷即证。

## 四　局部与全局差别

固定任意真件的 V、中心和 a。若 \(E\) 是球面半径 \(c/R\) 的角盘，c 为任意固定正数，\(b=R\to\infty\)，则 (3) 左端趋于 \(\pi c^2\)，右端为 \(O(R^{-2})\)，因为 \(\Theta(R)\sim\sqrt2\,a/R\) 且 \(F_a\) 有界。只取整球质量时，任取足够小的 c 即不产生矛盾。这里是检验两种面积条件的差别；对固定频率和固定真件，单由散射波衰减本来也能排除充分远的零点。

这项方法同时对每个允许的子片定量，仍不能把一张任意光滑闭面全部当成满足 (2) 的图。也不能把 (3) 对每个片分别相加而重复使用同一角窗的质量。
