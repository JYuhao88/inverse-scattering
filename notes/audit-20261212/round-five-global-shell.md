# 第五轮　八重球壳在整个内壁形变下的定量谱刚性

[高重数的相对稠密定理](round-five-many.md) · [小片孤立](round-five-isolation.md) · [谱簇与约化法向算子](round-five-pressure.md)

## 1　主张和适用范围

沿用小片孤立的八重球壳，把长度乘以原波数，令 \(k=1\)。写
\[
 t=2\pi,\qquad b=a+t,\qquad u=ab,\qquad
 6u^2+45u+225-15t^2=0,\qquad a>0 .
\]
取 \(Q=\{a<|x|<b\}\)，令
\[
 Q_h=\{x=r\omega:\ a-h(\omega)<r<b,\ \omega\in S^2\}.
\]
\(h\) 为实光滑函数，可在**整个内壁**任意支撑。外球保持不动。内壁沿夹层外法向 \(n=-\omega\) 移动，故半径是 \(a-h\)。

**定量结论。** 原球壳的 Dirichlet 特征值 \(1\) 的完整重数为八。存在 \(c,\varepsilon>0\)，使每当 \(\|h\|_{H^{19}(S^2)}<\varepsilon\)，从这八个特征值延续得到的谱簇 \(\lambda_1(h),\ldots,\lambda_8(h)\) 满足
\[
 \boxed{\displaystyle
 \max_{1\le j\le8}|\lambda_j(h)-1|
 \ \ge\ c\,\|h\|_{H^{-1/2}(S^2)}^2 .}                           \tag{1}
\]
下标只在隔离谱簇内编号。若仍在频率 \(1\) 保持完整八重，必有 \(h=0\)。取 \(x'=x/b\) 回到外半径 \(1\) 的约定，内半径、波数和高度分别为 \(a/b,b,h/b\)，故原单位下也成立相应估计。

小片证明用支撑缩小压住有限个可能的低阶负项。此处证明二次型**在一阶谱约束的整个核上**有严格正下界，低阶也逐项处理，再把等谱条件推广为偏移量估计。结论允许整个内壁移动，仍固定外壁和频率。没有断言外壁也能自由移动时的孤立性，或允许八重特征值整体漂移时的孤立性。

## 2　交叉球壳和低阶径向系数

对次数 \(\ell\) 的球谐，径向函数乘以半径后，Dirichlet 算子化为
\[
 L_\ell=-\frac{d^2}{dr^2}+\frac{\ell(\ell+1)}{r^2},\qquad a<r<b .
\]
\(\ell=0\) 的第二个特征值为 \(1\)。令 \(j_\ell,y_\ell\) 为实球 Bessel 函数及第二类球 Bessel 函数。为便于直接复核，记
\[
 xj_\ell(x)=A_\ell(x)\sin x+B_\ell(x)\cos x,\quad
 xy_\ell(x)=-A_\ell(x)\cos x+B_\ell(x)\sin x,\quad
 v_\ell=(A_\ell,B_\ell).
\]
低阶式为
\[
 v_0=(1,0),\quad
 v_1=(1/x,-1),\quad v_2=(3/x^2-1,-3/x),\quad
 v_3=(15/x^3-6/x,1-15/x^2).
\]
这些式子由 \(v_{\ell+1}=(2\ell+1)v_\ell/x-v_{\ell-1}\) 得到，也可直接代入径向方程。由于 \(b-a=2\pi\)，内外两个端点的正余弦相同。故
\[
 ab\big[j_\ell(a)y_\ell(b)-y_\ell(a)j_\ell(b)\big]
       =\det(v_\ell(a),v_\ell(b)).
\]
取 \(\ell=3\)，右侧为 \(t(15t^2-45u-225-6u^2)/u^3\)，正好为零。于是 \(L_3\) 有特征值 \(1\)。由 \(L_3\ge L_0+12/b^2\) 知它是第一个特征值。径向问题的各序特征值随 \(\ell\) 严格增加，故其余次数均无该特征值。重数正好是 \(1+7\)。上面的正根唯一，由 \(6.28<t<6.29\) 在 \(a=0.70,0.71\) 代入异号，得
\[
 0.70<a<0.71,\qquad 4<u<5,\qquad a/b<1/9.                      \tag{2}
\]

记 \(V\) 为此八维实特征空间，\(\Sigma,\Gamma\) 为内、外壁。在 \(L^2(Q)\) 取正交归一实基 \(w=(w_0,\ldots,w_7)^T\)，依次对应常数角模态和三次球谐。内法向迹列为
\[
 r=\partial_n w|_\Sigma=(\rho_0,\rho_3Y_1,\ldots,\rho_3Y_7)^T,
 \qquad \sum_{j=1}^7Y_j^2=1 .
\]
此后向量 \(r\) 与微分方程中的径向坐标 \(r\) 由上下文区分。\(Y_j\) 为一组共同缩放的实正交三次球谐，平方和为常数来自旋转不变性。两项 \(\rho_0,\rho_3\) 均非零，因非平凡径向解不能有双零。置
\[
 S=\operatorname{diag}(-\rho_0^{-2},\rho_3^{-2} I_7),
 \qquad r^TSr=0 .                                               \tag{3}
\]

按[约化解的定义](round-five-pressure.md)，给定内值 \(f\)，令 \(Rf\) 在外壁为零、内壁为 \(f\)、正交于 \(V\)，且 \((-\Delta-1)Rf\in V\)。先抬升边值，再用约化 Dirichlet 逆处理 \(V^\perp\)，最后减掉 \(V\) 分量，即得唯一解。定义 \(N f=\partial_n Rf|_\Sigma\)。由 Green 式
\[
 (-\Delta-1)Rf=\sum_i w_i \int_\Sigma f r_i,\qquad
 \int_\Sigma g Nf=\int_Q(\nabla Rg\cdot\nabla Rf-Rg\,Rf).
\]
\(N\) 自伴，按球谐次数分离，在每一级 \(\mathcal H_\ell\) 上是一个实数 \(\nu_\ell\)。这里及下文 \(\mathcal H_\ell\) 是单位球面上的 \(\ell\) 次球谐空间。

当 \(\ell\notin\{0,3\}\) 时，无须投影修正。内值 \(1\)、外值 \(0\) 的径向因子正比于 \(j_\ell(r)y_\ell(b)-y_\ell(r)j_\ell(b)\)。由 \(j_\ell'=j_{\ell-1}-(\ell+1)j_\ell/r\) 及 \(y_\ell\) 同式，内壁取**负径向导数**，得
\[
 \nu_\ell=\frac{\ell+1}{a}-
 \frac{\det(v_{\ell-1}(a),v_\ell(b))}
      {\det(v_\ell(a),v_\ell(b))}\quad(\ell=1,2).
\]
特别是
\[
 \nu_1=\frac2a-\frac{u}{t}<\frac2a,\qquad
 \nu_2=\frac3a-\frac{u^2+3at}{3t(u+3)}>\frac3a-0.30 .           \tag{4}
\]
末项由 (2) 及 \(6.28<t<6.29\) 得到。以下不用 \(\nu_0,\nu_3\) 的数值。

## 3　所有 \(\ell\ge4\) 的显式上下界

记 \(\delta_\ell=\ell(\ell+1)-12\)。在零迹函数上有二次型不等式
\[
 L_\ell-1=L_3-1+\delta_\ell/r^2\ \ge\ \delta_\ell/r^2
\]
因为 \(L_3\) 的第一特征值正是 \(1\)。固定 \(\ell\ge4\)，令 \(z_i\) 分别解
\[
 L_\ell z_i=i z_i,\qquad z_i(a)=1,\quad z_i(b)=0,\qquad i=0,1 .
\]
这里 \(i\) 只是整数指标。\(z_1\) 是 Helmholtz 径向因子乘 \(r/a\)，故 \(\nu_\ell=1/a-z_1'(a)\)。静态解满足
\[
 z_0(r)=\frac{(a/r)^\ell-(a/b)^{2\ell+1}(r/a)^{\ell+1}}
                  {1-(a/b)^{2\ell+1}},\qquad
 0\le z_0(r)\le(a/r)^\ell .
\]
设 \(G_\ell=(L_\ell^{\rm Dir}-1)^{-1}\)，则 \(z_1-z_0=G_\ell z_0\)。用两径向方程作 Wronskian 积分，有
\[
 \begin{split}
 \nu_\ell
 &=1/a-z_0'(a)-\int_a^b z_0 z_1\,dr\\
 &=\frac{\ell+1}{a}+E_\ell-\int_a^b z_0^2\,dr
                         -\langle z_0,G_\ell z_0\rangle,\qquad
 E_\ell=\frac{(2\ell+1)(a/b)^{2\ell+1}}{a(1-(a/b)^{2\ell+1})}.
 \end{split}
\]
将上面的二次型下界用于 \(G_\ell z_0\)，再用加权 Cauchy 不等式，得
\[
 0\le \langle z_0,G_\ell z_0\rangle
 \le\frac{1}{\delta_\ell}\int_a^b r^2 z_0^2\,dr
 \le \frac{a^3}{\delta_\ell(2\ell-3)}.
\]
同时 \(\int_a^b z_0^2\,dr\le a/(2\ell-1)\)。由
\[
 \frac{a^2(2\ell-1)}{\delta_\ell(2\ell-3)}
 \le 0.71^2\frac7{40}<0.1
\]
得到对所有 \(\ell\ge4\) 成立的区间
\[
 \boxed{\displaystyle
 \frac{\ell+1}{a}-\frac{1.1a}{2\ell-1}\le \nu_\ell
                   \le\frac{\ell+1}{a}+E_\ell .}                \tag{5}
\]
\(\ell\ge5\) 时
\(a(2\ell+1)E_\ell\le (2\ell+1)^2/(9^{2\ell+1}-1)\le121/(9^{11}-1)<0.01\)。

## 4　约束核上无需缩片

定义
\[
 \mathcal H=\left\{h\in C^\infty(S^2;\mathbb R):
                       \int_\Sigma h\,rr^T\,dS=0\right\},\qquad
 K h=\sum_{j=1}^7Y_j N(Y_jh)-Nh .
\]
这里 \(\mathcal H\) 是下一节的一阶谱约束核。要证
\[
 \boxed{\displaystyle
 \langle h,K h\rangle_{S^2}\ \ge\ \frac1{4a}\|h\|_{H^{-1/2}(S^2)}^2
                 \quad(h\in\mathcal H) .}                        \tag{6}
\]
采用权 \((1+\ell(\ell+1))^s\) 定义 \(H^s\) 范数平方。

**哪些次数保留。** 内迹乘积张成的空间恰为
\[
 \mathcal H_0\oplus\mathcal H_2\oplus\mathcal H_3\oplus
                  \mathcal H_4\oplus\mathcal H_6 .
\]
常数和三次由常数模态及其交叉项给出。其余乘积是次数至多六的偶多项式。反过来，对任一单位向量 \(e\)，\(P_3(e\cdot\omega)\) 是三次球谐。它的平方在乘积空间中，而 Legendre 多项式恒等式为
\[
 P_3^2=\frac17P_0+\frac4{21}P_2+\frac{18}{77}P_4+\frac{100}{231}P_6.
\]
在 \(e\) 上依次与二、四、六次球谐配对，由加法公式取出每一级的全部分量。因此 \(\mathcal H\) 只保留 \(\ell=1,5\) 和所有 \(\ell\ge7\)。这一步需要整个内壁的模态乘积关系，不能只去掉常数项。

**角频权重。** \(K\) 与旋转交换，因为 \(N\) 与旋转交换，\(Y_j\) 在旋转下由同一正交矩阵混合。故 \(K\) 保持每一球谐次数，亦可由对旋转生成元求导并把平方相加得到。取 \(f\in\mathcal H_\ell\) 实值且单位范数，以 \(\Pi_s\) 记到 \(\mathcal H_s\) 的正交投影，令
\[
 p_s=\sum_{j=1}^7\|\Pi_s(Y_j f)\|_{L^2(S^2)}^2.
\]
有 \(\sum_s p_s=1\)。非零项须有 \(|\ell-3|\le s\le \ell+3\)，且 \(s\equiv\ell+3\pmod2\)。次数上界来自多项式乘积，两个下界由对三项积分轮换使用上界得到，奇偶性来自对跖变换。由于 \(\sum_j Y_j^2=1\)，有 \(\sum_jY_j\nabla Y_j=0\)，\(\sum_j|\nabla Y_j|^2=12\)，其中导数取单位球面度量。于是
\[
 \begin{split}
 \sum_s s(s+1)p_s
 &=\sum_j\|\nabla(Y_j f)\|_2^2=\ell(\ell+1)+12,\\
 \sum_s(s-\ell)p_s
 &=\frac{12-\sum_s(s-\ell)^2p_s}{2\ell+1}\ge\frac3{2\ell+1},\\
 \langle f,K f\rangle&=\sum_s p_s\nu_s-\nu_\ell .
 \end{split}                                                     \tag{7}
\]
特别地，所有保留的 \(\ell\) 及其对应的 \(s\) 均避开共振次数 \(0,3\)。

**逐级比较。** 若 \(\ell=1\)，只有 \(s=2,4\)。由 (4)、(5) 得 \(\langle f,K f\rangle\ge 1/a-0.30\)。若 \(\ell=5\)，只有 \(s=2,4,6,8\)，每项 \(\nu_s\ge(s+1)/a-0.30\)，所以
\[
 a(2\ell+1)\langle f,K f\rangle
 \ge3-0.30\cdot11a-0.01>1/2 .
\]
若 \(\ell\ge7\)，有 \(s\ge\ell-3\ge4\)。由 (5)、(7) 得
\[
 a(2\ell+1)\langle f,K f\rangle
 \ge3-1.1a^2\,\frac{2\ell+1}{2\ell-7}-0.01
 \ge3-1.1(0.71)^2\,\frac{15}{7}-0.01>1 .
\]
三种情形都给出 \(\langle f,K f\rangle\ge1/[2a(2\ell+1)]\)。用 \(2\ell+1\le2\sqrt{1+\ell(\ell+1)}\) 并对 \(\mathcal H\) 的各次数正交相加，就得到 (6)。光滑函数的球谐展开在各固定 Sobolev 范数中收敛，故求和合法。

## 5　从核上的正性得到任意形变的谱偏移下界

为了使 (1) 的误差估计对全部小高度统一，这里使用 Banach 空间中的谱簇矩阵。对 \(C^4(S^2)\) 的小实高度，取径向坐标变换
\[
 (r,\omega)\longmapsto (r-\chi(r)h(\omega),\omega)
\]
其中 \(\chi\) 在内壁邻域为 \(1\)，在外壁邻域为 \(0\)。以 Jacobian 平方根酉拉回到 \(L^2(Q)\)。拉回后的 Dirichlet 算子有固定定义域 \(H^2(Q)\cap H^1_0(Q)\)，作为从该域到 \(L^2(Q)\) 的有界算子对 \(C^4\) 小高度实解析。确实，其系数只涉及变换的有限阶导数及远离零的分母，二阶变换算子再对 Jacobian 权求导所需至多三阶。对包围 \(1\) 而不遇其他原谱的固定围道，预解式的 Neumann 级数给出解析的秩八谱投影。投影原基，实正交归一化，再推回物理域，记正交基为 \(w(h)\)，对应的实对称压缩矩阵为 \(T(h)\)。于是 \(T(0)=I_8\)，且
\[
 E(h):=\|T(h)-I_8\|_{\rm op}=\max_j|\lambda_j(h)-1|.
\]
这里 \(T\) 作为矩阵函数在 \(C^4\) 小球实解析，故有一致二阶 Taylor 余项 \(O(\|h\|_{C^4}^3)\)。

**一阶及二阶。** 固定任一光滑 \(h\)，沿直图 \(\tau h\) 在物理空间固定点求导。谱簇方程是 \(-\Delta w(\tau h)=T(\tau h)w(\tau h)\)。沿此光滑切片可由拉回后的椭圆估计在任意所需有限阶求导。内壁值的一阶、二阶导数满足
\[
 w'|_\Sigma=-hr,\qquad
 w''|_\Sigma=-2h\partial_n w'+(\operatorname{div}_\Sigma n) h^2 r .
\]
两者外壁值都为零。第二式直接微分移动边界的零值条件，并用 \(\partial_{nn}w=-(\operatorname{div}_\Sigma n)r\)。Green 配对给
\[
 T'[h]=-\int_\Sigma h rr^T\,dS ,
\]
故 \(\ker T'=\mathcal H\) 在光滑函数上成立。这里导数均在原点取。

对 \(h\in\mathcal H\)，有 \((-\Delta-1)w'=0\)，因此 \(w_i'=-R(hr_i)\) 模去 \(V\) 中一项。再有 \((-\Delta-1)w''=T''[h,h]w\)。与原基配对并用 \(S\) 收缩，曲率项因 (3) 逐点为零，\(w_i'\) 中的基变换项由 \(\int_\Sigma h rr^T=0\) 消去。于是
\[
 \operatorname{tr}(S T''[h,h])
 =2\int_\Sigma\sum_{i,j}S_{ij}h r_j N(hr_i)\,dS
 =2a^2\langle h,K h\rangle_{S^2}.                              \tag{8}
\]
推导只在原点要求一阶约束，没有假设存在预先调谐的等谱曲线。

**任意小高度。** 令 \(d=\|h\|_{C^4}\)，\(E=E(h)\)。由 Taylor 式 \(E=O(d)\) 且 \(\|T'[h]\|\le E+C d^2\)。在 \(T'\) 的像上选固定线性右逆 \(J\)，其值取在有限维光滑高度空间中。只需对像空间一组基选光滑原像，此处不要求满射到 \(\operatorname{Sym}_8\)。令
\[
 h_0=h-J(T'[h])\in\mathcal H,\qquad
 \|h-h_0\|_{C^4}\le C(E+d^2),\qquad \|h_0\|_{C^4}\le C d .
\]
由 (3)，对任意 \(h\) 都有 \(\operatorname{tr}(S T'[h])=0\)。在 \(\operatorname{tr}(S(T(h)-I_8))\) 的二阶 Taylor 式中用 \(h_0\) 替换二次项内的 \(h\)，有界双线性给误差 \(O(dE+d^3)\)。合并 (6)、(8) 及 \(|\operatorname{tr}(S(T(h)-I_8))|\le C E\)，得到
\[
 \|h_0\|_{H^{-1/2}}^2\le C(E+d^3),\qquad
 \|h\|_{H^{-1/2}}^2\le C'(E+d^3).
\]
第二式用修正项的范数平方 \(O(E^2+d^4)\)。最后在二维单位球面用 \(H^6\hookrightarrow C^4\) 及谱权插值，
\[
 d^3\le C\|h\|_{H^6}^3
     \le C\|h\|_{H^{-1/2}}^2\|h\|_{H^{19}},
 \qquad 6=\tfrac23(-\tfrac12)+\tfrac13\,19 .
\]
取 \(\varepsilon\) 足够小，使 \(C^4\) 范数落入 Taylor 估计的适用范围，同时将末项吸收到左边，即证 (1)。

## 6　书面补充　下界中的幂次和 Sobolev 阶都不能加强

本节不在下文的独立审稿范围内。固定第 1 节的几何与小邻域，只考察各向同性 Sobolev 范数的幂次下界。这里的最优性针对右端用来度量高度的范数和幂次，未涉及邻域所用的 \(H^{19}\) 正则性是否必要。

第 4 节的乘积空间维数是 \(35\)。由 (3) 及 \(T'\) 的公式，在实对称矩阵空间取 Frobenius 内积，有
\[
 \operatorname{im} T'=S^\perp,\qquad
 \dim\operatorname{Sym}_8=36 .
\]
令 \(f_\ell\) 为任意单位实球谐，次数 \(\ell\ge7\)。它在一阶核中。由 (7) 还有
\[
 \sum_s(s-\ell)p_s\le\frac{12}{2\ell+1}.
\]
结合 (5) 的上下界、\(|s-\ell|\le3\) 及 \(E_s\) 的指数衰减，可得
\[
 0<\langle f_\ell,Kf_\ell\rangle\le C/\ell .
\]
取光滑实函数 \(g_\ell\) 满足
\[
 T'[g_\ell]=-\Pi_{S^\perp} T''[f_\ell,f_\ell],
 \qquad h_\ell(\tau)=\tau f_\ell+\tfrac12\tau^2 g_\ell .
\]
这里 \(\Pi_{S^\perp}\) 是矩阵空间的正交投影。按 (8) 展开得
\[
 T(h_\ell(\tau))-I_8
 =\tau^2\frac{a^2\langle f_\ell,Kf_\ell\rangle}{\|S\|_F^2}S
      +O_\ell(|\tau|^3).
\]
因此即使固定 \(\ell\)，沿这条弧取 \(\tau\to0\) 也排除了把式 (1) 右端的平方换成任何小于二的正幂。

再假设右端可换成 \(c_s\|h\|_{H^s}^2\)，其中 \(s>-1/2,\ c_s>0\) 与高度无关。对每个固定的 \(\ell\) 先令 \(\tau\to0\)，上述高度自动进入 \(H^{19}\) 小邻域。两边除以 \(\tau^2\) 并取极限将给出
\[
 c_s (1+\ell(\ell+1))^s
 \le \frac{a^2\|S\|_{\rm op}}{\|S\|_F^2}\langle f_\ell,Kf_\ell\rangle
 \le C'/\ell .
\]
令 \(\ell\to\infty\) 即矛盾。这样的取极限次序无须对 \(g_\ell\) 或三阶余项假定一致界。

## 7　与原题的关系和验证边界

此处内壁法向迹乘积只有 \(1+5+7+9+13=35\) 维，恰少于 \(\dim\operatorname{Sym}_8=36\) 一维。奇多项式微分翻转关于原点的奇偶性，外壁法向迹保留模态的奇偶性。于是[高重数定理](round-five-many.md)中的奇阶对称压力矩阵只有 \(0\) 次和 \(3\) 次球谐之间的交叉块，张成维数至多 \(7\)。按 (1)，即使整个内壁都允许变形，固定外球及固定频率八重条件下的这个孤立点仍不能由满张成点逼近。

因此高重数相对稠密定理不能无条件推广到这里。这个例子没有构造两障碍物在同一平面波下的等远场，也没有从谱刚性推出一般障碍物唯一性。

第 1 至 5 节的整壁正性与定量谱偏移、以及本节的奇压力秩上界已获 Danus 独立 AI 审稿接受，见[事实 a9bdf884e17caff8](../../experiments/danus/signed-runs/round5-global-shell/a9bdf884e17caff8.md)、[审稿意见](../../experiments/danus/signed-runs/round5-global-shell/verification.json)和[回执 2529ca24fe5bd9e9](../../experiments/danus/signed-runs/round5-global-shell/receipt.json)。第 6 节为未送审补充。全文未经 Lean 内核验证。
