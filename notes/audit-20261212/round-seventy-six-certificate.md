# 第七十六轮　由成对的壁面压力构造严格正定矩阵

[本轮总结](round-seventy-six.md) · [原始拼接](round-thirty-eight-assembly.md) · [第 41 轮矩阵](round-forty-one-cross.md) · [旧的提取常数](round-forty-one-dual.md) · [反驳复核](round-seventy-six-review.md)

## 1　直接在一张原壁上做的检验

[原生事实 02846ad7a5f8f7ed](../../experiments/danus/signed-runs/round76-certificate/02846ad7a5f8f7ed.md) · [审稿记录](../../experiments/danus/signed-runs/round76-certificate/verification.json)

固定原题的两个不同光滑三维声软体与波数 \(k>0\)。取公共开外域的无界分支 \(G\)，令 \(K=\mathbb R^3\setminus\bar G\)。先处理 [第 38 轮](round-thirty-eight-assembly.md)可直接排除的情况。以下 \(K\) 连通，无暴露共同开片，完整实拼接空间维数 \(m>0\)。该空间同时包括两室弱零边界模态 \(w_i\) 和两壁光滑密度 \(q_i\)，零延拓为 \(W_i\)。写 \(L=-\Delta-k^2\)，要求
\[
 LW_i=-q_i\delta_{\Gamma_i}\ \text{于 }K,\quad
 L(W_1-W_2)=-q_1\delta_{\Gamma_1}+q_2\delta_{\Gamma_2}\ \text{于全空间}.
\]
每一张壁上的密度均从这个共同空间读取。以下的 \(m\) 不是某个室的谱重数。

任选原体 \(D\)，壁 \(\Gamma\) 上的相对开片 \(P\)，光滑正权 \(w\)。\(q_d\) 表示**只对该原体**求解的物理总场外法导，入射为 \(e^{ikd\cdot x}\)，修正出射，\(d\in S^2\) 实。计算不同 \(d\) 的试验函数不增加用户须提供的入射数据。记
\[
 Q_d=q_d/w,\quad dN=w\,dS,\quad F(y)=(\text{一组实拼接基在该壁的密度}),\quad
 R(y)=F(y)/|F(y)| ,
\]
\(F=0\) 时置 \(R=0\)。给定正交单位向量 \(a,b\in\mathbb R^m\)，写
\[
 D_{ab}(y,y')=(a\cdot R(y))(b\cdot R(y'))-(b\cdot R(y))(a\cdot R(y')) .
\]
当 \(m\ge2\)，定义一个实数
\[
 g_P=\tfrac12\inf_{a,b,d,\,|z|=1}\ \sup_\Pi
 \int_{P^2}\left(
  |\Im(z\overline{Q_d(y)})|\,|D_{ab}(y,y')|-|Q_d(y)-Q_d(y')|
                       \right)_+\,d\Pi .
 \tag{1}
\]
上确界遍历两个边缘测度均不超过 \(N\) 的正测度。配对可随上述参数变。\(m=2\) 时行列式模与试验平面选基无关，这里只指给定 \(R\) 后对 \(a,b\) 的选取。原始拼接基和 \(w,P\) 仍影响结果。\(m=1\) 时改取 \(g_P=\inf_{d,|z|=1}\int_P|\Im(z\overline{q_d})|\,dS\)。此量与早期四维二次型用不同定义。

对所有复拼接密度 \(q_\zeta\)，
\[
                 \int_P|q_d-q_\zeta|\,dS\ge g_P .                     \tag{2}
\]
证明时先将试验系数的实虚两行用相位旋转正交化，除以较大行的模后得到 \(z(a+i\ell b)\)，\(0\le\ell\le1\)。秩一时补任一正交向量，零列可用任一条线。设 \(p,q\) 为 \(R(y)\) 在这两轴的坐标，\(r,s\) 为另一点坐标。写 \(u=\Im(z\overline{Q_d(y)})\)，\(v=\ell\Re(z\overline{Q_d(y)})\)。因 \(|p+i\ell q|\le1\)，\(|up+vq|\) 不超过该点归一化压力到试验实直线的距离。零列约定直线为 \(\{0\}\)。第二点同理，将第二点的外压换到第一点只损失 \(|Q_d(y)-Q_d(y')|\)。用
\[
 |u|\,|ps-qr|\le |up+vq|+|ur+vs|
\]
消去 \(v\)，再利用边缘测度控制积分得 (2)。没有除以可能很小的 \(\ell\)。[Lean](../../InverseScattering/MixedPressureGap.lean)核验了消元、两实系数扰动和逐点余量，复数向量的合并误差和配对测度的存在仍由纸笔处理。

## 2　从失配到原始 SDP 的数值下界

给定任意已证的 (2) 正下界 \(g\)，可以来自 (1)，也可以另证。采用[第 41 轮定量提取](round-forty-one-dual.md)的 \(M,K_j,A,C,H\)。读数算子可取原壁内迹或负的完整出射远幅。记 \(P_j=\partial_j/(ik)\)，\(\mathcal U\) 为拼接密度产生的原体内单层场，\(\mathcal W=\mathcal U+\sum P_j\mathcal U\)。以 \(\gamma\) 表示取迹，定义
\[
 \begin{split}
 J&=\|\gamma:\mathcal W_{L^2(D)}\to L^2(\Gamma)\|,\quad
 L_0=1/\sqrt{\lambda^N_1(D)},\quad T=\|\gamma:H^1(D)\to L^2(\Gamma)\|,\\
 N_0&=\|\Lambda_D^+:H^1(\Gamma)\to L^2(\Gamma)\|,\quad
 D_0=kL_0,\quad D_1=k\sqrt{L_0^2+(1+kL_0)^2},\\
 D_2&=\sqrt{|\Gamma|}\{k(J+TD_1)+N_0[TD_1+k(J+TD_1)]\}.
 \end{split}
\]
\(\lambda^N_1\) 指首个正 Neumann 特征值。出射 DtN 的法向指向外域。有限维性给 \(J<\infty\)，光滑外问题给 \(N_0<\infty\)。后一估计也可在外域把无散度应力张量与法向的紧支撑延拓配对，边界得到法导模方减切导模方加 \(k^2\) 倍值迹模方，体积余项由截断出射问题的局部 \(H^1\) 范数控制。

取 \(\|f\|_{L^2(D)}=1,\ f\in\mathcal U\)，\(p_d=e^{ikd\cdot x}\)，\(c\) 为 \(\bar p_d f\) 在 \(D\) 中的平均。写 \(h=f-cp_d,\ t=\|(\nabla/(ik)-d)f\|_{L^2(D)}\)。Poincaré 和乘积公式给
\[
 \|h\|_2\le D_0t,\quad\|h\|_{H^1}\le D_1t,\quad
 1\le\sqrt{|D|}|c|+D_0t,\quad\|\gamma\nabla h\|_{L^2(\Gamma)}\le k(J+TD_1)t .
\]
末式先对 \(f\) 的三个残差用 \(J\)，再加 \(ikdh\)。内法导减去出射 DtN 作用于值迹，对单层场给拼接密度，对 \(p_d\) 给真实压力。故
\[
 g|c|\le\|q_\zeta-cq_d\|_{L^1(P)}\le D_2t,\qquad
 t\ge u:=\frac{g}{D_0 g+\sqrt{|D|}D_2}.
\]
当 \(c=0\) 第一式仍成立。整个过程在原光滑体上进行，无需公共外域有 Lipschitz 壁。

设
\[
 e=\frac1{16H^4}\left(\frac{\min(u,1)}{(1+A)C}\right)^{8m}.
\]
[事实 a377b5bb929136e1](../../experiments/danus/signed-runs/round41-dual/a377b5bb929136e1.md)给出可行 \(Z_*\succeq2e\,\operatorname{diag}_4(M)\)。用 \(M^{-1/2}\) 在每块两侧作合同变换。变换后对角和为 \(I\)，首行与首列的三个块和为 \(-M^{-1/2}K_j M^{-1/2}\)。标量常数可能很差，未得到几何一致的矩阵余量。

1. 从满足等式的最小 Hilbert–Schmidt 范数解开始。对角块取 \(I/4\)，相应非对角各取给定和的一半，其余取零。
2. 若最小特征值低于 \(e\)，取对应单位向量 \(v\)，更新 \(Z\gets Z+e\,\Pi_0(vv^*)\)。\(\Pi_0\) 是投到齐次等式空间的实正交投影。**输入** \(vv^*\) 秩一，修正量未必秩一。
3. 因变换后的 \(Z_*\) 迹为 \(m\)，初始距离平方至多 \(m^2\)。每次更新与 \(Z-Z_*\) 的内积项用 \(v^*(Z-Z_*)v<-e\)，且 \(\|\Pi_0(vv^*)\|_{\rm HS}\le1\)，距离平方下降超过 \(e^2\)。至多 \(\lceil m^2/e^2\rceil\) 次后逆变换，得到 \(Z\succeq e\,\operatorname{diag}_4(M)\)。这是精确运算上界，未给出浮点舍入证书。

## 3　何种混合给出这样的余量

[近点成对检验 cb4e11b663e23963](../../experiments/danus/signed-runs/round76-paired/cb4e11b663e23963.md) · [纯参考模态检验 637c838bdeb17b5e](../../experiments/danus/signed-runs/round76-transfer/637c838bdeb17b5e.md)

沿用[第 75 轮](round-seventy-five-moments.md)的 \(E,Q,P,\delta,\pi,T_y,dM=m_EdS\)，其中 \(E\) 为满足夹带条件的连通 Lipschitz 外域，除有限光滑曲弧外壁光滑。这里 \(P\) 是光滑公共开口，\(\pi\) 是到固定光滑参考壁的最近投影，\(Q\) 在另一侧，\(0<k_0\le k\le K_0\)。这一节允许 \(E\) 是公共外域，无需其等于单体外域。

固定 \(a_0,b_0>0\)，\(M(P)\ge a_0\)。对实际室模态的一组实基在 \(P\) 上取法导行 \(F\)，按第 1 节归一化。若对每个正交单位对 \(a,b\) 都有一份两边缘受 \(M\) 控制、质量至少 \(b_0\) 的正测度，集中在
\[
                |\pi y-\pi y'|\le h,\qquad |D_{ab}(y,y')|\ge b_0 ,
\]
则在 \(h,\delta\) 足够小且为正时，外压与任意复室模态的法导之间有统一 \(L^1(P)\) 正余量，甚至可以逐点允许实倍率。证明先用[同一衰减因子](round-seventy-five-pressure.md)在 \(L^1(M)\) 中用 \(q_{\rm ref}/m_{\rm ref}\) 的投影替换 \(q_E/m_E\)。对每个单位 \(z\)，对应实投影的零集面积为零，来自[第 55 轮证明第 1 步](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)的局部边界有限阶论证。若无统一小值集上界，抽列并用 \(\pi_*M\) 的绝对连续弱极限即与此矛盾。因此配对中至少一半质量的第一点有统一横向分量，另一点的外压差由参考壁连续性控制。第 1 节的消元给结论。

还可仅检查固定参考体每个带内实特征空间的所有正交单位对 \(u,v\)，用
\[
 B_y(u)=T_y(\partial_\nu u)/T_y(1),\quad
 |B_y(u)B_{y'}(v)-B_y(v)B_{y'}(u)|\ge b_0
\]
代替行列式条件。分母不是正有限数时置零。若结论失败，提取违反成对条件的室中实正交规范对。补零后强收敛至同一极限特征空间的正交对。内面估计使二者的法导除以 \(\sqrt\delta\,T_y(1)\) 后一致逼近上述两项。全行范数除以同一量也有上界，否则在违反点选一个达到行范数的实单位组合，另抽子列应用同一估计。这给出实际行列式下界并导致矛盾。它允许所有入口都混合，也允许两相系数比发散。

**连接范围。** 严格嵌套时在外体上取 \(D\)，室法导与外体拼接密度相同，故可直接将该正下界代入第 2 节。横交时若比较的是公共外域的压力，则只能先用失配排除真实匹配，再由第 41 轮得严格证书存在。要沿用这里的数值余量，必须另验所用压力确为原体压力，或直接在原壁上使用 (1)。以上判据都没有证明任意两体具有所需的成对分离。
