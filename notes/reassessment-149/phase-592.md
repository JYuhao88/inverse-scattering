# 第 592 轮　实漂移在无原子先验时的模长和相位

[411 整延拓](drift-411.md) · [586 第一实相](half-586.md) · [587 半空间估计](pole-587.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　无需有界先验的初始增长界

沿用 587 的内球和单位波数，\(d\) 为给定实单位向量。两条实荷的真实出射单层内值为 \(F_1=U_1+iA,\ F_2=U_2+iB\)，四个分量均为实函数。置
\[
              U=U_1+iU_2,\qquad W=A+iB,\qquad r=|x|.
\]
假设仅在该球有漂移实部
\[
 \Delta H=-4\partial_d f,\qquad
 H=|U|^2-|W|^2,\qquad f=\Re(\bar U W).                              \tag{1}
\]
两复列组合 \(U,W\) 都满足 \((\Delta+1)u=0\)。\(W\) 是正弦层的组合，写成球面概率面积 \(d\sigma\) 的平面波合成，密度 \(w\) 光滑。由原来的紧面荷和正弦核，任意固定阶有
\[
                       |\nabla^j W(x)|\le C_j/(1+r).
\]
也有与阶数无关的全导数张量范数上界 \(\|\nabla^j W\|\le\int|w|\,d\sigma\)，因为球上 \(\|\omega^{\otimes j}\|=1\)。

由 [411 §2](drift-411.md)，\(U\) 延为全空间 Helmholtz 解，(1) 在整个实空间成立。具体地，在内球对 (1) 施 \(((\Delta+2)/2)^j\)。对任一对同频解的乘积，此算子给两份同阶全导数的收缩。令 \(b_j=\|\nabla^j U\|\)，遂有
\[
       b_{j+1}^2-b_j^2\le C(1+b_{j+1}+b_j).
\]
按两数之和是否至少一分开可得 \(b_{j+1}\le b_j+C'\)。内球一点的 Taylor 级数整收敛，原解在该点解析，故得到延拓。以下不假定 \(U\) 有界，不假定任一列的角谱是测度。

取常数 \(C_0\) 使 \(H+C_0\ge1+|U|^2\)，记 \(m_y(s)=\int (H+C_0)(y+s\omega)\,d\sigma(\omega)\)。由散度定理
\[
           m_y'(s)=-4\int(d\cdot\omega)f(y+s\omega)\,d\sigma(\omega).
\]
故 \(|(\sqrt{m_0})'(s)|\le C/(1+s)\)，得到 \(\sqrt{m_0(s)}=O(\log(2+s))\)。还须从均值回到点值。对 \(r=|y|\ge2,\ 0<s<r/2\) 再用一次同式，得 \(|(\sqrt{m_y})'(s)|\le C/r\)。从任一这样的 \(s\) 积回零得 \(m_y(0)\le 2m_y(s)+C'\)。对 \(s\) 作半径 \(r/2\) 的球内平均，该球含于 \(B_{2r}(0)\)，两球体积比固定。用原点的球均值界即得
\[
                            |U(y)|\le C\log(2+|y|).                 \tag{2}
\]
因此 \(U\) 温和。用 \(e^{i\omega\cdot x}\) 作逆变换中的指数，吸收常数，可写 \(U(x)=\langle u(\omega),e^{i\omega\cdot x}\rangle\)，\(u\) 为球分布，配对双线性。确由 \((1-|\omega|^2)\widehat U=0\)，频侧光滑测试仅取其在球上的限制，因球附近零限制函数可除以 \(1-|\omega|^2\)。特别任一紧支光滑环境延拓 \(b\) 都给出
\[
  |\langle u,b|_{S^2}\rangle|
    \le C\int_{\mathbb R^3}|U(y)|\,|\widehat b(y)|\,dy,              \tag{3}
\]
此处 \(\widehat b(y)=\int e^{-iy\cdot\omega}b(\omega)\,d\omega\)。对 \(\bar u\) 用同式并可反转 \(y\)。

## 2　低频的两个小帽与模长一致收敛

结论是存在 \(C_*\ge0\)，使 \(r\ge2\) 时
\[
 \boxed{\quad |U|^2=C_*+O(r^{-1/2}),\qquad
 |\nabla |U|^2|=O(r^{-1}\log r),\qquad
 |\nabla^j |U|^2|=O_j(r^{-1})\quad(j\ge2).\quad}                    \tag{4}
\]
常数依赖这份固定解。特别地，球内平均平方与同心球面平均平方都收敛到 \(C_*\)。只要其中之一的上极限严格正，即有 \(C_*>0\)。

取实偶光滑环截断 \(\chi\)，支于 \(1/2\le|\xi|\le2\)，二进伸缩和在 \(\xi\ne0\) 为一。对二进数 \(\epsilon\) 记
\[
 m_\epsilon(\xi)=4i\frac{d\cdot\xi}{|\xi|^2}\chi(\xi/\epsilon),
 \qquad H_\epsilon=m_\epsilon(D)f,\qquad D=-i\nabla.
\]
由 (1)，\(H_\epsilon=\chi(D/\epsilon)H\)。频谱支于半径二的球，只需 \(\epsilon\le4\)。以下先用 (2)，再用第一次得到的有界性重做估计。

**小环 \(\epsilon\le r^{-1/2}\)。** 先取 \(\epsilon\) 小于绝对常数，且 \(r\epsilon^2\le1\)。因为 \(m_\epsilon(-\xi)=\overline{m_\epsilon(\xi)}\)，可先作用在 \(\bar U W\) 再取实部。对任意固定多重指标 \(\alpha\)，其 \(\partial_x^\alpha\) 导数是 \(\bar u\) 作用于以下球函数
\[
 b_x(\omega)=\int e^{i(\eta-\omega)\cdot x}
            (i(\eta-\omega))^\alpha m_\epsilon(\eta-\omega)
                         w(\eta)\,d\sigma(\eta).                    \tag{5}
\]
这里球分布与光滑密度的张量积可直接测试光滑核。置 \(X=1+r\epsilon\)，对 \(r>0\) 记
\(s(\omega)=\operatorname{dist}_{S^2}(\omega,\{\widehat x,-\widehat x\})\)。
在任意固定阶的球面坐标导数下，
\[
 |\partial_\omega^\beta b_x|
   \le C_{\alpha,\beta,N}\epsilon^{1+|\alpha|}X^{|\beta|}
                              (1+X s(\omega))^{-N}.                \tag{6}
\]
在 \(r=0\) 时把最后一项换为一。证明时选有限张球图，在每张图上取依赖 \(\omega\) 的光滑切平面正交标架 \(E_\omega:\mathbb R^2\to\omega^\perp\)。积分仅用
\[
 \eta=\sqrt{1-\epsilon^2|z|^2}\,\omega+\epsilon E_\omega z
\]
中 \(z\) 落在固定紧环的部分。面积给 \(\epsilon^2/(4\pi\sqrt{1-\epsilon^2|z|^2})\)，乘子给 \(\epsilon^{-1}\) 乘一致光滑因子，导数符号另给 \(\epsilon^{|\alpha|}\)。相位中的
\((\sqrt{1-\epsilon^2|z|^2}-1)\omega\cdot x\)
连同任意固定阶 \(z,\omega\) 导数都为 \(O(r\epsilon^2)\)，故可放入光滑振幅。剩余指数为 \(e^{i\epsilon(E_\omega^t x)\cdot z}\)。对 \(\omega\) 先微分，每阶至多损失 \(X\)，再用 \(z\) 的 Fourier 衰减。因 \(|E_\omega^t x|=r\sin s(\omega)\)，得 (6)。

把 \(b_x\) 在环境频率 \(p\in\mathbb R^3\) 上延为
\[
       b(p)=\zeta(X(|p|-1))\,b_x(p/|p|),
 \qquad \zeta\in C_c^\infty((-1/2,1/2)),\quad \zeta(0)=1 .
\]
厚度为 \(O(X^{-1})\)，(6) 的两小帽权的总面积为 \(O(X^{-2})\)。故任意固定阶有
\[
       \|\nabla^j b\|_1\le C_{\alpha,j}\epsilon^{1+|\alpha|}X^{j-3},
 \qquad
       |\widehat b(y)|\le C_{\alpha,N}\epsilon^{1+|\alpha|}X^{-3}
                                               (1+|y|/X)^{-N}.
\]
后一式按 \(|y|\le X\) 与其余部分分别用零阶及分部积分。代入 (3) 得到
\[
              |\partial^\alpha H_\epsilon(x)|
                 \le C_\alpha\epsilon^{1+|\alpha|}\log(2+X).        \tag{7}
\]
若 \(U\) 已有界，右端对数可去掉。这里环境延拓随 \(x,\epsilon\) 选择，(5) 已先在原球上计算完空间导数，无需对该延拓作空间微分。

**较大环 \(r^{-1/2}\le\epsilon\le4\)。** 只考虑充分大的 \(r\)。由 (2) 有 \(|f(x)|\le C\log(2+r)/(1+r)\)。对应核及其 \(\alpha\) 阶导数的界为 \(C_{\alpha,N}\epsilon^{2+|\alpha|}(1+\epsilon|y|)^{-N}\)。卷积在 \(|y|\le r/2\) 用 \(f(x-y)\) 的远区界，在外侧用有界性及 \(\epsilon r\ge\sqrt r\) 的任意次尾界，得到
\[
              |\partial^\alpha H_\epsilon(x)|
                 \le C_\alpha\epsilon^{|\alpha|-1}r^{-1}\log(2+r). \tag{8}
\]
若 \(U\) 已有界，此处的对数也可去掉。

**求和与零频。** 由 (7)，\(\sum H_\epsilon\) 在每个紧集连同固定阶导数收敛。对充分大 \(r\)，(7)、(8) 给所有部分和统一的 \(O(r^{-1/2}\log(2+r))\) 界，因此也在温和分布意义下收敛。和与 \(H\) 的差只支在频率零，即空间多项式。由 (2) 只能是常数 \(C_*\)。因 \(|W|=O(r^{-1})\)，得 \(|U|^2\to C_*\ge0\)，特别 \(U\) 有界。现在去掉 (7)、(8) 中的对数重求和。小环的 \(j\) 阶导数之和为 \(O(r^{-(1+j)/2})\)。较大环按 \(j=0,1,\ge2\) 分别为 \(O(r^{-1/2}),O(r^{-1}\log r),O_j(r^{-1})\)。加回 \(|W|^2\) 便是 (4)。

## 3　正平均平方时外球相位梯度的唯一极限

以下设 \(C_*>0\)。在充分大球外写 \(U=\rho e^{i\phi}\)，\(\rho=|U|\) 有正下界。外球域在三维单连通，故有单值光滑实相位 \(\phi\)。由 (4) 和 Helmholtz 内估计，\(\rho,\nabla\phi\) 及其各固定阶导数有界，且
\[
    \operatorname{div}(\rho^2\nabla\phi)=0,\qquad
               \Delta\rho=\rho(|\nabla\phi|^2-1).
\]
断言存在一个固定实单位向量 \(e\)，使
\[
               \nabla\phi=e+O(r^{-1/2}\log r).                     \tag{9}
\]
这一步尚未识别 \(e\) 与给定 \(d\) 之间的关系。

令 \(\Phi\) 是把 \(\phi\) 乘外截断、向内补零得到的全空间光滑函数。在全空间有
\[
        \Delta\Phi=\operatorname{div} b+h,\qquad
        b=(1-|U|^2/C_*)\nabla\Phi,\qquad h\in C_c^\infty .
\]
由 (4)，\(|b|+|\nabla b|\le C(1+r)^{-1/2}\)。取 \(\Gamma(x)=-1/(4\pi|x|)\)，\(\Delta\Gamma=\delta_0\)。定义
\[
         Y_i=(\partial_i\Gamma)*h+
                   \sum_j(\partial_i\partial_j\Gamma)*b_j .
\]
二阶核取分布导数，含 \(\delta_{ij}\delta_0/3\)，其余为球均值零的 \(O(|x|^{-3})\) 主值核。该分解由挖去小球分部积分直接得到。卷积在单位球内减去 \(b_j(x)\)，其余在无穷端绝对收敛。用紧截断 \(b\) 后取极限，核尾在局部一致趋零，故 \(\Delta Y_i=\partial_i(\operatorname{div} b+h)\) 在分布意义下成立。

当 \(r=|x|\) 充分大，单位球内用 \(\nabla b\) 的界，给 \(O(r^{-1/2})\)。对卷积变量 \(y\) 在 \(1\le|y|\le r/2\) 用 \(|b(x-y)|\le Cr^{-1/2}\)，给 \(O(r^{-1/2}\log r)\)。在 \(r/2<|y|\le2r\) 用
\(Cr^{-3}\int_{|z|\le3r}(1+|z|)^{-1/2}dz=O(r^{-1/2})\)，更远处直接积分 \(|y|^{-7/2}\)。点质量项和紧源一阶势也符合该界。于是 \(\nabla\Phi-Y\) 为有界整调和向量，等于某个常向量 \(e\)。由 (4) 的二阶界及 \(\rho\) 正下界，\(\Delta\rho\to0\)，故 \(|e|=1\)。这证明 (9)，进而
\[
          \phi-e\cdot x=O(\sqrt r\log r),\qquad
          \nabla(e^{-ie\cdot x}U)=O(r^{-1/2}\log r).
\]
第一式沿实射线从固定球面积分即可。单凭这两个界尚不能把相位余项替成常数。

## 4　移频球上消去慢变系数

设 \(C_*>0\)，记
\[
 T=e^{-ie\cdot x}U,\qquad Y=e^{-ie\cdot x}W,\qquad
 \Sigma=S^2-e .
\]
两者频谱都在 \(\Sigma\)，\(|T|\) 在远处有严格正下界，且
\[
    \nabla T=O((1+r)^{-\alpha}),\qquad Y=O((1+r)^{-1})             \tag{10}
\]
对某个 \(0<\alpha<1\) 成立。前面给出的界可取 \(\alpha=1/3\)。以下证明不积分相位梯度，直接消去 \(T\) 本身。

记 \(\mathcal P_b\) 为对任一 \(\chi\in C_c^\infty(\mathbb R^3\setminus\{0\})\) 有
\(\chi(D)T=O_\chi((1+r)^{-b})\)。由卷积核零均值和 (10)，\(\mathcal P_\alpha\) 成立。我们证明每当 \(\mathcal P_b\) 成立，\(0<b\le1\)，就有
\[
 \begin{split}
  \chi(D)(\Delta T+2\partial_d Y)&=O_\chi((1+r)^{-b-\alpha}),\\
  &\mathcal P_{\min(1,b+\alpha)}\text{ 成立}.                       \tag{11}
 \end{split}
\]
证明第一行只需考虑同时避开 \(-\Sigma\) 的 \(\chi\)，因为两移频球只在零点相交，乘子只需在 \(\Sigma\) 附近保持原值。

固定求值点 \(x\)，记 \(\tau(y)=T(y)-T(x)\)。将
\[
       \Delta(|T|^2-|Y|^2)+2\partial_d(\bar T Y+T\bar Y)=0
\]
用 \(\chi(D)\) 作用并在 \(x\) 处取值。展开 \(T(y)=T(x)+\tau(y)\)，共轭的一次项因支撑被消去，常数项消失，剩
\[
 \bar T(x)\,\big[\chi(D)(\Delta T+2\partial_dY)\big] (x)
  =-[\chi(D)\{\Delta(|\tau|^2-|Y|^2)
                  +2\partial_d(\bar\tau Y+\tau\bar Y)\}] (x).        \tag{12}
\]
右边导数全放到 Schwartz 核上。写 \(\langle x\rangle=1+|x|\)。当 \(|y-x|\le\langle x\rangle/2\) 且 \(r\) 大时，\(|\tau(y)|\le C|y-x|\langle x\rangle^{-\alpha}\)，外侧用全局有界性。涉及 \(Y\) 的项遂为 \(O(\langle x\rangle^{-1-\alpha})\)。

为估计 \(|\tau|^2\)，取实偶低频截断 \(\psi\)，在原点附近为一，支撑球的两倍仍不交 \(\operatorname{supp}\chi\)。写 \(\tau=\tau_0+\tau_1\)，其中
\(\tau_1=(1-\psi(D))T\)，\(\tau_0=\psi(D)T-T(x)\)。由紧谱性及 \(\mathcal P_b\)，\(\tau_1(y)=O(\langle y\rangle^{-b})\)。\(|\tau_0|^2\) 部分严格消失，其余可写成 \(2\Re(\bar\tau\tau_1)-|\tau_1|^2\)。当 \(b\ge\alpha\) 后者也有需要的界。当 \(b<\alpha\) 时直接使用已知的 \(\mathcal P_\alpha\)。相同卷积估计给 \(O(\langle x\rangle^{-b-\alpha})\)。在 (12) 除掉 \(\bar T(x)\) 即得第一行。第二行只需在远离零处除以 \(-|\xi|^2\)，并用 \(\chi(D)Y=O(\langle x\rangle^{-1})\)。这证明 (11)。

有限次迭代得到 \(\mathcal P_1\)，再应用一次，得到每个离零截断下
\[
            \chi(D)(\Delta T+2\partial_dY)=O(r^{-1-\alpha}).
\]
该函数在 \(B_R\) 的二范数平方为 \(o(R)\)。由 [586 §3](half-586.md) 的球管磨光估计，移频球上的这份分布为零。特别无需先假设 \(T\) 自己有极限。

## 5　完整二分定理

由 §4，在 \(\omega\ne e\) 时
\[
       \widehat U(\omega)=i\frac{d\cdot\omega-d\cdot e}{1-e\cdot\omega}
                                     w(\omega)\,d\sigma(\omega).
\]
式中用 \(\Delta T\) 的球上乘子 \(-2(1-e\cdot\omega)\)，分布情形也成立。右侧在极点至多为一阶可积奇性。减去这份全球密度波后，余项是多项式乘 \(e^{ie\cdot x}\)，由 \(U\) 有界知多项式为常数 \(\lambda\)。一范数密度波在无穷远趋零，故 \(|\lambda|^2=C_*>0\)。此时 [587 §§4–5](pole-587.md) 的线性部分已严格为零，直径处的二次卷积照用，得到 \(e=\pm d\)。等价地，现在也可以直接引用 587 的渐近平面版本。特别，若正弦谱为零，两层都不辐射而内值却组成不消失的平面波，与整壁零迹冲突。

**结论。** 在同一真实原件的一内球上，任给两条实荷，只查 (1)。令 \(C\) 为 [590](radial-590.md) 的球谐极限，等于本篇 \(C_*\)。恰有下列两种可能。

1. \(C=0\)。两列实部与虚部都由球谐系数按 \(B^{l+1}/l!\) 衰减的密度合成。这时全部趋零，不能给出纯行波。
2. \(C>0\)。有同一符号 \(\sigma=\pm1\) 及 \(|\xi|^2=C\) 使
\[
               F_1+i\sigma F_2=\xi e^{id\cdot x}.
\]
若 \(e=d\) 取 \(\xi=\lambda\)，若 \(e=-d\) 取 \(\xi=\bar\lambda\)。两列实部的谱均为一个反足原子对加真实正弦层校正。没有预设方向、角谱类型、有界性、第一实相或虚漂移方程。

两分支的划分没有断言非零多列的第一支确实存在。零荷在第一支，单件上取某束的真实法导两实列在第二支。对 [411](drift-411.md) 所用完整装配的秩至多二正半定矩阵，正支与指定真同测等价，因此 [590 重审](strategy-590.md) 中的秩二判别已降为等价命题。秩一可补零列应用，正支不可能，因为一条实荷的虚部衰减。任意秩的径向二分仍成立，外球相位论证只用于至多两实列。

## 6　与位移惯性的直接连接

在 [589](inertia-589.md) 的正距严格嵌套、同一夹层实基 \(u,v\) 上设实漂移成立。只取 \(B_{u,v}\) 的纯平移芽。若 \(C=0\)，由 589 式 (3) 取零参考入射，\(F\) 在 \(O\) 内等于上述整延拓，故 \(K_w\) 的位移芽是光滑球密度波。实部 \(B_{u,v}\) 对应实偶光滑密度，积分为 \(B_{u,v}(0)=0\)。它或者为零，或者在两个开片上分别严格正和严格负。在任意小位移开球，后一情形的正负指数都无穷。确实在正开片及反足内可放任意多对互不相交的小帽，取相应实偶连续峰，通过 589 §2 的实系数指数和稠密性作一致逼近，得到任意维严格正子空间。负号同理。

若 \(C>0\)，经变号和共同缩放后，589 的惯性为两正、无限负。因此在已有 (1) 的同一平面上，**无序的两惯性指数中有一个严格正且有限，当且仅当取得真束**，该有限数只能是二。不需要全套核等式，不用给第二相余项任何谱假设。不能把任意有限点矩阵的惯性当作开球指数。

本篇为纸笔推导。前半由独立 AI 推导和复核，587 的代数部分已有单独核验。尚缺由两壁几何强迫该有限指数不出现的证明。
