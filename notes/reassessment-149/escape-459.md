# 第 459 轮　完整复壁值的外域能量下界与可变相位检验

[第 458 轮](scalar-458.md) · [双拼接](wedge-402.md) · [核选解](frozen-452.md) · [第 446 轮](false-446.md)

## 1　两个分支共用的余量

沿用 \(k=1,p=\xi e^{id\cdot x}\)。嵌套取 \(D=O\)，横交取 [402](wedge-402.md) 的开填充体。记 \(X\) 为无界外域，\(\Gamma=\partial D\)，\(q\) 为同测必有的公开面合荷，法向朝 \(X\)。仅在 \(X\) 使用
\[
 z=-S q,\qquad z|_\Gamma=-p,\quad \nabla z|_\Gamma=q\nu-\nabla p .
\]
横交时等式按开面取值。真场在每条可达横棱从外部可取原光滑障碍的真解，梯度局部有界。散度公式可挖去细管，棱线无余项。以下构造候选时仍只用 \(q\) 的求值，不先检验上述等式。

取原点在 \(D\)，球面用普通面积，令 \(a=-\widehat q/(4\pi)\) 是出射远幅。按 [458](scalar-458.md) 取 \(T(q)\)（把 \(O\) 改成 \(D\)，按外壁荷写）。记
\[
     f=e^{-ir}z,\quad H=\text{外部衰减调和延拓}(-e^{-ir}p|_\Gamma),
       \quad {\cal D}_X(H)=\int_X|\nabla H|^2 .
\]
以 \(R\) 严格包住 \(\bar D\)，则必要条件
\[
 \boxed{\quad T(q)+{\cal D}_X(H)
                 +\frac1R\sum_{l\ge1} l^2\|a_l\|_2^2 <0 .\quad}       \tag{1}
\]
这里 \({\cal D}_X(H)\ge\operatorname{cap}(\bar D)\)，容量按单位球 \(4\pi\) 归一。因为 \(|H|\) 的壁值为一，取模不增能量。利用外部齐次能量空间（取 \(L^6\) 代表）上的 Dirichlet 极小原理，调和延拓唯一，且
\[
          -T(q)={\cal D}_X(H)+{\cal D}_X(f-H).
\]
确实 [458](scalar-458.md) 的平方就是 \(|\nabla f|^2\)。余项在 \(X\cap B_R\) 上严格正。否则 \(f\) 在开集上调和，实解析性给整个 \(X\) 调和；由 Helmholtz 得 \((\partial_r+1/r)f=0\)。大球外遂为 \(c/r\)（角向调和只有常数），延回全外域。壁模一迫整壁在一球上，闭合 Lipschitz 壁于是为整球，但 \(p\) 不可能在整球恒定。

在球外允许从 \(f\) 减去任意衰减调和场。逐阶 \(l\) 的径向能量满足
\[
 \int_R^\infty(r^2|b'|^2+l(l+1)|b|^2)
  =(l+1)R|b(R)|^2+\int_R^\infty |rb'+(l+1)b|^2 .
\]
右端第二项不见调和尾。出射解的 \(l\) 阶为 \(i^{l+1}h_l^{(1)}(r)a_l\)。记 \(h_l=h_l^{(1)}\)，\(g_l=e^{-ir}h_l\)，则 \(l\ge1\) 时由[递推](https://dlmf.nist.gov/10.51)和[Wronskian](https://dlmf.nist.gov/10.50)
\[
 |rg_l'+(l+1)g_l|^2=r^2|h_{l-1}-i h_l|^2
     =|rh_{l-1}|^2+|rh_l|^2-2\ge l^2/r^2.
\]
末式可内证。[有限展开](https://dlmf.nist.gov/10.49)给 \(J=|rh_l|^2\) 为 \(r^{-2}\) 的多项式，常数为一。由径向方程
\(J'''+4(1-L/r^2)J'+4LJ/r^3=0,\ L=l(l+1)\)，故其系数满足
\(b_{j+1}=(2j+1)(L-j(j+1))b_j/(2j+2)\)，全非负，\(b_1=L/2\)。积分即得 (1)。

新增谱型在 \(K=\ker G\) 上为零，在有限维商上除至多 \(\dim(E/K)\) 个中心外正定。若有零方向，则某个原点下的非零谱为常数，即固定坐标下包含该中心的点源谱。不同中心的点源谱线性独立（出射唯一性、去有限点域延拓、各点奇性）。而原 \(A\) 在 \(K\) 上由 Rellich 给正定，故 [458 式 (3)](scalar-458.md) 可先消去 \(K\) 再加这两项。横交情形用 [454](quotient-454.md) 的 \(h_c\)，在填充体内每段公开面得法导 \(c\)。沿棱其一阶导有界，因为对应内模限制于任一原件光滑到壁，棱的填充侧局部被两件覆盖，故同一 Rellich 公式成立。两项分别正定不能保证完整矩阵正定。

## 2　不固定径向相位，直接检验一张整壁

置 \(\Omega=B_R\setminus\bar D\)，法向 \(n\) 朝 \(\Omega\) 外。在内边界给 \(b=-p,\ t=\partial_\nu p-q\)，在球面给 \(b=-S q,\ t=-\partial_r S q\)，均是已知的候选 Cauchy 数据。球面两项只由辐射像给定。记
\[
 \mu=\Im(\bar b t),\quad
 E_0=\int_{\partial\Omega}
  2\Re\big(\overline{x\cdot(\nabla_T b+nt)+b}\,t\big)
   +(x\cdot n)(|b|^2-|\nabla_T b|^2-|t|^2).
\]
若为真匹配，\(\int\mu=0\)，\(E_0=\int_\Omega|\nabla z|^2+|z|^2\)，后者直接用第 458 轮去掉 \(-ir\) 的散度。令 \(\beta\) 为任一实 Lipschitz 函数。定义
\[
   Q_\beta(u)=\int_\Omega|\nabla u|^2+(1-|\nabla\beta|^2)|u|^2 .
\]
凡 \(Q_\beta\) 于零迹空间强制，就有必要条件
\[
  E_0-2\int_{\partial\Omega}\beta\mu
         \ \ge\ \min_{u|_{\partial\Omega}=e^{-i\beta} b} Q_\beta(u). \tag{2}
\]
事实上左边等于 \(Q_\beta(e^{-i\beta}z)\)，因为 \(\operatorname{div}\Im(\bar z\nabla z)=0\)。强制性只需 \(\|\nabla\beta\|_\infty^2<1+\lambda_1(\Omega)\)，也允许局部更大。取 \(|\nabla\beta|\le1\) 时可用整边界模值 \(|b|\) 的调和能量代替右边。若 \(\beta\) 在某开球上仿射且梯度非零，原式严格。否则等号迫该球上 \(\nabla\beta\cdot\nabla z=i|\nabla\beta|^2 z\)，以这个常向量延拓至整个 \(X\)，沿远处射线与衰减矛盾。常相位也严格，因为这会同时解正负两种方程。

(2) 不利用新的入射。内边界有 \(\mu=\Im(\bar p q)-d\cdot\nu\)，所以能把实部、虚部和指定方向一起放回检验。各相位的内壁线性项不同，若在核上最小化，多个式子须选同一代表。不能把分别最优拼成一个真模。两式均无一般矛盾，特别是尚未证明可选相位使每一份伪荷都失败。独立 AI 给出调和与 Hankel 下界，本轮复核并加入 (2)。
