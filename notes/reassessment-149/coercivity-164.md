# 第 164 轮　非星形填充体上的压力正定性和有限角矩

[第 161 轮 (4)–(5)](hull-161.md) · [第 163 轮 (2)–(3)](interior-163.md) · [第 80 轮](../audit-20261212/round-eighty.md)

仍取波数一。保留真实固定对、全部共振模、无界公共外域 \(G\) 及其补集 \(H\)。只要求公开壁 \(\Gamma=\partial H\) 光滑或由光滑面片沿紧光滑棱横交形成 Lipschitz 壁，\(n\) 由 \(H\) 指向 \(G\)。对原题假想同测，由[接触约化](../audit-20261212/high2.md)只需考虑这种公开壁，隐藏壁不参与以下边缘估计。允许 \(x\cdot n\) 变号。

## 1　任意固定对上必有正定参数

令 \(W\subset L^2(\Gamma;\mathbb C)\) 为第 161 轮全部组合公开法导空间，也可取包含全部真候选的任意有限维线性空间。定义
\[
 Fq(\omega)=-\frac1{4\pi}\int_\Gamma e^{-i\omega\cdot y}q(y)\,dS_y,\qquad
 N(q)=\int_\Gamma (x\cdot n)|q|^2.
\]
设 \(P_L\) 为球谐次数不超过 \(L\) 的正交投影。存在有限 \(L,t\ge0\) 和 \(c>0\) 使
\[
             N(q)+t\|P_L Fq\|_2^2\ \ge\ c\|q\|_2^2
                            \qquad(q\in W).                           \tag{1}
\]
这给第 161 轮的矩阵正定性问题一个肯定答案。取 \(H\subset B_R(0)\)，\(\lambda=4R+t\)，则同时对所有实 \(d\in S^2\)
\[
 C_\lambda(q)=N(q)+\int_{S^2}(\lambda-2h_H(\omega-d))|Fq|^2
                         \ \ge\ c\|q\|_2^2.                          \tag{2}
\]
检验 (1) 只需一个有限矩阵。逐步同时增加整数 \(L,t\) 必会成功，所需大小依赖给定空间。**正定不保证第 161 轮 (5) 的容量上界。**

证明只须给出全空间上的核恒等式
\[
 0\ne q\in L^2(\Gamma),\quad Fq=0
    \quad\Longrightarrow\quad
 N(q)=2\|\mathcal S_\Gamma q\|_{L^2(H)}^2>0.                         \tag{3}
\]
事实上若对每个正整数 \(m\)，(1) 在 \(L=t=m\) 都非正定，取相应单位向量 \(q_m\) 使左边非正。有限维紧性给强收敛子列，极限 \(q\) 为单位向量且 \(N(q)\le0\)。每个固定投影的平方范数最终至多 \(R/m\)，故 \(Fq=0\)，矛盾。\(W=0\) 时显然。

## 2　核恒等式，包括再入棱

记 \(v=\mathcal S_\Gamma q=\Phi*(q\,dS_\Gamma)\)，\(\Phi(z)=e^{i|z|}/(4\pi|z|)\)。由外域 Rellich 引理及连通性 \(v|_G=0\)。迹定理给右端源属 \(H^{-1}\)，局部椭圆正则性给 \(v\in H^1_{\rm loc}\)，所以 \(v|_{\operatorname{int}H}\in H^1_0\)。由 \((\Delta+1)v=-q\,dS_\Gamma\)，在每个远离棱的开面片上 \(v\) 从内侧光滑到壁，法导为 \(q\)。若 \(v=0\) 则分布式给 \(q=0\)。

设棱集合为 \(J\)，\(T_\epsilon=\{\operatorname{dist}(x,J)<\epsilon\}\)。关键估计为
\[
             \int_{T_\epsilon}(|\nabla v|^2+|v|^2)=o(\epsilon).       \tag{4}
\]
在有界邻域内，两核均由 \(C|x-y|^{-2}\) 控制。切成 \(r/2<|x-y|\le r\) 的二进环。每环从 \(\Gamma\) 到 \(T_\epsilon\) 的正核算子行积分至多 \(C\)，由面在球内面积至多 \(Cr^2\) 得到。列积分至多 \(C\min(r,\epsilon^2/r)\)，因为半径 \(r\ge\epsilon\) 的球与棱管的交体积至多 \(Cr\epsilon^2\)。后者由紧光滑曲线的有限个图坐标直接覆盖。Schur 估计给每环二范数至多
\(C\min(\sqrt r,\epsilon/\sqrt r)\)，两段几何级数之和至多 \(C\sqrt\epsilon\)。对支撑离棱正距离的固定密度，管内核有界，像的二范数为 \(O_q(\epsilon)\)。这类密度稠密，故对固定 \(q\) 有 (4)。此步不预设棱处 \(H^2\) 正则性，也不声称整个单位球上一致小阶。

在内部使用
\[
 Z=2\Re((x\cdot\nabla\bar v)\nabla v)+x(|v|^2-|\nabla v|^2),
 \qquad \operatorname{div} Z=3|v|^2-|\nabla v|^2 .
\]
乘以在 \(T_\epsilon\) 消失、在 \(T_{2\epsilon}\) 外为一、导数 \(O(1/\epsilon)\) 的截断再积分。额外体积项由 (4) 消失，壁上 \(Z\cdot n=x\cdot n\,|q|^2\) 用支配收敛。以 \(v\) 自测给 \(\int|\nabla v|^2=\int|v|^2\)，得到 (3)。全程不把口袋中两件真实场认同。

一个谱解释是，在严格嵌套 \(I\Subset O\) 且 \(W\) 来自夹层时，非零核元必给出 \(O\) 中在 \(\partial I\) 也为零的本征函数。因 \(v\) 与该夹层模在公开片有相同的 Cauchy 数据，故在夹层相等，再由内域延拓 \(v|_I\ne0\)。反向把这样的外体本征函数补零即可。故不允许仅由夹层共振就删去远场核，也无须假定内、外任一件非共振。

## 3　对单一行波的后果

若匹配，以 \(q\in W\) 记实际公开法导，\(p_d=e^{id\cdot x}\)，\(\ell(q)=\int\bar p_d q\)。用第 161 轮 (4) 减去 \(\lambda\) 倍光学零式，得
\[
  4\pi\,\mathrm{cap}(H)<2\Re[(1+i\lambda/2)\ell(q)]-C_\lambda(q).
\]
因此第 163 轮的有误差内点检验现无需星形。设
\[
 M_\lambda=2\sqrt{1+\lambda^2/4}\sqrt{|\Gamma|},\quad
 e_W(x)=\sup_{\|q'\|_2\le1,\ q'\in W}|\mathcal S_\Gamma q'(x)|.
\]
必要条件为 \(M_\lambda^2>16\pi c\,\mathrm{cap}(H)\)，且对每个内点
\[
          1<e_W(x)\frac{M_\lambda+
               \sqrt{M_\lambda^2-16\pi c\,\mathrm{cap}(H)}}{2c}.       \tag{5}
\]
来自 \(1=|p_d(x)|\le e_W(x)\|q\|_2\) 和严格二次不等式。用 \(M_\lambda/c\) 替代分式可免算容量。(1) 允许直接验证任一**固定**候选，常数不需假想真解。严格星形且 \(x\cdot n\ge a>0\) 时可取 \(t=0\)，即回到原界。

若用多个内点的值和导数，记 \(Tq\) 为相应的层势读数，\(z_d\) 为同一行波的读数。写 \(C=C_\lambda\) 的正定矩阵、\(b^*q=(1+i\lambda/2)\ell(q)\)，也可取 (1) 左边作较弱的 \(C\)。真元必须有 \(z_d\in\operatorname{ran}T\)，并且
\[
 b^*C^{-1}b-(z_d-TC^{-1}b)^*(TC^{-1}T^*)^\dagger
                       (z_d-TC^{-1}b)>4\pi\,\mathrm{cap}(H).           \tag{6}
\]
这是配方后在 \(Tq=z_d\) 上的最短距离，广义逆只作用于像空间。\(T=0\) 时恢复原压力读数。只保留可解性会退回第 80 轮类型的有限线性检验。若已掌握全内域恒等式，真实外体压力约束本身不能再给矛盾。没有证明有限截取后 (5) 或 (6) 在所有原题候选上必失败。

**分类。** 去掉了定量排除对星形、外体内部非共振、完整连续角矩的要求，未给统一截断次数，未把一般固定对排除。对加入无穷多个非物理自由元后的空间不主张 (1)。
