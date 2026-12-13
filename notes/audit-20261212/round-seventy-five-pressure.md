# 第七十五轮　同一个静态因子控制每个光滑壁点的复压力

[第 74 轮积分极限](../../experiments/danus/signed-runs/round74-pressure/95bc9592cc13d788.md) · [第 75 轮开口矩](../../experiments/danus/signed-runs/round75-moments/9d744a3712fe24ed.md)

## 1　结论与适用域

固定三维有界连通光滑实体 \(D\)，外域连通。令 \(r\) 是外正有号距离，\(\pi\) 是固定管内的壁面投影。取连通 Lipschitz 外域 \(E\)，除有限条光滑弧或曲线外壁面光滑，满足
\[
                  \{r>\delta\}\subset E\subset\{r>-\delta\}.
\]
没有假定移动壁的 Lipschitz 常数、曲率或交角一致受控。固定 \(0<k_0\le k\le K\)，实入射方向 \(d\in S^2\) 任意。\(U_E\) 为同一束 \(e^{ikd\cdot x}\) 的真实零迹声软总场，散射修正出射。\(w_E\) 解 \((-\Delta+1)w_E=1\)，零迹，无穷远趋一。法向 \(\nu\) 指入 \(E\)，令
\[
 q_E=\partial_\nu U_E,\qquad m_E=\partial_\nu w_E,\qquad dM=m_E\,dS.
\]
下标 \(D\) 指参考体的外域。每个光滑壁点有 \(m_E>0\)，但它可以极小。

对 \(2\delta\le s\le s_0\)，令 \(G_s=E\cap\{r<s\}\)。令 \(h_s\) 在其中解 \((-\Delta+1)h_s=0\)，顶面 \(r=s\) 等于 \(w_E\)，在原壁取零。定义
\[
                     \theta_s(y)=\partial_\nu h_s(y)/m_E(y).
\]
这是纯静态量。**频带中所有入射方向、频率和入射角导数都用同一个因子。** 对任意固定整数 \(j\ge0\)，有
\[
 \begin{split}
 0\le\theta_s\le1,\qquad &\int(1-\theta_s)\,dM\le Cs,\\
 \sup_{k,y}\left\|\frac{q_E(y;k,\cdot)}{m_E(y)}
     -\theta_s(y)\frac{q_D(\pi y;k,\cdot)}{m_D(\pi y)}
                 \right\|_{C^j(S^2)}
            &\le C_j\{\delta\log(1/\delta)+s\}.                   \tag{1}
 \end{split}
\]
上确界取所有光滑壁点，包括极细、极隐蔽的开口。常数和充分小的参数门槛只依赖参考体、频带和阶数。取 \(s=2\delta\) 得 \(O(\delta\log(1/\delta))\)；取 \(s=\delta^{2/3}\) 得 \(O(\delta^{2/3})\)。

当 \(\theta_s(y)|q_D(\pi y;k,d)|/m_D(\pi y)\ge\eta>0\) 时，在充分小的 \(s,\delta\) 下，\(q_E/q_D\) 的相位和至 \(j\) 阶入射角导数也有 (1) 的误差阶，常数另依赖 \(\eta\)。将复比值除以非零主项后，与常一相比，各阶喷射的差都有此界；在一附近取对数虚部即可。无上述下界时，(1) 控制的是归一压力的绝对误差。没有断言零点附近相位稳定，也没有对移动壁作空间微分。

## 2　基础比较

[原生事实 c50d07f6b8c025c2](../../experiments/danus/signed-runs/round75-point/c50d07f6b8c025c2.md) · [核验 df8f3b008b354b03](../../experiments/danus/signed-runs/round75-point/verification.json) · [回执](../../experiments/danus/signed-runs/round75-point/receipt.json)

取一个入射角导数，包括零阶，把相应总场写成 \(U\)，参考场写成 \(U_0\)。入射导数在固定球上组成紧的光滑 Helmholtz 族。固定 \(E,k\) 时，差商和外问题唯一性给出导数场；固定光滑边界片的局部估计使相应法导差商也收敛。

为得几何一致性，沿用第 74 轮的紧性证明。若含壁大球上的 \(L^2\) 范数无界，除以该范数。截断能量估计使补零解在稍小球上有界于 \(H^1\)，固定自由环带上的内部估计和出射表示保证外层也紧。极限入射为零，极限解在 \(D\) 内部为零，在参考外域为零迹出射解，故全为零，与归一矛盾。同理可得固定域上的差商连续依赖。

测试方程可知补零的 \(|U|^2 e^{\sqrt2 k z}\) 在多一个坐标 \(z\) 后为次调和，球平均给固定大球上的一致上界。任取实相 \(u=\Re(\zeta U),\ |\zeta|=1\)，有 \((-\Delta+1)u=(1+k^2)u\) 一致有界。在更大球面，包围球屏蔽势比较给 \(w_E\) 正下界。比较 \(\pm u\) 与 \(Cw_E\) 得
\[
           |U|\le Cw_E,\qquad |\partial_\nu U|\le C m_E.           \tag{2}
\]
用 \(B(1-e^{-A(r+\delta)})\) 及固定大 \(A,B\) 比较，得 \(w_E\le C(r+\delta)\) 于固定薄带。另在 \(\delta<r<r_0\) 用 \(c(e^{A(r-\delta)}-1)\) 作下解，得 \(w_E\ge c'\delta\) 于 \(r=2\delta\)。下解只需在固定 \(r_0\) 有正下界，可与固定外扩体的屏蔽函数比较。

在 \(r=2\delta\)，各场均为 \(O(\delta)\)。从这里向外，\(w_E-w_D=O(\delta)\) 由比较得到，纯出射差 \(U-U_0\) 也为 \(O(\delta)\) 至任意固定大球。若后者不成立，将差场除以该区域上确界，则在 \(r=2\delta\) 有 \(o(1)\) 边值，在其外有内紧收敛子列。外球出射表示控制最外层。近壁用 \(o(1)+B(1-e^{-A(r-2\delta)})\) 控制实虚部两种符号，因为其负拉普拉斯可取足够大。极限遂连续取零边值且最大值不能藏在趋零壁层，违反参考外域出射唯一性。

\(Z_s=w_E-h_s\) 是 \(G_s\) 上 \((-\Delta+1)Z_s=1\) 的零迹解。由 \(0\le h_s\le w_E\) 得 \(0\le\theta_s\le1\)。将 \(Z_s\) 补零，则
\[
                  \Delta Z_s+(1-Z_s)\mathbf1_{G_s}
\]
是非负测度。以非负光滑函数乘 \(\min(Z_s/\epsilon,1)\) 测方程，截断导数项非负，令 \(\epsilon\downarrow0\) 即得。其总质量至多 \(|G_s|\le Cs\)，在原壁光滑部分密度为 \(m_E(1-\theta_s)\)。舍去其他贡献即证 (1) 的积分式。

**先得到一个较短的证明。** 设 \(t=\delta^{2/3}\)，\(a(x)=(\partial_\nu U_0/m_D)(\pi x)\)。参考场 Taylor 展开给 \(r=t\) 上 \(w_E\asymp t\)，\(U-a w_E=O(t^2+\delta)\)。固定壁点 \(y\)，在 \(G_t\) 中 \(F=U-a(y)h_t\) 满足 \(|(-\Delta+1)F|\le Ct\)，原壁取零，在顶面
\[
                  |F(x)|\le Cw_E(x)(|x-y|+t+\delta/t).
\]
取 \(b=\delta^{1/3}\)，用 \(C_1(b+t+\delta/t+t/b)w_E+C_2(t/b)|x-y|^2\) 比较 \(F\) 的所有实相。顶面用 \(|x-y|\le b+|x-y|^2/b\)。先取 \(C_2\) 足够大，再让 \(C_1\) 吸收二次项在 \(-\Delta\) 下的 \(-6C_2t/b\)。在 \(y\) 二次项一阶为零，故取法导再除以 \(m_E(y)\) 不损失精度。这给 \(O(\delta^{1/3})\) 的第一版。更强的 (1) 要处理壁面移动的一阶相消。

## 3　去掉一阶位移后的格林函数估计

[原生事实 c61d608ba5f7ab24](../../experiments/danus/signed-runs/round75-point-log/c61d608ba5f7ab24.md) · [核验 51e44af9a4174a80](../../experiments/danus/signed-runs/round75-point-log/verification.json) · [回执](../../experiments/danus/signed-runs/round75-point-log/receipt.json)

仍以 \(U,U_0\) 表示同阶的角导数。把 \(U_0,w_D\) 在 \(r<0\) 侧用至三阶的法向 Taylor 多项式延伸到薄带，以有界 \(C^3\) 延拓使两条方程在 \(-\delta<r<0\) 上误差均为 \(O(\delta)\)。将 \(a\) 以固定光滑截断延至包围球。设
\[
 R=U-U_0,\quad V=w_E-w_D,\quad Z=R-aV,\qquad \Omega=E\cap B_L,
\]
其中 \(B_L\) 是有固定余量的大球。由第 2 节，\(\|R\|_\infty+\|V\|_\infty\le C\delta\)。原壁上两参考解的一阶项相消，故 \(Z=O(\delta^2)\)。在 \(\Omega\) 中
\[
                 -\Delta Z=f+\operatorname{div}F,\qquad
                 \|f\|_\infty+\|F\|_\infty\le C\delta .                \tag{3}
\]
这一步使用 \(-\Delta R=k^2R+O(\delta),\ \Delta V=V+O(\delta)\) 及
\(2\nabla a\cdot\nabla V+V\Delta a=\operatorname{div}(2V\nabla a)-V\Delta a\)。因而无需估计 \(\nabla w_E\) 的上确界。

目标是在 \(r(x)=2\delta\) 处证明 \(Z(x)=O(\delta^2\log(1/\delta))\)。令 \(P\) 以零边值解 (3)。取 \(p=\pi x\)，在 \(p-\delta\nu_D(p)\) 处放置与 \(\Omega\) 不交的闭内球，半径 \(r_*\) 固定足够小，球心 \(c=p-(r_*+\delta)\nu_D(p)\)。有号距离的 Lipschitz 界保证了不交。调和差 \(Z-P\) 由
\[
                C\delta^2+C'\delta\,\big(1-r_*/|\xi-c|\big)
\]
控制。它在 \(\partial B_L\) 给出 \(O(\delta)\) 的屏障，在 \(x\) 处只有 \(O(\delta^2)\)。

为估计 \(P(x)\)，取单位质量非负光滑函数 \(\rho_e\)，支撑于 \(B_e(x)\)，\(0<e<\delta/8,\ \sup\rho_e\le Ce^{-3}\)。以 \(g_e\) 表示它在 \(\Omega\) 的零边 \(-\Delta\) 势。非负性和比较原理使 \(g_e\) 不超过全空间 Newton 势，也不超过上述内球的外域势。后者对 \(z\) 处的点源有核
\[
 \frac1{4\pi}\left(\frac1{|\xi-z|}
       -\frac{r_*}{|z-c|}\frac1{|\xi-z'|}\right),
 \qquad z'=c+\frac{r_*^2(z-c)}{|z-c|^2}.
\]
这是由奇性、零边值及衰减直接确定的反演公式。对 \(z\) 在源支撑内，\(|z-z'|=O(\delta),\ 1-r_*/|z-c|=O(\delta)\)，所以核在固定包围球内至多 \(C\min(1/u,\delta/u^2)\)，其中 \(u=|\xi-z|\)。近处取第一项，远处用两项相减。故 \(\int g_e\le C\delta\)，且
\[
 g_e(\xi)\le C\min(1/\sigma,\delta/\sigma^2)
       \quad(\sigma=|\xi-x|\ge2e),\qquad \|g_e\|_\infty\le C/e.
\]

在 \(s\le\sigma\le2s,\ s\ge4e\) 用支撑于 \(s/2<\sigma<4s\) 的截断 \(\chi\) 作测试 \(\chi^2g_e\)。环带避开源，跨壁仍可用零迹测试。由能量估计和 Cauchy，
\[
 \int_{s\le\sigma\le2s}|\nabla g_e|
 \le C s^{3/2}\|\nabla g_e\|_{L^2(s\le\sigma\le2s)}
 \le C s^2\min(1/s,\delta/s^2)=C\min(s,\delta).
\]
内球 \(\sigma<4e\) 上用 \(\int|\nabla g_e|^2=\int\rho_e g_e\le C/e\) 得 \(L^1\) 梯度界 \(Ce\)。按二倍半径求和至固定直径，总和至多 \(C\delta\log(1/\delta)\)。对偶测试
\[
                  \int\rho_e P=\int f g_e-\int F\cdot\nabla g_e
\]
给出 \(O(\delta^2\log(1/\delta))\)。在 \(x\) 处 \(P\) 连续，令 \(e\downarrow0\) 即得目标。加回参考场的二阶误差后，在 \(r=2\delta\) 有
\[
                         |U-a w_E|\le C\delta^2\log(1/\delta).          \tag{4}
\]

## 4　将顶面小量传到任意光滑点

固定 \(y\)，在 \(G_{2\delta}\) 令 \(F_0=U-a(y)h_{2\delta}\)。它取零壁迹，满足 \(|(-\Delta+1)F_0|\le C\delta\)，在顶面由 (4) 得
\[
                  |F_0(x)|\le C\delta^2\log(1/\delta)+C\delta|x-y|.
\]
取足够小的固定 \(\epsilon>0\)，构造
\[
 \begin{split}
 B_y(x)&=\delta^3\chi(x)H(x),\qquad
 \chi(x)=\cos\big((r(x)-r(y))/(8\delta)\big),\\
 H(x)&=\sum_{j=1}^3\big(\cosh(\epsilon(x_j-y_j)/\delta)-1\big).
 \end{split}
\]
在整带 \(\chi\ge\cos(3/8)\)，\(|\nabla\chi|\le 1/(8\delta)\)，\(\Delta\chi\le-c_0/\delta^2\)。又 \(|\nabla H|\le\epsilon(H+3)/\delta,\ \Delta H=\epsilon^2(H+3)/\delta^2\)。因而 \((-\Delta+1)B_y\ge-C\delta\)。令 \(u=|x-y|/\delta\)。若 \(u\ge C_*\log(1/\delta)\)，取 \(C_*\) 足够大，便有 \(B_y\ge\delta^2u\)，因为 \(H\ge\cosh(\epsilon u/\sqrt3)-1\)。其余顶面上的数据均为 \(O(\delta^2\log(1/\delta))\)。

所以用
\[
                    C_1\delta\log(1/\delta)w_E+C_2 B_y
\]
就能比较 \(F_0\) 的每个实相。先取 \(C_2\) 控制远端，再取 \(C_1\) 控制内源和其余顶面，此处用到 \(r=2\delta\) 上 \(w_E\ge c\delta\)。屏障与 \(F_0\) 在 \(y\) 都为零，且 \(\nabla B_y(y)=0\)。向 \(E\) 内取法导并除以 \(m_E(y)\)，得 (1) 在最小厚度的估计。

最后，若 \(2\delta\le s\le s_0\)，可用 \(C(r+\delta)(s-r)\) 控制 \(w_E-h_s\)。二次式的负拉普拉斯为 \(2-(s-\delta-2r)\Delta r\)，在小固定薄带至少为一。故 \(r=2\delta\) 上 \(w_E-h_s\le C\delta s\le C'sw_E\)。在 \(G_{2\delta}\) 上对齐次方程作比较，
\[
      0\le h_{2\delta}-h_s\le C'sh_{2\delta},
 \qquad 0\le\theta_{2\delta}-\theta_s\le C's\theta_{2\delta}.
\]
代回即得一般厚度的 (1)。

**证据范围。** 这里使用真实外部零迹和出射性，只控制暴露面的响应。内侧传递和室模态法导是否能精确拼接仍须单独检验。文中两步证明均未由 Lean 内核验证。
