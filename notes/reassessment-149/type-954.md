# 第 954 轮　切锥新增列全为实轴次指数增长，任意几何与重数

[极点与记号](poles-954.md) · [411 正锥](drift-411.md) · [951 秩二切向](multiplier-951.md)

**结论。** 在 [切锥条件 (1)](poles-954.md) 下，每个 \(E_j=Sr_j\) 的内值延拓为 \(\mathbb C^3\) 指数型整解，而且在 \(\mathbb R^3\) 上对任意 \(\epsilon>0\)
\[
                          |E_j(x)|\le C_\epsilon e^{\epsilon|x|}.
\]
同样适用于前文去掉对数后的交叉列 \(F_0\)，有轴时这列先作旋转平均。以下给出证明。特别地，增长阶为二的初始估计有严格改进，且排除任意正实指数率的非温和方案。**次指数界不等于多项式界。**

## 一　从有理消元到一次指数

用前文 (3)–(5)。所有旋转均以选定原点为中心。记
\[
  M(r)=1+\max_{|z|\le r,\ z\in\mathbb C^3}|E(z)|,\qquad
  L(r)=1+\max_{|z|\le r}|F_0(z)|.
\]
常数可逐行增大。由 (3) 及 (4)，\(dX_0\) 是整商，分母为固定非零整函数 \(Q_0=Q\prod g_j\)，分子至多 \(e^{Cr}M(Cr)^2\) 于大球，因为 \(N_*\) 只涉及有限列平方及紧旋转平均，固定阶导可用半径一的 Cauchy 界，系数指数型。于是
\[
                        L(r)\le e^{Cr} M(Cr)^2 .                     \tag{1}
\]
为说明除法，取固定 \(Q_0(x_0)\ne0\)，过 \(x_0\) 与所求点作复线，在中心 \(x_0\)、半径 \(4r\) 的圆周上 \(\log|Q_0|\) 正部至多 \(Cr\)，均值下界固定，故负部均值亦至多 \(Cr\)。在半径 \(2r\) 内取 Poisson 上界，整商同样受控。积分 \(dX_0\) 再乘 \(p\) 即得 (1)。

反向用 [前文 (5)](poles-954.md) 的实部。在实原点令 \(b_n=k^{-n}\|\nabla^n\Re E(0)\|\)。即使曾作旋转平均，\(\mathcal L^n\) 与旋转交换，\(\partial_z\) 也如此，原点所有收缩值完全保留。右端已知谱余项增长至多多项式乘 \(k^{2n}\)。据 411 的乘积式
\[
 b_{n+1}^2\le b_n^2+C(1+b_n+b_{n+1})
          +C(1+n)^C+C k^{-2n}|\mathcal L^nD_-(TF_0)(0)|.           \tag{2}
\]
对任意 \(s\ge1\)，\(F_0\) 的 \(j\) 阶有序导数张量至多 \(C^{j+1}j! L(s)/s^j\)，\(T\) 至多 \(Ck^j\)。末项仅用 \(j=n,n+1\)，故吸收一次项及求和得
\[
             b_n^2\le C^{n+1} L(s)\big(1+n!s^{-n}\big).
\]
确实序列 \(j!/s^j,\ 0\le j\le n\) 的最大值在两端。对实、虚部复化后在原点展开，由
\(\sum t^n/\sqrt{n!}\le \sqrt2 e^{t^2}\) 给
\[
              M(r)\le C\sqrt{L(s)}\exp(Cr+Cr^2/s).
\]
取 \(s=r/(2C_1)\)，其中 \(C_1\) 为 (1) 中 \(M\) 自变量的倍数。遂有 \(M(r)\le e^{C'r} M(r/2)\) 对所有充分大 \(r\) 成立。迭代即得 \(M,L\) 都至多指数型。

## 二　实轴指数率在除法时不损失倍数

记 \(h\ge0\) 为
\[
    \limsup_{r\to\infty}r^{-1}\log(1+\max_{x\in\mathbb R^3, |x|\le r}|E(x)|).
\]
则 \(F_0\) 的对应量 \(h_0\le 2h\)。先说明怎样把实轴界放宽到小复球。若整解 \(W\) 在实球 \(B(x,\delta r)\) 受 \(A\) 控制，则 \(e^{ks}W(y)\) 是实四维调和函数。由球 Poisson 核在球心附近的复幂级数，复球 \(|z-x|<c\delta r\) 上有 \(|W(z)|\le C e^{k\delta r} A\)，其中 \(c>0\) 绝对。也可在半径 \(\delta r/2\) 的球面直接展开分母。这适用于 \(E\) 的所有实旋转。故 (1) 的整商分子在这样的较小复球上至多
\[
       C_{\epsilon,\delta}\exp\big(2(h+\epsilon)(1+\delta)r+C\delta r\big)
\]
（中心 \(|x|=r\)），分母上界 \(C\exp(C\delta r)\)。固定阶导用再缩球，固定多项式因子并入指数。

要取对数均值，须在中心附近找到分母的非指数小值。\(Q_0\) 是坐标、\(p^{\pm1},T\) 及有限导数的固定多项式。在远区由紧壁单层表示及入、出两支，准确写成有限和
\[
            \sum_{m,n} e^{ik(mr+n z)}\sum_{j\ge j_0}r^{-j}
                                                 a_{mnj}(\omega).
\]
此处 \(z\) 指第三坐标，内和在 \(1/r=0\) 收敛，系数角解析。合并同一字符后，至少一个最早阶系数不恒零。任给球面上一小开片，可选其中一个方向，使某个最早阶系数非零且各径向频率互异。沿该方向从半径 \(r\) 起的长一段（固定长一即可），用有限个指数的正定 Gram 阵，必有一点满足 \(|Q_0|\ge c_\delta r^{-j_0}\)，令 \(j_0\) 取实际最早阶。以有限个这样方向作充分细的网，任意 \(x\) 都能在 \(c\delta r/10\) 内找到此点，大半径阈值允许依赖 \(\delta\)。

沿此点与 \(x\) 的复线重复 (1) 的对数除法，负部均值至多 \(C\delta r+O_\delta(\log r)\)。所以 \(dX_0\) 在实点上的指数率至多 \(2(h+\epsilon)(1+\delta)+C\delta\)。沿实线段积分且 \(|p|=1\)，先令 \(\epsilon,\delta\) 趋零即得 \(h_0\le2h\)。

## 三　全部张量与实方向收缩的不同增长率

任取同频整解 \(W\)，实轴指数率为 \(H<\infty\)，可向量值。以概率球面积和实正交归一球谐 \(Y_{\ell j}\) 记
\[
  W(r\omega)=\sum_{\ell,j} i^\ell j_\ell(kr) u_{\ell j}Y_{\ell j}(\omega),
 \qquad \sigma=\limsup_{\ell\to\infty}\ell^{-1}\log(1+\|u_\ell\|).
\]
则
\[
 \sigma=\operatorname{arsinh}(H/k),\qquad
 \limsup_n\Big(\sup_{|e|=1,\ e\ {\rm real}}|\partial_e^n W(0)|\Big)^{1/n}
                  \le k\cosh\sigma ,
 \qquad
 \limsup_n\|\nabla^n W(0)\|^{2/n}\ge k^2\cosh(2\sigma)\quad(H>0).    \tag{3}
\]
最后一式是上极限的下界。下面不假定 \(u\) 是分布。

* 固定 \(\alpha>\operatorname{arsinh}(H/k)\)，取 \(\nu=\ell+1/2,\ kr=\nu\,\mathrm{sech}\,\alpha\)。[DLMF 10.19.3](https://dlmf.nist.gov/10.19#E3) 及[球 Bessel 定义](https://dlmf.nist.gov/10.47#E3) 给
\(\log|j_\ell(kr)|=\nu(\tanh\alpha-\alpha)+O_\alpha(\log\nu)\)。
用实轴界 \(C_\alpha e^{kr\sinh\alpha}\) 及正交性得 \(\sigma\le\alpha\)。反向，对任意 \(t>\sigma\)，在椭圆 \(s=(\zeta+\zeta^{-1})/2,\ |\zeta|=e^t\) 将 \(e^{ikrs}\) 的 Laurent 展开截至 \(|j|<\ell\)。对称截断是 \(s\) 的低于 \(\ell\) 次多项式，实区间误差至多 \(C_t e^{kr\sinh t-\ell t}\)。由 [Rayleigh 式](https://dlmf.nist.gov/10.60#E7) 对 \(P_\ell\) 积分，得到 \(|j_\ell(kr)|\) 同一上界。按比 \(t\) 略小的谱指数求和，得 \(H\le k\sinh t\)。

* 写 \(s^n=\sum_{\ell\le n}(2\ell+1)c_{n\ell}P_\ell(s)\)。由 Rodrigues 分部
\[
 c_{n\ell}=\tfrac12\int_{-1}^1s^n P_\ell(s)\,ds
          =\frac{n!}{(n-\ell)!!(n+\ell+1)!!}
\]
在 \(n-\ell\) 偶时成立，奇时为零。按球谐加法公式与有限阶平面波导数，
\[
 k^{-n}|\partial_e^n W(0)|
       \le\sum_{\ell\le n}\sqrt{2\ell+1}\,c_{n\ell}\|u_\ell\|,
 \qquad
 k^{-2n}\|\nabla^n W(0)\|^2=\sum_{\ell\le n} c_{n\ell}\|u_\ell\|^2 .
\]
确实只需把球谱截至 \(n\)，高次在原点不影响该射流，第二式内积核恰是 \((\omega\cdot\omega')^n\)。对任意 \(t>\sigma\)，\(P_\ell(\cosh t)\) 至少为 \(c_{t,\delta} e^{(t-\delta)\ell}\)，用 \((\cosh t+\sinh t\cos\theta)^\ell\) 的角平均在零角附近取一小段即可（平均恒等式也由求和得 Legendre 生成函数）。取小 \(\delta\) 后第一式由正性至多 \(C_t(\cosh t)^n\)。同一指数界适用于固定一次常系数导数后的解，因实轴指数率不增，由局部椭圆估计即可。

* 若 \(\sigma>0\)，取实现该指数的子列 \(\ell\)，再选同奇偶的 \(n\) 使 \(\ell/n\to x=\tanh(2\sigma)\)。Stirling 给
\[
  n^{-1}\log c_{n\ell}\longrightarrow
  -\tfrac12\big[(1+x)\log(1+x)+(1-x)\log(1-x)\big]=-I(x).
\]
保留第二式的这一项，\(2\sigma x-I(x)=\log\cosh(2\sigma)\)，得 (3)。

## 四　严格排除 \(h>0\)

若 \(h>0\)，因虚列 \(V\) 在实轴有界，(3) 用于 \(\Re E\) 给
\[
               \limsup b_n^{2/n}\ \ge\ 1+2h^2/k^2 .
\]
而 \(T\) 是实球面上有限复测度给的波。张量收缩 \(\mathcal L^n(TF_0)\) 恰是对实方向导数 \((ik)^n\partial_e^n F_0\) 积分。对 \(D_-\) 的额外一阶导及由 \(\Delta=2\mathcal L-2k^2\) 产生的相邻阶也有同样增长率界。故 (2) 末项的 \(n\) 次根上极限至多 \(\sqrt{1+4h^2/k^2}\)，由 \(h_0\le2h\)。对任意 \(\eta>0\)，把一次项用 \(\eta(b_n^2+b_{n+1}^2)+C_\eta\) 吸收，再求和并令 \(\eta\downarrow0\)，得
\[
       1+2h^2/k^2\le\limsup b_n^{2/n}\le\sqrt{1+4h^2/k^2}.
\]
两端平方差为 \(4h^4/k^4>0\)，矛盾。证毕。

**真实缺口。** 这一步对 \(\sigma=0\) 没有严格余量。仅由次指数谱不能把 \(E_j\) 写成有限平面波加光滑球密度，也不能把 \(F_0\) 当成实际出射波。证明为待审纸笔推导，(3) 由独立 AI 从球谐矩反算。

[远端 Lean 核验](../../experiments/devcloud/README.md) 只覆盖极点系数、[改列公式](finite-954.md) 及两增长率的平方比较，三项均未使用额外公理。
