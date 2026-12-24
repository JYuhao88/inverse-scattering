# 第 1303 轮　固定单件对全部伸出对手的逐截面容量检验

[1301 方向余量](pressure-1301.md) · [1069 非零域](decomposition-1069.md) · [1292 实相矩阵](pressure-1292.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

给定一件 D 及真实总场 U，补零于 D。令 \(X=\mathbb R^3\setminus\bar D,\ f=e^{-ikd\cdot x}U,\ z=d\cdot x,\ y=x-zd\)。选球 \(B_R\) 严格包含 D，要求球面及更远处 U 无零，记 \(m=\min_{\partial B_R}|U|>0\)。充分大的球由散射衰减均满足。记
\[
 \mathcal A=\{U\ne0\}_\infty,\qquad
 K=\mathbb R^3\setminus\mathcal A,\qquad
 W=1_{\mathcal A} f .
\]
K 紧含于球内。W 局部 Lipschitz，跨边界可用线段上首次触零点估计。若原题另有同测对手，则无界公共流体 G 包含 \(\mathcal A\)，因从无穷远首次碰到 \(\partial G\) 必遇 U 的零点。故 K 包含两件及其全部隐藏口袋。

## 一　两种切片的共同结论

在球内任选下表的一行。积分 \(d\tau\) 为普通实变量积分。记 \(\mathbb D_\tau\) 为对应 y 盘，\(K_\tau\) 为 K 在该片上的 y 投影，\(b(\tau)\) 是盘半径。球心作为坐标原点，平移时相应调整入射常相位。

|参数|截面高度 \(z\)|\(b(\tau)^2\)|总预算 E|
|---|---|---|---|
|\(-R<\tau<R\)|\(\tau\)|\(R^2-\tau^2\)|\(\int_{B_R}\lvert\nabla_y f\rvert^2\)|
|\(0<\tau<2R\)|\((\lvert y\rvert^2-\tau^2)/(2\tau)\)|\(\tau(2R-\tau)\)|\(\int_{B_R}(\rho-j\cdot x/r)\)|

两行都是原件的读数，未使用任何候选场。第一行由 [1301](pressure-1301.md) 取球内 \(h=-z\) 的密度除二，第二行取 \(h=r\)。可由真压力和球面 Cauchy 数据直接求 E。具体地，按 1301 第二节的记号，在流体令 \(F=Tx+\nabla|V|^2-2kzJ-hj\)，\(V=U-P\)。则
\[
 c E=\int_{\partial B_R} F\cdot\omega\,dS-
      \int_{\partial D}\big((x+hd)\cdot\nu\, |q|^2-2\Re(\bar P q)\big)dS ,
 \quad c=2,\ 1\text{ 分别对应表中两行}.
\]
无需在球外选择 h。取盘内实容量 \(\mathrm{cap}_\tau(L)\) 为紧集 L 上至少一、盘边零迹的连续 \(H^1\) 函数的 Dirichlet 积分下确界。空集容量取零。球面观测在盘边给出 f 的复迹，其盘内调和延拓记为 \(H_\tau\)。则对几乎每一片
\[
 \begin{split}
 e_\tau&=\int_{\mathbb D_\tau}|\nabla_y[W(y,z(y,\tau))]|^2,\\
 e_\tau&\ge
 \max\left\{m^2\,\mathrm{cap}_\tau(K_\tau),\
 \int_{\mathbb D_\tau}|\nabla H_\tau|^2+
      \big(\min_{K_\tau}|H_\tau|\big)^2\mathrm{cap}_\tau(K_\tau)\right\},\\
 \int e_\tau\,d\tau &\le E .
 \end{split}                                                            \tag{1}
\]
空集的第二个容量项也取零。两种下界可取已知的任意紧子集代入 K，允许跨片更换。也可按候选的闭实体及口袋代入。

证明。第一项用盘上 \((1-|W|/m)_+\)。第二项用复调和延拓的能量正交，余项以 \(|W-H_\tau|\) 除其在紧集上的正下界测试。计算总积分时先将 W 换回 f，因 W 为零或等于 f，弱梯度几乎处处也相应为零或原梯度。再用 Fubini 或 1301 的抛物面换元。容量随参数可测，确实将盘缩放到单位盘后，任意容许连续函数稍乘大便对邻近切片仍容许，由 K 的紧性即知。最小模在非空紧切片上下半连续。若 K 含有 X 的非空开集，最后一式严格。否则所删开集在该行非负密度下为零，将使该处 1301 的 C 恒零，违背同稿的实解析秩检验。

**壁外复迹的另一增益。** 令
\[
 J_\tau=\tfrac12\oint_{\partial\mathbb D_\tau}\Im(\bar f\,df),\qquad
 L_\tau=m^2\mathrm{cap}_\tau(K_\tau).
\]
则
\[
             e_\tau\ \ge\ \inf_{s\ge L_\tau,\ s>0}
                      (s+J_\tau^2/s).
\]
事实上取 \(s=\int |\nabla |W||^2\)，则 \(s\ge L_\tau\)。其余能量为 \(\int|\Im(\bar W\nabla W)/|W||^2\)，零值处按零取。两份实向量的行列式为 W 的实 Jacobian，积分等于 \(J_\tau\)。用光滑逼近或 Lipschitz 分部，再用 Cauchy 即得。若 \(s=0\) 则 \(J_\tau=0\)，结论直接成立。它把盘边曲线的有向面积与盘内零集同时纳入。

## 二　只读一个真件的判据

对任意一行定义
\[
  \Psi(s)=
 \begin{cases} e\,s,&0\le s\le e^{-1},\\
               1/\log(1/s),&e^{-1}<s<1,
 \end{cases}
 \qquad
 \varphi_1(x)=\frac1{R^2-z^2},\qquad
 \varphi_2(x)=\frac1{r(2R-r+z)} .
\]
e 为自然对数底数。若非零集有 N 个有界分支，则按行号 \(j=1,2\)
\[
 \boxed{\quad
 E_j\ge 8\pi R m^2
  \Psi\left(\frac{\int_D\varphi_j\,dx+2N v_k\,c_j/R^2}{2\pi R}\right),
 \qquad v_k=\frac{4\pi}{3}(\pi/k)^3,\quad c_1=1,\quad c_2=1/2 .\quad}             \tag{2}
\]
当 \(N\ge1\) 时严格。若输入给 \(\Psi\) 的数达到一，该 N 直接排除。球心和球面半径均可选，要求如文首。

证明。任意非空有界非零分支上 U 两实相独立。若相关，由真外域的唯一延拓传至无穷远与固定平面波矛盾。两相在该分支零迹，以截去小值取得 \(H^1_0\) 资格，且是 \(k^2\) 的弱本征函数。取一个与正首模正交的实组合，对两符号分别用 Faber–Krahn 得每分支至少 \(2v_k\) 体积，故数目有限。于是
\[
 \int_{K}\varphi_j\,dx\ge\int_D\varphi_j\,dx+2N v_k c_j/R^2 ,
\]
因 \(\varphi_j\ge c_j/R^2\)。权的奇点按积分理解。

以 \(s_\tau=|K_\tau|/(\pi b(\tau)^2)\)，盘容量至少为 \(4\pi/\log(1/s_\tau)\)，零面积取零。确实取容许函数截到 \([0,1]\) 后作圆对称递减重排，Dirichlet 积分不增。此步也可对光滑逼近用余面积公式和等周不等式，任意一级的周长平方至少为该级以上面积的 \(4\pi\) 倍，再在同级以 Cauchy 控制能量。重排后中心半径 \(b\sqrt{s_\tau}\) 盘上为一，外圈为零，相应对数调和函数的能量正是此数。\(\Psi\) 是该倒对数的凸下界，临界点两侧斜率同为 e。直接换元得
\[
         \pi\int s_\tau d\tau=\int_K\varphi_j\,dx .
\]
第二行用 \(dy\,dt=(t/r)dx\)。在长度 \(2R\) 的区间上用 Jensen，结合 (1) 即得 (2)。

**推论。** 若任一行的已知预算不超过代 \(N=1\) 后的右边，则真件外域的非零集连通。特别地，任何原题同测对手都包含于 \(\bar D\)。因为对手伸出时有一开球在 X 且在 K，真场不在该球恒零，必有有界非零分支。若两件各自通过，则两件相同。仅内件通过即可排除严格外件，未排除严格内件。

(1) 还可直接用候选填充截面，即使 (2) 仅用体积的版本不够。按实图零厚度的截面有时仍有正容量。这里只给可计算排除条件，一般真件的横向能量未必小，不能假设总费用足够低。
