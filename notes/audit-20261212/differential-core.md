# A　任意几何下的微分不变空间与实平面波

[固定双壁的物理等价](pure-wave.md) · [本轮两点核定理](../../experiments/danus/signed-runs/pivot-stationary-kernel/5ce2460583624eb8.md) · [公理检查](../../experiments/devcloud/20261212T030919Z-21c17ed4/lean-target-axioms.log) · [法向迹的耗散检验](flux.md)

## 所有几何共用的输入

在原问题的 \(k>0\) 下取两不同候选。设 \(G\) 为无界公共外域，\(K=\operatorname{int}(\mathbb R^3\setminus G)\)，\(Q_i=K\setminus\overline D_i\)。先按[几何二分](README.md)排除无法匹配的情形。其余只有严格嵌套及可达横交。用 [f487807b16567fc2](../../experiments/danus/signed-runs/round1-pure-wave/f487807b16567fc2.md) 的完整假设。特别是 \(K\) 连通，横交时 \(Q_i\) 是有限个 Lipschitz 室，暴露壁片 \(A_i=\partial D_i\cap X_{3-i}\cap\overline G\) 及两片的可达交线构成 \(\partial K\)，\(Q_i\) 的边界是本侧隐藏壁、对侧暴露壁及交线。

严格嵌套时 \(V\) 为夹层全部复 Dirichlet 本征空间。横交时取 \(V_1\oplus V_2\)，各项为 \(Q_i\) 上属于 \(H^1_0\)、在每个分量上还属于 \(H^2\) 的全部本征模态，空室给零空间。这个附加正则性由任何真实匹配的场限制自动满足，不断言任意 Lipschitz 特征函数都有此正则性。用 \(q|_{A_{3-i}}=\partial_{\nu_K}w_i\)，两侧分别取迹，交线无面测度。定义
\[
 T w=S_K^+q|_K,\qquad E=T(V),\quad
 S_K^+q(x)=\int_{\partial K}\frac{e^{ik|x-y|}}{4\pi|x-y|}q(y)\,dS_y .
\]
已复核的双向结论是 \(T\) 单射，且对**指定** \(d\in S^2\)，同远场当且仅当 \(p_d=e^{ikd\cdot x}|_K\in E\)。反向必须用 \(p_d-S_K^+q\) 在 \(K\) 内为零，并在各自 \(X_i\) 中加上独立的零延拓模态以抵消界面分布。单凭夹层重谱不够。

## 1　有限终止及真正的谱条件

在光滑 Helmholtz 解构成的复线性空间中定义
\[
 E_0=E,\qquad E_{r+1}=E_r\cap\bigcap_{j=1}^3\partial_j^{-1}E_r,\qquad m=\dim E .
\]
每次严格包含至少降一维，等号一旦成立递推就不再变化。所以 \(E_m=E_{m+1}=:U\)，并且每个同时微分不变的子空间都归纳地包含在所有 \(E_r\) 中。所有原空间中的共同特征向量都留下来。若 \(U\ne0\)，在它里面取维数最小的非零共同不变空间。任一导数在该空间的非零特征子空间因交换性而共同不变，由最小性它必是全空间。因此存在
\[
 \partial_j f=\zeta_j f,\qquad
 f=c\,e^{\zeta\cdot x},\quad c\ne0,\qquad
 \sum_j\zeta_j^2=-k^2.
\]
第二式由 \(e^{-\zeta\cdot x}f\) 梯度为零及连通性得到。对 Jordan 块，同一常矩阵系统给出指数乘多项式，见[旧推导](../boundary-generator-chains.md)。

写 \(\zeta=a+ib\)。二次条件只给 \(a\cdot b=0,\ |b|^2=k^2+|a|^2\)。真实传播恰要求 \(a=0\)，此时 \(d=b/k\)。如 \(a=(t,0,0), b=(0,\sqrt{k^2+t^2},0)\) 给出一维稳定的抽象空间，\(t>0\) 时没有实方向。尚未找到对应的真实双壁实现，故不能宣称物理稳定核恒零猜想已被反驳。只排除纯虚谱已经足以判定原题。对固定方向必须检验同一 \(ikd\) 的联合核，不能从任意共同特征向量读出指定方向。

[已有有限终止](../../InverseScattering/BoundaryGeneratorSpace.lean) · [新 Lean 共同特征向量、二次约束和观测秩](../../InverseScattering/DifferentialCore.lean)。前者及[光滑生成元](../boundary-generators.md)在本次转向前已存在。本轮补齐后续代数并统一两个几何分支。

## 2　移动到边界，避免错误的算子交换

在光滑闭壁 \(\Gamma\) 上，法向始终指向外流体，\(H=\operatorname{div}_\Gamma\nu\)，\(\Lambda^+\) 为出射外部 DtN，\({\cal P}q=S^+q|_{\mathrm{int}}\)。对光滑密度
\[
 {\cal P}^{-1}\partial_a{\cal P}q={\cal D}_a q
 =a_T\cdot\nabla_\Gamma q-H(a\cdot\nu)q-\Lambda^+((a\cdot\nu)q).
\]
复核如下。内减外取跳跃，原层势值跳为零、梯度跳为 \(q\nu\)。混合 Hessian 跳为 \(\partial_\tau q\)，因为 \(\partial_\tau\nu\perp\nu\)。双法向跳为 \(-Hq\)，由 Helmholtz 方程和零切向值跳得到。微分后的值跳为 \((a\cdot\nu)q\)。在外侧加相应出射 Dirichlet 解恢复连续值，产生上式最后一项。连续拼接及整空间出射唯一性给出表示，注入性来自外 Dirichlet 唯一性及跳跃公式，不需求逆内部 Dirichlet 问题。在整个光滑密度空间上 \([{\cal D}_i,{\cal D}_j]=0\)，\(\sum {\cal D}_j^2=-k^2 I\)。压到本征迹空间后两式未必成立。

横交时不可将该式逐片照搬。棱边、外 DtN 的定义域和沿面求导都可能出错。有两个安全选择。其一直接在 \(K\) 内部取导数。其二选任一闭包紧含于 \(K\) 的辅助球 \(B\)，用球的单层势双侧贴合表示
\[
 Rq=\partial_{\nu_B} S_K^+q\big|_{\partial B}
       -\Lambda_B^+ (S_K^+q|_{\partial B}).
\]
则 \({\cal P}_B Rq=S_K^+q|_B\)。解析延拓保证限制到球上不丢失任何有限线性关系，包括与所有导数间的关系。可在光滑球面上用 \({\cal D}_{B,j}\) 做完全相同的过滤。球只用作内部测试域，原两壁完全任意。这一转移是本轮书面推论。双壁几何信息全在 \(Rq\) 的取值空间中。

## 3　两点驻定检验，取消秩一约束

核心变化是同时检验两个空间位置。在
\(W=E+\sum_j\partial_j E,\ n=\dim W\le4m\)
内任选基。令 \(J,D_j:\mathbb C^m\to\mathbb C^n\) 分别表示包含和真实导数，全部使用同一输出基。\(m=0\) 直接排除。其余情形解
\[
 \boxed{X\succeq0,\quad \operatorname{tr} X=1,\qquad
 D_j X J^*+J X D_j^*=0\quad(j=1,2,3).}                 \tag{1}
\]
若 \(F(x)\) 为 \(E\) 的基函数行向量，最后三式等价于核 \(F(x)XF(y)^*\) 在 \(x,y\) 同时沿各坐标平移时导数为零。等价性来自 \(W\) 基的取值行张成整个对偶。任意内部小球中选 \(n\) 个使评价矩阵可逆的点，检查全部有序点对即可。可逆点组开稠密，因为行列式模平方为非平凡实解析函数。此处的点是内部试函数的评价点。

**精确性。** 分解 \(X=ZZ^*\)，列满秩 \(r>0\)，令 \(B=JZ,C_j=D_jZ\)，取 \(LB=I_r\)。由 \(C_jB^*+BC_j^*=0\) 右乘 \(L^*\)、再左乘 \(L\) 得
\[
 C_j=BR_j,\qquad R_j=LC_j=-R_j^* .
\]
故这 \(r\) 个独立场的真实导数确实留在它们的张成空间里。混合导数相等推出 \(R_j\) 两两交换。三个反自伴矩阵可同时酉对角化，右乘该酉矩阵不改变 \(X\)。每个新列都是非零实方向平面波的系数向量。反向将任一匹配方向的系数列与其伴随相乘再归一化即可。去掉迹归一化后，整个锥恰由所有匹配方向的秩一矩阵非负生成。沿一条分离频率的线段用 Vandermonde 行列式，知不同方向的指数线性无关，所以最多 \(m\) 个。相应生成矩阵也独立，给系数列矩阵取左逆即可。

这允许混合**作为证书**，每个非零解都分解出真正单波。不需要用混合照明代替原问题。单点 \(\sum|f_l|^2=1\) 允许[假阳性](pure-wave.md)，它没有控制非对角位置。若只问指定 \(d\)，直接解 \(\bigcap_j\ker(D_j-ikd_jJ)\ne0\)。

**严格对偶。** 无任何实方向匹配，恰当且仅当存在三个 Hermitian 矩阵使
\[
 \boxed{\sum_j(J^* Y_j D_j+D_j^* Y_j J)\succeq\alpha I_m,\qquad\alpha>0.}       \tag{2}
\]
证明只需取 (1) 的迹一半正定切片在线性映射下的紧凸像。若不含零，其距原点最近的元素 \(Y\) 满足 \(\langle Y,L(X)\rangle\ge\|Y\|^2>0\)。在所有单位秩一投影上测试给出 (2)。反向取迹即可。对任意单位系数 \(c\) 和实单位 \(d\)，(2) 还给出
\[
 \Big(\sum_j\|(D_j-ikd_j J)c\|^2\Big)^{1/2}
 \ge \alpha/(2\|J\|\sqrt{\sum_j\|Y_j\|^2}).
\]
这是固定基下的内部残差界，不是实测远场稳定性。以上核心内容见 [Danus 5ce2460583624eb8](../../experiments/danus/signed-runs/pivot-stationary-kernel/verification.json)。首次因几何前件未在声明中完整展开而[退回](../../experiments/danus/signed-runs/pivot-stationary-kernel/original/verification.json)，已逐项补齐。

## 4　显式构造严格对偶的路径

以下为本轮交叉复核过的推论，未另投 Danus。令 \(P_s\) 为 \(W\) 内到 \(J E_s\) 的正交投影，并写
\[
 R_{s,j}=(1-P_s)D_j J^{-1}|_{JE_s}P_s,\qquad Y_{s,j}=R_{s,j}+R_{s,j}^* .
\]
对 \(c\in E_s\)，(2) 左侧在 \(Y_s\) 处的二次型就是 \(2\sum_j\|R_{s,j}Jc\|^2\)，其在该层的核恰为 \(E_{s+1}\)。这是压缩后的二次型等式。若已有对偶在 \(E_{s+1}\) 上严格正，加足够大正倍数的 \(Y_s\) 即在 \(E_s\) 上严格正。否则可取系数趋于无穷的单位坏向量列，其收敛子列必落入核，和原来的严格正性矛盾。

所以只剩 \(U=E_m\)。若 \(U=0\)，从零对偶起步即可。若 \(U\ne0\) 且无纯虚联合谱，取实 \(a\) 避开有限个平面 \(a\cdot\Re\zeta=0\)。这里用交换矩阵的广义联合特征空间分解，每个块的联合谱都有普通共同特征向量。于是 \(A=\partial_a|_U\) 没有虚轴谱。分解为稳定块和不稳定块，在各自坐标内取
\[
 H_-=-\int_0^\infty e^{tA_-^*}e^{tA_-}dt,\qquad
 H_+=\int_{-\infty}^0 e^{tA_+^*}e^{tA_+}dt .
\]
Jordan 展开保证收敛，两块的 Lyapunov 和均为 \(I\)。若坐标变换为 \(S\)，用 \(S^{-*}\operatorname{diag}(H_-,H_+)S^{-1}\) 合同还原，在 \(JU\) 上得到 \(H\)，向正交补延零。取 \(Y_j=a_jH\) 并逐层向外提升即得所需对偶。若给定 \(a\) 的该压缩导数已经没有虚轴谱，也可直接从它开始。反过来任一真实共同特征向量使每个实 \(a\) 的该导数都有虚轴谱。

此构造把非稳定层全部消去，尚未证明最后一层对任意几何都能启动。单方向不变子空间不能代替共同稳定核。例 \(E=\operatorname{span}\{x_1 e^{ikx_3},x_2 e^{ikx_3}\}\) 满足 Helmholtz，每个实 \(a\) 都有一个依赖于 \(a\) 的非零方向导数特征向量，而共同稳定核为零。

## 5　验证边界与剩余命题

[StationaryFactor.lean](../../InverseScattering/StationaryFactor.lean) 证明了从单射 \(B\)、导数因子 \(C_j\)、驻定恒等式，到反自伴因子，再到在像上交换和 Helmholtz 关系下存在实单位方向的结论。环境空间可为 Hilbert 空间，导数不要求是全局有界算子。应用于有限维 \(W\) 时，先由因子等式知像不变，再把像上的真实微分代数地延到 \(W\)，只在像上使用交换和 Helmholtz 关系。内核没有形式化物理单层势、上面的矩阵锥完全分解、对偶分离或一般严格正性。

**剩余命题 A。** 对所有可能的不同几何及 \(k>0\)，从两张实际 Dirichlet 壁的共同约束构造 (2)，或给出一对几何及非零 (1) 的严格证书。该命题仍与原判定等价。新的可行锥免除了秩一和方向搜索，未自动排除最小情形 \(m=2,\dim U=1\)。[共轭秩约束](adversarial.md)对它取等号。把交换子形式上移过外部 DtN、正交压缩或点态共轭均会错失真实障碍。
