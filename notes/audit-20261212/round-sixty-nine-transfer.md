# 第六十九轮　从光滑有效势到全部近似实体的单束唯一性

[上一轮缓变势](round-sixty-eight-slow.md) · [上一轮静态积分](round-sixty-eight-positive.md) · [弱闭包与几何实现](round-sixty-nine-realize.md)

## 1　结论及量词

任取有限 \(L,K>0\) 和实势 \(0\le q\in C_c^\infty(B_L)\)，允许 \(q=0\)。在 \(\mathbb R^3\) 取衰减解
\[
 (-\Delta+1+q)V=q,\qquad w=1-V,\qquad d\mu=\frac{q w}{4\pi}\,dx.
\]
对 \(0\le k\le K\) 和实单位方向 \(d\)，记 \(p=e^{ikd\cdot x}\)。有效总场 \(u=u_{k,d}\) 满足
\[
              (\Delta+k^2-q)u=0,\qquad u-p\ \text{出射}.
\]
\(k=0\) 时约定修正衰减。真实参考体 \(I\) 为非空有界光滑连通域，外域连通且 \(\overline I\subset B_L\)。令 \(V_I=1\) 于 \(\overline I\)，在外域解 \((-\Delta+1)V_I=0\) 并在无穷远衰减。令
\[
        w_I=1-V_I,\quad \mu_I=\frac{(-\Delta+1)V_I}{4\pi}.
\]
\(\mu_I\) 包括体积及壁面两项。记 \(U_{I,k,d}\) 为入射 \(p\) 下的声软总场，散射修正出射，壁上零 Dirichlet 值，向实体内补零。下文弱拓扑均指固定紧集 \(\overline B_L\) 上有限正测度对所有连续函数的弱收敛。

**传递定理。** 假设对所有 \(0<k\le K,d\in S^2\)，有效场的非零集 \(\{u_{k,d}\ne0\}\) 连通。则存在 \(\mu\) 的同一个弱邻域，使其中每个真实参考体都满足以下三项。

1. \(\lambda_1^D(I)>K^2\)。
2. 在整个频带和所有方向上，真实场的外域非零集没有有界连通分量。
3. 对任一给定的 **单束** 入射 \(e^{ikd\cdot x}\)，\(0<k\le K\)，任意另一非空有界光滑连通、外域连通的三维声软体若有相同的全方向复散射远场，就必等于 \(I\)。比较体不受尺度、位置或静态测度限制。

允许有效场有零点，允许其模没有正的全局下界。邻域依赖 \(q,L,K\)。定理不要求势的大小、缓变性或几何光学近似，也没有假定薄颈宽度和壁面曲率一致可控。**连通性仍需验证。** 不能从 \(q\ge0\) 直接推得该假设。这里的 \(K\) 可任意大而固定，并未给所有频率共用的邻域。若只讨论闭的实验参数子集，同一证明只需其上满足连通性，加入零频极限无害。

下面还证明了更一般的有界分量数上半连续性、静态修正下的强收敛及壁面压力的加权极限。实现任意 \(\mu\) 的真实实体见[同轮几何构造](round-sixty-nine-realize.md)，此处的传递不依赖指定离散方式。

## 2　有效场及其零集

记 \(Y=e^{-|x|}/|x|\)，\(G_k=e^{ik|x|}/|x|\)。静态方程由强制性和椭圆正则性给出光滑解。由最大值原理和 \((-\Delta+1+q)w=1\)，
\[
                    V=Y*\mu,\qquad 0<\inf w\le w\le1 .
\]
有效场满足
\[
                       u=p-G_k*\frac{qu}{4\pi}.
\]
限制到 \(B_L\) 后核平方可积，给出连续依赖 \(k\) 的紧算子。齐次出射解在正频率下由实势的 Green 恒等式虚部推出零远场，再由 Rellich 和唯一延拓得零。零频时修正及梯度分别为 \(O(r^{-1}),O(r^{-2})\)，分部积分给出 \(\int(|\nabla u|^2+q|u|^2)=0\)。Fredholm 逆因此在闭频段上有统一界。由表示式与内点椭圆估计，\(u_{k,d}\) 在每个局部光滑范数中连续依赖参数，且 \(u-p=O(1/r)\) 一致。零频时 \(u\) 为实解，趋于一，由强最大值原理处处正。

**零集零测。** 对局部光滑解 \(\Delta f=af\)，其中 \(a\) 光滑，说明非平凡解不能在一点全平。以该点为原点，令 \(t=\log r\)。若 \(g\) 为支在环带上的光滑测试，\(\tau=N+1/2>0\)，则在 \(L^2(dt\,d\omega)\) 中有
\[
 \|r^{-\tau} r^2\Delta g\|_2\ge \tfrac{\tau}{2}\|r^{-\tau}g\|_2 .
\]
因为 \(r^2\Delta=\partial_t^2+\partial_t+\Delta_{S^2}\)，共轭后在 \(\ell\) 阶球谐和 \(t\) 的 Fourier 变量 \(\xi\) 下乘子为
\((i\xi+\tau-\ell)(i\xi+\tau+\ell+1)\)。取 \(g\) 为 \(f\) 乘一个在 \(r<R\) 为一、在 \(r>2R\) 为零的截断，再切去 \(r<\epsilon\)。若全平，固定 \(\tau\) 后内截断的误差随 \(\epsilon\downarrow0\) 消失。充分大的 \(\tau\) 可吸收有界的 \(r^2a\) 项，而外截断代价至多 \(C R^{-\tau}\)。限制到 \(r<R/2\) 后送 \(\tau\to\infty\)，得邻域内恒零。沿开零集的极限点重复，得在连通域内全零。故每个零点都有非零 Taylor 首项，在某个开锥上附近无零，不能是零集的密度一点。Lebesgue 密度定理给零集零测。

## 3　任意微结构的极限

设 \(\mu_{I_j}\rightharpoonup\mu\)，取任意收敛参数 \((k_j,d_j)\to(k,d)\)。简记 \(U_j,V_j,w_j,p_j\) 为真实微结构对应量。实体上 \(V_j=1\)，能量恒等式给出
\[
 \|V_j\|_{H^1(\mathbb R^3)}^2=4\pi\mu_{I_j}(\mathbb R^3).
\]
因此 \(V_j\rightharpoonup V\) 于 \(H^1\)，局部 \(L^2\) 强收敛，由分布方程唯一确定极限。又 \(V_j=Y*\mu_{I_j}\)，故在 \(\overline B_L\) 外局部光滑收敛，远处一致衰减。因 \(\inf w>0\)，实体体积必趋零，零延拓及 Sobolev 给出 \(\lambda_1^D(I_j)\ge c|I_j|^{-2/3}\to\infty\)。没有用到静态势的强 \(H^1\) 收敛，非零有效势一般也没有这种收敛。

以 \(n\) 指向实体外侧，定义
\[
 d\sigma_j=\frac{\partial_n U_j}{4\pi}\,dS,\qquad
 U_j=p_j-G_{k_j}*\sigma_j,\qquad
 (\Delta+k_j^2)|U_j|\ge 4\pi|\sigma_j|.
\]
表示式来自补零后的法导跳量。模不等式取 \(F_\epsilon=\sqrt{|U_j|^2+\epsilon^2}\)，在外域有
\[
                  (\Delta+k_j^2)F_\epsilon\ge k_j^2\epsilon^2/F_\epsilon.
\]
对非负测试函数，先在外移 \(t>0\) 的平行壁以外分部，令 \(\epsilon\downarrow0\)，再令 \(t\downarrow0\)。模的值在壁趋零，向外导数由 Taylor 展开趋于 \(|\partial_n U_j|\)，即使压力为零也成立，绝对值由梯度控制。此处每次先固定一个实体。

令 \(R_0=L+2,\ M_j=\max(1,\|U_j\|_{L^2(B_{R_0})}),\ f_j=U_j/M_j\)。以在源球上为一、支在 \(B_{R_0}\) 的非负测试函数应用模不等式，得到 \(\sigma_j/M_j\) 的一致总变差界。表示式给局部 \(L^2\) 界，再以平方截断乘 \(\overline f_j\) 测试外域方程，得到局部 \(H^1\) 界。取子列，令
\[
 f_j\rightharpoonup f\text{ 于 }H^1_{\rm loc},\qquad
 f_j\to f\text{ 于 }L^2_{\rm loc},\qquad
 \sigma_j/M_j\rightharpoonup\nu,\qquad 1/M_j\to\alpha .
\]
核与紧支测试函数卷积后在源球上一致收敛，故 \(f=\alpha p-G_k*\nu\)，且在源球外局部光滑收敛。

静态场和物理场的**共同零迹**给出全空间精确恒等式
\[
             \operatorname{div}(w_j\nabla f_j-f_j\nabla w_j)
                =(V_j-k_j^2w_j)f_j .
\]
外域中 \(\Delta w_j=-V_j\)，壁面没有跳通量，体内两边都为零。强 \(L^2\) 与弱导数相乘可以过极限。展开并用 \(\Delta w=-V+q w\)，得到
\[
                  (\Delta+k^2)f=qf,\qquad f=\alpha u,\qquad 4\pi\nu=q f\,dx .
\]
若 \(\alpha=0\)，则 \(\|f_j\|_{L^2(B_{R_0})}=1\) 最终成立，与强收敛至零矛盾。撤去归一化，得 \(U_j\to u\) 局部强 \(L^2\)，压力弱收敛至 \(q u\,dx/(4\pi)\)，总变差一致有界。

上述抽取适用于每个子列及每组收敛参数。由参数紧性，各结论对移动目标 \(u_{k_j,d_j}\) 一致成立，压力弱收敛对每个固定连续测试一致。特别地，远幅为压力对 \(-e^{-ik_j\omega\cdot x}\) 的积分，该测试族紧，故全频全方向及所有观测角一起一致收敛。零频只取衰减项 \(1/r\) 的系数。物理散射修正一致为 \(O(1/r)\)。

## 4　静态修正后的全空间一致收敛

记
\[
 a_j=u_{k_j,d_j}/w,\qquad b_j=w_j-w,\qquad e_j=U_j-w_j a_j .
\]
则 \(e_j\) 在实体闭包上为零，局部强 \(L^2\) 趋零，\(a_j\) 的局部各阶导数有界。任取 \(R>L+1\)，因 \(0\le w_j\le1\)，\(b_j\to0\) 于 \(L^4(B_R)\)。在球面上 \(e_j\) 一致趋零。对球内真实外域直接计算，
\[
 \Delta e_j=-k_j^2e_j-2\operatorname{div}(b_j\nabla a_j)
                +b_j\left(\Delta a_j-(1+k_j^2)a_j\right).
\]
其中 \(\Delta w_j=w_j-1,\ \Delta w=w-1+q w\)，额外的 \(q\) 项与有效方程相消。

将右侧普通源和散度内的向量分别在穿孔球外补零。普通源在 \(L^2\) 中趋零，向量在 \(L^4\) 中趋零。对它们取自由 Laplacian 的 Newton 势，散度移到核上。由 \(|x|^{-1}\in L^2_{\rm loc},\ |x|^{-2}\in L^{4/3}_{\rm loc}\)，该势在球内一致趋零，核平移连续性还给出连续性。减去这个势后余下调和函数，外球及内壁边值均一致趋零，对实部、虚部分别应用最大值原理即得局部一致收敛。再用两散射修正和两静态势的一致远尾，移动入射恰好消去，得到全空间一致收敛。用平方截断乘 \(\overline e_j\) 测试同一方程，零壁值和源项趋零还给出局部强 \(H^1\) 收敛。因此对每个固定 \(R\)，
\[
 \sup_{0\le k\le K,\, d\in S^2}
 \left(
 \Big\|U_{I_j,k,d}-\frac{w_j}{w}u_{k,d}\Big\|_{L^\infty(\mathbb R^3)}
 +\Big\|U_{I_j,k,d}-\frac{w_j}{w}u_{k,d}\Big\|_{H^1(B_R)}
 \right)\longrightarrow0 .
\]

## 5　有界非零分量数不能上升

令 \(N(v)\) 表示非零集的有界连通分量数。对任意收敛的实验参数，
\[
             \limsup_j N(U_{I_j,k_j,d_j})\le N(u_{k,d}).
\]
这一步只需未修正总场的局部强 \(L^2\) 收敛及尾部控制。

由一致远尾和入射模为一，所有有界分量最终都在同一大球内。对任一这样的分量 \(W_j\)，置 \(z_j=1_{W_j}U_j\)。固定实体后，补零的总场局部 Lipschitz 且在分量边界上为零。截去内侧距边界 \(t\) 的薄层，导数代价 \(O(1/t)\) 乘以 \(O(t)\) 的场值，再用薄层体积趋零，即得 \(U_j|_{W_j}\in H^1_0(W_j)\)。因此
\[
                   \|\nabla z_j\|_2^2=k_j^2\|z_j\|_2^2,\qquad
                   |W_j|\ge cK^{-3}.
\]
有效场同理用 \(\int(|\nabla z|^2+q|z|^2)=k^2\int|z|^2\)，有相同体积下界。两类分量计数均有限。

在某个子列上选定任意固定数目的不同有界分量。它们各自的 \(z_j\) 有共同紧支撑和一致 \(H^1\) 界，故可在共同子列上强 \(L^2\) 及几乎处处收敛至 \(z\in H^1\)，同时 \(U_j\to u\) 几乎处处。在 \(\{u\ne0\}\) 上，指示函数几乎处处收敛至 \(z/u\)，后者局部属于 \(H^1\) 且只取零和一。微分其平方等式，知它在每个连通分量上几乎处处为常数。其在无界分量取零。由第 2 节，有效零集是零测集，故支配收敛和体积下界保证每个极限指示函数至少占据一个有界分量。不同的极限指示函数几乎处处不交，即得计数结论。

若每份有效实验非零集连通，则用参数紧性及共同紧支撑上的弱拓扑可度量性排除任意反例序列。缩小同一邻域还可保证 \(\lambda_1^D(I)>K^2\)。

最后固定**正频率**。若同测比较体 \(O\) 有开部在 \(\overline I\) 外，由唯一延拓可在其中取真实总场的非零点，沿无界非零分量内路径走到共同远区。最后离开 \(\overline O\) 后的那段在无界公共外域，Rellich 等场迫使离开点为零，矛盾。故 \(O\subseteq I\)。若真包含，\(O\) 总场在非空的 \(I\setminus\overline O\) 上非平凡，两壁与所有接触处的边界值为零。相同截断给 \(H^1_0(I)\) 中 Rayleigh 商 \(k^2\) 的非零试验函数，违背首特征值界。

## 6　全部物理法导的总变差与加权极限

下面不要求有效场非零集连通，仍取任意 \(\mu_{I_j}\rightharpoonup\mu\)。在真实壁面写
\[
 d\lambda_j=\frac{\partial_n w_j}{4\pi}\,dS,\qquad
 B_{j,k,d}=\frac{\partial_n U_{I_j,k,d}}{\partial_n w_j},\qquad
 a_{k,d}=\frac{u_{k,d}}w.
\]
于是 \(\mu_{I_j}=1_{I_j}dx/(4\pi)+\lambda_j\)。外域中 \((-\Delta+1)w_j=1\)，壁值为零，在无穷远趋一。强最大值原理与 Hopf 引理给出 \(\partial_n w_j>0\)。以下各项对整个参数集一致。

**总变差逼近。** 有
\[
 \|\sigma_j-a_{k,d}\mu_{I_j}\|_{\rm TV}\to0,\qquad
 \sup_{\partial I_j}|B_{j,k,d}|\le C,\qquad
 \int|B_{j,k,d}-a_{k,d}|^p\,d\lambda_j\to0\quad (1\le p<\infty).
\]
总变差估计中的参照测度是同一实体的 \(\mu_{I_j}\)。针对固定目标，得到的是
\[
                    |\sigma_j|\rightharpoonup q|u_{k,d}|\,dx/(4\pi)
\]
及总质量收敛。面测度与体积密度一般互相奇异，不能把最后一式也改成总变差收敛。

沿用第 4 节的记号。由一致修正和有效场界，\(U_j\) 在全空间一致有界。真实外域内
\[
                 (-\Delta+1)|U_j|\le (1+k_j^2)|U_j|\le C .
\]
取 \(C>1\)，与 \(C w_j\) 比较，得到 \(|U_j|\le C w_j\)。沿外法线除以距壁高度，再令高度趋零，得到上述比值的一致上界。

又 \(b_j=-Y*(\mu_{I_j}-\mu)\) 和 \(\nabla b_j\) 在每个固定球中都强 \(L^1\) 趋零。对 \(Y,\nabla Y\) 各自在相应的有界差集上作光滑 \(L^1\) 逼近。Fubini 与共同质量界控制卷积误差，光滑核的卷积由测度弱收敛和等度连续性一致收敛。故真实外域内
\[
 (\Delta+k_j^2)e_j=-2\nabla b_j\cdot\nabla a_j-b_j(\Delta a_j+(1+k_j^2)a_j)
\]
局部 \(L^1\) 趋零。取非负紧支光滑 \(\phi\) 在 \(\overline B_L\) 上为一。对 \(e_j\) 重复第 3 节的模跳量计算，保留普通源项，得
\[
 \int_{\partial I_j}|\partial_n e_j|\,dS
 \le \int |e_j|(\Delta+k_j^2)\phi\,dx
      +\int_{\mathbb R^3\setminus\overline I_j}\phi\,|(\Delta+k_j^2)e_j|\,dx\to0 .
\]
壁上 \(\partial_n e_j=\partial_n U_j-a_j\partial_n w_j\)，故先得到 \(L^1(d\lambda_j)\) 收敛。再用实体体积趋零和比值一致有界，得到总变差与各有限次幂的结论。

## 7　双频双向压力 Gram 矩阵

任取两组参数 \(\alpha,\beta\)。上节给出一致极限
\[
 \int_{\partial I_j}
 \frac{\partial_n U_{j,\alpha}\,\overline{\partial_n U_{j,\beta}}}
      {4\pi\,\partial_n w_j}\,dS
 =\int B_{j,\alpha}\overline{B_{j,\beta}}\,d\lambda_j
 \longrightarrow
 \int_{\mathbb R^3}u_\alpha\overline{u_\beta}\frac{q}{4\pi w}\,dx .
\]
实部和虚部逐项配对也成立。由壁面比值的一致界及加权 \(L^1\) 收敛可先把两因子同时替换为 \(a_\alpha,a_\beta\)，再由它们在源球上的连续函数族紧性过弱极限。这是同一实体上两组可能不同的实验。应用于一束波的两相时只取同一个 \((k,d)\)。

设 \(q\not\equiv0\)，固定列数 \(m\) 和分离量 \(\delta>0\)，写 \(\xi_i=k_i d_i\)。以下正下界均对充分大的 \(j\) 和所有满足条件的参数组一致，允许依赖 \(q,L,K,m,\delta\)。

* 复 \(m\) 列 Gram 只需 \(\xi_i\) 两两相距至少 \(\delta\)，即有严格正的最小特征值下界。
* 实 \(2m\) 列 Gram 取每列的实、虚部分开。若 \(2m\) 个向量 \(\pm \xi_i\) 两两相距至少 \(\delta\)，也有严格正下界。尤其一束正频率平面波的两实相，在任一闭正频段上一致独立。
* 若 \(K^2\le\lambda_1^D(B_L)\)，实 \(2m\) 列只需原来的 \(m\) 个向量两两相距至少 \(\delta\)，且每个 \(k_i\ge\delta\)，此时可含反向对。零频的虚列恒为零。

**分离不同波数。** 极限复矩阵的零向量给出 \(\sum c_i u_i=0\) 于非空开集 \(\{q>0\}\)，实矩阵则给 \(\sum\Re(c_i u_i)=0\)。对同一个局部算子 \(-\Delta+q\) 作多项式插值，其在各列及实投影上的特征值是 \(k_i^2\)，故可按波数逐组隔离。每组之和由唯一延拓在全空间为零。远处该组的相应入射和只能是 \(O(1/r)\)。有限个相异实动量的平面波之和若有此衰减，在扩张立方体上取模方平均便知每个系数均为零。实投影时必须用 \(\pm \xi_i\) 和系数 \(c_i/2,\overline c_i/2\)。由此得到前两条逐组严格正性，再由分离参数集紧性和矩阵元一致收敛得统一下界。

**反向对的准确障碍。** 设各 \(\xi_i\) 互异且非零。极限实 Gram 奇异当且仅当某个同波数组内有非零实驻波 \(H\)，使 \(iH\) 是这组原入射的复线性组合，且有效势对 \(H\) 在 \(\overline B_L\) 外的散射修正恒零。事实上，若出现实关系，某组 \(F=\sum c_i u_i\) 处处纯虚。把相同的带符号动量合并，再用方盒平均得入射和也处处纯虚，原动量互异保证该入射和非零。于是 \(F/i\) 为实场，减去 \(H\) 后既实又出射，在正频率由零虚通量和 Rellich 引理知该修正在球外恒零。反过来，若修正球外为零，实系数方程与唯一延拓保证 \(H\) 的有效总场处处为实，乘 \(i\) 即得所求关系。

若 \(K^2\le\lambda_1^D(B_L)\)，设这样的实总场为 \(U_H\)。\(v=U_H-H\) 支在闭球且属于 \(H^1_0(B_L)\)。用 \(H\) 乘在支撑附近为一的截断测试 \((\Delta+k^2)v=qU_H\)，得 \(\int q U_H H=0\)。再用 \(v\) 测试得
\[
              \int(|\nabla v|^2-k^2|v|^2)=-\int q U_H^2<0 .
\]
严格性来自 \(q>0\) 的非空开集和唯一延拓。这与球内变分下界矛盾，给出第三条。

这些结论检测真实物理法导的独立性。Gram 权重是实际静态法导的倒数，不能改成无权压力内积，也不能由这个正定性本身直接推出不同障碍物之间的严格对偶证书。

## 8　核验与适用边界

第 1 至 5 节见 [Danus 事实 7f185863ab2ca083](../../experiments/danus/signed-runs/round69-transfer/7f185863ab2ca083.md) · [审稿 59a11e18f5f8f190](../../experiments/danus/signed-runs/round69-transfer/verification.json) · [回执](../../experiments/danus/signed-runs/round69-transfer/receipt.json) · [归档哈希](../../experiments/danus/signed-runs/round69-transfer/SHA256SUMS)。

* [首稿退回 6be165d55ee4832f](../../experiments/danus/signed-runs/round69-transfer/original/verification.json) 指出两处问题。若从 \(F_\epsilon\) 减去 \(\epsilon\)，则有限 \(\epsilon\) 时的 Helmholtz 算子值只能下界为 \(-k^2\epsilon\)。修订稿直接使用未减常数的根式。唯一性也已明确限定在正频率，零频的远区衰减首项不能唯一确定障碍物，同半径平移球就是反例。
* [修订稿本地核验](../../experiments/danus/signed-runs/round69-transfer/gateway-error/verification.json) 通过后，[网关返回 500](../../experiments/danus/signed-runs/round69-transfer/gateway-error/receipt.json)，这次没有入图。保持修订稿逐字不变重送，取得上述正式事实。

[几何实现事实 05e0ca43854c60d2](../../experiments/danus/signed-runs/round69-realize/05e0ca43854c60d2.md) 给出静态势能的极限缺陷 \(\int q w^2\,dx\)。所以第 4 节的强收敛只对加入静态因子的修正误差成立。对于极限本身是真实实体的中心，另见[物理中心稳定性](../../experiments/danus/signed-runs/round69-center/9b94add94ea1cd6c.md)，那里 \(w\) 在整个实体内为零，不能照搬此处的除法。

第 6 至 7 节见 [Danus 事实 29981fc902580abc](../../experiments/danus/signed-runs/round69-transfer-tv/29981fc902580abc.md) · [审稿 45e6013a2546b523](../../experiments/danus/signed-runs/round69-transfer-tv/verification.json) · [回执](../../experiments/danus/signed-runs/round69-transfer-tv/receipt.json) · [归档哈希](../../experiments/danus/signed-runs/round69-transfer-tv/SHA256SUMS)。两份事实均为 Danus 独立 AI 文字复核，尚无 Lean 内核证明。

## 附录　容许反向对时，球内首谱条件为什么不能统一放宽

本附录为独立纸笔反检，未另送审。对每个满足 \(kL>\pi\) 的正频率，能选取某个非零非负光滑紧支势及有限个相异入射方向，使第 7 节的**极限实 Gram** 奇异。方向数与分离量可以依赖 \(k,L\)。

取
\[
                \frac{\pi}{k}<R<\min\{L,2\pi/k\}.
\]
选 \(\epsilon>0\) 足够小，使 \(R+2\epsilon<L\)，且 \(-\sin(kr)/(kr)\) 在 \(R-2\epsilon\le r\le R+2\epsilon\) 严格正。由恒等式
\[
 -\frac{\sin(k|x|)}{k|x|}
 =-\frac1{4\pi}\int_{S^2}\cos(k\omega\cdot x)\,dS(\omega)
\]
及核在紧集上的一致连续性，可在闭球上用有限实余弦和 \(H\) 一致逼近左端，使它在上述闭环带严格正。合并重复及反向余弦，把每个余弦拆成两个实方向平面波。由此得到一组动量互异、含反向对的有限原子。

令 \(\psi\) 为 \(B_R\) 的首正 Dirichlet 模态，向球外补零，\(\lambda=\pi^2/R^2<k^2\)。取支在半径 \(\epsilon\) 闭球内的非负光滑标准卷积核 \(\rho_\epsilon\)，正于开球，令 \(\phi=\rho_\epsilon*\psi\)。此处法向 \(n\) 指向球外，故
\[
 (\Delta+k^2)\phi
 =\rho_\epsilon*\left((k^2-\lambda)\psi\,dx
                   -\partial_n\psi|_{\rm int}\,dS_{\partial B_R}\right)\ge0 .
\]
这个光滑函数不恒零。由于 \(\phi\) 在 \(r<R+\epsilon\) 内为正，取 \(A>0\) 足够大使 \(U_H=H+A\phi\) 在 \(r\le R-2\epsilon\) 上严格正，外圈则由 \(H\) 的符号保证。于 \(B_{R+2\epsilon}\) 定义
\[
                  q=\frac{A(\Delta+k^2)\phi}{U_H},
\]
再向外补零。分子支在更小的闭球内，故 \(q\in C_c^\infty(B_L)\)，非负且非零。于是 \((\Delta+k^2-q)U_H=0\)，而 \(U_H-H=A\phi\) 在球外恒零。这是第 7 节刻画的实驻波零散射，故对应极限实 Gram 奇异。

由[同轮几何实现](round-sixty-nine-realize.md)及第 7 节，沿相应的真实连通实体逼近，实 Gram 最小特征值可以趋于零。结论只否定当 \(kL>\pi\) 时对任意有限反向方向组和任意非负势统一给出严格下界。没有构造只含一对反向波的例子，也没有构造一束平面波下两个实体的精确同测。
