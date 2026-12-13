# 第六十八轮　正间隙趋零时非脐点的秩一首项分类

[最近点展开](round-sixty-eight-cauchy.md) · [满秩分类与非主方向的真实开弧](round-sixty-eight-cone.md) · [第二十七轮横交情形](round-twenty-seven-rank.md)

## 1　主方向也有限制

考虑三维非空有界光滑连通声软体，外域连通。内体 \(I_j\) 属于光滑法向图拓扑下的紧族，波数 \(k_j\) 属于正紧区间，入射方向 \(d_j\in S^2\) 为实单位向量。外体 \(O_j\) 严格包围 \(\overline I_j\)，无额外几何或谱重数上界。每次实验中，两体在同一束 \(e^{ik_jd_j\cdot z}\) 下具有相同的全方向复远场，散射修正均满足 Sommerfeld 出射条件。

假设最小壁距 \(h_j\to0\)，取内体实验及最近内点 \(p_j\) 的任意收敛子列。记 \(p\) 为极限点，\(q\) 为极限内体总场向外的法向导数，\(B=\nabla_S^2 q(p)\)。假定 **\(B\) 秩一，且 \(p\) 不是内壁的脐点**。[事实 a4514a0d489c5f77](../../experiments/danus/signed-runs/round68-cauchy/a4514a0d489c5f77.md) 给出 \(q(p)=d_Sq(p)=0\)，\(\operatorname{tr}B\ne0\)，\(B/\operatorname{tr}B\) 为实半正定。以其像、核分别为 \(x,y\) 轴，取正交切平面上的欧氏图坐标。令
\[
                        g=\Im(6q/\operatorname{tr}B).
\]

**结论。** \(g\) 的首个非零齐次 Taylor 项只可能是下表中的一项，\(c\) 是非零实数。

| 齐次项 | 整数范围 | 对内壁的要求 |
|---|---|---|
| \(c x^{3l-1}\) | \(l\ge2\) | \(x\) 可为主方向或非主方向 |
| \(c y x^{3l-1}\) | \(l\ge1\) | \(x\) 必为主方向 |

特别地，即使 \(x\) 为主方向，首项关于零特征方向 \(y\) 也**至多一次**。四次首项被排除，三次首项只能是 \(c yx^2\)。这里分类的是固定极限实验的实际首项。更换相位、随最近壁距放大再归一化得到的多项式，未必有相同次数。

本篇补上主方向的限制。[非主方向的真实开弧结论](round-sixty-eight-cone.md) 进一步控制零点附近的一整段壁和相应振幅，在本坐标中与第一行相容。此处不要求极限壁解析，亦不把两壁横交时的真实接缝移用到严格嵌套。

## 2　最近点两侧给出固定极限实验的真实零图

在收敛的正交标架中，以最近内点为原点，以向外法线为竖轴。记 \(X=(x,y)\)，压平内壁的图为
\[
           z=\psi_j(X)+s,\qquad \psi_j(0)=0,\quad \nabla\psi_j(0)=0 .
\]
先不作尺度变换。将内体总场乘固定复数 \(6/\operatorname{tr}B\)，在此图中记实部、虚部为 \(A_j,C_j\)，极限为 \(A,C\)。内场至壁光滑收敛。Rellich 引理及外体的外域连通性给出 \(A_j,C_j\) 都在整张外壁为零。

置 \(F_j=A_j/s\)，在壁上用光滑单侧值。简写 \(h=h_j\)。最近点展开给出
\[
\begin{aligned}
 F_j(0,0)&=h^2+o(h^2),&
 \nabla_X F_j(0,0)&=O(h^2),\\
 \nabla_X^2 F_j(0,0)&\longrightarrow \operatorname{diag}(6,0),&
 (F_j)_{ss}(0,0)&\longrightarrow -2 .
\end{aligned}
\]
具体地，在内壁的法向距离坐标中，实场除以法向距离得到的商在壁上的一阶法导等于负半倍主曲率和乘实压力，二阶法导在中心趋于负三分之一倍的极限压力 Laplacian。商及切向导数在最近外点为零，故前两项由 Taylor 公式得到。中心竖线就是法线，竖直商的壁值等于实压力除以 \(\sqrt{1+|\nabla\psi_j|^2}\)，所以这些估计保留到当前图中。这里只需归一化后的 Hessian 迹为 \(6\)。

先固定小高度 \(s_0>0\)，再选足够小的固定切向盘。大 \(j\) 时在盘与 \([0,s_0]\) 的乘积上有 \((F_j)_{ss}<-1\)，且 \(F_j(X,s_0)<0\)。在盘内连通的闭楔形 \(|y|\le |x|\) 上，包括原点，有
\[
                     F_j(X,0)\ge c_0(h^2+x^2),\qquad c_0>0 .
\]
这是因为线性误差至多 \(O(h^2)|X|\)，二次项趋于 \(3x^2\)，而楔形内 \(|X|^2\le 2x^2\)。

故每个这样的 \(X\) 恰有一个简单正根 \(s_j(X)\in(0,s_0)\)，在中心取值 \(h\)。根图与外壁的交集非空且相对闭。外壁包含于实零集，实零集在图上正则，同维光滑子流形局部重合又给出相对开。整张连通根图因此属于外壁，\(C_j\) 在其上为零。取每个固定的非零 \(X\) 过极限，\(F=A/s\) 的唯一简单正根也使 \(C\) 为零。此步无需外壁图半径的一致下界。

## 3　两张切平面和偶修正

极限压力 \(g\) 消失到二阶，首个非零阶 \(n\ge3\) 有限。若它全平，方程的法向递推使 \(C\) 全平。在法向坐标下对场作奇延拓，对散度型主部系数与体积密度作偶延拓，得到 Lipschitz 一致椭圆主部和有界势。强唯一延拓与无穷远平面波投影的振荡矛盾，见[事实 7ee1e76b2ec7b3ee 的有限阶论证](../../experiments/danus/signed-runs/round26-curvature/7ee1e76b2ec7b3ee.md)。竖直压力与法向压力相差在原点取值一的光滑因子，首项不变。

记 \(\psi=\lim\psi_j\)，二次项为 \(T\)。对 \(W=A,C\) 有
\[
 \Delta W=2\nabla\psi\cdot\nabla W_s+(\Delta_X\psi) W_s
             -|\nabla\psi|^2 W_{ss}-k^2W ,
\]
右侧梯度均取切向。按零 Dirichlet 值和压力首项作 Taylor 递推，最低次项均为关于 \(s\) 的奇调和多项式。此时才引入与 \(h_j\) 无关的 \(t\downarrow0\)，写
\[
\begin{aligned}
 t^{-3}A(tX,ts)&=U+tA_1+O(t^2),& U&=s(3x^2-s^2),\\
 t^{-n-1}C(tX,ts)&=V+tC_1+O(t^2),& \deg V&=n+1.
\end{aligned}
\]
对固定的 \(x\ne0,\ |y|<|x|\)，第一式的楔形正根在缩放后趋于 \(\sqrt3|x|\)，第二式也在该根为零。于是 \(V\) 在 \(s=\sqrt3 x\) 和 \(s=-\sqrt3 x\) 两平面各自的开片上消失，从而在两个整平面都消失。再用奇性，得
\[
                       V=UR,\qquad R(X,s)=R(X,-s)
\]
且 \(R\) 为多项式。在共同根上从第二式减去第一式的 \(R\) 倍，除以 \(t\) 过极限。\(C_1-RA_1\) 也在两个平面为零，故其关于 \(s\) 的偶部同样为零。只用了真实正高度，负高度上的等式来自多项式恒等。

对 \(W=U,V\)，相应下一次齐次项的偶部为 \(W^{\mathrm e}+T W_s\)，其中 \(W^{\mathrm e}\) 是壁值为 \(-T W_s(X,0)\) 的偶调和多项式。由压平方程，所求偶部的 Laplacian 恰为 \(\Delta(T W_s)\)，其壁值为零。这就给出了该分解。又因 \(V_s-RU_s=UR_s\)，两平面上有 \(V^{\mathrm e}=R U^{\mathrm e}\)。

置 \(D=(\nabla_X^2 T):\nabla_X^2\)。采用[第二十六轮输运公式的纯代数部分](../../experiments/danus/signed-runs/round26-transport/22ad8962e419e2f3.md)，
\[
 W^{\mathrm e}=-T W_s+s\big(\nabla T\cdot\nabla W+\tfrac12(\Delta_X T) W\big)
       -\frac s2\int_0^s u D W(X,u)\,du .
\]
前两项的 Laplacian 之和为 \(2s DW\)。因 \(W\) 调和且在 \(s=0\) 消失，最后一项的 Laplacian 恰好抵消它。代入两平面上的等式，得
\[
 \int_0^s u D V(X,u)\,du=R\,s^3 D(3x^2)/3,\qquad
 \int_0^s u \Delta_X V(X,u)\,du=-s V_s+V=2s^3R .
\]
因此在 \(s^2=3x^2\) 上，
\[
 \int_0^s u D_0 V(X,u)\,du=0,\qquad
 D_0=D-T_{xx}\Delta_X=2b\,\partial_{xy}+\gamma\,\partial_{yy},
 \quad b=T_{xy},\quad \gamma=T_{yy}-T_{xx}.
\]
非脐保证 \((b,\gamma)\ne(0,0)\)，主方向恰好对应 \(b=0\)。

## 4　主方向的最高次系数

写 \(V=\sum_{m=0}^M y^m P_m(x,s)\)，\(P_M\ne0\)。最高系数是平面齐次调和多项式，对 \(s\) 为奇，故可去掉一个非零倍数，令
\[
                 P_M=\Im(x+i s)^L,\qquad L=n+1-M\ge1.
\]
由其在 \(s=\sqrt3 x\) 上为零，有 \(3\mid L\)。取 \(x>0,\ s=\sqrt3 x,\ z=x+i s\)，此时 \(z^L\) 为非零实数。

**主方向。** 此时 \(b=0,\ \gamma\ne0\)。若 \(M\ge2\)，积分的 \(y^{M-2}\) 系数要求下式为零，但分部积分给出
\[
 \int_0^s u P_M(x,u)\,du
 =-\frac{s\Re z^{L+1}}{L+1}
    +\frac{\Im z^{L+2}}{(L+1)(L+2)}
 =-\frac{L x s\Re z^L}{(L+1)(L+2)}\ne0 .
\]
故 \(M\le1\)。

**非主方向对照。** 若 \(b\ne0,\ M\ge1\)，积分的 \(y^{M-1}\) 系数同样要求
\[
 0=\int_0^s u\,\partial_x P_M(x,u)\,du
   =-s\Re z^L+\frac{\Im z^{L+1}}{L+1}
   =-\frac{L s\Re z^L}{L+1}\ne0.
\]
故 \(M=0\)。

剩余的 \(P_m\) 各自平面调和，非零时次数均须为三的倍数。连续两个次数不可能都满足，故恰剩一个单项。对 \(V\) 在 \(s=0\) 求导，再用 \(n\ge3\)，即得表中两行。

## 5　代数反检与边界

以下反检未另送审。首项 \(U=\Im(x+i s)^3\) 和 \(V=\Im(x+i s)^{3l}\) 在两平面上有共同零值，且 \(D_0 V=0\)。在主方向，\(V=y\Im(x+i s)^{3l}\) 也具有同样性质。两类均为奇调和多项式。在最近壁距尺度下，把 \(z=x+i s\) 代入 \(U_*=\Im(z^3+z)\)，则 \(s^2=1+3x^2\) 是正根图。\(V_*=\Im[(z^3+z)^2]\) 与之共零且 \(D_0 V_*=0\)，主方向还可取 \(V_*=y U_*\)。因此仅靠共同零图和此次偶修正不能从代数上消去两行。它们没有给出满足正波数物理壁和出射条件的反例。

本结果未处理 \(B=0\)、秩一脐点或任意固定正间隙，也不推出一般单波唯一性。

## 6　核验

第 1 至 4 节见 [Danus 事实 a8cf73ae25dbb5cb](../../experiments/danus/signed-runs/round68-counter-rank/a8cf73ae25dbb5cb.md) · [原提案](../../experiments/danus/signed-runs/round68-counter-rank/proposal.json) · [独立 AI 核验 4c365f281ba7978d](../../experiments/danus/signed-runs/round68-counter-rank/verification.json) · [回执](../../experiments/danus/signed-runs/round68-counter-rank/receipt.json) · [归档校验](../../experiments/danus/signed-runs/round68-counter-rank/SHA256SUMS)。

网关已接收入图。符号扫描器列出的未登记项是本地不等式、导数下标和算式片段，见[网关原始记录](../../experiments/danus/signed-runs/round68-counter-rank/gateway.json)。本篇的 PDE 和代数推导未作 Lean 内核验证。
