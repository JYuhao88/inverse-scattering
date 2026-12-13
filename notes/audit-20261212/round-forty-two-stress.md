# 第四十二轮　两壁应力抵消与严格正定余量

[总报告](round-forty-two.md) · [完整拼接](round-thirty-eight-assembly.md) · [单壁传递](round-forty-two-normal.md) · [第 41 轮 SDP](round-forty-one-cross.md)

[两壁命题 ce2527b46c1ee14c](../../experiments/danus/signed-runs/round42-stress/ce2527b46c1ee14c.md) · [文本核验 d2be51a55551a7d6](../../experiments/danus/signed-runs/round42-stress/verification.json)

## 1　同时使用两张真实壁

固定 \(k>0\) 和两不同三维光滑有界连通声软实体 \(D_i\)，外域 \(X_i\) 各自连通。问题仍要求**同一束**实方向 \(e^{ikd\cdot x}\)、零总场迹、出射修正、完整复远场相等。记 \(G\) 为 \(X_1\cap X_2\) 的无界分支，\(K=\mathbb R^3\setminus\bar G\)。由[拼接定理](round-thirty-eight-assembly.md)和[可达相切排除](round-thirteen-cross.md)的前驱 bc4270826eed634a，只需 \(K\) 连通，\(\bar G\) 上两壁若相交则横交。**在 \(K\) 内允许任意接触。**

取完整拼接空间的实基并复化，维数 \(m>0\)。其中 \(W_i\) 是 \(K\cap X_i\) 上 \(H^1_0\) 的 Dirichlet 本征函数的零延拓，\(q_i\) 为整张 \(\Gamma_i=\partial D_i\) 上的光滑密度。用行函数写各列。令 \(P=-\Delta-k^2\)，要求
\[
 PW_i=-q_i\delta_{\Gamma_i}\quad\text{于 }K,\qquad
 P(W_1-W_2)=-q_1\delta_{\Gamma_1}+q_2\delta_{\Gamma_2}
                          \quad\text{于全空间}.
\]
共同场为 \(F=W_i+S_i^+q_i\)。取实体外法向 \(\nu_i\)，记 \(H_i=\operatorname{div}_{\Gamma_i}\nu_i\)、\(\Lambda_i\) 为同向出射外 DtN。按[法导跳跃式](round-forty-two-normal.md)写
\[
 t_{ij}=\frac{\nabla_{\Gamma_i,j}q_i-H_i\nu_{ij}q_i-\Lambda_i(\nu_{ij}q_i)}{ik},
 \qquad \mathcal L_i q_i=H_i q_i+\sum_j\nu_{ij}\Lambda_i(\nu_{ij}q_i).
\]
\(t_{ij}\) 是 \(\partial_jF/(ik)\) 在第 \(i\) 个实体的密度读数。每个真实匹配元组 \(z\ne0\) 满足 \(t_{ij}z=d_jq_i z\)。

### 两壁的六项二次矩完全相同

对任意实刚体速度 \(V=a+c\times x\)，有
\[
 \int_{\Gamma_1}(V\cdot\nu_1)q_1^Tq_1
     =\int_{\Gamma_2}(V\cdot\nu_2)q_2^Tq_2 .                          \tag{1}
\]
先取单个实元组。记
\(S(w)=2\nabla w\nabla w^T-(|\nabla w|^2-k^2w^2)I\)。其在实 Helmholtz 开域内散度为零。全空间分布满足
\[
 \operatorname{div}(S(W_1)-S(W_2))
       =\nu_1q_1^2\delta_{\Gamma_1}-\nu_2q_2^2\delta_{\Gamma_2}.
\]

* 在 \(K\) 内，\(W_i=F-S_i^+q_i\) 在自身壁两侧分别光滑。实体内为零，外侧梯度为 \(\nu_i q_i\)，所以散度的跳跃来自这一张壁。该计算对每个 \(i\) 分开作。
* 在 \(G\) 内二者为零。其边界上一张单独暴露的壁 \(i\) 附近，外侧全在 \(G\)。内侧 \(W_i=0\)，另一个 \(W\) 等于 \(S_i^+q_i\) 减另一层势。两层势在外侧重合，故另一 \(W\) 的内侧梯度为 \(\nu_i q_i\)。这里跳跃号反转，恰被两个应力的相减抵消。
* 暴露交线横交，局部坐标盒中两体同时外侧的扇区连通并属于 \(G\)。其他扇区至少有一个 \(W\) 为零，另一个由层势差给出，故各梯度局部有界。截去半径 \(\epsilon\) 的交线管，截断导数阶 \(O(1/\epsilon)\)，体积 \(O(\epsilon^2)\)，没有额外线源。

应力对称，\(DV\) 反对称，紧支撑分部再实极化即得 (1)。

## 2　消去方向与直接构造证书

将两壁读数堆为 \(Q=(q_i)_i,\ T_j=(t_{ij})_i\)，只在本文用 \(T_j\) 表示密度列。定义作用于一对壁函数的算子
\[
 (\mathcal A g)_V=\int_{\Gamma_1}(V\cdot\nu_1)q_1^Tg_1
          -\int_{\Gamma_2}(V\cdot\nu_2)q_2^Tg_2 ,
\]
其中 \(V\) 取三平移和三旋转。令 \(D_{Vj}=(\mathcal A T_j)_V\)，竖直堆叠得到矩阵 \(D\)。由 (1) 有 \(\mathcal A Q=0\)，所以实际元组必须满足
\[
                             Dz=0 .
\]
其 \(\Re z,\Im z\) 在实基下线性独立，否则法导只有固定实相位，零迹和 Cauchy 唯一性使总场也有固定实相位，这与入射沿 \(d\) 射线振荡及修正衰减冲突。

令 \(R_q=[Q,-T_1,-T_2,-T_3]\)。若 \(D\) 满列秩，取 \(\alpha>0\) 使 \(\alpha\|\mathcal A\|^2\le1\)，有
\[
 Z_q=R_q^*(I-\alpha\mathcal A^*\mathcal A)R_q
                  +\tfrac{\alpha}{4}\operatorname{diag}_4(D^*D)\succ0 .
\]
\(\operatorname{diag}_4\) 重复四个同一对角块。因 \(\mathcal A Q=0\)，对第 41 轮任意箭形测试矩阵，损失项只与同一个对角块 \(X\) 配对，故 \(Z_q\) 与原密度 Gram 给出相同配对。

**传回任一张壁的原远场矩阵。** 在 \(K\) 上 \(F,\partial_j F/(ik)\) 各列的线性组合仍解 Helmholtz 方程。在任一实体上的限制由唯一延拓决定另一实体上的限制，包括所有线性依赖。故用一体的体积范数，在这个有限维空间上取两体的 \((\partial_\nu-\Lambda\gamma)\) 读数有界，且将体内行送至 \(R_q\)。按[密度到体积再到远场的公式](round-forty-two-normal.md)便得严格证书，无须内 Dirichlet 非共振。

### 实二阶矩阵的硬限制

取
\[
 \Delta=-ik\sum_jD_{e_j,j}
    =\int_{\Gamma_1}q_1^T\mathcal L_1q_1
        -\int_{\Gamma_2}q_2^T\mathcal L_2q_2 .
\]
外域 Green 公式的出射 Wronskian 在无穷远消失，故不带共轭的 DtN 配对对称，\(\Delta\) 复对称。若 \(m=2\) 且有匹配，用 \([\Re z,\Im z]\) 作实合同换基。新矩阵消掉 \((1,i)^T\)，只能是
\(c\left(\begin{smallmatrix}1&i\\i&-1\end{smallmatrix}\right)\)。
除 \(\Delta=0\) 外，必有
\[
 \det\Delta=0,\qquad
 \det(t\Re\Delta+u\Im\Delta)
   =(t^2+u^2)\det\Re\Delta,\qquad \det\Re\Delta<0 .
\]
故实矩阵族中任一非零半正定或半负定成员都排除匹配。这里的实、虚部逐项取，\(t,u\in\mathbb R\)。

## 3　只须在剩余核上寻找严格正性

第 3 至 4 节见[组合证书 e93bbb8131d76e98](../../experiments/danus/signed-runs/round42-mix/e93bbb8131d76e98.md)和[复审 b2a2f83f696e4a22](../../experiments/danus/signed-runs/round42-mix/verification.json)。[初版](../../experiments/danus/signed-runs/round42-mix/original/verification.json)因未完整写明压缩矩阵和证书定义被退回，已补充。第 5 节为适用范围的书面检查。

取实光滑权 \(h_i\)，令
\[
 P_h=\operatorname{Herm}\sum_i\int h_iq_i^*\mathcal L_i q_i,
 \qquad M_h=\sum_i\int h_i^2 q_i^*q_i .
\]
用 \(t_{ij}-i t h_i\nu_{ij}q_i\) 替换密度导数，得到 \(R_q(t),D(t)\)。交叉对称块不变。上节矩阵改为
\[
 R_q(t)^*(I-\alpha\mathcal A^*\mathcal A)R_q(t)
 +\tfrac14\operatorname{diag}_4
       \left(\alpha D(t)^*D(t)+2tP_h/k-t^2M_h\right).
\]
箭形配对保持不变。括号中矩阵从 \(t=0\) 起在 \((\ker D)^\perp\) 上已严格，在 \(\ker D\) 上的一阶项恰为 \(2P_h/k\)。交叉项 \(O(t)\)。由 Schur 补，只要 \(P_h\) **在 \(\ker D\) 上严格正**，取足够小 \(t>0\) 即完成证书。

特别地若 \(\ker D=\mathbb C x\)，直接取
\[
             h_i=\Re(\overline{q_i x}\,\mathcal L_i(q_i x)).
\]
只要在任一壁非恒零就成功。实际平面波使两项逐点为零，不能把这个条件默认成立。

## 4　同心球壳上严格定号，允许角阶重合

设内外半径为 \(r_1<r_2\)，完整拼接就是夹层 Dirichlet 核。任意角阶 \(l\) 的非零模式为 \(y(r)g(\omega)/r\)，\(y\) 在两端为零，满足
\[
 y''+(k^2-l(l+1)/r^2)y=0,\quad
 (|y'|^2+(k^2-l(l+1)/r^2)|y|^2)'=2l(l+1)|y|^2/r^3 .
\]
所以外端的 \(|y'|^2\) 不小于内端，且均非零。球外 DtN 虚部在第 \(n\) 阶为
\(\mu_n(r)=k/((kr)^2|h_n^{(1)}(kr)|^2)\)。由[球径向正系数公式](round-forty-two-normal.md)，零阶恒定，其余随 \(r\) 严格递增。单壁虚部二次型在该模式上等于
\[
 |y'(r_i)|^2\sum_{n,j}\mu_n(r_i)\|\Pi_n(\omega_j g)\|_2^2 .
\]
\(\omega g\) 不可能是常向量，故外端严格更大。不同角阶间没有混合项。乘 \(\omega_j\) 只到相邻两阶，两个不同原阶至多有一个公共目标阶，此时三分量内积和就是未加权总内积，因原阶正交而为零。

由此在完整非零空间上 \(\Im\Delta\prec0\)，任意重数下 \(D\) 满列秩。对每个这样的双球和频率，充分小的同时光滑形变和频率变化仍保留此符号。否则取违例的单位体积范数夹层实模态，拉回固定壳后由椭圆估计收敛子列至非零极限模态。壁法导光滑收敛，两侧出射 DtN 配对也收敛。后者可截到固定大球，以球上精确出射条件及外 Dirichlet 唯一性得到可逆变分算子，拉回后算子范数连续。极限违背严格符号。无需保留整簇。

## 5　何处仍会失败

本节专门检查逻辑强度。若 \(F x\) 本来就是复方向指数 \(e^{ik\zeta\cdot X}\) 的非零倍数，\(\zeta\cdot\zeta=1\)，则 \(T_jx=\zeta_j Qx\)，所以连非实方向也落在 \(\ker D\)。因此 \(m=2,r=1\) 的严格嵌套情形不能指望 \(D\) 满列秩。若只剩这条线，则上述权为
\(k(\Im\zeta\cdot\nu_i)|q_i x|^2\)。非实方向时必有一壁非恒零，因为支撑法线遍历球面且指数入射对应的总场不能在开片上有零 Cauchy 数据。实方向时两壁恒零。对这条线，权检验没有回答能否出现实方向。

同心球壳和其局部扰动说明双壁应力证书在真实几何中非空。没有证明这些几何此前都不能排除，更没有证明任意嵌套体之间都具有该严格符号。后者是应主动反驳的猜想。
