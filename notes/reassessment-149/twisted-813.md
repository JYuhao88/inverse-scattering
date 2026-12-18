# 第 813 轮　一般六十度与一百二十度横交的真实振幅方程

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [旧六十度](../sixty-degree-bishop-edge.md) · [旧直角](../orthogonal-edge-flux-phase.md) · [812](closure-812.md)

## 一　任意真实法导，允许口袋

812 排除的是两支指定整波共享闭壁。若只固定一张双曲面零片，既不能沿经过实障碍的路径一直延到远区，也不能认定法导属于该两支。这里改取一般互不包含对的可达横交弧。若两测量相同，两个总场仅由无界公共楔给出全阶相同的边缘射流。下面只使用这些射流，从未延进另一公共口袋。对两张实际壁的低阶弯曲和沿边扭转不作假设。

设外楔开角恒为 \(\alpha=\pi/3\) 或 \(2\pi/3\)。按任意弧长方向取标架，第一法平面单位向量 \(e_x\) 指向第一公开射线，第二个 \(e_y\) 使楔为正角。闭棱上标架周期。记
\[
 \tau=e_x'\cdot e_y,\quad T'=\kappa_x e_x+\kappa_y e_y,\quad
 K=\kappa_x-i\kappa_y,\quad z=x+iy,\quad q=1-\Re(Kz).
\]
在每个法截面作有限多项式换元
\[
 z=F_s(\zeta)=\zeta+f(s)\zeta^2+g(s)\zeta^3,\qquad \zeta=r e^{i\theta}.
\]
唯一选取复数 \(f,g\) 使两张壁在新坐标下为
\(\theta=j+\beta_j(s)r^3+O(r^4),\ j=0,\alpha\)。
确实消去角位移的一、二次项时，未知 \(c=f,g\) 分别给两项
\(\Im c,\Im(c e^{il\alpha})\)，\(l=1,2\) 的行列式均非零。已知低次项造成的半径改变量归入右端。故系数光滑，闭棱时周期。置
\[
 \chi=e^{3i\alpha}=\pm1,\quad J=1-\chi e^{i\alpha},\quad
 B=\beta_0-\chi\beta_\alpha,\quad
 \nabla_j=\partial_s-ij\tau,\quad W=-\nabla_1 f,\quad V_0=k^2+|K|^2/4 .
\]

对任意非零常实组合 \(u\) 取自第一场的实部、虚部。它因实平面波在无穷远处非平凡而非零。任一点全阶射流非零，依据 [Kenig–Zhao 定理 1.1](https://arxiv.org/pdf/2107.06324#page=2) 用调和提升 \(e^{kt}u\)，小光滑图盒满足 Dini 条件，选定小尺度的有限频率上界即可。故沿整段或整条闭棱有最小的横向次数 \(n\)，指系数不恒为零，允许局部升阶。也可在一点的实形式弧长级数环上取首项。

**结论。** 写 \(v=\sqrt q\,u\) 并拉回新坐标。则 \(n=3,6,\ldots\)，首项为 \(A(s)\Im\zeta^n\)，实 \(A\) 不恒零。记 \(U=\nabla_n A,\ V=\nabla_n^2 A\)。必有
\[
 \Im\{2(n+1)J L_+ +(n+2)\bar J L_-\}
       =8n(n+1)(n+2) B A,                                      \tag{1}
\]
其中
\[
 \begin{aligned}
 L_+={}&(K+2f)V+(\nabla_1K)U+
  (\nabla_1^2 K/4+|K|^2K/4+2f V_0)A
        +n(2 WU+(\nabla_1 W)A),\\
 L_-={}&(\bar K+2\bar f)V+\overline{\nabla_1K}\,U+
  (\overline{\nabla_1^2K}/4+|K|^2\bar K/4+2\bar f V_0)A .
 \end{aligned}
\]
第二行只对几何系数取共轭。即使第一壁含完整共焦开片也未用分离假设。

## 二　推导和反查

在原坐标写 \(D=\partial_s-\tau\partial_{\arg z}\)。管的体积密度为 \(q\)，沿边单位向量微分是 \(q^{-1}D\)。共轭后方程为
\[
 \Delta_z v+q^{-2}D^2v-2q^{-3}(Dq)Dv+
 \left(k^2+\frac{|K|^2}{4q^2}-\frac{D^2q}{2q^3}
              +\frac{5(Dq)^2}{4q^4}\right)v=0 .
\]
拉回后乘 \(|F_s'|^2\)（撇在这里指复变量），首项变为 \(\Delta_\zeta v\)。对余项，
\[
 D\zeta=\frac{-i\tau F_s-\partial_s F_s}{F_s'}
  =-i\tau\zeta+W\zeta^2+O(r^3),\quad
 Dq=-\Re((\nabla_1K)\zeta)+O(r^2),\quad |F_s'|^2=1+4\Re(f\zeta)+O(r^2).
\]
同理 \(D^2q\) 线性项为 \(-\Re((\nabla_1^2K)\zeta)\)。首个非零横项为两射线零迹的调和多项式，故如上。下一项也是调和且两射线零迹，因 \(\sin((n+1)\alpha)\ne0\) 必为零。求 \(n+3\) 次项只用余项的 \(n+1\) 次部分，\(n+2\) 次项不参加。具体地
\[
 D^2(A\zeta^n)=V\zeta^n+n(2WU+(\nabla_1W)A)\zeta^{n+1}
                  +O(r^{n+2}).
\]
故余项所需部分恰为 \(\Im(L_+\zeta^{n+1}+L_-\zeta^n\bar\zeta)\)。

求负的该项的横向 Poisson 特解，角频 \(n+1,n-1\) 分母为 \(4(n+2),8(n+1)\)。在单位圆取值差 \(P(0)-\chi e^{in\alpha}P(\alpha)\) 消掉自由的 \(n+3\) 次调和项。两壁给该差 \(-nAB\)，恰得 (1)。当 \(f=\tau=0,\alpha=\pi/3\) 时，\(\Im(JK)=(\sin\alpha,-1-\cos\alpha)\cdot\kappa\)，化回旧六十度公式。此步只需 \(f=0\)，不需 \(g=0\)。若 \(\alpha=2\pi/3\)，\(\chi=+1\) 改取差，不能照搬和号。

[相交角与消失阶的文献](https://epubs.siam.org/doi/10.1137/19M1292989) 用作背景。本推导及其扭转项为本次纸笔计算，未依赖文献中几何与本题相同的假设。该必要式本身还不排除一条闭棱的所有阶数。

