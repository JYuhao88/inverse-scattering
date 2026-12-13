# 第七十三轮　两体同时移动时，横交的能量和实功

[上一轮第 2 节](round-seventy-two-tail.md) · [第六十九轮真实静态中心](round-sixty-nine-energy.md) · [第六十九轮稀疏实现](round-sixty-nine-realize.md)

第 72 轮的式 (9) 对任意横交要求一体固定。本轮去掉这一限制，并给出两个**有符号**的实功比较式。即使两体是分别逼近同一实体中心、彼此没有任何交集的细网格，估计仍然成立。没有假定交集能支撑任何非零测试，也不需要并体有光滑壁或连通外域。

## 1　对象、尺度及结论

固定 \(D\Subset B_L\Subset B_T\subset\mathbb R^3\)。三体 \(D,I,J\) 都是有界非空连通光滑实体，外域连通，且 \(\bar I,\bar J\subset B_L\)，\(I\ne J\)。设 \(V_X\) 在 \(\bar X\) 为一，外域解 \((-\Delta+1)V_X=0\) 且衰减。令
\[
 \mu_X=\frac{(-\Delta+1)V_X}{4\pi},\qquad
 e=\|V_I-V_D\|_{H^1(\mathbb R^3)}+\|V_J-V_D\|_{H^1(\mathbb R^3)}.
\]
测度包括体内体积项。\(e\to0\) 等价于两份测度在共同闭球上都弱趋 \(\mu_D\)。一个方向由分布收敛、非负性及总质量有界，反方向用 \(\|V_X\|_{H^1}^2=4\pi\mu_X(\bar B_L)\) 和分布方程确定弱极限。

相同的真实单束 \(e^{ikd\cdot x}\)，\(d\) 任取实单位向量，\(k\) 任取固定正频紧区间内的数。以下估计对它们一致。\(U_X\) 是在实体中补零的声软总场，\(A_X\) 是其出射修正按 \(e^{ikr}/r\) 归一的远幅，\(q_X\) 是固体外法向的外侧压力 \(\partial_n U_X\)。写
\[
 \begin{gathered}
 H=H^1(B_T),\qquad X_Y=\{v\in H:v=0\ \text{a.e. in }Y\},\\
 L_Y(v)=\int_{\partial Y}q_Y\bar v,\qquad
 w=U_J-U_I,\quad S=\|w\|_H,\quad F=A_J-A_I,\\
 W=4\pi\Re F(d)+2k\Im\int_{S^2}\overline{A_I} F .
 \end{gathered}
\]
\(H\) 采用梯度和体积平方积分之和为平方范数。不同光滑实体必有一块开放差域，故外域唯一延拓给 \(S>0\)。

**场差范数。** 在足够小的静态邻域内有某个一致 \(\alpha>0\)，使
\[
 \left|S^2-\|L_I\|_{X_J^*}^2-\operatorname{dist}_H(U_I,X_J)^2\right|
                  \le C e^\alpha S^2 .                                 \tag{1}
\]
这里对偶范数取 \(H\) 在 \(X_J\) 上的限制。另设 \(E=B_T\setminus\bar D\)，则对每个固定整数 \(r\ge0\)，
\[
 \|\operatorname{Tr}_{\partial D}w\|_2+
       \sup_{\|v\|_{H^1(E)}\le1}\left|\int_E wv\right|
       +\|F\|_{C^r(S^2)}\le C_r e^\alpha S.                               \tag{2}
\]
误差以**这两个实际总场之间的差**为尺度。若两实体之间远比各自到中心更接近，这一归一化依旧有效。

**横交实功。** 记 \(M=X_I\cap X_J\)，\(P\) 为 \(H\) 到 \(M\) 的正交投影，
\[
 a_Y=(1-P)U_Y,\qquad d_Y=\|a_Y\|_H,\qquad
 C_Y=\int_{B_T}(|\nabla a_Y|^2-k^2|a_Y|^2).
\]
\(d_Y\) 是要让第 \(Y\) 个场也在另一体上消失所需的最小 \(H^1\) 改变量。得到两种误差尺度，
\[
 \begin{aligned}
 |W-(d_J^2-d_I^2)|&\le C e^{2/5}(d_I^2+d_J^2),\\
 |W-(C_J-C_I)|&\le C e^\alpha S^2,\\
 (1-C e^{2/5})d_Y^2&\le C_Y\le d_Y^2,\qquad
 0\le S^2-\|a_J-a_I\|_H^2\le C e^{2\alpha} S^2 .                       \tag{3}
 \end{aligned}
\]
任一成本差严格超过对应误差就排除 \(W=0\)，故排除同测。没有把两份成本之和默认成 \(O(S^2)\)。若 \(J\subset I\)，\(M=X_I\) 且 \(d_I=0\)，故 \(W>0\)，反向包含则 \(W<0\)。一般横交时两侧可抵消，(3) 并不单独给出一般唯一性。

## 2　两份自乘恒等式恢复归一化差场的极限壁迹

[事实 e550687c9f242f43](../../experiments/danus/signed-runs/round73-energy/e550687c9f242f43.md) · [核验 45c22f078d672e60](../../experiments/danus/signed-runs/round73-energy/verification.json)

设 \(z=w/S\)。以 \(T_k\) 记截球上的精确出射 Dirichlet 到 Neumann 映射，法向沿半径增大。由[第 72 轮 Green 配对](../../experiments/danus/signed-runs/round72-tail-static/32e37a6bb7c4731a.md)，
\[
 B(u,v)=\int_{B_T}(\nabla u\cdot\nabla\bar v-k^2 u\bar v)
       -\int_{\partial B_T}\bar v\,T_k u,\qquad
 B(w,v)=L_I(v)-L_J(v),\quad W=\Re\{L_I(U_J)-L_J(U_I)\}.                \tag{4}
\]
特别是 \(B(z,v)=0\) 对每个 \(v\in M\) 成立。

当 \(e\to0\)，抽取收敛的入射参数及弱 \(H\) 极限 \(z_0\)。记 \(R_Y=1-V_Y,\ b=\min(R_I,R_J)\)，则
\[
 b\in M,\quad \|b-R_D\|_H\le C e,
\]
因为绝对值链式法则可用于 \(R_I-R_J\)。对任何支撑远离 \(\bar D\)、允许到达外球的光滑 \(\psi\)，用 \(b\psi/R_D\) 测试，分母在支撑内有正下界。过极限并用光滑壁密度，得 \(B_*(z_0,v)=0\) 对所有 \(v\in X_D\) 成立。它只给外部方程，没有给零迹。

关键是利用同一物理场的零迹和表面源。设 \(\mathcal L_k=\Delta+k^2\)，尖括号使用双线性分布配对。对内部紧支测试 \(\phi\)，
\[
 \langle\mathcal L_k U_Y,U_Y\phi\rangle=0,
 \qquad \mathcal L_k U_Y=q_Y\,dS_{\partial Y}.
\]
两份相减并除以 \(S\)，精确得到
\[
 \langle\mathcal L_k z,U_J\phi\rangle+
 \langle\mathcal L_k U_I,z\phi\rangle=0 .                                \tag{5}
\]
由[真实中心稳定性](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)，两体未经归一的总场强趋 \(U_D\)。于是 (5) 的第一项极限为零，因为 \(U_D\phi\) 就是极限外域零迹测试。第二项给
\(q_D\operatorname{Tr}z_0=0\) 于 \(\partial D\)。

[第 55 轮有限阶证明](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)作用于实总场的外侧。其实部不恒零，在任意壁点实法导总有有限阶非零切向喷射。否则由零迹及法向递推得到平坦解，与调和提升、奇反射后的局部有限阶矛盾。每个零点都有一个首个非零 Taylor 多项式，因而不是零集的密度一点。这证明 \(q_D\ne0\) 几乎处处。故 \(z_0\) 零迹，再由外域唯一性得 \(z_0|_E=0\)。

并不需要 \(z_0\) 在 \(D\) 内为零。任取 \(X_J\) 中的变化单位测试 \(v\)，其弱极限 \(v_0\in X_D\)。事实上对 \(\phi\in C_c^\infty(D)\) 用 \(v\phi\) 测 \(V_J\) 的方程，\(V_J\to1\) 在 \(D\) 内强收敛，得到 \(\int_D v_0\phi=0\)。故 \(\int z\bar v\to0\)，用到 \(z\) 在 \(B_T\) 中强 \(L^2\) 紧性和两个极限支撑不交。外球附近是固定自由环带，出射延拓和内正则性给外球迹强趋零。于是
\[
 B(z,v)=\langle z,v\rangle_H+o(1)\|v\|_H,\qquad v\in X_J .                \tag{6}
\]
限制 (4) 到 \(X_J\) 并记相应正交投影为 \(P_J\)，得 \(\|L_I\|_{X_J^*}=\|P_Jw\|_H+o(S)\)。余项 \((1-P_J)w=-(1-P_J)U_I\)。这就去掉了第 72 轮式 (9) 的固定壁限制。

## 3　范数与远幅的幂次误差

[事实 07eea511eb53a420](../../experiments/danus/signed-runs/round73-energy-rate/07eea511eb53a420.md) · [核验 bcf68c5a08640e6d](../../experiments/danus/signed-runs/round73-energy-rate/verification.json)

[第 69 轮双体上界](../../experiments/danus/signed-runs/round69-overlap/348db8446d16d062.md)给 \(\|U_Y-U_D\|_H\le C e\)，其中 \(U_D\) 用当前入射参数。由 \(\|b-R_D\|_H\le Ce\)，对 \(h\in H^2(B_T)\) 有
\[
        |B(z,\overline{R_D h})|\le C e\|h\|_{H^2}.                       \tag{7}
\]
只须减去共同零测试 \(\overline{b h}\)，再用三维 \(H^2\) 乘 \(H^1\) 到 \(H^1\) 的有界性。

**除法估计。** 外域 \(E\) 上的 \(\psi\) 若属 \(H^2\)，在 \(\partial D\) 零迹且在固定壁领圈中属 \(H^3\)，则其补零延拓等于 \(R_D h\)，其中 \(\|h\|_{H^2}\) 受上述两范数控制。边界点引理给 \(R_D\) 在固定壁外等于法向距离 \(t\) 乘正光滑因子。局部除以 \(t\) 可写为 \(\int_0^1\partial_t\psi(y,st)\,ds\)，至多两阶导数在 \(L^2\) 中至多损失 \(s^{-1/2}\)，可积。再延拓商至整球。特别地 \(U_D=R_D h_D\)，其中 \(\|h_D\|_{H^2}\) 对实验参数一致有界。

在 (5) 中把两个总场都替换成 \(U_D\)，代价为 \(C e\|\phi\|_{H^2}\)。由 (7)，第一项也有同样的界。壁上 \(H^2\) 测试可用法向常值加截断延拓，故
\[
 \|q_D\operatorname{Tr} z\|_{H^{-2}(\partial D)}\le C e,\qquad
 \|q_D\operatorname{Tr} z\|_2\le C e^{1/5}.
\]
第二式由 \(H^{1/2}\) 一致界插值而得。壁点、频段和方向构成紧集，由有限阶和光滑依赖，在有限张局部图中各有一个纯方向导数具有正下界，其阶数不超过某个固定 \(m\ge1\)。于是
\[
       |\{|q_D|\le s\}|\le C s^{1/m}.
\]
具体地，在导数阶 \(j\ge1\) 的图内，对每条平行线取子水平集长度 \(l\)。可选 \(j+1\) 个点间隔至少 \(l/(3j+3)\)，其 \(j\) 阶差商至多 \(C_j s/l^j\)，由差商中值定理得到 \(l\le C s^{1/j}\)。零阶图直接处理。利用 \(\operatorname{Tr} z\) 的 \(L^4\) 界，
\[
 \|\operatorname{Tr} z\|_2^2\le C\left(s^{-2}e^{2/5}+s^{1/(2m)}\right).
\]
取 \(s=e^{4m/[5(4m+1)]}\) 得 (2) 所需的
\(\alpha=1/[5(4m+1)]\)。

为估计外域，给 \(v\in H^1(E)\)，解 \((-\Delta-k^2)\psi=v\)，内壁零值、外球精确出射条件。固定壁外域逆和局部正则性给除法估计所需的两范数 \(\le C\|v\|_{H^1(E)}\)。这里将源在外球之外补零，跨外球只用 \(L^2\) 源保证 \(H^2\)，壁附近独立得到 \(H^3\)。在 \(\psi\) 一侧分部，球面映射在双线性配对下对称，故
\[
 B(z,\bar\psi)=\int_E z v-\int_{\partial D}\operatorname{Tr} z\,\partial_n\psi.
\]
由 (7) 和壁迹界得到 (2) 的中间一项。固定中间球 \(L<R<T\) 附近，调和提升 \(e^{kt}z(x)\) 的光滑球平均公式把各阶导数化为有界 \(H^1(E)\) 测试，均为 \(O_r(e^\alpha)\)。出射表示给同率的远幅和外球 \(H^{1/2}\) 迹。

还要控制 \(D\) 内的测试。对 \(v\in X_J\)，取 \(\chi\) 紧支且在 \(\bar D\) 邻域等于一。以 \(|\chi v|^2/(R_J+\rho)\) 测试外部方程 \((-\Delta+1)R_J=1\)。先用有界截断，配方再取 Fatou 极限得
\[
 \int\frac{|\chi v|^2}{R_J+\rho}\le\|\chi v\|_H^2 .
\]
用加权 Cauchy–Schwarz 后令 \(\rho\downarrow0\)，由 \(\|R_J\|_{L^2(D)}\le e\) 得
\[
 \left|\int_D z\bar v\right|\le C\|v\|_H
       \left(\int_D |z|^2 R_J\right)^{1/2}\le C\sqrt e\,\|v\|_H .
\]
故 (6) 的误差可改为 \(C e^\alpha\|v\|_H\)。这就证明了 (1)，同时有
\[
                    \|P w\|_H\le C e^\alpha S .                        \tag{8}
\]

## 4　共同零迹约束给出横交两侧的实功差

[事实 0f096c474ac15a94](../../experiments/danus/signed-runs/round73-energy-work/0f096c474ac15a94.md) · [核验 49680769f600102f](../../experiments/danus/signed-runs/round73-energy-work/verification.json)

先考虑 \(B\) 在 \(M\) 上的限制。它在充分小的静态邻域内统一可逆。若无统一下界，取单位测试解趋近齐次。第 2 节的 \(b\psi/R_D\) 给外域恢复，而 \(M\subset X_J\) 使弱极限属于 \(X_D\)，故极限为零。紧嵌入、外球实部上界和单位规范矛盾。在每个闭子空间 \(M\) 上，加充分大倍的紧体积型即可得到强制性，故 Fredholm 指数为零。这样可直接取唯一 \(u_0\in M\) 满足
\[
             B(u_0,v)=B(U_I,v)=B(U_J,v),\qquad v\in M.
\]
不需把 \(I\cup J\) 当作原问题允许的光滑散射体。

令 \(x=U_I-u_0,\ y=U_J-u_0\)。这两列分别在各自实体内为零，对 \(M\) 满足齐次方程。将任意一个非零列规范成单位 \(H\) 范数，记 \(u\)。上一节的加权测试在 \(D\) 给出
\[
 m_0^2:=\|u\|_{L^2(D)}^2\le C\sqrt e\,\|u\|_{L^{12/5}(D)}
         \le C\sqrt e\,m_0^{3/4},
\]
此处用了 \(\|R_Y\|_{L^6(D)}\le C e\)。故 \(m_0\le C e^{2/5}\)，乘法迹估计给 \(\|\operatorname{Tr}_{\partial D}u\|_2\le C e^{1/5}\)。若 \(h_0=\|u\|_{L^2(E)}\)，用上一节的外域辅助问题取源 \(\bar u\)。其 \(H^2\) 范数受 \(C h_0\) 控制，固定壁附近的 \(H^3\) 范数一致有界。按 (7) 和分部公式，
\[
                   h_0^2\le C(e+e^{1/5}h_0).
\]
故 \(h_0\le C e^{1/5}\)。自由环带和出射表示给外球 \(H^{1/2}\) 迹及各阶远幅同样的界。因此 \(\|Pu\|\le C e^{1/5}\) 且
\[
 \Re B(u,u)=1+O(e^{2/5})=\|(1-P)u\|_H^2+O(e^{2/5}).
\]
由 (4)，\(W=\Re B(y-x,x+y)\)。两个混合项的体积部分实部抵消，球面项至多 \(C e^{2/5}\|x\|_H\|y\|_H\)。恢复规范即得 (3) 第一行，并有
\(\|F\|_{C^r}\le C_r e^{1/5}(d_I^2+d_J^2)^{1/2}\)。

## 5　用正部包络将实功误差换成真实场差尺度

[事实 6b6884a963a2f0ea](../../experiments/danus/signed-runs/round73-energy-corrected/6b6884a963a2f0ea.md) · [核验 f30ea1a4cc179528](../../experiments/danus/signed-runs/round73-energy-corrected/verification.json)

记 \(h=a_I+a_J\)，则 \(W=\Re B(w,h)\)。困难在于 \(h\) 的梯度可能远大于 \(S\)。然而在 \(I\cup J\) 内有 \(|h|=|w|\)。令
\[
                        l=(1-P)|w| .
\]
这是实函数。对任意相位 \(\theta\)，实函数 \(\Re(e^{i\theta}h)-l\) 属于 \(M^\perp\)，其正部属于 \(M\)。以正部测试，正部范数必须为零。取可数稠密相位得到
\[
        |h|\le l\ {\rm a.e.},\qquad \|l\|_H\le\||w|\|_H\le S .
\]
所以 \(\|h\|_{L^2(B_T)}\le S\)。在外球固定领圈，\(h\perp M\) 使它解 \((-\Delta+1)h=0\) 且具有外球零 Neumann 条件，局部正则性给 \(\|\operatorname{Tr}_{\partial B_T}h\|_{H^{1/2}}\le C S\)。

在 \(\Re B(w,h)\) 中，实 \(H\) 内积项等于 \(d_J^2-d_I^2\)。扣去的质量项为 \((1+k^2)\Re\int w\bar h\)。此处把 \(w\) 换成 \(a_J-a_I\) 只损失 \(C e^\alpha S^2\)，由 (8) 和包络估计立即得到。球面项由第 3 节的外球迹界同阶控制。故
\[
                  W=C_J-C_I+O(e^\alpha S^2).
\]
(8) 和正交性还给 (3) 最后一项。

为核实 \(C_Y\) 为正且有相对误差，把 \(a_Y\) 规范成单位列。它在 \(Y\) 中为零，故第 4 节在 \(D\) 内的范数、壁迹估计不变。外部测试换成 \((-\Delta+1)\psi=u\)，内壁零 Dirichlet、外球零 Neumann。由 \(u\perp M\) 和同样的 \(b\) 替换，仍有 \(h_0^2\le C(e+e^{1/5}h_0)\)，故 \(C_Y=d_Y^2(1-O(e^{2/5}))\)。

## 6　反驳检查与适用边界

* **相交集趋空。** 不用 \(U_J-U_I\) 在某个趋近 \(D\) 的实体内为零。恢复共同壁迹靠 (5)，测试靠 \(M\) 中的函数在**并集**上同时消失。
* **差场极小。** 在 (5) 中先精确相减再除以 \(S\)，只有已经规范的 \(z\) 和未经规范的单体场相乘。没有出现 \(e/S\) 的放大因子。
* **两份接近的成本。** 第 4 节不能把 \(\|x+y\|_H\) 直接换成 \(S\)。第 5 节只需和的 \(L^2\) 与外球迹，故能在不控制梯度比的条件下得到第二种精度。
* **极限方向。** (2) 是远幅差的上界，单独不能由 \(F=0\) 推 \(w=0\)。横交的充分排除须实际检验 (3) 的成本差，不能把 \(C_I,C_J\) 各自非负当作差有确定符号。这里没有证明一般几何单平面波唯一性。

四项均经 Danus 文字审稿首次接受，归档校验和已核对。未对相应 PDE 及泛函分析步骤作 Lean 内核验证。
