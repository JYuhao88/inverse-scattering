# 第 1262 轮　任意指定闭集隔开的场能量等于连通增材的压力矩增益上确界

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1177 能量式](order-1177.md) · [1178 格子球](branch-1178.md) · [1221 真壁矩](tensor-1221.md)

**对任意固定真件、正波数和实方向。** 预先指定紧集 S，无需知道它是不是零面。只允许增材在 S 和原件之外的局部容量趋零，并以一类容量小的子增材作远幅检验。给出一个精确变分公式，读出 S 上的实际零集从无穷远隔开的总场二范数平方。另有对固定 N、X 各个差室分别适用的二择。这些检验使用同一束照射下**改变实体**的响应，不能从一份未知真件的测量直接执行。未证明所有固定对必有一项失败。

## 一　定义，全部使用合法实体

固定三维有界连通光滑 D，外域 \(X=\mathbb R^3\setminus\bar D\) 连通。\(U=U_D=e^{ikd\cdot x}+U_D^s\)，散射场出射，壁值零。记 \(A=A_D\) 为 \(e^{ikr}/r\) 的远幅。以下总场均补零入本件。取任意紧 \(S\subset\mathbb R^3\)，选 \(B_R\) 严格包住 S 和 \(\bar D\)。令
\[
 Z=\{x\in X:U(x)=0\},\qquad Y=X\setminus(S\cap Z),\qquad
 Y_\infty=\text{Y 的无界分量},\qquad P=Y\setminus Y_\infty .
\]
有界分量开集记为 \(P_\alpha\)。定义 \(q_D\) 沿实体指向流体的法导，令
\[
 \mathcal P(D)=\int_{\partial D}(x\cdot\nu)|q_D|^2\,dS,\qquad
 \mathcal L_A(b)=\Re\left(4\pi\overline{b(d)}+2ik\int_{S^2}A\bar b\right).
\]
实体都可相等，\(\subseteq\) 为非严格包含。对 \(D\subseteq E\Subset B_R\)，取
\[
 \mathfrak r_\alpha(E)=
 \sup\{|\mathcal L_A(A-A_H)|:
       D\subseteq H\subseteq E,\quad
       \operatorname{cap} C_H\le\alpha\}.
\]
**容量约定。** 为避免把整个原壁算入，以上及下文一律取真正新增部分的闭包
\(C_H=\overline{H\setminus\bar D}\)，条件精确写作 \(\operatorname{cap} C_H\le\alpha\)。用三维 Newton 容量，核为 \(1/(4\pi|x|)\)。所有 E、H 都各自满足原题两种连通性和光滑性。

称 \(E_j\) 可用，若
* \(D\subseteq E_j\Subset B_R,\ |E_j\setminus D|\to0\)。
* 每个 \(K\Subset X\setminus S\) 有 \(\operatorname{cap}(K\cap\bar E_j)\to0\)。
* 存在一个固定 \(\alpha>0\) 使 \(\mathfrak r_\alpha(E_j)\to0\)。

定义
\[
   \mathscr G_D(S)=\sup_{\text{可用列}}\limsup_j
                  \big(\mathcal P(E_j)-\mathcal P(D)\big).
\]
**定理。**
\[
 \boxed{\qquad \mathscr G_D(S)=2k^2\int_P |U|^2 .\qquad}                \tag{1}
\]
上确界由一列有限真件达到极限，该列可只在 D 上接有限个各自带球的细枝，拓扑不变。有界分量个数有限，每一个有严格正能量。式 (1) 的定义不要求给出零集、不要求端点的远幅趋回 A，也不假定内场一致有界。

还可用同一频率方向的复远幅读取 \(\mathcal P(H)\)。取任一固定真件 H 和光滑严格正壁速 v，将壁沿外法向移动 \(tv\) 成 \(H_t\)，则
\[
       \lim_{t\downarrow0}t^{-1}\mathcal L_{A_H}(A_H-A_{H_t})
                          =\int_{\partial H} v|q_H|^2 .                \tag{2}
\]
由 [1177 §一](order-1177.md)，左边取极限前是 \(t^{-1}\Re\int_{\partial H_t}q_{H_t}\overline{U_H}\)。拉回壁上 \(U_H/t\to vq_H\)，而 \(q_{H_t}\to q_H\)。后一连续性只在单一光滑族上使用，把精确出射球上变分问题经法领微分同胚拉回，系数光滑趋回，由可逆性开性及零壁局部椭圆正则性得到至壁收敛。取 \(v=C+x\cdot\nu\) 和 \(v=C\)，C 足够大，相减即得。每次先固定 H，再取 t 极限，无统一壁图常数要求。

## 二　小容量子增材检测原场非零处的材料

置 \(T=2R\)，取 [1178](branch-1178.md) 的成本
\[
 \delta(H)=\inf\{\|f\|_{H^1(B_T)}:\ f\in H^1_0(B_T),\
                              f=U\ {\rm a.e.}\text{ 于 }H\}.
\]
对任意增材列（不预设前两条极限），
\[
 \exists\alpha>0:\ \mathfrak r_\alpha(E_j)\to0
 \ \Longleftrightarrow\
 \operatorname{cap}(K\cap\bar E_j)\to0
        \text{ 对每个 } K\Subset X\setminus Z
 \ \Longleftrightarrow\ \delta(E_j)\to0 .                             \tag{3}
\]

对固定 D 可选小容量门槛 \(\alpha_0>0\)。令 \(W=U-U_H,\ N_H=\|W\|_{H^1(B_T)}\)。当 \(\operatorname{cap} C_H\le\alpha_0\) 时，
\[
 \tfrac12 N_H^2\le \mathcal L_A(A-A_H)\le 2N_H^2,\qquad
                     N_H\le C\delta(H).                                \tag{4}
\]
前式是 [1177 §二](order-1177.md) 的一致形式。若门槛不存在，取容量趋零的违例列，将 W 除以 \(N_H\)。单位一阶弱极限在 X 内齐次，因在每个紧集上可用趋零的一阶容量截断去掉新增部分。极限在 D 内零，球外出射，故为零。强二范数和外球 Cauchy 数据趋零，代 1177 能量式得到系数一，矛盾。后一式用
\[
 \mathfrak a(w,v)=\int_{B_T}(\nabla w\cdot\nabla\bar v-k^2w\bar v)
                         -\langle\Lambda w,v\rangle_{\partial B_T}
\]
和精确出射 DtN 算子 \(\Lambda\)。W 在 H 外齐次出射，\(W-f\) 在 H 内为零，故
\(\mathfrak a(W,W)=\mathfrak a(W,f)\)，实部即 (4) 中的远幅读数，取下确界得证。若 \(\delta(E_j)\to0\)，每个 \(H\subseteq E_j\) 有 \(\delta(H)\le\delta(E_j)\)，故 \(\mathfrak r_{\alpha_0}(E_j)\to0\)。

若 (3) 的中项成立，令 \(K_0=\bar D\cup (Z\cap\bar B_R)\)。以距离截断 \(0\le\theta_h\le1\) 在 \(K_0\) 的 h 邻域为一，在 \(2h\) 外为零，梯度至多 \(C/h\)。补零 U 局部 Lipschitz，\(|U|\le C\operatorname{dist}(\cdot,K_0)\)，\(\nabla U=0\) 几乎处处于 \(K_0\)。所以 \(\|\theta_h U\|_{H^1}\to0\)。固定 h，剩余的 \(K=\bar B_R\setminus\{\operatorname{dist}(\cdot,K_0)<h\}\) 紧含于 \(X\setminus Z\)。给 \(\bar E_j\cap K\) 取一阶范数趋零、支在 \(B_T\)、在该集邻域为一的容量截断 \(\tau_j\)。试探 \(U(\theta_h+(1-\theta_h)\tau_j)\)，先取 j 后取 h 得 \(\delta(E_j)\to0\)。

还有定量强化。任意固定 \(0<\alpha\le\alpha_0\)，对所有 E 一致有
\[
           c_\alpha\delta(E)^2\le\mathfrak r_\alpha(E)
                          \le C\delta(E)^2 .                         \tag{4a}
\]
上界如前。有限多个容量小于 \(\alpha/2\) 的开球 \(B_i\Subset B_T\) 覆盖 \(\bar B_R\)，取从属光滑单位分解，在 \(\bar B_R\) 邻域和为一，各项紧支在所从属球中。固定 i。在 \(B_i\cap(E\setminus\bar D)\) 里用 Vitali 覆盖定理选有限互离闭球并，令未覆盖体积趋零。

每个有限球组均可在 E 内接回 D，得合法 H。每个 \(E\setminus\bar D\) 分量可沿 E 内到 D 的路到达一片处在 E 内的原壁。球与分量边界有正距，避开其它闭球仍能通行。三维中有限条光滑弧可取两两不交、端点互异并横截入壁。逐件选管径，向外磨圆保留 D 和球并，新增都在 E 内。接回一个球只是在一个壁盘上接出球形突起，拓扑和外域连通性不变。有限光滑弧容量零，故 \(\operatorname{cap} C_H\le\alpha\) 可实现。空组可取 D。

由 (4) 相应 W 的一阶范数平方至多 \(2\mathfrak r_\alpha(E)\)。取弱一阶、强二范数极限 \(W_i\)，它在 \(E\cap B_i\) 上等于 U，因为在球并和 D 上已相等，而余集体积趋零（一阶有界给六次范数有界）。用固定单位分解乘各 \(W_i\) 后求和得到 \(\delta(E)\) 的试探，得下界。因此较大的固定门槛也由单调性给必要条件。最后若 \(\delta(E_j)\to0\)，对任意 \(K\Subset X\setminus Z\)，U 在 K 上模有正下界。试探 f 在光滑 \(E_j\) 闭包上拟处处等于 U（差为零迹，局部由外部紧支光滑函数逼近），故其模除以下界可测 \(K\cap\bar E_j\) 的容量，得 (3)。又 \(\int_{E_j\setminus D}|U|^2\to0\)，X 内 Z 零体积，所以新增体积条件实际自动满足。

## 三　上界和所有达到上界的极限

记 \(u_j=U_{E_j}\)。沿取得压力矩差上极限的子列，若上极限为负无穷无需论证。否则可使 \(\mathcal P(E_j)\) 一致有下界。由 [1221 §一](tensor-1221.md) 的迹公式得 \(u_j\) 在 \(B_T\) 一阶有界。此步不需新件的几何常数。具体地，球上 DtN 实部估计给一阶范数平方受 \(C(1+\|u_j\|_2^2)\) 控制。若二范数发散，按二范数归一后外环极限出射且虚通量零，故为零，固定中间球面数据各阶趋零。应力乘子 \(x\) 和能量式给归一化的 \(\mathcal P\) 趋于 \(-2k^2\)，矛盾。

取一阶弱、二范数强极限 v。在任一 \(K\Subset Y\) 上新增容量趋零，由 (3) 和 S 外条件在两个开集上作有限紧覆盖即得。用容量截断试验原方程，v 在 Y 中齐次。又由第二节型恒等式的虚部
\[
 k\|A-A_{E_j}\|_2^2
       =-\Im\mathfrak a(U-u_j,U-u_j)
       \le C\|U-u_j\|_{H^1(B_T)}\delta(E_j)\to0 .
\]
故由固定外环内估计、出射表示和 Rellich 得 \(v=U\) 于 \(Y_\infty\)。在 \(\partial B_{3R/2}\) 的 Cauchy 数据光滑收敛。因 \(S\cap Z\) 零体积（非平凡实解析场的零集），在 D 中均为零，故 [1221 (5)](tensor-1221.md) 对三方向求和再用能量式给
\[
 \lim_j\big(\mathcal P(E_j)-\mathcal P(D)\big)
                 =2k^2\int_P(|U|^2-|v|^2).                             \tag{5}
\]
这里可直接核对 \(\mathcal P(H)+2\int_{B_{3R/2}}|\nabla U_H|^2\) 只含球面量，且 \(\int(|\nabla U_H|^2-k^2|U_H|^2)\) 也只含球面量。得 (1) 上界。等号迫使 \(v=\mathbf1_{Y_\infty}U\) 几乎处处。

## 四　任意紧集上的饱和构造

写 \(K_S=\bar D\cup(S\cap Z)\)，是紧集。每个 \(P_\alpha\) 在 \(B_R\) 内，U 在其边界为零。在该分支限制 U 后补零得到非零的 \(H^1_0(P_\alpha)\) 本征函数，可对各实相正负部减小正阈值截断再取极限。故由 Faber–Krahn 体积有正下界，只能有有限个。无界分支也有同样的局部零迹性质。若 P 为空取 \(E_j=D\)，否则执行下列步骤。

1. 在每个 \(P_\alpha\) 里选一个小闭球，合记 J。球半径充分小后，\(P_\alpha\setminus J\) 的谱避开 \(k^2\)。旧的有限个严格低模可用点容量零截断，仍严格低于 \(k^2\)。旧的第一个等于 \(k^2\) 的编号严格升高，否则新前若干模补零的线性组合可取与所有旧低模正交，迫使它是旧本征函数却在开球上全零，违反唯一延拓。考虑 J 趋零的序列，但下一步先固定每个 J。
2. 使用 [1178 §§四五](branch-1178.md) 的立方格，仅在碰到 \(S\cap Z\) 且闭格不碰 \(\bar D\) 的格内放中心半径为格长 h 的五分之一的闭球，并记球并为 \(L_h\)。充分小 h 时不碰 J。任意在 D 及 \(L_h\) 上零的一阶有界列 \(v_h\) 满足
\[
 \int_{\operatorname{dist}(\cdot,K_S)<2h}|v_h|^2
 \le C h^2\int_{\operatorname{dist}(\cdot,K_S)<C h}|\nabla v_h|^2 .
\]
   含球格用固定倍扩大格上的 Poincaré 和有限重叠。漏格在壁外只须考虑真壁的 \(Ch\) 领，用法线方向零迹。故从距离 h 到 \(2h\) 切离 \(K_S\) 后仍一阶有界，二范数差趋零，弱极限局部属于 Y 的一阶零边空间。若在 J 也为零，则属于 \(Y\setminus J\) 相应空间。此处对 S 没有面积或正则性假设。
3. 暂用辅助体 \(D\cup J\cup L_h\)（闭球取内部）。外域连通。若解的一阶范数无界，按该范数归一，极限在 \(Y\setminus J\) 齐次。无界分支出射且零迹，测试其自身取虚部，Rellich 后唯一延拓给零。每个有界分支由第一步给零。由强二范数收敛及外球数据收敛，能量等式令梯度范数也趋零，矛盾。未归一化时同理，极限在有界室为零，在无界分支与 U 之差为出射零迹解。故极限正是 \(\mathbf1_{Y_\infty}U\)。极限场满足同一能量等式，因为每个被去掉的分支是零边本征函数。于是得到 \(H^1(B_T)\) 范数下的强收敛。
4. 每级先取 J 容量趋零，再取 h 充分小实现上述极限任意精度。最后每个球由单独有限细管接回 D。固定球组后令管径趋零，沿各弧用容量截断，按 [1178 §五](branch-1178.md) 的归一化反证与能量等式，接管后的物理解可达所需一阶精度。可把管和磨圆处容量之和压至零。所有增材及通路可限在 \(B_R\) 内，因原件严格包含在球内且外域连通，远端路可用自由外环代替。新增体积趋零，所有 \(K\Subset X\setminus S\) 最终不遇格子球，只余容量趋零的 J 和管。同理 \(K\Subset X\setminus Z\) 也最终不遇格子球，故 (3) 给小容量子增材检验。只把接管后的合法实体计入上确界。

由 (5) 达到上界。反过来，每个压力矩增益实际收敛至上确界的可用列（只有上极限取等时限定到趋于该值的子列）都在 \(H^1(B_T)\) 中强趋于同一个 \(\mathbf1_{Y_\infty}U\)，理由是每个子列都有上述唯一弱极限及相同能量极限。

## 五　方向矩和一般固定对

把 \(\mathcal P\) 中的 \(x\cdot\nu\) 换成 \((e\cdot x)(e\cdot\nu)\)，e 任一实单位方向，增益上确界恰为
\[
                         2\int_P|\partial_e U|^2.                     \tag{6}
\]
只需这一个方向的矩下界即可由 [1221 (2)](tensor-1221.md) 得一阶有界。1221 (5) 在该方向直接给上界，使用梯度弱下半连续性及 \(v=U\) 于无界分支。强收敛构造对所有 e 同时取等。若 P 非空，这一矩阵正定，因为任一分支上的非零紧支一阶零延拓不可能沿某方向导数全零。

现在任取两件原题合法体 \(D_1,D_2\)，**不预设同测**。取 G 为无界公共外域。对每个 i，逐个取 \(X_i\setminus\bar G\) 的连通分量 Q（可能根本没有），令
\[
               \Sigma_Q=X_i\cap\partial Q,\qquad S_Q=\bar\Sigma_Q .
\]
在 \(X_i\) 内的任一 Q 边界点都在另一件的真壁上，因 \(X_i\cap\partial Q\subset\partial G\)。在避开本件的小盒中，另一件的流体半盒连通且遇 G，故在 G 中，另一半盒为该 Q。各 Q 相对边界互不相交，每个非空 Q 有这种相对边界（沿 \(X_i\) 通向无穷远的路首次离开 Q）。于是 \(X_i\setminus S_Q\) 恰有两分量，即 Q 及其余连到无穷的部分。任何其它差室都可从它自己的壁盒接入 G。

若 \(U_i\) 在 \(\Sigma_Q\) 上有一个非零点，该点小盒打通两侧，全部未删的相对壁点也在同一分支。若整片零，则该 Q 完整地与无穷远分开。由 (1) 得到严格二择
\[
 \mathscr G_{D_i}(S_Q)=
 \begin{cases}
  2k^2\int_Q|U_i|^2>0,& U_i|_{\Sigma_Q}=0,\\
  0,&\text{否则}.
 \end{cases}                                                         \tag{7}
\]
所以全复远幅相同，**当且仅当每一侧每个非空 Q 都有正增益**。正向由 Rellich 及 G 中等场。反向在 G 上两总场之差出射，所有独占壁片为零，公共点上两件本来皆零。差场在 G 内局部至边梯度有界且连续取零，减小正阈值逐相截断给球内局部一阶零边测试，取虚部再用 Rellich 即得相同。无须给密封公共流体内的两份场作等同。若 Q 有多分量，不能只检查它们合起来有某个正增益。

计数时可先用旧的谱排除。若存在不同同测对，则每个 Q 上 \(U_i\) 的两实投影给两个独立的零边本征函数（独立性由真外域唯一延拓和远端行波），所以 Q 体积有统一正下界，Q 个数有限。若两侧全空，则两外域相同，此时两件相同。上述谱计数是旧的必要条件，(7) 把逐室零迹改写成外部响应的上确界。

**不能越过的界限。** 对任何预先指定的 S，式 (1) 提供的是完全确定的极值，计算它仍然涉及无限族合法形状。没有证明任意两个不同连通体中必有一个 Q 的增益为零，也没有构造两侧全部取正的实际几何。若 S 包围空腔而不与原件相邻，增益也可能检测到该房间，不能仅凭一份任意 S 的正值宣布有第二个实现。
