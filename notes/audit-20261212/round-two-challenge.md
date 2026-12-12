# 第二轮独立复核　严格嵌套重数二的奇矩与入射方向

**结论。** 在最小待决情形，若单平面波能匹配，全部奇阶壁面矩阵只能由一个方向的点评价和一项已知的奇密度生成。两列模态辐射的相位差不恒消失时，有限阶奇矩就能唯一恢复入射方向和模态系数所在的复直线。退化时，三项一次矩仍确定方向轴。这个检验能排除不满足矩阵关系的夹层，尚未证明所有真实夹层都不满足它。

[Danus 事实 2b841f2bb4883df0](../../experiments/danus/signed-runs/round2-odd-pressure/2b841f2bb4883df0.md) · [审稿回执 7b226b6e1b3965eb](../../experiments/danus/signed-runs/round2-odd-pressure/receipt.json) · [双壁物理等价](pure-wave.md) · [上一轮的压力张量](flux.md)

## 1　固定问题和可计算量

固定 \(k>0\)，两非空有界连通 \(C^\infty\) 声软障碍物 \(D_i,D_o\subset\mathbb R^3\) 的外域均连通，\(\overline D_i\subset D_o\)。令 \(\Omega=D_o\setminus\overline D_i\)，\(\Gamma=\partial D_o\)，法向 \(\nu\) 从 \(D_o\) 指向流体。假设 \(\Omega\) 在 \(k^2\) 的**全部实 Dirichlet 特征空间**恰为二维，取任意实基 \(w_1,w_2\)，不预设对称性。记

\[
 q_j=\partial_\nu w_j,\qquad
 b_j(\omega)=-\frac1{4\pi}\int_\Gamma e^{-ik\omega\cdot x}q_j(x)\,dS_x,\qquad
 \rho(\omega)=-2\Im\big(\overline{b_1(\omega)}b_2(\omega)\big).
\]

\(b_j\) 是用模态面密度算出的负单层势远场。由实性 \(b_j(-\omega)=\overline{b_j(\omega)}\)，所以 \(\rho\) 为实奇函数。对任意实奇多项式 \(h(\omega)\)，定义

\[
 \begin{split}
 P_h&=i h(\partial/(ik)),\qquad P_h(ik\omega)=i h(\omega),\\
 B(f,g)&=\int_\Gamma(f\partial_\nu g-g\partial_\nu f)\,dS,\\
 M_h&=(B(w_r,P_h w_s))_{r,s=1,2},\qquad
 \rho[h]=\int_{S^2}h(\omega)\rho(\omega)\,d\omega .
 \end{split}
\]

这里 \(B\) 为双线性型，\(P_h\) 系数实。所有固定阶导数都存在，因两墙光滑且分离。对内侧平行壁作小平移，保持整面位于夹层且包围内障碍物。Green 公式使两齐次解的通量 \(B\) 不随平移而变。拉回后微分，再由 Green 公式移回原面，得
\[
 B(\partial_a f,g)=-B(f,\partial_a g).
\]
迭代给 \(B(P_h f,g)=-B(f,P_h g)\)，故 \(M_h\) 实对称。在球面上为零的多项式可被 \(|\omega|^2-1\) 整除。对第三坐标做除法，线性余式在开单位圆盘上方两个根都为零即可证明。因此 \(M_h\) 只依赖 \(h|_{S^2}\)。特别地
\[
 (M_{\omega_a})_{rs}=-k^{-1}\int_\Gamma\nu_a q_r q_s\,dS.
\]
一次双线性压力及横向压缩已见 \(\texttt{14d2e73fb69f63cf}\) 和[早期压力推导](../axial-transfer-pressure.md)。本次要用的是任意奇次及其共同系数。

## 2　一次物理匹配所强制的矩阵恒等式

假设给定的同一 \(p_d=e^{ikd\cdot x}\)，\(d\in S^2\)，使两者在全观测球面的复散射远场 \(A\) 相等，归一化为 \(e^{ikr}A(\omega)/r\)。由 \(\texttt{f487807b16567fc2}\) 及严格嵌套，外总场 \(U=p_d+s\) 从夹层光滑跨过 \(\Gamma\)，其延拓在夹层中为 \(w=c_1w_1+c_2w_2\)，且 \(A=\sum c_j b_j\)。定义
\[
 T=[\Re c,\Im c],\quad
 \delta=\det T,\quad H=TT^{\mathsf T}/\delta,\quad
 t=\int_{S^2}|A|^2\,d\omega .
\]
有 \(\delta\ne0\)，否则某一非零实线性组合的两实相位将由唯一延拓在内障碍物全外域为零，沿 \(rd\) 趋于无穷远时与非零正弦振荡矛盾。\(t>0\) 由 Rellich 和平面波不可能在声软壁消失得到。\(H\) 正定或负定，\(\det H=1\)，定号与 \(\delta\) 一致。

**奇矩结论。** 有一个与 \(h\) 无关的非零实对称矩阵 \(M_*\)，对所有实奇多项式同时成立
\[
 \boxed{\quad M_h=h(d)M_*-k\rho[h]H^{-1},\quad
   \operatorname{tr}(H M_*)=2kt/\delta\ne0 .\quad}       \tag{1}
\]
故全体 \(M_h\) 的实张成维数至多二。若 \(h(d)=0\)，则 \(M_h\) 为零或定号，任意两项非零者成比例。即使反向散射 \(A(-d)=0\)，矩阵原子也不会消失。

**证明。** 在包围球上仍用 \(B_R\) 表示同方向双线性通量。对任意出射场 \(v\) 及远场 \(V\)，由球外 Green 表示
\[
 B_R(\bar p_d,v)=-4\pi V(d),\qquad B_R(p_d,v)=-4\pi V(-d).
\]
两个出射场的双线性通量在极限为零，而 \(B_R(\bar s,v)\to 2ik\int\bar A V\)。整个解之间通量恒零。出射表示的核对有界源点可作任意固定阶空间微分，故 \(P_hs\) 仍出射，远场 \(ih(\omega)A(\omega)\)。先用 \(B(\bar U,U)=0\) 得 \(4\pi\Im A(d)=kt\)，此式只控制正向散射。再算
\[
 \begin{split}
 c^{\mathsf T} M_h c &= B(U,P_h U)=8\pi i h(d) A(-d),\\
 c^* M_h c &= B(\bar U,P_h U)
 =2k\left(t h(d)-\int h|A|^2\right).
 \end{split}                                               \tag{2}
\]
第一式两混合项各为 \(4\pi i h(d)A(-d)\)。第二式两混合项之和为 \(8\pi h(d)\Im A(d)\)，余下出射项为 \(-2k\int h|A|^2\)。展开强度可见其奇部恰是 \(\delta\rho\)，因为 \(\Im(\bar c_1c_2)=\delta\)。对实对称矩阵 \(T^{\mathsf T}M_hT\)，第一行等式读出两对角元之差加 \(2i\) 倍非对角元，第二行读出迹。令 \(A_-=A(-d)\)，得到
\[
 T^{\mathsf T}M_h T
 =h(d)\left[kt I+4\pi
 \begin{pmatrix}-\Im A_-&\Re A_-\\\Re A_-&\Im A_-\end{pmatrix}
 \right]-k\delta\rho[h]I .
\]
把方括号以 \(T^{-1}\) 合同变换即得 \(M_*\) 及式 (1)。

## 3　有限阶恢复与否决

若 \(\rho\not\equiv0\)，存在坐标函数 \(\ell(\omega)=\omega_j\) 及有限个实偶多项式 \(p_s\)，使
\[
 G=(\rho[\ell p_s p_t])_{s,t},\qquad \operatorname{rank}G\ge3.
\]
事实上，可取一小片及其对跖片使 \(\ell\rho\) 严格同号。在其中选三对互不相交的开子片，取三项非零连续偶函数分别支撑在对应对子片内，所得 Gram 矩阵对角定号。用实多项式一致逼近并偶化，保留定号。逐次取至某阶的全部偶单项式并检验三个坐标即可达到这一秩，所需阶数可随几何而变。

对每个 \(i,j\)，已知矩阵
\[
 ((M_{\ell p_s p_t})_{ij})_{s,t}+k\,xG
\]
在 \(x=(H^{-1})_{ij}\) 时秩至多一。若有两个不同值，则差秩至多二，与 \(\operatorname{rank}G\ge3\) 矛盾。因此在匹配假设下各元唯一，可用二阶子式检验。取
\[
 v_j=\operatorname{tr}\big[H(M_{\omega_j}+k\rho[\omega_j]H^{-1})\big].
\]
由式 (1) 有 \(v=2kt\,d/\delta\)，从 \(H\) 的定号得 \(d=\operatorname{sign}(\delta)v/|v|\)。生成同一 \(H\) 的两个 \(T\) 只差右乘正标量与旋转，故给出同一复直线 \(\mathbb Cc\)。

若 \(\rho=0\)，则 \(M_{\omega_j}=d_j M_*\)。取一项矩阵位置，使三个该位置数值不全零，就得到与 \(d\) 平行的非零实向量。由此恢复无向轴。若三矩阵全零，匹配已被排除。上述论证不假设远场两列满秩。

这些恢复结论均以存在匹配为前提。对指定方向须核对它本身，对存在性问题可检查恢复的一或两个方向。最终的充要检验仍为 \(p_d|_{D_o}\in\operatorname{span}_{\mathbb C}\{S_o^+q_1,S_o^+q_2\}|_{D_o}\)。有限阶矩已经把入射候选压缩，不能直接保证这项内部恒等式。

## 4　独立补充与漏洞检查

以下为未送审的书面推导。前三节的 Danus 记录为独立 AI 审稿，全文未经 Lean 内核验证。

### 退化时从内场导数区分正负方向

设已知轴为 \(\{\pm e\}\)，取任意非零 \(v\perp e\)，记 \(F_j=S_o^+q_j|_{D_o}\)。若存在匹配，行向量 \((\partial_v F_1,\partial_v F_2)\) 不会恒为零。否则，实密度的虚部层势
\[
 Jq_j(x)=\int_\Gamma\frac{\sin(k|x-y|)}{4\pi|x-y|}q_j(y)\,dS_y
\]
在 \(D_o\) 上沿 \(v\) 的导数都为零。它们实解析延拓至全空间且沿任一实直线两端衰减，故两项都恒零。正弦核的球面平面波公式及 Fourier 唯一性给 \(b_1=b_2=0\)，与 \(t>0\) 冲突。于是任一非零评价行都有唯一复核直线。匹配系数必须在其中。对该直线任一非零代表得到的 \(f=\sum c_j F_j\)，若能匹配，必处处非零且 \(\partial_e f/(ikf)\) 在任意一点就给出符号 \(\pm1\)。这一步使用了出射内场，已超出纯奇矩数据。

### 全阶通量不能独自改变出射条件

令 \(q_{o,j},q_{i,j}\) 分别为同一夹层模态沿两个实体外法向的导数。补零后的模态正是
\[
 \widetilde w_j=S_o^+q_{o,j}-S_i^+q_{i,j}.
\]
由右侧在远区为零，两列对应的面源 Fourier 变换在波数球上相同。故两壁正弦层势 \(J_o q_{o,j}=J_i q_{i,j}\) 在全空间相同。作一项反驳试验，将两壁层势核同时改成
\[
 S^\tau=S^++\tau J,\qquad \tau\in\mathbb R\setminus\{0\}.
\]
补零后的模态、两壁法向导数、由它们得到的所有 Green 通量及原始面源 Fourier 列完全不变。

如果原本 \(m=2\) 发生物理匹配，\(q=\sum c_jq_{o,j}\) 与 \(\bar q\) 张满复迹空间，原出射内层 \(S_o^+q=p_d\)，\(S_o^+\bar q=\bar p_d+2iJ_o\bar q\)。改核后的内场空间因而为
\[
 \operatorname{span}_{\mathbb C}
 \{p_d+\tau J_o q,\ \bar p_d+(2i+\tau)J_o\bar q\}.
\]
\(J_o q\) 非零，因为 \(A\ne0\)。该空间不含任何纯平面波。否则由整延拓，某个有限平面波组合将在全空间等于衰减场。沿斜率互异的直线取模平方的长时间平均，各独立平面波系数都必须为零，故只能选上述某一个基向量并要求其非零衰减尾消失，矛盾。

这个改核引入入射球波，违反真实 Sommerfeld 出射条件，不能充当障碍物反例。它只检验从夹层量直接推导层势成员资格的逻辑。若证明使用固定出射核的额外性质或直接从矩导出矛盾，此试验并不反驳它。把夹层 Green 通量从外壁搬到内壁也只给同一组耦合方程，不能计作两组独立耗散。

**仍缺的一步。** 在所有真实双壁上，证明重数二的式 (1) 与实际出射内场恒等式不能同时成立，或严格实现其中一组。这一步仍包含 \(m=2,\dim E_\infty=1\) 的纯虚联合谱问题。消去方向和模态系数的歧义没有消去障碍物几何的全称量词。
