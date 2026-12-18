# 第 254 轮　外件双侧夹逼时的精确包含、两维内模和体积限制

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [固定外件的谱计数](screen-248.md) · [容量与补零场](saturation-250.md) · [边界有限阶](exceptional-249.md)

## 1　固定参考体和量词

令 \(B\) 为任意有界连通光滑参考域，外域连通，\(\Gamma=\partial B\)。记 \(B_s\) 为到 \(\Gamma\) 的外正有号距离严格小于 \(s\) 的域。固定 \(k>0\)，无非共振、谱重数或对称要求。设 \(I,O\) 为**不同**的原题光滑声软体，闭包留在一个固定大球内，初始不规定相互位置。取
\[
 B_{-\delta}\subset O\subset B_\delta,\qquad
 E_\delta=\bar I\setminus N_\delta(\Gamma),\qquad
 \tau=\operatorname{cap}E_\delta .
\]
\(N_\delta\) 为开距离管，\(\delta>0\)。沿用第 250 轮的牛顿核 \(1/(4\pi |x|)\)，实体容量指其闭包容量。写
\[
 \ell=\#\{j:\lambda_j(B)<k^2\},\qquad
 E=\ker(-\Delta_B^{\rm Dir}-k^2)_{\mathbb R}.
\]
谱序号从一开始，计入重数。下文的 \(\subset\) 允许相等。以下结论都在 \(\delta+\tau\) 充分小时成立，阈值可依赖参考体、波数和包围球，不依赖实际壁的统一光滑尺度或入射方向。

**若同一束实方向平面波的全复远幅相同**，则必有

1. \(I\subset O\)，允许接触。进一步有 \(\lambda_{\ell+2}(O)<k^2\) 和 \(\dim E\ge2\)。特别地，若 \(O\subset B\)，在任意内重数下均排除同测。
2. 令
\[
 Q=O\setminus\bar I,\quad X=Q\setminus B,\quad Y=B\setminus Q,\quad t=|X|.
\]
则 \(t>0\)。固定将 \(E\) 中的模线性光滑延拓到外领的算子，用 \(\widetilde u\) 表示延拓。存在一个实二维子空间 \(V\subset E\)，其每一单位模 \(u\) 都有
\[
 \boxed{\quad
          \int_Y|\nabla u|^2
             \ \le\ \int_X|\nabla\widetilde u|^2+o(t) .
        \quad}                                                       \tag{1}
\]
这里单位指 \(L^2(B)\) 范数为一。余项除以 \(t\) 在 \(\delta+\tau\to0\) 时一致趋零，允许 \(V\) 随配对变化。§4 还保留一项非负亏损。右边首项可换为 \(\int_X|\partial_\nu u(\pi_\Gamma x)|^2\,dx\)，\(\pi_\Gamma\) 是法管投影。
3. 若另有 \(I\subset B\)，令
\[
 h=\operatorname{dist}(\bar I,\Gamma),\qquad
 \Delta=\operatorname{cap} B-\operatorname{cap}I\ge0 .
\]
本稿的 \(h\) 是**间距**，与第 250 轮中表示 \(\delta+\tau\) 的字母不同。必有
\[
                   h\ \le\ C\big(t+\sqrt{\Delta t}\big).             \tag{2}
\]

(1) 是两维空间全部方向的必要条件。双侧夹逼时若 \(k^2\) 为重根，且外伸和内侵允许这些不等式，本文没有普遍排除。

## 2　真实差室排除横交和反向外包

令 \(G\) 为两开外域交的无界分支，\(H=\mathbb R^3\setminus G\)，\(C_0=\bar I\cup\bar O\)。先证
\[
                    |H\setminus O|\le C(\delta+\tau^{3/4}).          \tag{3}
\]
写 \(p_F,\rho_F=-\Delta_x p_F\) 为紧集 \(F\) 的平衡势和正电荷，\(\rho_F\) 质量为 \(\operatorname{cap}F\)。体下标取闭包。\(p_{C_0}=1\) 几乎处处于 \(H\)。确实它在 \(C_0\) 上拟处处为一，且在有界公共口袋内调和。因势夹在 \(\max(p_I,p_O)\) 与一之间，两真光滑体的势在各自闭体上连续取一，故口袋中趋近任一边界点时极限为一，用最大值原理即可。

\(p_B\) 在 \(\bar B\) 上为一，外侧到壁光滑，故
\[
                   p_{C_0}\le p_B+C_1\delta+p_{E_\delta}.
\]
右边在 \(C_0\) 上拟处处至少为一，比势时可用左减右的正部作能量测试。由 Hopf 引理和外域连通，\(1-p_B\) 在 \(B_s\) 外至少为 \(cs\)，对小 \(s>0\) 一致。取 \(s\ge 2C_1\delta/c\)，则 \(H\setminus B_s\) 上 \(p_{E_\delta}\ge cs/2\) 几乎处处。对任意有界可测集 \(F\)，
\[
 \int_F p_{E_\delta}\le C\tau |F|^{2/3},
\]
因固定源点时，在同体积球上积分牛顿核给上界。故 \(|H\setminus B_s|\le C(\tau/s)^3\)。又 \(B_{-\delta}\subset O\)，取 \(s=C_2\delta+\tau^{3/4}\) 即得 (3)。

假设同测。据 Rellich 及唯一延拓，两总场在 \(G\) 相同。在
\[
                       Q_O=\operatorname{int}H\setminus\bar O
\]
中看 \(U_O\)。它连续到边界并在边界上为零。落在 \(\partial O\) 的点直接用真零迹，其余边界点在 \(\partial G\setminus\bar O\)，必属于 \(\partial I\)，由 \(G\) 侧连续性得零。即便口袋和接触集不正则，仍有 \(U_O|_{Q_O}\in H^1_0(Q_O)\)。分别对实虚部 \(f\) 取 \(\operatorname{sgn}(f)(|f|-\epsilon)_+\)，支撑紧含于 \(Q_O\)，在一阶范数下收敛到 \(f\)。这里用到固定真实场在其光滑壁侧的正则性，及 Sobolev 函数在自身零集上梯度几乎处处为零。

若 \(I\not\subset O\)，则 \(I\setminus\bar O\) 含非空开集，属于 \(Q_O\)。外域连通及平面波在无穷远的行为排除 \(U_O\) 在该开集恒零。于是在 \(Q_O\) 上可选一个非零实列 \(f\)。弱方程及三维 Sobolev 不等式给
\[
        \|\nabla f\|_2^2=k^2\|f\|_2^2
                        \le C k^2 |Q_O|^{2/3}\|\nabla f\|_2^2 .
\]
这与 (3) 矛盾，故 \(I\subset O\)。整个步骤只在 \(G\) 中认同两真实场。

## 3　两个内模

现在 \(Q=O\setminus\bar I\)。由同测，\(U_I\) 在 \(\partial O\) 的非接触点为零，在接触点也因自身零迹为零。与 §2 同样的截断给 \(U_I|_Q\in H^1_0(Q)\)。两件不同且光滑，\(Q\) 非空。实虚两列线性独立，否则某一非零实相在 \(Q\) 中为零，继而在 \(I\) 的整个外域为零，与平面行波的远区相矛盾。

\(Q\) 上至少有 \(\ell\) 个严格低于 \(k^2\) 的 Dirichlet 值。若 \(\ell>0\)，先在 \(B\) 中选取 \(\ell\) 维光滑紧支试验空间，使最大 Rayleigh 商严格小于 \(k^2\)。其支撑在 \(B_{-\delta}\) 内，且远离 \(N_\delta(\Gamma)\)。以 \(1-\eta\) 乘该空间，\(\eta\) 在 \(E_\delta\) 附近为一、紧支、\(0\le\eta\le1\)，梯度二范数至多 \(C\sqrt{\tau+\delta}\)。可由容量定义截短，局部二范数同阶。有限维上这项修改在一阶范数内一致趋零，修改后支撑紧含于 \(Q\)。结论成立。

故 \(\lambda_{\ell+2}(Q)\le k^2\)。且 \(\lambda_{\ell+2}(O)<k^2\)。若取等，将 \(Q\) 的前 \(\ell+2\) 个模补零并取非平凡组合，使之正交于 \(O\) 的全部严格低模。Rayleigh 等号使该组合是 \(O\) 的特征函数，却在 \(I\) 中为零，与 \(O\) 连通矛盾。特别若 \(O\subset B\)，这与 \(\lambda_{\ell+2}(B)\ge k^2\) 矛盾。又 \(O\subset B_\delta\)，故
\[
                  \lambda_{\ell+2}(B_\delta)<k^2 .
\]
平行域由趋向恒等的光滑微分同胚得到，固定序号的 Rayleigh 商比较给 \(\lambda_{\ell+2}(B_\delta)\to\lambda_{\ell+2}(B)\)。若 \(\dim E<2\)，充分小的 \(\delta\) 仍有 \(\lambda_{\ell+2}(B_\delta)>k^2\)，矛盾。

还需核实 \(t>0\)。若 \(t=0\)，则 \(Q\subset B\)。若 \(B\setminus Q\) 含非空开集，将上面的正交组合用于 \(B\) 仍得矛盾。因此 \(B\subset O\)、\(B\cap I=\varnothing\)，这里用 \(O\) 的光滑性排除 \(B\) 中的 \(\partial O\) 点。故 \(Q=B\)。此时 \(O\setminus\bar B\) 中的点都在 \(I\)，由 \(Q=B\) 及 \(I=\operatorname{int}\bar I\) 得到。由于 \(I\) 非空且 \(B\) 外域连通，从 \(I\) 在 \(B\) 外走向无穷远，必遇到 \(\partial O\setminus\bar B\)。这部分壁局部与 \(\partial I\) 重合、法向相同。其闭包不能碰到 \(\Gamma\)，否则在极限点有 \(\nu_O=\nu_I\)，而 \(B\subset O\) 和 \(B\cap I=\varnothing\) 分别要求 \(\nu_O=\nu_B\) 和 \(\nu_I=-\nu_B\)。由 \(\partial O\) 连通，整壁都在 \(\partial I\) 上。于是 \(B\) 中的点不可能在 \(I\) 的外域中走向无穷远，违背外域连通。此处壁连通也可直接由光滑闭面分离及实体与外域连通得到。

## 4　加权亏损的首项常数

以下 \(H^1_0\) 函数都补零，积分未标域时取全空间。令
\[
                a(v,w)=\int(\nabla v\cdot\nabla w-k^2vw).
\]
在 \(Q\) 的前 \(\ell+2\) 个实模的张成空间中，取一个二维子空间，正交于 \(B\) 的前 \(\ell\) 个模。对其中任一 \(v\)，令 \(u=P_Ev\) 为 \(L^2\) 正交投影，\(z=v-u\)。字母 \(u\) 本身在 \(B\) 外补零，外领的光滑延拓一律写作 \(\widetilde u\)。有
\[
         a(v,v)\le0,\qquad a(u,u)=0,\qquad a(z,z)\ge c\|z\|_{H^1}^2 .
                                                                    \tag{4}
\]
最后一式在 \(H^1_0(B_\delta)\) 中对正交于 \(B\) 的全部不高于 \(k^2\) 模的函数一致成立。否则取 \(\delta\to0\)、一阶范数一、能量上极限非正的列，弱一阶强二范数极限在 \(B\) 外为零，故由光滑性属于 \(H^1_0(B)\)。正交性和下一谱隙使极限为零，能量上界又使梯度趋零，矛盾。

将 \(\widetilde u\) 在外领平滑截断。用 \(B\) 内的特征方程和外侧散度公式，
\[
 a(u,v)=\int_\Gamma (\partial_\nu u)v\,dS
       =-\int_X(\nabla\widetilde u\cdot\nabla z+(\Delta_x\widetilde u)z).
                                                                    \tag{5}
\]
第二式只用到 \(B\) 外 \(v=z\)，它们在 \(X\) 外为零。延拓在固定有限维空间上有界，故
\[
 |a(u,v)|\le C\sqrt t\|u\|_2\|z\|_{H^1},\qquad
          \|z\|_{H^1}\le C\sqrt t\|u\|_2                              \tag{6}
\]
由 \(a(v,v)=a(z,z)+2a(u,v)\) 及 (4) 得到。特别投影为单射，像即所求二维 \(V\)。

取 \(\|u\|_2=1\)。有 \(t\to0,\ |Y|\to0\)。后者因 \(B\setminus O\) 及 \(I\) 在管内部分体积为 \(O(\delta)\)，其余用 \(|E_\delta|\le C\tau^3\)，由平衡势的 Sobolev 不等式得到。要保留常数一，需比 (4) 的粗界多一步。令 \(\zeta=z/\sqrt t\)，则
\[
            a(z,z)\ge \int_X|\nabla z|^2+\int_Y|\nabla u|^2-o(t).
                                                                    \tag{7}
\]
确实，沿任一候选序列可取子列使 \(\zeta\) 弱一阶、强二范数收敛到 \(\zeta_0\in H^1_0(B)\)，且保留 (4) 的正交性。将 \(\nabla\zeta\) 在 \(X\cup Y\) 上置零，其弱极限仍为 \(\nabla\zeta_0\)，因固定二范数测试在这些集合上的二范数趋零。剩下的梯度平方积分减 \(k^2\|\zeta\|_2^2\) 的下极限遂至少为 \(a(\zeta_0,\zeta_0)\ge0\)。又 \(Y\) 上 \(\nabla z=-\nabla u\) 几乎处处，即得 (7)。

(5) 中 \(\int_X(\Delta_x\widetilde u)z=o(t)\)，例如由 (6) 与六次方范数界，其模至多 \(Ct^{5/6}\sqrt t\)。用 (4)、(5)、(7) 配方得到
\[
  \boxed{\quad
       \int_Y |\nabla u|^2+
       \int_X|\nabla v-\nabla\widetilde u|^2
           \le \int_X|\nabla\widetilde u|^2+o(t).
       \quad}                                                       \tag{8}
\]
子列论证允许单位模逐项改变，故余项一致。由于 \(u\) 在 \(\Gamma\) 上为零，且 \(X\) 落在宽度 \(\delta\) 的外领内，右边改用投影处法导平方只增加 \(O(\delta t)\)。这证明 (1)。

## 5　内件在参考体内时的间距

本节另假设 \(I\subset B\)，可只看 \(h>0\)。使用两个事实。

**第一，实际同测强制 \(\operatorname{cap}I\) 有统一正下界。** 否则沿反例列取 \(d_j\to d\)。由夹逼，\(O_j\) 的远幅趋于 \(A_B(\cdot,d)\)，而容量趋零的 \(I_j\) 远幅趋零。这里即便 \(k^2\) 是内特征值也无妨。为核实该极限，取包含所有实体及外侧固定自由环的球，对各真总场在自身实体内补零。若球内一阶范数无界，将总场除以该范数，取弱一阶、强二范数极限。由内环的椭圆估计和出射修正的球面 Green 公式，可在外球面取光滑收敛且保留极限出射性。归一化后入射趋零。对 \(O_j\)，极限在 \(B\) 内为零，在 \(B\) 外齐次，由外域零迹唯一性为零。对 \(I_j\)，任意固定紧支光滑测试乘以一减容量截断即可在极限中恢复全空间方程，整出射解也为零。真场的实部能量式于是给归一化梯度范数趋零，矛盾。由此有统一场界，未归一化时同样取极限给上述两种远幅收敛。两者不能相同，因为 \(A_B(\cdot,d)=0\) 将由 Rellich 迫使平面波在真壁上为零。

**第二，非零 \(B\) 模的壁法导零集牛顿容量为零。** 由[第 249 轮 §2](exceptional-249.md)，其法导在各点只有有限切向消失阶。固定阶数 \(m\ge1\) 的零点在局部图内落在某个 \(m-1\) 阶偏导的正则零线内。严格地说，在每个这样的点选一个该阶偏导，其梯度非零；同阶零点在该小图内都使它为零。取可数子覆盖并对阶数求并即可。每条光滑线可用可数条紧弧覆盖，三维紧光滑弧牛顿容量为零，见[第 136 轮](../audit-20261212/round-136-topology.md)的对数截断。故任何有限能量正测度都不给这组零点质量。

现反设 (2) 无统一常数，取 \(\delta+\tau\to0\) 的违例列，比值 \(h/(t+\sqrt{\Delta t})\to\infty\)。在 (6) 中逐项取一单位模 \(u\)，连同其原像 \(v\)。传至子列，\(u\) 在 \(C^2(\bar B)\) 中趋于单位模 \(u_*\)。\(\rho_I\) 弱星趋于非零有限能量测度 \(\rho_*\)。这里电荷支撑在固定紧集内，质量由第一事实与容量单调性上下控制，能量有界并下半连续。且 \(\rho_*\) 支于 \(\Gamma\)，因 \(\rho_I(E_\delta)\le\operatorname{cap} E_\delta\)。最后一式可用 \(p_{E_\delta}\) 对 \(\rho_I\) 积分，并交换为 \(p_I\) 对 \(\rho_{E_\delta}\) 积分。

由第二事实，可在一个固定小领内取非负光滑紧支函数 \(\eta\)，使 \(\int\eta\,d\rho_*>0\)，并且 \(u_*\) 的法导在该领的壁投影上同号且模有正下界。缩小领宽，在其内侧有 \(u\) 同号且 \(|u(x)|\ge c\operatorname{dist}(x,\Gamma)\)，对充分晚的项一致。由于 \(v\) 在 \(I\) 中为零，它在真光滑 \(\partial I\) 上的迹也为零。故
\[
     c_1 h\le\left|\int\eta z\,d\rho_I\right|,
                 \qquad z=v-u .                                    \tag{9}
\]
这里用到 \(\rho_I\) 是该光滑壁上的光滑面积密度，每一项分别如此，无需任何统一密度界。

由包含及容量归一，
\[
 \|\nabla(p_B-p_I)\|_2^2=\Delta,\qquad
 \left|\int\eta z\,d(\rho_I-\rho_B)\right|
       \le\sqrt{\Delta}\,\|\nabla(\eta z)\|_2\le C\sqrt{\Delta t}.
\]
剩下 \(\int\eta z\,d\rho_B\) 用与 (5) 相同的外侧散度公式估计。取固定光滑紧支向量场在 \(\Gamma\) 上的外法分量等于 \(\eta\,d\rho_B/dS\)，则该项的模至多 \(C\sqrt t\|z\|_{H^1}\le Ct\)，因为外侧 \(z\) 只在 \(X\) 中可能非零。这与 (9) 及违例列矛盾，证明 (2)。

本稿为 AI 辅助纸笔论证，未作 Lean 形式化或外部同行评审。所用精确匹配从始至终只指一束的完整复远幅相等。
