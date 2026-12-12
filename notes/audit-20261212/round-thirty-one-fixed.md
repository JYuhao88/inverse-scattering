# 第三十一轮　固定解析单壁上的真实平面波陷获

[双壁构造](round-thirty-one-attack.md)允许内体通道逐次收窄。本文把通道和解析边界固定，保留真实平面波，考察一壁外流体的局部质量。第 1 至 4 节给出基本定理，第 5 节把方向和两个标准实相同时固定。

## 1　量词

在 \(\mathbb R^3\) 取
\[
 D_0=\{1<r=|x|<2:(r-1)(2-r)(1-x_3/r)>10^{-4}\},\quad
 X_0=\mathbb R^3\setminus\overline D_0,\quad B_0=X_0\cap\{r<3\}.
\]
定义函数唯一正值临界点为南极轴上 \(r=3/2\) 的最大点，故边界紧且实解析。非空实体径向截面是南极帽，径向指标落在同一区间，实体连通，北极通道使外域连通。

令 \(U^0_{k,d}=\exp(ikd\cdot x)+s\) 为声软物理总场，\(d\) 为实单位向量，\(s\) 满足 Sommerfeld 出射条件。\(A_D[v]\) 为以 \(v|_{\partial D}\) 为迹的出射解在 \(\exp(ikr)/r\) 规范下的远场。任意复系数常系数微分多项式 \(P\) 的球面符号记为 \(p(\omega)=P(ik\omega)\)。

存在 \(c>0,\ k_m\asymp m\) 使下述两种结论成立。

* 对某个实方向 \(d_m\)，\(V_m=\Re U^0_{k_m,d_m}\) 或 \(\Im U^0_{k_m,d_m}\) 满足 \(\|V_m\|_{L^2(B_0)}\ge e^{c k_m}\)。令 \(w=V_m/\|V_m\|_{L^2(B_0)}\)，则
\[
                \|A_{D_0}[Pw]\|_{L^2(S^2)}
                \le e^{-c k_m}\|p\|_{L^\infty(S^2)}                  \tag{1}
\]
对任意有限阶同时成立。
* 同一频率另有单位 \(L^2(S^2)\) 光滑密度的 Herglotz 入射，散射非零。总场的实部和虚部在 \(B_0\) 上正交等范，范数均至少 \(e^{c k_m}\)，其张成空间中每个实单位向量都满足 (1)。

**证据边界。** [初稿核验 3dde1c39e09ac934](../../experiments/danus/signed-runs/round31-fixed/original/verification.json)因审稿端不能独立查验 Dalla Riva、Luzzini、Musolino 的 Theorems 4.1、4.3 退回。[修订稿](../../experiments/danus/signed-runs/round31-fixed/proposal.json)改用下文的球面截断和 Fredholm 论证，不再依赖该引用。前四节对应 [Danus 事实 1cc3efa01013b6d9](../../experiments/danus/signed-runs/round31-fixed/1cc3efa01013b6d9.md)，[独立核验 9130c01cfd4850d4](../../experiments/danus/signed-runs/round31-fixed/verification.json) 通过。本文未做 PDE 的 Lean 验证。

## 2　方位势垒与准模

取 \(T=X_0\cap\{r<3/2\}\)，\(\rho=\sqrt{x_1^2+x_2^2}\)，\(\phi\) 为方位角。在实 \(\cos(m\phi)\) 扇区取 \(H_0^1(T)\) 的质量归一首特征函数 \(u_m\)。紧嵌入给出存在性，旋转和反射对称性保证其满足全空间弱方程。角向积分的能量项为 \(\int(m^2/\rho^2)|u_m|^2\)，在 \(r<1,\rho>1/2\) 内取固定子午面测试函数乘 \(\cos(m\phi)\)，得大 \(m\) 时
\[
                         4m^2/9\le\lambda_m\le 5m^2 .
\]
在 \(T\) 中 \(r>1.3\) 时，\(\rho^2\le4.5\cdot10^{-4}/0.21<1/64\)。令 \(a=m(r-1.3)_+\)，代入弱测试 \(e^{2a}u_m\)，有
\[
 \int|\nabla(e^a u_m)|^2
 =\int(\lambda_m+|\nabla a|^2)|e^a u_m|^2\le6m^2\int|e^a u_m|^2.
\]
左端至少为 \(64m^2\int_{r>1.3}|e^a u_m|^2\)。故加权 \(L^2\) 范数一致有界，加权 \(H^1\) 范数为 \(O(m)\)。取光滑径向截断，在 \(r\le1.4\) 为一，在 \(r\ge1.45\) 为零，零延拓并重新归一化得 \(f_m\)。远离人工截面处有局部 Dirichlet 正则性，\(f_m\) 属外域 Dirichlet 算子 \(H=-\Delta\) 的定义域。截断交换子只用到 \(a\ge m/10\) 区域的函数和一阶导数，故
\[
 \|(H-\lambda_m)f_m\|_2\le C m e^{-m/10}\le e^{-m/12}.
\]
于是 \(f_m\) 的标量谱测度在
\(J_m=[\lambda_m-e^{-m/20},\lambda_m+e^{-m/20}]\) 中质量为 \(1-o(1)\)。

## 3　由局部谱测度得到真实单束平面波

对紧支于闭外域的光滑实 \(f\)，在 \(\lambda=k^2>0\) 处有
\[
 \frac{d\langle E_\lambda f,f\rangle}{d\lambda}=
 \frac{k}{16\pi^3}\int_{S^2}
            \left|\int_{X_0} f(x) U^0_{k,d}(x)\,dx\right|^2dS_d.      \tag{2}
\]

取半径 \(R\) 的球包住实体和源。在截球内零内迹 \(H^1\) 空间，求解右端 \(\int f\bar v\) 的变分方程，型为
\[
 \int \big(\nabla Y\cdot\nabla\bar v-z^2Y\bar v\big)
       -\langle T_z\gamma Y,\gamma v\rangle,\qquad
 T_z|_l=z h_l'(zR)/h_l(zR).
\]
\(\gamma\) 取球迹，\(h_l\) 为第一类球 Hankel 函数。对每个实 \(k>0\) 的小复邻域有
\(T_z|_l=-(l+1)/R+O(1/l)\) 一致成立。确实，将
\(-i(2l-1)!!\,w^{-l-1} e^{iw}\) 提出后，\(h_l(w)\) 的剩余有限和为
\[
 \sum_{j=0}^l\frac{(-iw)^j}{j!}\prod_{u=0}^{j-1}\frac{2(l-u)}{2l-u}.
\]
乘积与一之差至多 \(j^2/l\)。与 \(e^{-iw}\) 比较，再用
\(h_l'=h_{l-1}-(l+1)h_l/w\) 即得一致估计。大阶分母不会为零，有限余项由实 Wronskian 和缩小邻域处理。

与静态乘子的差从 \(H^{1/2}\) 至 \(H^{-1/2}\) 紧且依 \(z\) 范数连续。静态型由内壁零迹强制，体项扰动紧。在实 \(k>0\) 时，各出射乘子虚部严格正。齐次解取虚部得到球上零迹，再得零法导，延拓唯一性给解为零。因此 Fredholm 逆在 \(k\) 邻域连续。上半平面中 \(L^2\) 预解算子的截球限制满足该型，球外只留衰减支。实 \(k\) 时出射自由卷积加 Dirichlet 校正也满足该型。故标量预解函数上边界值连续，在紧正频段对固定 \(f\) 局部一致。谱定理给其虚部除以 \(\pi\) 为标量谱测度的 Poisson 卷积，测试紧支连续函数即得极限密度。

对 \(Y=(H-\lambda-i0)^{-1}f\)，Green 公式给
\[
 \Im\int\bar f Y=k\|Y^\infty\|_2^2,\qquad
 4\pi Y^\infty(\xi)=\int f U^0_{k,-\xi}.
\]
后一式用双线性 Green 配对，出射对出射部分为零，余下负向平面波项即外部表示式。两式给出 (2)。对 \(J_m\) 平均，存在 \(k_m^2\in J_m\)，使
\[
 g_m(d)=\int f_m U^0_{k_m,d},\qquad
 \|g_m\|_2\ge C m^{-1/2} e^{m/40}.
\]
故某个真实方向有 \(|g_m(d_m)|\ge\|g_m\|_2/\sqrt{4\pi}\)。总场局部范数 \(M=\|U^0_{k_m,d_m}\|_{L^2(B_0)}\) 至少指数大，较大实相的范数至少 \(M/\sqrt2\)。

## 4　辅助出射和两类入射

对任意实 \(d\) 记 \(U=U^0_{k,d}\)，\(M=\|U\|_{L^2(B_0)}\)，\(q=\partial_\nu U\)，\(A=s^\infty\)。法向 \(\nu\) 指向流体。选取固定光滑向量场 \(V\) 在壁上等于 \(\nu\)，支于 \(r<5/2\)。对
\[
  2\Re(\nabla U\,\overline{V\cdot\nabla U})
        -V(|\nabla U|^2-k^2|U|^2)
\]
用散度定理，流体外法向通量为 \(-|q|^2\)。散度由 \(C(|\nabla U|^2+k^2|U|^2)\) 控制。用固定截断平方乘 \(\bar U\) 测试原方程，得
\(\|q\|_2\le C(1+k) M\)。另一方面
\[
 k\|A\|_2^2=\Im\int_{\partial D_0}\bar s\,\partial_\nu s
       \le C\|q\|_2,
\]
因为纯平面波的边界通量积分为零。因此 \(k\ge1\) 时有 \(\|A\|_2\le C\sqrt M\)。

\(PU-p(d)U\) 出射，给 \(A_{D_0}[PU]=(p-p(d))A\)。对共轭场先作 \(P\bar U-p(-d)\bar U\)，余下纯入射球波的振幅为
\((p(-\omega)-p(-d))\bar A(\omega)\)。减去有同一入射振幅的 Herglotz 物理总场，所得出射解的迹仍为 \(P\bar U\)。零迹总场入、出球波振幅等范，故
\[
 \max\{\|A_{D_0}[PU]\|_2,\|A_{D_0}[P\bar U]\|_2\}
             \le2\|A\|_2\|p\|_\infty.
\]
微分出射系数公式可直接由紧壁表示式逐阶求导。上界与阶数无关，较大实相归一化后得 \(C M^{-1/2}\|p\|_\infty\)，证得 (1)。

另取 \(h=\bar g_m/\|g_m\|_2\)。Herglotz 总场实部 \(W=\Re U_h\) 满足 \(\int f_m W=\|g_m\|_2\)。共轭互换球波入、出振幅，二者等范，故实部也可由范数不超过一的光滑密度实现。旋转及反射对称性给 \(g_m,W\) 为 \(\cos(m\phi)\) 扇区。旋转 \(\pi/(2m)\) 得正弦伙伴 \(W'\)。两场及其密度分别正交等范。若 \(W\) 不散射，则由入射密度有界推出局部质量有界，矛盾。\(W+iW'\) 因角向正交也散射非零，所需密度非零且范数至多 \(\sqrt2\)。将密度归一即得第二种入射。任一实单位组合所需密度范数不超过 \(1/\|g_m\|_2\)，用[双壁稿第 5 节](round-thirty-one-attack.md)的 \(8\pi/k\) 界即得全阶估计。这一步组合了不同实方向，不能替换为一束平面波。

## 5　固定方向及标准两实相

本节单独对应 [Danus 事实 2306f6cd3e7470d2](../../experiments/danus/signed-runs/round31-direction/2306f6cd3e7470d2.md)，[独立核验 08d8f7275f60be50](../../experiments/danus/signed-runs/round31-direction/verification.json) 通过。

令 \(D=D_0+e_1,\ B=B_0+e_1\)，整列使用同一个平移。给定任意可数相位集 \(\Gamma\)，例如 \(0,\pi/2\)，存在正面积的一组固定实方向 \(d\)。对每个这样的 \(d\)，有一条无穷子列，对每个 \(\gamma\in\Gamma\) 最终都有
\[
 \|V\|_{L^2(B)}\ge e^{c k_m},\quad
 \|A_D[P(V/\|V\|_{L^2(B)})]\|_2\le e^{-c k_m}\|p\|_\infty,
 \qquad V=\Re(e^{i\gamma} U_{k_m,d}).
\]
子列对各相位相同，开始成立的下标可依赖相位。对同一方向和子列，所有可能例外相位组成的集合 Hausdorff 维数至多零。

**方向的面积。** 记未平移时 \(M(d)=\|U^0_{k,d}\|_{L^2(B_0)}\)。由第 3 节，在 \(k=k_m\) 有 \(M_*=\max_d M(d)\ge e^{a k}\)，\(a>0\)。取固定光滑截断 \(\chi\) 在壁附近为零，大球外为一，写 \(P_d=e^{ikd\cdot x}\) 和出射零迹逆 \(R_+(k)\)。有
\[
 U^0_{k,d}=\chi P_d+R_+(k)\big((\Delta\chi)P_d+2\nabla\chi\cdot\nabla P_d\big).
\]
由[第二十四轮面积估计](round-twenty-four-area.md)使用的 [Burq 1996 定理 1 式 (1.3)](https://www.numdam.org/item/10.5802/jedp.500.pdf)，固定大球上的截断预解算子范数至多 \(C e^{Ck}\)。这里只需在两个截断都为一的固定壁邻域内选择 \(\nabla\chi\) 的支集。由其上的估计和局部零迹椭圆估计控制物理法导，再以出射单层势的局部平方可积核延至 \(B_0\)。这也解释了为何不需扩大 Burq 的原始截断。对复方向，先沿 \(d(t)\) 用同一紧支右端得到近壁全纯场和法导，再用实参数上的单层势表示与恒等定理延拓到 \(B_0\)。在固定复条带内，入射及固定阶导数至多指数增长，所以这一延拓仍有指数上界。

取最大点 \(d_*\) 和 \(v=U^0_{k,d_*}/M_*\)。沿任意单位切向 \(u\) 作复大圆 \(d(t)=d_*\cos t+u\sin t\)。令
\(g(t)=\int_{B_0}\bar v U^0_{k,d(t)}/M_*\)。有 \(g(0)=1\)，实轴上模不超过一，\(|\Im t|\le1\) 时模不超过 \(e^{C_0 k}\)。三线定理给 \(|g(t)|\le e^{C_0 k|\Im t|}\)。故 \(F(t)=e^{iC_0kt}g(t)\) 在上条带 \(0\le\Im t\le1\) 模不超过一，而在 \(|t|\le1/k\) 模不超过 \(e^{2C_0}\)。Cauchy 估计给固定小 \(\eta>0\) 使 \(h=\eta/k\) 时 \(|F(ih)|\ge1/2\)。映射 \(z=e^{\pi t}\) 至上半平面，对 \(\log|F|\) 用圆均值不等式、对非负的负对数用 Fatou，引入条带下边界的 Poisson 核并略去上边界非负项得
\[
 \int_{\mathbb R}\frac{\sin(\pi h)}{2(\cosh(\pi t)-\cos(\pi h))}
                  (-\log|g(t)|)\,dt\le\log2.
\]
当 \(h\le\delta<1/8,\ \delta<t<2\delta\)，核至少为 \(c_0\eta/(k\delta^2)\)。故 \(|g|<e^{-ak/2}\) 的角长至多 \(2(\log2)\delta^2/(c_0\eta a)\)。取固定小 \(\delta\) 使该长度不超过 \(\delta/2\)。沿每条径向弧，良好角长至少 \(\delta/2\)，球面 Jacobian 至少 \(\delta/2\)，故
\[
              |E_m|\ge\pi\delta^2/2,\qquad
              E_m=\{d:M(d)\ge e^{ak/2}\}.
\]
上极限集合面积至少同样大。

**同一方向的两个实相。** 对 \(d=(\sin\theta\cos\phi,\sin\theta\sin\phi,\cos\theta)\)，未平移场两实相的质量 Gram 矩阵只依赖 \(\theta\)，较大特征值至少为 \(M(d)^2/2\)。于是模 \(\pi\) 的相位 \(\alpha\) 中，令实相范数小于 \(\tau M(d)\) 的集合包含在一个长度 \(O(\tau)\) 的区间内。这只须将系数向量 \((\cos\alpha,-\sin\alpha)\) 投到较强特征向量。

平移后 \(U_{k,d}(x+e_1)=e^{ikd_1}U^0_{k,d}(x)\)，固定相位 \(\gamma\) 对应
\(\alpha=\gamma+k\sin\theta\cos\phi\)。取 \(\tau=e^{-ak/16}\)。在 \(k\sin\theta\ge1\) 处，坏 \(x=\cos\phi\) 至多落在 \(O(k\sin\theta)\) 个长度 \(O(\tau/(k\sin\theta))\) 的区间里，总长度 \(O(\tau)\)。拉回方位角时密度为 \(2/\sqrt{1-x^2}\)，切去两端长度 \(\tau\) 后分别积分给坏角长 \(O(\sqrt\tau)\)。两极 \(k\sin\theta<1\) 的总面积为 \(O(k^{-2})\)。由 \(k_m\asymp m\)，坏面积 \(O(\sqrt\tau+k^{-2})\) 可求和。Borel–Cantelli 给每个固定 \(\gamma\) 几乎处处最终不坏，对 \(\Gamma\) 取可数交后再与 \(\limsup E_m\) 相交仍有正面积。

对这样的固定 \(d\) 取所有 \(d\in E_m\) 的指标。任一模 \(\pi\) 相位若无穷多次落入长度 \(O(e^{-ak_m/16})\) 的坏区间，便属于 Hausdorff 维数至多零的集合，因为任意正幂的覆盖和尾项趋于零。其余每个相位最终都有质量范数至少 \(e^{7ak/16}\)，归一化的全阶界为
\(C(\tau\sqrt M)^{-1}\|p\|_\infty\le C e^{-3ak/16}\|p\|_\infty\)。

这里标准实、虚部来自同一固定单位平面波。两者可以十分接近共线，不能据此控制逐频变化的最弱实相，更没有第二道零迹壁。原题的双壁平面波唯一性仍然开放。
