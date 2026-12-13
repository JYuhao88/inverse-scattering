# 第五十九轮　双壁正定证书、无散三元组与高重数的限制

[上一轮核推导](round-fifty-eight-kernel.md) · [复频率球面](round-fifty-nine-rulings.md) · [射影曲线](round-fifty-nine-projective.md) · [角向秩及分裂](round-fifty-nine-probe.md)

## 1　结论及反驳边界

固定 \(k>0\)。严格嵌套 \(I\Subset O\) 的三维声软实体满足原题的非空、有界、光滑、连通、各自外域连通条件。先排除同心球对，其[显式权](round-fifty-seven-pencil.md)另计。设 \(E\ne0\) 为[完整拼接空间](round-fifty-eight-kernel.md)，用同一个在联合张成上单射的线性读数记录两壁的值迹 \(B\) 及 \(P_i=\partial_i/(ik)\) 后的内侧值迹 \(T_i\)。本篇 \(B\) 与[辐射估计](round-fifty-nine-dual.md)中的远幅算子分开。记
\[
 m=\dim E,\quad n=\dim\ker B,\quad b=\operatorname{rank}B,\quad
 \mathcal T=\operatorname{col}(T_1,T_2,T_3).
\]
匹配指同一个实单位方向 \(d\)，入射均为 \(p_d=e^{ikd\cdot x}\)，总场零 Dirichlet 迹，散射修正满足 Sommerfeld 条件，所有观测方向的复散射远场相同。

**[严格正定证书定理](../../experiments/danus/signed-runs/round59-angular/54051d6c1247106e.md)。** 若 \(n\le14\) 或 \(b\le9\)，则存在厄米矩阵 \(H\succ0,G_i=G_i^*\) 满足
\[
 \sum_i T_i^* H T_i-B^* H B+i\sum_i (B^*G_i T_i-T_i^*G_i B)\succ0        \tag{1}
\]
当且仅当 **没有任何实单位方向匹配** 且 \(\mathcal T\) 单射。此范围覆盖 \(m\le24\)，并允许另一个维数任意大。上轮为 \(n\le9\) 或 \(b\le7\)。

只假定单射，在该范围内，所有
\[
 X\succeq0,\quad T_iXB^*=BXT_i^*,\qquad
 BXB^*\succeq\sum_i T_i X T_i^*                                             \tag{2}
\]
的可见量 \(BXB^*\) 恰好组成真实匹配列 \((Bp_d)(Bp_d)^*\) 的非负组合锥，只有 \(X=0\) 给出零观测。没有把该分解提升到整个 \(X\)。对任一指定 \(d\) 的不匹配不能换成同时排除所有方向。若 \(\mathcal T\) 不单射，已有属于 \(E\) 的共同常值零梯度场，代入即否决 (1)，即使没有真实匹配也一样。

## 2　矩阵铅笔和两面各自的法向多项式

取 \(N\) 为 \(\ker B\) 的正交归一场基行，对任一非零厄米三元组满足 \(\sum_i(P_iN)Z_i=0\)，压去三者公共核。保留的场行记 \(M\)，矩阵仍记 \(Z_i\)。令
\[
 Z(t)=\sum_i t_iZ_i,\quad s=\text{压缩尺寸},\quad
 r=\max_{t\in\mathbb R^3}\operatorname{rank}Z(t),\quad c=s-r.
\]
这里 \(r\) 与微分不变空间维数 \(r_{\rm st}\) 无关。由壁上零迹，法向行 \(q_x=\partial_\nu M(x)\) 消去 \(Z(\nu)\)。在严格椭圆片法向覆盖开集，故 \(c\ge1\)。[最大外幂分解](round-fifty-seven-moment.md)给本原最大子式行的次数 \(1\le l\le\lfloor r/2\rfloor\)。固定一组主元行和列，逐次增加一列做带符号余子式，除去同一公因子，得到在 \(\mathbb C(t)\) 上张满核的 \(c\) 个 \(l\) 次核列 \(b(t)\)。

[法向公式与外幂次数界](../../experiments/danus/signed-runs/round59-plucker/28d4f1dd24c94696.md)。按[第 57 轮第 5 节](round-fifty-seven-dual.md)，
\[
 Y_b=(M Z_i b)_i=t\times P\phi,\qquad
 (\phi,\nabla\phi)=(p_D(t\cdot x;t),\nabla_x p_D(t\cdot x;t))\quad(x\in\partial D).
\]
各壁 \(D=I,O\) 的 \(p_D(\sigma;t)\) 总齐次次数 \(l-1\)，重叠开片的高度区间保证各自全局一致。由切向求导和方程，差的 Hessian 为 \(-R_D\nu\nu^\top\)，其中 \(R_D=k^2p_D+(t\cdot t)\partial_\sigma^2p_D\)。故
\[
 q_x Z_i b=-\frac{(t\times\nu)_i}{ik}R_D(t\cdot x;t),\quad
 \int_D R_D(t\cdot x;t)e^{iz\cdot x}\,dx=0\quad(|z|=k).                   \tag{3}
\]
后式由 Green 公式。读数为零则 \(Y_b\) 有零 Cauchy 数据，场行独立与压缩给 \(b=0\)。这也证明在有理函数域上线性扩张后，从核到关于 \(\sigma\) 的系数列的映射良定义且单射。若 \(h=\deg_\sigma R_D>0\)，最高阶方向幂给球面矩闭合，可调用[复球面定理](round-fifty-nine-rulings.md)。若 \(h=0\)，体积变换本身在球面消失。

把本原最大子式按互补指标带符号排列，得到张成核最高外幂的齐次列，次数为 \(l\)。将系数映射的第 \(c\) 外幂作用在该列上。每个非零分量，指标 \(j_1<\cdots<j_c\)，都满足
\[
                          \sum_{a=1}^c(1+j_a)\le l.                       \tag{4}
\]
关键是没有隐藏复极点。在每个复 \(t_0\ne0\)，取 \(t_0\times\nu\ne0\) 的实开片，高度 \(t_0\cdot x\) 取无穷多值。式 (3) 右端 \(l\) 个读数列可选 \(l\) 次标量评价得可逆子式，包含 \(t_0\cdot t_0=0\) 的情况。局部反演后第 \(j\) 行次数为 \(-(1+j)\)，外幂结果在每个非零点正则。约分后不可能有分母，否则不可约因子给过原点之外的极点。故非零分量次数非负，即得 (4)。

## 3　多余维与低次体积矩

[多余维证明](../../experiments/danus/signed-runs/round59-multiple/db6536307dba86e7.md)。取 \(F(z)=\int_D e^{iz\cdot x}\,dx\)。以下用两条[紧支源引理](round-fifty-seven-moment.md)。

* 若非零复多项式 \(P\) 沿某实方向 \(e\ne0\) 不变，\(P1_D\) 的变换与全梯度不能同时在频率球上消失。否则连续两次用 \(\Delta+k^2\) 的出射逆得 \(U,V\)，均由 Rellich 与连通外域支在 \(\bar D\)，第二次用一次球面法向微分。两者在 \(H^2\)，其 \(e\) 导数属于 \(H^1_0(D)\)。前者齐次，后者经算子得到前者，Dirichlet 对称配对迫 \(\partial_e U=0\)，与紧支非零矛盾。
* 若 \(F\) 与径向导数在球面各为常数，则实体为原点球。对旋转生成元 \(X\)，源 \(X1_D\) 的零、一阶矩都消失，第一次出射解在 \(H^1\) 且内部齐次，第二次配对即得 \(X1_D=0\)。

若 \(c\ge2,\ l\le5\)，对各壁分别作有理消元，取次数严格递增的像基。式 (4) 迫 \(c=2\)，且有一次元，或有常数元和至多三次元。一次元给 \(\nabla F=i a F\)，实源对称性迫 \(a\) 实，依[一阶矩定理](round-fifty-seven-moment.md)为球。常数元给 \(F=0\)，写 \(F=(z^2-k^2)H\)，其中 \(H\) 在球上不恒零。若另有二次元，切向 \(t\) 上有 \(2|t|^2H=0\)，矛盾。若有三次元，则
\[
 D_t^3 F=a(t)D_t^2 F+b(t)D_t F+c(t)F,
 \qquad 3D_t H=a(t)H\quad(z\cdot t=0).
\]
在 \(H\ne0\) 处 \(a(t)\) 在每个容许切平面上线性。选一个分母非零点，附近一般 \(t\) 的正交法向中有一整段容许的球面弧。故 \(a\) 的 Hessian 二次型在无穷多个平面为零，只能为零。有理恒等和过原点的线性限制给 \(a(t)=3v\cdot t\)。于是球上 \(H=Ce^{v\cdot z}\)，实源对称性迫 \(v\) 纯虚。平移后两径向数据均常数，仍为球。两体都为球且存在共同零迹场时必同心，故
\[
                   c\ge2\ \Longrightarrow\ l\ge6,\quad r\ge12.
\]
再由[射影曲线定理](round-fifty-nine-projective.md)，此支必有 \(n\ge s+2\ge16\)，任意 \(c\) 下都排除了额外维数至多一的情形。

## 4　余维一强迫奇偶性

[法向比较](../../experiments/danus/signed-runs/round59-normal/f2a10fc9a6373b50.md) · [三元组分类](../../experiments/danus/signed-runs/round59-classify/b51ca24f3daa60e8.md)。

若一壁 \(R_D\) 的空间次数为零，\(p_D\) 也为常数读数。由 Cauchy 唯一性把 \(\phi\) 写成固定场乘参数标量，\(Y_b\) 除去标量后对 \(t\) 线性。对 \(b\mapsto(MZ_i b)_i\) 取固定左逆，得到一次核列。因 \(c=1\)，一般法向的 \(q_x^*\) 都在这些直线上，其张成由 Cauchy 唯一性为全空间，故 \(s\le3\)。沿用[同一三元组证明](round-fifty-eight-kernel.md)得 \(s=3,r=2\)，且有实共同 Schiffer 势 \(\psi\)，两壁分别常值且全梯度为零，\(g_a=P_a\psi\)，使
\[
 M(x)Z_iM(y)^*=i\gamma\sum_{a,b}\epsilon_{iab} g_a(x)\overline{g_b(y)},\quad
 0\ne\gamma\in\mathbb R .                                                 \tag{5}
\]
这没有断言 \(\psi\in E\)。

若两壁空间次数均正，内壁由无散关系实解析，且由[乘坐标论证](round-fifty-nine-projective.md)不为球。用高度极值和高斯映射正则值取法向相反的两个严格椭圆片。对应点 \(x,z\) 的法向行消去同一个秩 \(s-1\) 的铅笔，故成比例。由 (3)，\(A_x=R_I(t\cdot x;t)\) 与 \(A_z\) 成比例。说明这一点为何强迫位似。

写 \(U_x=R_{I,\sigma}/A_x\)，则 \(d_v A_x/A_x=(t\cdot v)U_x\)。对应微分是两个正定形算子之逆与正定算子的乘积取负。若有两个不同实特征值，沿各自特征场对比例式做对数微分并消元，\(U_x\) 的极点只能在两个实切向因子 \(t\cdot v\) 上。缩片保持因子重数，写 \(A_x=(t\cdot v)^j C\)。沿独立切向求导知 \(U_x\) 至多单极，故沿 \(v\) 求导没有该极点，迫 \(d_v v\parallel v\)，与第二基本形式定号矛盾。若无极点则负齐次次数也矛盾。因此微分为标量，交换坐标导数使比例常数固定。沿两个独立切向再比较可知多项式比例也固定。

负位似由解析延拓保持整张内壁，直径给比例 \(-1\)。以中心为原点，\(R_I\) 对空间变量有确定奇偶性。法向行经中心反射相差固定符号，故 \(M\) 全部列在内体同奇偶。场 \(G=x\cdot Y_b\) 属于全部 \(n\) 维空间且奇偶相反。其法导多项式正比于
\((t\cdot(\nu\times x))A_x\)。[角向秩证明第 6 节](round-fifty-nine-probe.md)说明这族多项式至少张成四维。要点是若秩仅三，一个值和两项切向导数可张满，任何两个因子的公共射影零点就会消去全族。除去固定公因子后只剩有限基点或固定转轴；转轴情形沿母线比较最高系数也矛盾。故 \(n\ge s+4=r+5\)。奇偶性只用于内体，无需外体同中心。

## 5　三阶矩排除

若 \(r\le9\)，则 \(l\le4,\ h=\deg_\sigma R_I\le3\)。一次由奇偶性给 \(\nabla F=0\)。二次给 \(D_t^2 F=\beta(t)F\)，若 \(F\not\equiv0\)，取一点得实二次型，再用[二次矩刚性](round-fifty-seven-moment.md)。若恒零则 Hessian 零，梯度常且为奇，仍矛盾。以下给出[三阶矩原文](../../experiments/danus/signed-runs/round59-cubic/fdabb85358b45bcc.md)的关键全分支。

写 \(g,H,T\) 为中心化实偶 \(F\) 的前三阶导数。由奇偶性
\[
                         T[t,t,t]=\beta(t)\,g\cdot t .
\]
若 \(g=0\) 在球上恒成立，已得球。若只张一条实直线，写 \(g=f b\)，\(b\) 单位，取一点比较得 \(T=fT_0\)。\(H\) 对称迫 \(f\) 仅依赖高度 \(b\cdot z\)。其为非零奇函数，故某开带上高度导数非零。交换 \(H\) 的两个切向坐标导数得 \(d_uf\,T_0(v)=d_vf\,T_0(u)\)。取纬线切向 \(v\)，知 \(T_0\) 消去 \(b^\perp\)。于是每个固定 \(v\perp b\) 的 \(Hv\) 在球上常值，而在 \(v\) 沿纬线处为零。故 \(D_v F\) 及梯度同时为零，违反第 3 节取 \(P=v\cdot x\) 的引理。

若 \(g\) 有两个独立值，交叉相乘并用两线性形互素，得公共二次商 \(B(t,t)\)，\(B\) 为实对称矩阵，极化为
\[
 3T(u,v,w)=B(u,v)g\cdot w+B(v,w)g\cdot u+B(w,u)g\cdot v .
\]
若 \(B=0\)，则 \(H\) 恒定，取非零复 \(v\) 使 \(H(v,v)=0\)。用紧支源 \(P=(v\cdot x)^2\)，它沿垂直于 \(v\) 实虚部的某实方向不变，矛盾。否则交换 \(H\) 的坐标导数，得对任意切向 \(u,v\) 和任意 \(t\)
\[
 B(u,t)H(v,t)=B(v,t)H(u,t).
\]

* 若 \(B=\lambda bb^\top\) 秩一，\(H\) 消去纬线切向，\(g\) 仅依赖高度。对固定 \(v\perp b\)，由三阶式 \(H(v,v)\) 恒定，在 \(v\) 为纬线切向处为零。极化后 \(Hv\parallel b\)。沿切向微分 \(g\cdot v\) 知 \(Hv\) 等于其高度导数乘 \(b\)。每条非极纬线上都能取一点使 \(v\) 为纬线切向，故此导数恒零，奇性迫 \(g\cdot v=0\)，与张成维数矛盾。
* 若秩至少二，一般点两切向行独立，互素给 \(Hu=\lambda(z)Bu\) 对所有切向成立。交换 \(g\) 的两坐标导数得 \(\lambda\) 局部恒定。故 \(H=\lambda B+\rho zz^\top\)。沿切向微分并对两切向量取值知 \(T[t,t,t]=0\) 对每个切向 \(t\) 成立。一般切平面上 \(B(t,t)\) 不恒零，故 \(g\) 为法向，\(F\) 常数。又局部 \(g=\lambda Bz+c\)，把 \(z\times(\lambda Bz+c)=0\) 延拓到全球，取反足得 \(c=0,\lambda B\) 为标量阵。两径向数据均常，仍迫球。

因此非 (5) 的余维一分支必有 \(r\ge10,\ n\ge15\)。[Lean](../../InverseScattering/CubicTransport.lean)只验证其中两行代数消元，未验证上述解析论证。

## 6　为何可见秩九足够

[可见秩与正权证明](../../experiments/danus/signed-runs/round59-positive/2ec76affb330ce85.md)。对 (2) 的非零 \(X\)，令 \(\ell=\operatorname{rank}(BXB^*)\)。由[上一轮第 2、3 节](round-fifty-eight-kernel.md)的分解得
\[
 P_i V=V D_i+N B_i,\quad D_i=D_i^*,\quad C_i=N^*P_iV,\quad C_i D_j=C_j D_i .
\]
\(V\) 的双壁值迹列独立，且 \(D_i\) 的竖排因 \(\mathcal T\) 单射无核。若 \(N\) 为空直接用正核分解。若一般正交对 \(u,v\) 的 \(D(u),D(v)\) 无共同核，横排 \([C(u),C(v)]\) 消去竖排 \(D(v),-D(u)\)，故前者秩至多 \(\ell\)。实际 Pauli 分量 \(Z(u\times v)=i[B(u)C(v)^*-B(v)C(u)^*]\) 中的 \(B(u)\) 用余项 \(B_i\)，从而 \(r\le\ell\)。

反设一般对有共同核，取法向 \(t\)，清分母得齐次多项式列 \(D_i b(t)=t_i q(t)\)。用两个独立实参数比较 \(b(s)^* D_i b(t)\) 得 \(b,q\) 的值域张成正交。设 \(W\) 是 \(q\) 的坐标多项式张成，\(h=\dim W\)，\(TW=\sum_i t_i W\)。竖排单射给
\[
                            \dim TW+h\le\ell\le9.
\]
两个独立元 \(f,g\) 的乘积空间至少五维。若恰五维，\(f,g\) 是公因子乘独立一次形。增加第三个独立元 \(p\) 后若至多六维，至少两独立的一次乘子使 \(p\) 的乘积可被公因子整除，故 \(p\) 也被整除，三者约去公因子后恰张满所有一次形。

若前两个已给六维且第三个没有增加，写 \(t_i p=L_i f+M_i g\)。除去 \(f,g\) 的公因子得互素 \(F,G\)，次数至少二。交叉相乘有 \(t_j L_i-t_i L_j=c_{ij}G,\ t_j M_i-t_i M_j=-c_{ij}F\)，\(c_{ij}\) 为常数或零。循环式 \(t_1c_{23}+t_2c_{31}+t_3c_{12}=0\) 迫全零，故 \(L_i,M_i\) 各为统一标量乘 \(t_i\)，与独立矛盾。

所以 \(h\le3\)，等号时约去公因子得一次 \(q\)，再取竖排固定左逆得二次 \(b\)。\(h=2\) 时竖排像与三份值空间的交至少五维，至多一条线性约束，取两个系数反序变号即可得至多一次的 \(q\)。\(h=1\) 时可取常数。于是两壁上 \(P_i(Vb)=t_i Vq\)，交换切向偏导给出至多二次的 Cauchy 多项式。空间次数为零时 Cauchy 唯一性迫有共同导数迹核列，违背单射。否则由[上轮壁面论证](round-fifty-eight-kernel.md)与体积矩刚性得两个同心球，仍矛盾。

## 7　接回严格证书

有了 \(n\le14\) 或 \(\ell\le9\)，实际非零三元组必为 (5)。[上一轮第 4 节](round-fifty-eight-kernel.md)的同时平移核恒等式把 \(\psi\) 提取为有限维偏导不变族的一员，因为 \(\mathcal T\) 单射使 \(\psi\notin E\)。这将给有限复频谱的非平面临界片，违反[相应排除定理](round-fifty-eight-spectrum.md)。因此该三元组为零，正核可同时酉对角化，给出实单位方向的可见锥分解。代入验证反向，再用严格分离即得 (1)。本轮没有从无散三元组的消失推断可见锥为空。真实匹配列本身就可能给出零三元组，这正是仍需独立攻克的物理问题。
