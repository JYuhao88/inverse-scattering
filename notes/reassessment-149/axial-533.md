# 第 533 轮　只用轴向外 Dirichlet 响应的可逆变换和双壁压力判据

[反例 532](robin-532.md) · [法向 531](normal-531.md) · [有限阶 530](gram-530.md) · [38 装配](../audit-20261212/round-thirty-eight-assembly.md) · [相对散射](../matched-cyclic-rank-budget.md) · [平移压力](work-451.md)

## 1　不取法向方程的逆

固定任意光滑原件 \(D\)、\(k>0,d\in S^2\)，不要求无内根或特殊拓扑。用普通球面面积、第一槽共轭。\(G\) 送 Dirichlet 值到出射远幅，\(F\) 送入射球密度到散射远幅，\(S=1+ikF/(2\pi)\)。\(q_d\) 为真实法导。记 \(c=n\cdot d\)，\(r(\omega)=1-d\cdot\omega\)，也用字母表示乘法。为避免把 \(1/r\) 当成普通可积函数，取球面实分布
\[
   \langle D_d,\phi\rangle_{\rm dist}
       =\int_{S^2}\frac{\phi(\omega)-\phi(d)}{r(\omega)}\,d\omega .
\]
此处分布配对双线性。减掉常数后只余可积的一阶奇性。以 \(D_d f\) 表示分布乘光滑函数。\(D_dr f=rD_df=f\)，也可在 \(D_d\) 上加任意实倍 \(\delta_d\)。

**定理。** 在整壁 \(L^2\) 上
\[
 L_d=I+2G^*D_d Gc,\qquad
 \boxed{\quad L_d^{-1}=I-2G^* S D_d S^*Gc
                  =\mathcal C L_{-d}\mathcal C,\qquad
            L_d q_d=4\pi G^*\delta_d=\overline{q_{-d}} .\quad}         \tag{1}
\]
\(\mathcal C\) 为壁上复共轭，反向取相同有限部约定。所有非恒等项均光滑化，映射及逆在任意固定 Sobolev 阶有界，对 \(d\) 一致。因而只用外 Dirichlet 映射即可检验任意候选。该线性检验在 532 的额外 Robin 核上也没有例外。

## 2　推导及符号

混合互易、Green 配对和能量守恒给出
\[
 (Gh)(\omega)=\frac1{4\pi}\int_\Gamma q_{-\omega}h,\qquad
       Q=4\pi G^*S,\qquad S^*S=SS^*=I ,
\]
其中 \(Qf=\int q_\xi f(\xi)\,d\xi\)。第一式以总场 \(u_{-\omega}\) 和外解作双线性 Green 配对，外球两个出射项相消，平面波给 \(-4\pi Gh(\omega)\)。第二式改用 \(\bar u_\xi\)，内外两球同向通量给 \(-\langle q_\xi,h\rangle=-4\pi Gh(\xi)+2ik\langle F\delta_\xi,Gh\rangle\)。酉性也可用入出球面系数守恒及恒等加紧算子指数零得到。\(G\) 有光滑核，因为关于入射参数的微分可在固定截断球问题的右端作，壁上取任意固定正则阶。

平移物体 \(td\)，远幅核乘 \(e^{ikt d\cdot(\xi-\omega)}\)，故 \(S'=ik(SM-MS)\)，其中 \(M=1-r\)。固定入射密度时散射场形导是出射解，壁值 \(-cQ f\)，也可直接对平移解的精确公式求导。故
\[
               ik(SM-MS)=-2ik GcG^*S,\qquad
               2GcG^*=S r S^*-r.                                    \tag{2}
\]
核光滑，最后一式可作用于分布。令 \(D'=S D_d S^*\)，\(B=S r S^*\)。在光滑输入上
\[
 D_d(B-r)D'=D_d-D',\qquad D'(B-r)D_d=D_d-D'.
\]
例如 \(BD'f=f\)，而 \(rD'f\) 光滑，因为 \(B-r\) 光滑化。因此从不将两个奇异分布直接相乘。展开两种次序的乘积即给 (1) 第一式。令 \(J f(\omega)=\overline{f(-\omega)}\)。由 \(Q\) 两种表示得 \(\mathcal C G^*J=G^*S\)，取伴随再用 \(J D_{-d}J=D_d\) 得共轭反向式。

真实时沿 \(d\) 的导数减 \(ik\) 消灭入射，故
\[
     g_{q_d}:=G(cq_d)=-ik r F\delta_d,\qquad
     q_d=4\pi G^*\delta_d+2ik G^*F\delta_d .
\]
代入即得 (1) 末式。等式没有假定反向入射也同测。\(G^*\delta_d\ne0\) 由真实总场不能有整壁零 Cauchy 迹。分布阶至多一，估计旋转一致，故有上述一致有界性。


## 3　只压到真实装配的有限矩阵

以 \(P\) 记 38 的全部复化装配坐标，\(q_j:P\to C^\infty(\Gamma_j)\) 是两壁荷。令
\[
 c_j=n_j\cdot d,\quad g_j(z)=G_j(c_j q_j(z)),\quad
 \ell_j(z)=g_j(z)(d),\qquad
 P_0=\ker\ell_1\cap\ker\ell_2 .
\]
对 \(z\in P_0,\ y\in P\) 定义
\[
 H_j(y,z)=\int_{\Gamma_j} c_j\overline{q_j(y)}q_j(z)
            +2\int_{S^2}\frac{\overline{g_j(y)}g_j(z)}r .              \tag{3}
\]
两个积分都普通收敛，因为第二个至少一列在 \(d\) 处为零。若同测，必有**同一个** \(z\in P_0\) 使
\[
                  H_j(y,z)=4\pi\,\overline{\ell_j(y)}
                 \qquad(y\in P,\ j=1,2).                             \tag{4}
\]
这是在 (1) 上用 \(c_j q_j(y)\) 测试，保留单位入射归一。故限制至 \(P_0\) 的两 Hermitian 型必须有公共核向量，且在其余行上要有同一归一化。检验只用给定方向的**一种**实法向乘子和其外 Dirichlet 远幅，未使用 \(F\delta_d\) 或真实总场。

严格嵌套 N 时两壁 (3) 的压力项相同，由夹层 Dirichlet 模态平移通量的极化，见 [65](../audit-20261212/round-sixty-five-positive.md)。因此 (4) 还要求两壁加权 Gram 型的差在 \(P_0\) 上以同一 \(z\) 为核。一般 X 的 (3)–(4) 不需压力相消，也未假定隐藏口袋内两个场相等。

## 4　法向核上余量严格，且恰好找回缺失的旋度

这一步把 531、532 和上节连接，适用于单张任意固定原壁。对 \(q\in\ker T_d\)，取 531 的 \(W\)，令 \(B\) 为其三分量远幅。因此 \(g_q=d\cdot B\)。由 \(D_+\cdot W=0\) 及法向方程的虚部，
\[
  (\omega+d)\cdot B=0,\qquad g_q(d)=0,\qquad
                  \int_\Gamma c |q|^2=-\int_{S^2}|B|^2 .
\]
在 \(\omega\ne\pm d\) 处将 \(B\) 投影到实正交基的两方向 \(\omega-d,\ \omega\times d\)。第一投影的模方为 \(2|g_q|^2/r\)，于是
\[
 \boxed{\quad -H(q,q)=\int_{S^2}
      \frac{|(\omega\times d)\cdot B|^2}{1-(d\cdot\omega)^2}\ge0 .\quad}       \tag{5}
\]
这里 \(H\) 直接用本壁荷定义。等号当且仅当 \(q\in\mathbb C q_d\)。确实等号强制 \(B\) 平行于 \(\omega-d\)，故 \(D_-\times W\) 的远幅为零，Rellich 与 [4](../audit-20261212/round-four-cauchy.md) 给结论。反向由 (1) 或真实导数立即得出。若 \(Z=D_+s\) 如 531，则被积项还可写成
\[
            \frac{1+d\cdot\omega}{1-d\cdot\omega}|s^\infty|^2,
\]
由 \(ik(\omega-d)\times B=ik(\omega+d)s^\infty\) 取模得。积分有限直接来自 (5)。于是 532 的每一额外核方向严格负，任何把手上的非零周期也不能逃过 (5)。在固定壁和方向的有限维核中，负号形式在真荷线正交补上有严格间隙（若补为零则无需此说）。未得跨几何的统一间隙。

## 5　可直接下界的两种量

* 在 \(P_0\) 上可用多项式权 \(w_N=[1-(1-r/2)^N]/r\) 从下逼近 (3) 的 \(1/r\)。若任一壁以此代换后所得形式已经严格正定，则该固定对在该方向不匹配。误差有显式界。若 \(g(d)=0\) 且球面角距离 Lipschitz 常数为 \(M\)，则 \(|g|^2\le(\pi^2/2)M^2 r\)。所以两倍加权积分的余项至多 \(4\pi^3 M^2/(N+1)\)。在 531 的法向核内也可用上界核查严格负性。此处 \(N\) 可随壁变，且有真实方向外问题。
* 对任意试验壁荷 \(q\)，用 (1) 有
\[
 \frac{\operatorname{dist}(L_d q,\mathbb C G^*\delta_d)}{\|L_d\|}
 \ \le\ \operatorname{dist}(q,\mathbb C q_d)\
 \le\ \|L_d^{-1}\|\operatorname{dist}(L_d q,\mathbb C G^*\delta_d).
\]
在 \(g_q(d)=0\) 时，\(L_dq\) 无需有限部。若只要精确线判定，在 531 的标量方程之后加**一个实二次型等号** (5) 即足够。若只想获得便宜的否决，直接压到 (4)，不要求先过法向方程。

**限制。** 之前的真实低阶能流不能替代这个带极点的加权读数。未证明只测压缩式 (4) 可以排除全部假阳性，亦未证明在所有几何上不可能有真荷通过。核上正性消灭的是第二个核方向，不排斥真实法导本身。这是固定对可用的独立充分判据和单件伪核问题的闭合，原题未决。这里为纸笔推导，未做 Lean 整链或外审。

