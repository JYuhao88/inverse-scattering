# 第六十三轮　单行波去相位能量与容量之间的一致正间隙

[本轮报告](round-sixty-three.md) · [第 59 轮恒等式](round-fifty-nine-phase.md) · [第 41 轮 SDP](round-forty-one-cross.md) · [审稿原文](../../experiments/danus/signed-runs/round63-gap/verification.json) · [网关回执](../../experiments/danus/signed-runs/round63-gap/receipt.json)

**证据范围。** 第 1 至 4 节为纸笔证明。独立文字复核给出 correct，但原生提交返回 HTTP 500，无事实编号，未进入 Danus 图。第 5 节为本地推论，未单独送审。[Lean 模块](../../InverseScattering/PhaseCapacityGap.lean)只核验部分标量与剖面步骤。

## 1　紧集上的结论

波数缩放到一。\(K\subset\mathbb R^3\) 任意紧，\(G=\mathbb R^3\setminus K\)。设 \(s\) 全空间局部 Lipschitz，在 \(G\) 中满足 \((\Delta+1)s=0\)，在 \(K\) 上等于 \(-e^{id\cdot x}\)，其中 \(d\) 为任意实单位向量，且 \(s=O(|x|^{-1})\)。取牛顿容量
\[
 4\pi C(K)=\inf\left\{\int_{\mathbb R^3}|\nabla u|^2:
 u\in C_c^\infty(\mathbb R^3;\mathbb R),\quad u\ge1\text{ 于 }K\text{ 的某邻域}\right\}.
\]
对任意 \(B,a>0\)，有 \(\varepsilon(B,a)>0\)。只要
\[
 C(K)\le B,\qquad \sup_z C(K\cap\overline B(z,1))\ge a,
\]
就对**所有中心** \(y\in\mathbb R^3\) 成立
\[
 \boxed{\displaystyle E_y(G;s):=\int_G|\nabla(e^{-i|x-y|}s)|^2
                          \ge4\pi C(K)+\varepsilon(B,a).}              \tag{1}
\]
第二个条件可换成 \(|K|\ge a\)，常数另取。证明不要求直径、曲率、两壁间距、局部 Lipschitz 常数统一受控，也允许 \(K\) 零体积而有正局部容量。此处没有给出可计算的 \(\varepsilon\)。

## 2　接近等号的序列

令 \(v=-e^{-i|x-y|}s,\ \rho=|v|,\ f=\min(1,\rho),\ P=e^{i(d\cdot x-|x-y|)}\)。在 \(K\) 上 \(v=P,\ f=1\)。只需考虑有限外域能量。三函数 \(v,\rho,f\) 均在 \(L^6\) 且全局梯度平方可积。在 \(K\) 上由常值集的梯度性质 \(\nabla v=\nabla P\) 几乎处处。对局部 Lipschitz、属于 \(L^6\)、梯度平方可积、在 \(K\) 上至少为一的实函数，容量下界仍成立。先截大球，截断误差由 Hölder 及 \(L^6\) 尾控制，再乘 \(1+\eta\)、平滑并令 \(\eta\downarrow0\)。所以
\[
 4\pi C(K)\le\int|\nabla f|^2\le E_y(G;s).
\]

反设 (1) 失败，取两端差趋于零的一列，以 \(n\) 作下标。平移使单位闭球内的容量至少为 \(a/2\)，同时去掉入射的常相位。体积版本也可先获得某个正的局部容量。事实上 \(\|\nabla f_n\|_2,\|f_n\|_6\) 由近等号、容量上界和 Sobolev 控制。令 \(w_n=(f_n-1/2)_+\)，因 \(w_n^2\le16 f_n^6\)，其 \(H^1\) 范数有界。对单位方格 \(Q\) 有
\[
 |K_n\cap Q|^{1/3}\le4\|w_n\|_{L^6(Q)}^2\le C_0\|w_n\|_{H^1(Q)}^2 .
\]
求和，得到各交集体积的三分之一次方之和有界。若总体积至少为 \(a\)，则某格交集体积有统一正下界。该格可放入单位球，全空间 Sobolev 给其容量下界。

由于模和相位梯度的正交分解，
\[
 \|\nabla(\rho_n-f_n)\|_2\longrightarrow0,\qquad
 \int_{G_n}|T_n|^2\longrightarrow0,\qquad
 T_n=\Im(\bar v_n\nabla v_n)/\rho_n
\]
其中在零点取零。第一差也在 \(L^6\) 趋零。由 \(f_n=1\) 于 \(K_n\)，体积一致有界。结合 \(|\nabla P_n|\le2\) 得 \(v_n\) 的全空间梯度有界。提取子列使 \(d_n\to d\)，使 \(f_n,v_n\) 在齐次能量空间弱收敛、在 \(L^2_{\rm loc}\) 强收敛并几乎处处收敛到 \(f,v\)。于是 \(0\le f=|v|\le1,\ f\in L^6\)。

近极小性给出两个不依赖移动边界收敛的事实。写 \(\delta_n=\|\nabla f_n\|_2^2-4\pi C(K_n)\to0\)。

* 对非负光滑紧支 \(\eta\)，用 \(f_n+t\eta\) 作比较，先令 \(n\to\infty\) 再令 \(t\downarrow0\)，得 \(-\Delta f\ge0\)。
* 对紧支局部 Lipschitz 的 \(w_n\)，若 \(w_n=0\) 于 \(K_n\) 且梯度能量有界，则任意实 \(t\) 都可用 \(f_n+t w_n\)。解二次不等式得 \(|\int\nabla f_n\cdot\nabla w_n|^2\le\delta_n\|\nabla w_n\|_2^2\)。复测试逐实分量处理。

第二条取 \(w_n=(1-f_n)\eta\)，得
\[
 \int\eta|\nabla f_n|^2
   =\int(1-f_n)\nabla\eta\cdot\nabla f_n+o(1).                           \tag{2}
\]
若 \(f=0\)，则右侧趋零，梯度能量在任意紧集消失。以固定的紧支截断乘 \(f_n\)，截断在单位闭球邻域为一，即有能量趋零的局部容量测试，矛盾。故 \(f\not\equiv0\)。

## 3　散射流决定极限形状

令 \(e_n=\nabla|x-y_n|\)。再抽子列使其几乎处处趋向某一常单位向量 \(e\) 或 \(e=\nabla|x-y|\)。第一种情形包括中心沿某方向逃向无穷远。用 \((1-f_n)\eta\) 测试 \(G_n\) 中的
\(\operatorname{div}\Im(\bar s_n\nabla s_n)=0\)。可先取 \((1-f_n-\epsilon)_+\eta\) 再令 \(\epsilon\downarrow0\)。在 \(f_n<1\) 处，流为 \(f_n^2e_n+f_nT_n\)，其余点的测试梯度几乎处处为零。误差由 \(T_n\) 的外域 \(L^2\) 范数控制。由 \(f_n^2e_n\) 局部 \(L^2\) 强收敛得
\[
                       \int f^2e\cdot\nabla[(1-f)\eta]=0 .
\]
避开可能的中心，用乘积法则得 \((1-f)\operatorname{div}(f^2e)=0\) 几乎处处。若 \(e\) 常值，则在 \(0<f<1\) 上 \(\partial_e f=0\)，两个端点水平集上也如此。\(L^6\) 函数沿该向平移不变必为零，矛盾。

平移使有限极限中心为零，再次统一调整相位。极坐标下在 \(0<f<1\) 上有 \(\partial_r f=-f/r\)，在水平集 \(f=0,1\) 上导数为零。几乎每条射线在远离零的紧段上一维绝对连续，故 \(f\) 不增，\(rf\) 不减且在 \(f<1\) 后恒定。由 \(L^6\) 排除恒一射线的正测集合，得到
\[
                   f(r\omega)=\min(1,A(\omega)/r)
\]
允许 \(A=0\)。积 \(f^6 r^2\) 得 \(A\in L^3(S^2)\)。当 \(L\to\infty\) 时，\(L f(Lx)\) 在任一紧环带上以 \(L^1\) 趋于 \(A(\omega)/r\)。由超调和性，对非负径向测试乘角向测试分离变量，得 \(-\Delta_S A\ge0\) 分布成立。取角向常数测试得总质量零，故 \(A\) 球面调和，必为常数 \(R>0\)。

## 4　从移动集合取回相位

现有 \(f=\min(1,R/r)\)。式 (2) 右端趋于 \(\int(1-f)\nabla\eta\cdot\nabla f=\int\eta|\nabla f|^2\)，因为球外 \(f\) 调和且球上 \(1-f=0\)。故 \(\nabla f_n\to\nabla f\) 局部 \(L^2\) 强收敛。

在 \(r>R\) 的每个紧集上，\(K_n\) 所占体积趋零，由 \(f_n=1\) 于 \(K_n\) 和 \(f<1\) 可知。\(K_n\) 上的 \(v_n\) 流模至多二，其外用 \(\rho_n T_n\) 估计。配合 \(v_n\) 的局部强收敛与梯度弱收敛得 \(\Im(\bar v\nabla v)=0\) 于球外。微分 \(v/f\) 并用球外连通性，得 \(v=\lambda f\)，\(|\lambda|=1\) 为常数。

最后以 \(w_n=\eta(v_n-P_n)\) 使用第 2 节第二条。此项在 \(K_n\) 恒零，梯度平方积分有界。因 \(P_n\to P=e^{i(d\cdot x-|x|)}\) 局部 \(H^1\) 强收敛，结合 \(\nabla f_n\) 的局部强收敛，有
\[
 0=\int\nabla f\cdot\nabla[\eta(v-P)]
   =\frac1R\int_{|x|=R}\eta(v-P)\,dS .
\]
末步由显式球外调和函数和 \(H^1\) 迹给出。故 \(\lambda=e^{i(d\cdot x-R)}\) 在球面几乎处处，进而由连续性处处成立。这与 \(R>0,\ |d|=1\) 矛盾。证明没有从体积收敛直接推出边界值收敛，真正传递指定相位的是最后的双侧变分测试。

## 5　对原题和第 41 轮的含义

**不依赖另一体的能量禁区。** 仍取波数一。令 \(V_\pi=4\pi^4/3,\ R_*=\pi(2.008)^{1/3}\)。存在绝对常数 \(\delta>0\)，使任意不同同测体 \(D,O\) 中的每一个 \(D\) 都满足
\[
       \inf_{y\in\mathbb R^3}\frac{E_y(X_D;s_D)}{4\pi}>R_*+\delta .     \tag{3}
\]
确实，按[三相估计](round-sixty-three-energy.md)记闭填充体 \(K\)。至少一方的差室非空，故由[第 61 轮](round-sixty-one-volume.md)有 \(|K|>2.008V_\pi\)，等容容量不等式给 \(C(K)>R_*\)。取两场在 \(G\) 的共同修正，向 \(K\) 内赋值 \(-p\)。跨界连续由总场零迹保证，局部 Lipschitz 性由各物理壁延拓和线段交界点比较得到。计算 \(E_y(X_D;s_D)\) 时实际散射场在差室中一般不同于此延拓，但额外能量非负，故能量至少为 \(E_y(G;s)\)。

若 \(C(K)\ge R_*+1\)，只用模的能量即可。否则在 (1) 的体积版本取 \(B=R_*+1,\ a=2.008V_\pi\)。取 \(\delta=\tfrac12\min(1,\varepsilon/(4\pi))\) 即得 (3)。这里下界对所有 \(y\) 一致，才可取下确界。任意几何适用。

若 \(D\) 关于某点有光滑正径向图 \(R(u)\)，由[第 59 轮式 (7)](round-fifty-nine-phase.md)及[第 60 轮复算](round-sixty-physical.md)有
\[
 J_d(R)=\left\langle R+4|\nabla_S\sqrt R|^2+
 R|\nabla_S((1-d\cdot u)R)|^2\right\rangle\ge E_y(X_D;s_D)/(4\pi)
\]
其中 \(y\) 为该中心，括号为球面平均。所以 \(J_d(R)\le R_*+\delta\) 排除任意不同匹配体。与仅代入体积阈值的 \(R_*\) 相比，新增区间非空。取常半径 \(b\) 使 \(b+2b^3/3=R_*+\delta/2\)，再作足够小的非球形光滑扰动即可。也可按第 59 轮第 5 节在六个轴端加对 \(J_d\) 影响趋零的任意长光滑尖峰。此比较只针对这条阈值，未声称所有此类几何均超出仓库其他充分条件。非显式 \(\delta\) 限制了直接数值判定。

**向严格正定证书传递。** 在[第 41 轮](round-forty-one-cross.md)完整拼接的剩余情形，设 \(F\) 为公共内入射行，\(S\) 为 \(G\) 中公共负出射单层行。令 \(N=\fint_D F^*F\succ0\)，并定义
\[
 H_y=\int_G [\nabla(e^{-i|x-y|}S)]^*[\nabla(e^{-i|x-y|}S)] .
\]
此矩阵有限，因为在无穷远去相位梯度是 \(O(|x|^{-2})\)。对每个实际原子 \(z\)，\(Fz\) 等于 \(c_z e^{id_z\cdot x}\)，\(z^*Nz=|c_z|^2\)。取 \(B\ge C(K)\) 和可用的任一正局部容量下界 \(a\)。由 (1)，任意有限个中心、非负权重和为一时，有
\[
 z^*\left[(4\pi C(K)+\varepsilon)N-\sum_j t_j H_{y_j}\right]z\le0 .
\]
因此若括号中的矩阵加上任一在所有原子上二次值为零的已知厄米形式后严格正定，就同时排除了所有实方向。特别是去掉 \(\varepsilon\) 后**半正定**已经足够，由 \(N\succ0\) 可得严格裕量。只为这个最后的定性推论，逐几何严格不等式也足够。若需全几何统一裕量才用完整紧性论证。第 41 轮分解随后给出其四块正定证书存在性，不要求单层辐射单射。未证明上述半正定条件对任意双壁成立，亦不能把各原子成立的下界用于任意带负号的线性组合。
