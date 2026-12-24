# 第 1456 轮　用一张壁的有限个内部读数排除整个第二谱位

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [相位分类](vortices-1071.md) · [双壁起圈](build-1406.md) · [区间计算](certificate-1456.md) · [一般截面扰动](rough-1456.md)

## 一　单件条件和双壁结论

归一波数一，指定入射 \(p=e^{iz}\)。\(I\Subset O\) 为同轴实心旋转环，子午截面为光滑离轴 Jordan 盘。夹层内 v 为零迹复 Helmholtz 解，允许零解。取其绕轴平均，乘 \(\sqrt{\rho}\) 后在平面环域上满足
\[
               (-\Delta_{\rho,z}-1/(4\rho^2))V=V .
\]
只要求轴平均为零，或 1 位于这个 Dirichlet 算子的第一或第二谱位。谱位按从小到大含重计，第二根的任意重数均可，不限制非轴模。另一种可直接替代的假设是，所用壁上 V 的任一实投影的法导沿圈都不存在四个循环交替正负的点。

在两件中只指定一件 B，**可为内件，也可为外件**。设其子午截面是 \(Y(\theta)=(R+a\cos\theta,a\sin\theta)\) 所围的盘，取下表之一。a 允许在所列十进制中心的 \(10^{-22}\) 闭半径内。\(a_1=3.83170597020751231561444,\ a_2=7.01558666981561875353705\)，区间各含一个 \(J_1\) 零点。这里不用零点的次序。s 是内部读数的截面半径。

|R|a 中心|s|读数容差 \(\tau\)|
|---:|---|---:|---:|
|14|\(a_1\)|2|\(10^{-6}\)|
|14|\(a_2\)|3.64|\(10^{-8}\)|
|6|\(a_1\)|2|\(10^{-6}\)|

取外件 O 对入射 \(p+\mathcal H\mu\) 的真实总场 u，\(\mu\) 为任意球面有限复测度，\(\mathcal H\mu(X)=\int e^{i\omega\cdot X}\,d\mu(\omega)\)。以同一外件外法向定义
\[
                 \delta=\int_{\partial O}
                         |\partial_\nu v-\partial_\nu u|\,dS.
\]
**结论为**
\[
      \sqrt{1+s/R}\left(\|\mu\|_{\rm TV}+
                   \frac{\delta}{4\pi(a-s)}\right)>\tau.              \tag{1}
\]
因此另一件无论怎样选，均不能在上述谱位实现原题同测。真实混束根的辅助 TV 也有明确正下界。无须双倍共形环、谱隙、形导满秩、室模幅度界或到任一已有根的形变路径。若把圆壁换成相应闭实体的足够小 Hausdorff 邻域，还有不显式的正下界，详见[扰动稿](rough-1456.md)。

对第 1406 轮从圆环第二谱位出发、沿途轴室恰二重的真分支，谱位不变，因 Dirichlet 谱连续，若有其他根穿入 1 将有至少三重。平面起模 \(J_1(r)e^{i\theta}\) 对应的径向区间为前两正零点之间，在非零角阶中是最低二重。零角阶第一根严格低于它，第二根严格高于它。后者由乘 \(\sqrt r\) 后的一维 Dirichlet 下界 \(4\pi^2/(b-a)^2-1/(4a^2)>1\) 即得，这里 \(3<a<4,\,7<b<8\) 为这两个正零点。谱隙在充分大的有限轴距及起圈小变动下保持。这里不要求表中某张圆壁恰为真弧上的实际壁。

## 二　为什么一张壁就能限制对手

先绕轴平均 v、u、入射及压力，误差只减小。对壁 B，用 B 自身指向外的法向，记 v 的平均场的该方向导数为 \(q_B^{\rm ph}\)，取室一侧。在 B 内
\[
          S_B q_B^{\rm ph}=S_O q_O^{\rm ph},\qquad
          S_O\partial_{\nu_O}u_{\rm av}=p+(\mathcal H\mu)_{\rm av},
 \qquad S_B f(X)=\int_{\partial B}\frac{e^{i|X-Y|}}{4\pi |X-Y|}f(Y)\,dS_Y .
\]
前式对内壁由夹层 Green 恒等式，注意内端负号。后式将外件总场在实体内补零，加回外压的出射单层，便得到原入射，因面源抵消，整出射解为零。设 \(X_j=(R+s\cos t_j,s\sin t_j),\ t_j=2\pi j/48\)，方位取零，\(0\le j<48\)。这些点距外壁至少 \(a-s\)，故若 (1) 失败，下列各读数误差至多 \(\tau\)
\[
 \left|\sqrt{\rho_{X_j}/R}\,S_B q_B^{\rm ph}(X_j)-p_j\right|\le\tau,
                 \qquad p_j=\sqrt{\rho_{X_j}/R}\,e^{is\sin t_j}.     \tag{2}
\]

令 \(q(\theta)=a\sqrt{\rho_Y/R}\,q_B^{\rm ph}(Y(\theta))\)，以 \(\langle\cdot\rangle\) 表示对角的概率平均。式 (2) 左侧第一项在模号内恰为 \(\langle K_j q\rangle\)，其中
\[
 K_j(\theta)=\pi\sqrt{\rho_X\rho_Y}
    \left\langle e^{iD}/D\right\rangle_\varphi,\qquad
 D^2=|X-Y|_{\rm mer}^2+4\rho_X\rho_Y\sin^2(\varphi/2),\quad X=X_j . \tag{3}
\]
这里 mer 表示实子午距离，复化时按两坐标差的平方和延拓。

每个 \(H=\Re(e^{i\beta}q)\) 都不能有四个循环交替正负的点。给出不要求壁解析的证明。相应实室函数若非零，至多两个节点域。第二谱位若有三个，选两域的零延拓线性组合正交于首模，则 Rayleigh 商仍为第二根，于是为本征函数，但在第三域上为零，矛盾。各节点片可作零延拓，因为对正域先截掉函数值小于 \(\epsilon\) 的层，在该域内紧支，再按一阶范数趋回，负域同理。首模单号。若有四点，沿室内小法线即见交替符号，正负各须在室内连通。取一条简单弧在一相中接第一、第三点，端部沿法线延至壁。将另一壁填住，在球面上考虑所取壁的室侧 Jordan 盘。横弧分离其余两点的内领，违反另一相的连通性。内圈换法向或乘正半密度均不影响此论证。

## 三　变号限制给未知压力的全部 Fourier 尾一个先验界

设 \(p_n^q=\langle e^{in\theta}q\rangle\)，\(M=\max_{|n|\le1}|p_n^q|\)。对连续实 H，无上述四点当且仅当存在一个非零实仿射函数
\[
              l(\theta)=b_0+b_1\cos\theta+b_2\sin\theta
\]
使 \(lH\ge0\)。事实上若有两号，从一个正点切开圆周，所有负点在其首末之间夹不进任何正点。以两个端点间的弦及其定向取 l 即可。单号时也可取有一个二重零点的 l。归一化后总可用 \(l=\cos(\theta-\alpha)-c,\ |c|\le1\)。

令 \(h_n=\langle e^{in(\theta-\alpha)}H\rangle\)，初两项绝对值至多 M，因 H 是 q 的一个归一实投影。令 \(f_n\) 为 \(lH\) 的同样矩。则 \(|f_n|\le f_0\le2M\) 且
\[
               h_{n+1}=2c h_n-h_{n-1}+2f_n.
\]
以第二类 Chebyshev 多项式解递推，\(|U_j(c)|\le j+1\)，故 \(n\ge1\) 时
\[
 |h_n|\le (2n-1)M+4M\sum_{j=1}^{n-1}(n-j)=(2n^2-1)M.
\]
负阶由共轭。分别用实部、虚部，得到保守界
\[
                  |p_n^q|\le6\max(1,n^2) M.                       \tag{4}
\]
即使两变号点靠拢、压力绝对积分很大也有效。不使用未知正演逆的范数。

## 四　有限误差如何推出矛盾

试取复系数 \(X_{jn}\)，\(|n|\le k_0\)，此处 \(k_0\) 是整数截断阶。令
\[
 \begin{split}
 L&=\max_n\sum_j|X_{jn}|,\qquad P_n=\sum_j X_{jn}p_j,\\
 \varepsilon&=6\max_n\sum_{m\in\mathbb Z}\max(1,m^2)
          \left|\widehat{\sum_j X_{jn}K_j-e^{in\theta}}(m)\right|.
 \end{split}                                                       \tag{5}
\]
帽用负指数。由 (2)–(4)，若 \(\varepsilon<1\)，则
\[
 M\le H_*=\frac{\max_{|n|\le1}|P_n|+L\tau}{1-\varepsilon},\qquad
 |p_n^q-P_n|\le e_*=L\tau+\varepsilon H_*\quad(|n|\le k_0).          \tag{6}
\]
故对选定相位 \(\beta\)，H 的未移角矩由
\(h_n^*=(e^{i\beta}P_n+\overline{e^{i\beta}P_{-n}})/2\)
逼近，误差仍至多 \(e_*\)。

取 \(m_0=k_0-1\)，在角 \(u=2\pi i/120\) 取正权（允许孤立零点）
\[
       W_u(\theta)=\frac{(1+\cos(\theta-u))^{m_0}}
                        {\langle(1+\cos\theta)^{m_0}\rangle}.
\]
每阶系数为 \(e^{-inu}\binom{2m_0}{m_0+n}/\binom{2m_0}{m_0}\)，模至多一。构造三维实向量
\[
      b(u)=\langle W_u H(1,\cos\theta,\sin\theta)\rangle .
\]
用 \(h_n^*\) 代入得 \(b^*(u)\)，每坐标误差至多 \((2k_0-1)e_*\)。若有非零 l 使 \(lH\ge0\)，所有 b 必在同一过原点闭半空间。反之设有 \(\sigma>0\)，对六个向量 \(\pm\sigma e_j\) 都找到 \(b^*(u)\) 的凸组合，使每坐标误差小于 \(\sigma/100\)，且
\[
                   3((2k_0-1)e_*+\sigma/100)<\sigma .              \tag{7}
\]
取 l 系数中绝对值最大的一项，选相反方向的坐标向量，则相应 b 的凸组合与系数内积严格负。矛盾。[区间稿](certificate-1456.md)逐项证得 (5)–(7)。证毕。
