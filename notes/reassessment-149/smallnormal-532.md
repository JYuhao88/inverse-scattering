# 第 532 轮　法向方程的静态谱隙与内壁两行定量检验

[42 法向方程](../audit-20261212/round-forty-two-normal.md) · [528 控制](allwords-528.md) · [529 高阶块](loop-529.md) · [530 联合反模型](gram-530.md) · [531 伪核](normal-531.md)

## 1　固定壁的结论

取任一原题允许的固定实体 \(K\)，记连通外域 \(X\)，整壁 \(\Gamma\)，\(n\) 指向 \(X\)，\(H=\operatorname{div}_\Gamma n\)。在 \(\Gamma\) 用复 Hilbert 空间 \(\mathcal H=H^{1/2}(\Gamma)\) 和反对偶 \(\mathcal H'=H^{-1/2}(\Gamma)\)，配对第一槽共轭。外 DtN \(\Lambda_t\) 沿 \(n\) 取法导。波数 \(t>0\) 用出射条件，\(t=0\) 用无穷远衰减。定义
\[
 T_{t,d}Q=n\cdot\Lambda_t(nQ)+HQ+it(n\cdot d)Q,\qquad |d|=1,\quad d\in\mathbb R^3 .
\]
记 \(T_0=T_{0,d}\)。以 \(Q_{t,d}\) 表示入射 \(\exp(itd\cdot Y)\) 的真实总场法导，\(Q_0=-\partial_n u_0\)，其中 \(u_0\) 是壁值一、无穷远衰减的外调和势。第 42 轮给出 \(T_{t,d}Q_{t,d}=0\)，由外 Dirichlet 解的唯一性或单层表示有 \(S_t^-Q_{t,d}=\exp(itd\cdot Y)\) 于 \(K\)。静态对应式为 \(S_0^-Q_0=1\)。

**定理。** 在 \(\mathcal H\) 中取 \(a=Q_0/\|Q_0\|\)，\(V=a^\perp\)。定义只依赖单壁的实常数
\[
 \begin{aligned}
 \lambda_0&=\inf_{v\in V,\ \|v\|=1} -\langle v,T_0v\rangle,\\
 \delta_t&=\sup_{v\in V,\ \|v\|=1}
       \Re\langle nv,(\Lambda_t-\Lambda_0)(nv)\rangle,\qquad
 c_t=\lambda_0-\delta_t .
 \end{aligned}                                                       \tag{1}
\]
则 \(\lambda_0>0,\ \delta_t=O(t^2)\) 当 \(t\downarrow0\)。在任何满足 \(c_t>0\) 的固定正波数，对所有实单位 \(d\) 一致有
\[
 \ker T_{t,d}=\mathbb C Q_{t,d},\qquad
 \|T_{t,d}Q\|_{\mathcal H'}\ \ge\
 c_t\,\operatorname{dist}_{\mathcal H}(Q,\mathbb C Q_{t,d}).          \tag{2}
\]
无须内件无把手、外域单连通或边界曲率符号。条件 \(c_t>0\) 是充分条件。在零附近可统一取 \(c_t\ge\lambda_0/2\)。

**无需真实入射解的直接判据。** 对任何一张原壁上的完整复候选荷空间 \(P\subset\mathcal H\)，设
\[
 \beta=\|\Pi_P a\|,\qquad b_t=\sup_{|d|=1}\|T_{t,d}a\|_{\mathcal H'} .
\]
其中 \(\Pi_P\) 是 \(\mathcal H\) 正交投影。若 \(c_t>0\)，则对每个方向及每个 \(Q\in P\)
\[
 \|T_{t,d}Q\|_{\mathcal H'}\ge
      (c_t\sqrt{1-\beta^2}-b_t\beta)\,\|Q\|_{\mathcal H}.             \tag{3}
\]
括号严格正即排除一切方向。这里 \(b_t=O(t)\)，也可用
\(\|n\cdot(\Lambda_t-\Lambda_0)(na)\|_{\mathcal H'}+
t(\sum_j\|n_ja\|_{\mathcal H'}^2)^{1/2}\)
作上界。此式比较的是静态平衡荷与整簇的夹角，允许任意重数。若 \(P\) 本身含接近平衡荷的列，(3) 可能失效。第 4 节对这种情形另给带阶数的估计。

## 2　静态核和稳定性证明

令 \(W_0\) 是壁值 \(nQ\) 的逐分量外调和衰减解。先对光滑荷分部，得
\[
 -\langle Q,T_0 Q\rangle
     =\int_X (|\operatorname{curl}W_0|^2+|\operatorname{div}W_0|^2).   \tag{4}
\]
确实，先减去 \(\int_X|\nabla W_0|^2\)，余项是边界上
\(\Re[(N\cdot\bar W_0)\operatorname{div}W_0-
N\cdot((\bar W_0\cdot\nabla)W_0)]\)
的积分，\(N\) 为积分域外法向。在内壁 \(N=-n\)，两项的法导抵消，剩下 \(-H|Q|^2\)。大球项因场为 \(O(r^{-1})\)、导数为 \(O(r^{-2})\) 而消失。调和 Green 公式给梯度能量为 \(-\langle nQ,\Lambda_0(nQ)\rangle\)。由迹估计及稠密性延拓至 \(\mathcal H\)。

若 (4) 为零，将 \(W_0\) 在 \(K\) 内补零。因原壁切向迹为零，全空间分布旋度为零，故补零场是一个 \(H^1_{\rm loc}\) 势的梯度。此势在连通的 \(K\) 上恒定，外部调和，内外值迹相同。外部有 \(W_0=A/r+O(r^{-2})\)，余项可微分至下一阶。由散度为零得 \(\widehat x\cdot A=0\) 对所有方向成立，故 \(A=0\)。势沿射线有极限，半径 \(r\) 球上振幅差为 \(O(r^{-1})\)，极限与方向无关。减去极限后，外 Dirichlet 唯一性给出势为 \(u_0\) 的常数倍。反过来 \(-\nabla u_0\) 实现 \(nQ_0\) 的外迹，且散度和旋度都零。于是 (4) 的零空间恰为 \(\mathbb C Q_0\)。这一步在全空间取原函数，未把一般外域中的闭形式预设为恰当形式。

为核查正谱隙，可在任一固定外领圈上用迹估计和带边界项的 Poincaré 不等式得到
\[
 \|Q\|_{\mathcal H}^2\le
 C\big(\|\nabla W_0\|_{L^2(X)}^2+\|Q\|_{L^2(\Gamma)}^2\big)
 \le C'\big(-\langle Q,T_0Q\rangle+\|Q\|_{L^2(\Gamma)}^2\big).
\]
第一步用了 \(Q=n\cdot W_0|_\Gamma\)。若 \(\lambda_0=0\)，取 \(V\) 内单位极小列，弱收敛并在 \(L^2(\Gamma)\) 强收敛。由 (4) 的非负性和弱下半连续性，极限落在 \(V\cap\mathbb C Q_0=\{0\}\)。所示估计与单位范数矛盾。

零附近的算子解析性可直接从 [528 §2](allwords-528.md) 的单层核得到。壁单层 \(S_t:\mathcal H'\to\mathcal H\) 在零点可逆，局部用
\(\Lambda_t=(\partial_n^+ S_t)S_t^{-1}\)，其中括号为外法导迹。核减去静态项后常数项的法导为零，后续距离幂逐项法导只留下低阶项，跳跃项与频率无关。由此在 \(\mathcal H\to\mathcal H'\) 范数下 \(\Lambda_t\) 解析。对实 \(t\) 有 \(\Lambda_{-t}=\overline{\Lambda_t}\)，负号侧取解析延拓。外 Dirichlet 双线性 Green 配对给 \(\Lambda_t^t=\Lambda_t\)，故 Hermitian 部为 \((\Lambda_t+\Lambda_{-t})/2\)。这证明 (1) 的二阶估计。正频率上不要求用单层逆定义 DtN。

记 \(r_V:\mathcal H'\to V'\) 为限制，\(A_{t,d}=r_V T_{t,d}|_V\)。在 \(c_t>0\) 时
\[
 -\Re\langle v,A_{t,d}v\rangle\ge c_t\|v\|^2,\qquad v\in V .
\]
因 \(it(n\cdot d)\) 不贡献实部，常数与方向无关。由复 Lax–Milgram，\(A_{t,d}\) 可逆且逆范数至多 \(1/c_t\)。真实法导非零，故不能属于 \(V\)。每个 \(Q\) 有唯一分解 \(Q=\alpha Q_{t,d}+v\)，其中
\[
                         v=A_{t,d}^{-1} r_V T_{t,d}Q .                \tag{5}
\]
这就证明 (2)。若改按静态单位向量正交分解 \(Q=\alpha_0 a+v_0\)，则 \(Q\in P\) 给出 \(|\alpha_0|\le\beta\|Q\|\)、\(\|v_0\|\ge\sqrt{1-\beta^2}\|Q\|\)。对 \(T_{t,d}v_0+\alpha_0T_{t,d}a\) 用逆三角不等式得 (3)。

**固定方向的延拓边界。** 另有一个只约束伪核的推论。固定 \(K,d\)，若 \(\dim_\mathbb C\ker T_{t,d}\ge2\)，则 \(A_{t,d}\) 必不单射。这类正波数在每个有界区间内至多有限。确实，\(\Lambda_t\) 在每个正实频率附近为解析算子族，\(\Lambda_t-\Lambda_0\) 从 \(\mathcal H\) 到 \(\mathcal H'\) 紧。可将外问题截到固定大球，球上用精确出射 DtN。其球谐乘子为 \(t h_l^{(1)\prime}(tR)/h_l^{(1)}(tR)\)，在任一正实频率的小复邻域对大阶等于 \(-(l+1)/R+O(1/l)\)，由固定参数球 Hankel 大阶式及递推得到。故球 DtN 解析且减去静态项后紧。截断域的弱形式相对静态形式只多出紧的体积质量项及这份球面差，零内迹时用外唯一性即可解析求逆。对固定内迹取同一有界提升，求解校正再取弱法导，得到内壁 DtN 的相同解析性与紧差。于是 \(A_{t,d}\) 是沿非负实轴解析的 \(A_0\) 加紧扰动，解析 Fredholm 定理和零点可逆性给出上述推论。该结论不能消去给定频率的伪核，也不限制真实荷落进夹层空间的可能性。

## 3　把内点导数转成预选的壁测试

令 \(0\in K\)，取任意固定整数 \(N\ge1\)。对 \(Q\in\mathcal H\) 定义有限向量
\[
 J_{t,d}Q=
 \left(\partial_Y^\gamma(\partial_{Y_j}-itd_j)
                    S_t^-Q(0)\right)_{|\gamma|=N-1,\ 1\le j\le3}.
\]
这里微分作用在内解上，然后取原点值。核与原点有正间隔，故算子范数在零附近一致有界，且关于 \(t\) 解析。由 \(J_{t,d}Q_{t,d}=0\)，(5) 给出
\[
 J_{t,d}=L_{t,d}T_{t,d},\qquad
 L_{t,d}=J_{t,d}|_V A_{t,d}^{-1} r_V .                              \tag{6}
\]
可在左边再接任意固定矩阵。特别是在 \(t\) 足够小时，\(L_{t,d}\) 具有一致的算子 Taylor 余项
\[
 \left\|L_{t,d}-\sum_{\ell=0}^N t^\ell L_\ell(d)\right\|
       _{\mathcal H'\to\mathbb C^{3\binom{N+1}{2}}}\le C_N t^{N+1}.
                                                                         \tag{7}
\]
每个 \(L_\ell(d)\) 是至多 \(\ell\) 次的方向多项式。这由 \(A_{0}^{-1}\) 处的 Neumann 展开得到，方向每出现一次至少带一个 \(t\)。因此任一有限阶的截断测试只需事先在固定壁上选有限个 \(\mathcal H\) 测试函数，用已知 \(t,d\) 合成。其系数由静态逆和零频 Taylor 数据决定，无需知道真实荷或夹层模态。式 (6) 是精确分解，(7) 只能在另有下界控制余项时用于拒绝。

## 4　第 530 轮反模型的定量拒绝

用 [528 §§4–6](allwords-528.md) 和 [530 §6](gram-530.md) 的顺序和归一化。物理波数一，\(I=eK\)，\(Q_e(z)(Y)=e q_I(z)(eY)\)，其中 \(z=(z_1,z_2)\in\mathbb C^2\) 是两份实室列的任意复组合。此处 \(N\) 取外球谱簇角阶，\(t=e\)。有常数 \(c>0\)，对所有充分小正 \(\eta\)，再对充分小的 \(e>0\)（可依赖 \(\eta\)），有
\[
 \boxed{\quad
       \|T_{e,d}Q_e(z)\|_{\mathcal H'}\ge c\,e^N\eta^{-1}|z|
       \qquad(|d|=1,\ z\in\mathbb C^2).\quad}                         \tag{8}
\]
事实上可以只读取下面两项复标量。它们的测试系数可在小孔尺度及外壁最终控制参数选定前固定。

写 \(g_e(x)=S_O^-q_O(z)(x)\) 为物理外壁的内单层。夹层补零公式给
\(S_e^-Q_e(z)(Y)=g_e(eY)\) 在 \(K\) 内成立。根据 [529 §2](loop-529.md) 的外壁谱列收敛，在原点固定小球中有
\[
 \eta g_e(x)=U_z(x)+\big(O(\eta)+o_\eta(1)\big)|z|,\qquad
 U_z(x)=j_N(|x|)(z_1F_1+z_2F_2)(\widehat x).
\]
误差在 \(C^N\) 中成立，因为外壁与该球有固定间隔，可对层核直接微分。这里 \(o_\eta(1)\) 指先固定 \(\eta\) 后令 \(e\to0\)。\(U_z\) 的 \(N-1\) 阶导数在原点为零，\(N\) 次齐次首项为两独立实球谐的齐次延拓乘 \(1/(2N+1)!!\)。于是
\[
 \eta e^{-N}J_{e,d}Q_e(z)=\mathcal M z+
                  \big(O(\eta)+o_\eta(1)\big)|z|,\qquad
 \mathcal M z=(\partial^\gamma\partial_j U_z(0))_{\gamma,j} .         \tag{9}
\]
链式法则对 \(\partial_{Y_j}-ied_j\) 也提出一个 \(e\)，所以误差对所有 \(d\) 一致。\(\mathcal M\) 在 \(\mathbb C^2\) 上单射。取其任一固定左逆 \(B\)，设
\[
                   \mathcal L_N(e,d)=B\sum_{\ell=0}^N e^\ell L_\ell(d).
\]
由 (6)–(7) 和 (9) 得
\[
 \left|\eta e^{-N}\mathcal L_N(e,d)T_{e,d}Q_e(z)-z\right|
       \le \big(O(\eta)+o_\eta(1)+O_\eta(e)\big)|z|.
\]
最后一项用到 \(\|Q_e(z)\|_{\mathcal H}\le C_\eta |z|\)，见 528 (4) 对最终实虚两列的估计，以及 \(T_{e,d}\) 的一致有界性。依次选参可使右边至多 \(|z|/2\)。所以同一对复数读数的范数至少为 \(e^N|z|/(2\eta)\)。\(\mathcal L_N\) 范数一致有界，得到 (8)。在物理壁上相应算子满足
\((T_{1,d}^{I}q_I)(eY)=e^{-2}T_{e,d}Q_e(Y)\)，(8) 的范数始终在固定壁 \(\partial K\) 上计算。

这给出了内壁独立检验。第 530 轮已使该壁四个生成元的全部和差正交以及两壁的预定有限阶矩精确成立。此处的两行仍要作用在整壁复法向残差上，包含真实外 DtN。测试多项式的阶数随 \(N\) 变化，正下界也随 \(e\) 变小，不存在由这里推得的统一截断阶或固定正余量。此族已有第 529 轮的其他排除，新增的是低频核的无拓扑刻画、稳定性和对该族任意换列的两行下界。一般非退化固定对是否必违反法向方程仍未证明。本稿为项目内纸笔推导，未经 Lean 或外部同行评审。
