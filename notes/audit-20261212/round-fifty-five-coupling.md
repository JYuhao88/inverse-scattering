# 第五十五轮　只控制最远点附近的平均曲率总量

[第五十四轮的统一可积判据](round-fifty-four-coupling.md) · [第五十三轮的相位与曲率](round-fifty-three-coupling.md)

## 1　一个局部端点条件迫使哪些几何退化

固定非空有界、连通、光滑的三维声软参考体 \(I\)，外域连通。比较体 \(O\) 逐个满足相同的光滑性、连通性条件。每次实验同一束 \(e^{ikd\cdot X}\) 入射，其中 \(k>0\)，\(d\) 为实单位向量。总场解外域 Helmholtz 方程，零 Dirichlet 迹，散射修正满足 Sommerfeld 条件。假设两体在这束波下的完整复远场相同。

记 \(R=\max_{\overline O}|X|\)，任选一个最远点 \(p\)。记 \(\Sigma\) 为 \(\partial O\cap\{|X|>R/8\}\) 中含 \(p\) 的连通分量。固定 \(0<a\le1/8\)、\(M>0\)，令 \(b=a^2/4096\)。取 \(T_{\rm phys}\) 为 \(\Sigma\cap B_{2bR}(p)\) 中含 \(p\) 的连通分量。记 \(H=\kappa_1+\kappa_2,\ |\mathrm{II}|=(\kappa_1^2+\kappa_2^2)^{1/2}\)。全篇只有一条基本几何上界
\[
                 \int_{\Sigma\cap B_{aR}(p)} |H|\,dS \le MR .         \tag{1}
\]
它只作用于最远点周围的一小片，不要求平均曲率的高次可积性。允许波数、方向、形状、拓扑同时变化，允许相交与严格嵌套、强陷获以及夹层高重数。

若存在 \(R\to\infty\) 的同测序列，则必须满足以下限制。常数 \(c,C>0\) 为绝对常数。

1. **每个固定比例的尖端球都需承担线性曲率。** 对每个固定 \(0<\delta\le b\)，
   \[
       \liminf_{R\to\infty}
       \frac{1}{\delta R}\int_{T_{\rm phys}\cap B_{\delta R}(p)} |H|\,dS
                        \ \ge c .                                     \tag{2}
   \]
   这里先固定 \(\delta\)。没有给出随 \(R\) 任意缩小的尺度下界。
2. **整个尖端的角影须靠近一条有界长度曲线。** 记 \(\pi(X)=X/|X|\)。存在球面 Lipschitz 曲线 \(\Gamma_R\)，长度至多 \(CM\)，且
   \[
          \sup_{X\in\overline{T_{\rm phys}}}
                    \operatorname{dist}(\pi(X),\Gamma_R)\longrightarrow0 .
                                                                        \tag{3}
   \]
   取子列后可用一条固定的极限曲线。由 (2)，至少 \(cb\) 的归一化绝对曲率总量在极限中投向这条曲线。这里只说单侧包含，未要求每个曲线点都被角影逼近。
3. **空间曲线或很大的完整曲率积分。** 如果还满足
   \[
          Q_R:=\int_{\Sigma\cap B_{8bR}(p)}|\mathrm{II}|\,dS
                        =o(R^3\log R),                                \tag{4}
   \]
   则 \(R^{-2}|\Sigma\cap B_{4bR}(p)|_2\to0\)，并且 \(R^{-1}\overline{T_{\rm phys}}\) 本身距长度至多 \(CM\) 的空间曲线趋零，含义同 (3)。这里 \(|\cdot|_2\) 表示面积。相反，若该归一面积有正下界，则 \(Q_R\ge c'R^3\log R\)。此处 \(c'\) 可依赖于 \(I,a,M\) 和面积下界。长度使用原物理坐标，不用波长作单位。

由此可以排除整族任意大的比较体。例如，在 (1) 下，只需某个固定比例球的比值一致低于 (2) 的常数，或角影始终覆盖固定大小的球面圆盘，就有与波数和方向无关的尺寸上界。又如，当 (1) 中的归一曲率测度 \(|H|dS/R\) 投到球面后，在任意长度至多 \(CM\) 的曲线之 \(t\)-邻域内质量均至多为某个固定 \(q(t)\to0\)，则也有这种上界。确实，(3) 的邻域内必须容纳 (2) 在 \(\delta=b\) 时的正量曲率。曲线邻域的球面面积至多 \(C(\operatorname{length}(\Gamma_R)t+t^2)\)，可按弧长每 \(t\) 取一点后用球帽覆盖。

## 2　局部面积上界与法向径向分量消失

仅缩放几何，写 \(x=X/R,\ n=p/R,\ r=|x|,\ \omega=x/r\)，令 \(S=\Sigma/R,\ T=T_{\rm phys}/R\)。记 \(\mu\) 为缩放后的面积，\(h=RH\)，\(\lambda=|h|\mu\)，\(\nu\) 是法向，\(P=1-\nu\otimes\nu\)。则 \(\lambda(B_a(n))\le M\)。由[远壁可达性](../../experiments/danus/signed-runs/round53-coupling-energy/b3820e52fadd4512.md)，充分大的 \(R\) 时，参考体散射场 \(s\) 满足
\[
                  s(Rx)e^{-ikR d\cdot x}=-1 \quad(x\in S).              \tag{5}
\]
且 \(S\) 内有一条从 \(n\) 至 \(n\cdot x=1/2\) 的路径。该结论依赖真实壁与外域连通性，并不预设比较体包围参考体。

### 2.1　仅用小帽内的总量

取 \(t=n\cdot x,\ w=x-tn\)，非减光滑截断 \(\psi(t)\) 从 \(1-a^2/4\) 到 \(1-a^2/8\) 由零升到一。测试曲面一阶变分的向量场为
\[
     Y=\psi^2w+f(t)n,\qquad f(t)=4\int_{-\infty}^t\psi'(v)^2\,dv.
\]
所有测试在单位球外留余量后再截断。因 \(|x-n|^2\le2(1-t)\)，它在 \(S\) 上只支于 \(B_a(n)\)。切向散度有下界
\[
     \operatorname{div}_S Y
       \ge \psi^2-2|\psi\psi'|\,|Pn|+4\psi'^2 |Pn|^2
       \ge \psi^2/2.
\]
故由 \(\big|\int\operatorname{div}_S Y\,d\mu\big|\le\int|\nu\cdot Y|\,d\lambda\) 得
\(\mu(B_{64b}(n))\le C(a)M\)。这里增加的轴向项保证局部截断产生的混合项可吸收。

### 2.2　真实波对多层壁片的约束

有
\[
               \tau_R:=\int_{B_{32b}(n)}|\nu\cdot\omega|\,d\mu
                         \longrightarrow0 .                            \tag{6}
\]
说明如何局部使用[上轮第 4 至 6 节](round-fifty-four-coupling.md)。若 (6) 不成立，则某一固定 \(\sigma>0\) 下，\(|\nu\cdot\omega|\ge\sigma\) 的点在小帽内有正面积下界。中心好集取在 \(B_{48b}(n)\)，测试半径限为 \(t<b\)。所需的面积与绝对曲率总量均已在 \(B_{64b}(n)\) 内控制。球覆盖与一阶变分单调性给出好集 \(G_0\)，其上 \(\lambda(B_t(x))\le D\mu(B_t(x))\)，且 \(c't^2\le\mu(B_t(x))\le C't^2\)。再对去掉的面积用一次覆盖估计，在上述横截点的正面积子集上有 \(\mu(G_0\cap B_t(x))\ge c't^2/2\)。

上轮的平方投影估计在外半径 \((b/2,b)\) 内作截断，交换两个点的积分次序后，仍留有正面积的横截点满足
\[
       \int_{G_0}\frac{|\nu(x)\cdot(y-x)|^2}{|y-x|^4}\,d\mu(y)\le C'.
\]
若两点的半径差大于 \(8/\sigma\) 倍方向差，称其可比。每个这样的中心只可能在有界多个二进半径差区间内看到可比点，因为每个被占用的小区间都对上式贡献固定正量，而 \(t\ge b\) 的区间原本就有限。上轮的八分递推和反链分层遂给出一块正面积的径向图，缩放后的半径有一致 Lipschitz 界。物理坐标中逆半径的 Lipschitz 常数为 \(O(1/R)\)。用[变半径角向估计](../../experiments/danus/signed-runs/round53-coupling-tube/6ac7ba347b725ff3.md)和 (5) 便有 \(c'R^2\le C_I\)，矛盾。整个局部化未调用上轮的统一可积假设。

## 3　把每个小球的代价转到同一列方向

任取 \(x\in\overline T\)、\(0<u\le b\)，有绝对常数 \(c_0>0\) 使
\[
            \mu(B_u(x))\ge c_0u^2\quad\text{或}\quad
            \lambda(B_u(x))\ge c_0u .                                   \tag{7}
\]
因 \(\overline T\) 远离 \(r=1/8\)，中心仍属 \(S\)。取一条离开 \(B_u(x)\) 的壁上路径。对路径距中心在 \([u/4,u/2]\) 的各点，以 \(u/8\) 为外半径用[上一轮的面内等周与面积二择](../../experiments/danus/signed-runs/round54-coupling/22828b99bc9db108.md)。若面积分支都失败，每个这样的点都有半径 \(t\le u/8\) 的球承担至少 \(\beta t\) 的 \(\lambda\) 质量。取有限子覆盖，在半径递减顺序中选不交球，三倍球覆盖的距离区间长度至少 \(u/4\)。故选中球半径之和至少为 \(u/24\)，即得 (7)。当 \(x=n\) 时，可在 \(T\) 上完成这一步。

固定上述 \(x,u\)，令 \(r_x=|x|,\ \omega_x=\pi(x)\)。考虑方向列
\[
              D(x,u)=\{y\in S: |y|\ge r_x-2u,\
                           |\pi(y)-\omega_x|\le6u\}.
\]
它在 \(B_{32b}(n)\) 内。以 \(y\) 为变量，令 \(r=|y|,\omega=\pi(y)\)。选球面截断 \(\chi\) 在距 \(\omega_x\) 不超过 \(3u\) 时为一，自 \(6u\) 起为零，梯度至多 \(C/u\)。取
\[
       Y=\chi(\omega) f(r)\omega,\qquad f(r)=u F((r-r_x)/u),
\]
其中 \(F\) 光滑非减，至 \(-2\) 为零，\([-1,1]\) 斜率为一，\(2\) 之后常值，\(0\le F\le4\)。计算得
\[
 \operatorname{div}_S Y=
 \chi f'(1-(\nu\cdot\omega)^2)+
 \frac{\chi f}{r}(1+(\nu\cdot\omega)^2)+
 f(P\omega)\cdot\nabla[\chi(\omega)] .
\]
末项因球面角向导数垂直于 \(\omega\)，绝对值至多为 \(C|\nu\cdot\omega|\)。在 \(B_u(x)\) 内 \(\chi=f'=1\)，故
\[
                   \mu(B_u(x))\le4u\lambda(D(x,u))+C\tau_R.            \tag{8}
\]
在 \(x=n\) 时，\(D(x,u)\subset\overline B_{8u}(n)\)。若 \(8u<2b\) 可在 \(T\) 内单独用 (8)，因为测试在截口前已为零。取 \(u=\delta/16\)，对固定 \(\delta\) 有 \(\tau_R=o(u^2)\)。联合 (7)、(8) 得 (2)。

为证 (3)，取 \(u_R=\tau_R^{1/3}+1/R\)，最终 \(u_R\le b\)，且 \(\tau_R=o(u_R^2)\)。这次对所有 \(x\in\overline T\) 用 \(S\) 上的 (7)、(8)，得到 \(\lambda(D(x,u_R))\ge c u_R\)。在紧连通的 \(\pi(\overline T)\) 上选极大 \(13u_R\)-分离网。各网点所对应的方向列不交，总点数至多 \(M/(c u_R)\)。距离不超过 \(30u_R\) 的网点连边成连通图，因为 \(14u_R\) 开球已覆盖整个连通角影。沿最短球面弧往返遍历一棵生成树，总长度不超过 \(CM\)，所走曲线距角影的单侧误差至多 \(13u_R\)。在 \([0,1]\) 上取一致有界速度的参数化，紧性给出所需的子列极限。

## 4　相位分部把完整曲率的代价提高到 \(R^3\log R\)

假设沿子列 \(\mu(B_{4b}(n))\ge\alpha>0\)。置 \(B=P(\omega-d)\)。首先 \(B\) 在一块面积有正下界的区域满足 \(|B|\ge c'>0\)。为证此事，设 \(y=x-(x\cdot d)d,\ \rho=|y|\)，用
\[
                         Y=\frac{\theta y}{\sqrt{\theta^2+\rho^2}}
\]
乘上半径 \(4b\) 到 \(8b\) 的局部截断。未乘截断时导数矩阵半正定，\(\rho\le\theta\) 时 \(d^\perp\) 上两个特征值都至少为 \(2^{-3/2}\)。一阶变分及 \(|Y|\le\theta\) 给
\[
       \mu(B_{4b}(n)\cap\{\rho\le\theta\})\le C(a)M\theta.
\]
取固定小 \(\theta\) 令此界低于 \(\alpha/4\)。余下部分有 \(1-\omega\cdot d\ge\theta^2/2\)，从而
\(|B|\ge B\cdot\omega\ge\theta^2/2-2|\nu\cdot\omega|\)。用 (6) 即得所需正面积。

以下回到物理坐标 \(X\)。取 \(\chi\) 在 \(B_{4bR}(p)\) 内为一，支于 \(B_{8bR}(p)\)，导数 \(O_a(1/R)\)。用[固定环带的体源公式](../../experiments/danus/signed-runs/round53-coupling-energy/b3820e52fadd4512.md)
\[
    s(X)e^{-ikd\cdot X}=k\int\frac{e^{ik\Phi_z(X)}}{|X-z|}\,F(z)\,dz,\qquad
    \Phi_z=|X-z|-d\cdot X,\quad \|F\|_1\le C_I .
\]
源支于固定球内。置 \(C_z=P\nabla\Phi_z,\ E_z=C_z-B\)。沿壁对环境向量求导，有
\[
 |E_z|\le C_I/R,\quad |D_\Sigma E_z|\le C_I(R^{-2}+|\mathrm{II}|/R),\quad
 |D_\Sigma B|+|D_\Sigma C_z|\le C_I(R^{-1}+|\mathrm{II}|).
\]

取光滑截断 \(\vartheta_R(t)\) 在 \(t\le R^{-1/2}\) 为零，在 \(t\ge R^{-1/4}\) 为一，按 \(\log t/\log R\) 过渡使导数至多 \(C/(t\log R)\)。在其作用区域 \(|C_z|\ge|B|/2\)。构造切场
\[
   W_z=\chi\,\vartheta_R(|B|)(B+D_z),\qquad
   D_z=-\frac{(B\cdot E_z)C_z}{|C_z|^2}.
\]
乘积在截止区补零。校正后 \(W_z\cdot\nabla\Phi_z=\chi\vartheta_R(|B|)|B|^2\) 与源点无关，且 \(|D_z|\le C_I/R\)，
\[
        |D_\Sigma D_z|\le C_I R^{-1/2}(R^{-1}+|\mathrm{II}|).
\]
关键在主项 \(B=P(\omega-d)\) 的**散度**只含平均曲率，
\[
   \operatorname{div}_\Sigma B
    =\operatorname{tr}(P D\omega)
                 -(\nu\cdot(\omega-d))\operatorname{div}_\Sigma\nu .
\]
再用 \(|B+D_z|\le C_I|B|\) 吸收截断导数的分母，得到
\[
   |\operatorname{div}_\Sigma W_z|
                   \le C(I,a)\left(R^{-1}+|H|+\frac{|\mathrm{II}|}{\log R}\right).
\]
对每个源先沿壁分部，再积分 \(F(z)\)。由 (5) 以及面积和平均曲率界，除以 \(R^2\) 后得到
\[
       \int_S \chi\,\vartheta_R(|B|)|B|^2\,d\mu
                 \le C(I,a)\left(\frac M{R^2}+
                                   \frac{Q_R}{R^3\log R}\right).        \tag{9}
\]
左侧在正面积子列上有正下界，故 \(Q_R\ge c'R^3\log R\)。

还可以定位代价。若在上述正面积子列上 \(Q_R=o(R^{7/2})\)，对每个 \(R^{-1/2}\le t\le R^{-1/4}\)，均有
\[
       \int_{\Sigma\cap B_{8bR}(p)\cap\{t\le |B|\le 2t\}}
                             |\mathrm{II}|\,dS\ge c'R^3 .
\]
改取从 \(t\) 到 \(2t\) 过渡、导数 \(O(1/t)\) 的截断即可。此时 (9) 的第二项改为 \(Q_R/R^{7/2}\) 加上带内完整曲率积分除以 \(R^3\)，左侧沿子列仍有一致正下界。

最后，若满足 (4)，则 \(\mu(B_{4b}(n))\to0\)。取 \(u_R\downarrow0\) 充分慢使此面积为 \(o(u_R^2)\)。在每个 \(x\in\overline T\) 上，(7) 迫使 \(B_{u_R}(x)\) 内的 \(\lambda\) 至少为 \(cu_R\)。照第 3 节作极大 \(3u_R\)-分离网，这次直接在三维空间内连接相距不超过 \(8u_R\) 的网点，得到长度上界 \(CM\) 的空间曲线。

## 5　反向检验与审稿范围

* [角影曲线及线密度 c45b01a529309ecb](../../experiments/danus/signed-runs/round55-coupling/c45b01a529309ecb.md) · [核验 b907048b3adbb249](../../experiments/danus/signed-runs/round55-coupling/verification.json) · [回执](../../experiments/danus/signed-runs/round55-coupling/receipt.json)
* [空间曲线及曲率代价 78bd95e7ca882b68](../../experiments/danus/signed-runs/round55-coupling-curve/78bd95e7ca882b68.md) · [核验 5c64ee1fd44b5b93](../../experiments/danus/signed-runs/round55-coupling-curve/verification.json) · [回执](../../experiments/danus/signed-runs/round55-coupling-curve/receipt.json)

两项首次送审均获 Danus 独立 AI 文字核验通过，未作 Lean 形式化。以下几何核查未单独送审。

为区别于上轮统一可积条件，考虑单位角球上的缩放径向图
\[
      r_\epsilon(\omega)=\frac{3+\omega_3}{4}-
        \frac18\big(\sqrt{\omega_1^2+\epsilon^2}-\epsilon\big),\qquad
                       0<\epsilon<1 .
\]
按 \(R\) 放大。图的半径至少 \(3/8\)，梯度一致有界，最远点是北极。以 \(\gamma\) 表示单位球度量，第一基本形式为 \(r^2\gamma+dr\otimes dr\)，取外法向且球面主曲率为正，第二基本形式为
\[
         \frac{r^2\gamma+2dr\otimes dr-r\nabla^2 r}
                          {\sqrt{r^2+|\nabla r|^2}}.
\]
令 \(t=\omega_1\)。缩放曲率和 \(h\) 含有正系数乘 \(\epsilon^2/(t^2+\epsilon^2)^{3/2}\) 的一项，系数在 \(|t|<1/2\) 一致远离零，余项一致有界。这来自 \(\nabla^2 t=-t\gamma\) 和 \(|\nabla t|^2=1-t^2\)。因此 (1) 一致成立，但每个固定北极小帽中 \(|t|\le\epsilon\) 的窄带以趋零面积携带正量绝对曲率，不满足上轮的统一可积条件。因图映射一致 Lipschitz，\(T\) 的角影始终含一个固定球帽，违反 (3)。这说明本轮判据可处理此类曲率聚集。此例仅比较两类几何条件，不主张此前所有其他排除方法均对此失效。

相反，上轮给出的细长有帽圆柱同时允许线性曲率、角影退化和三维线状极限。这些必要条件仍未证明真实零场可以形成这样的几何，也未排除所有细长分支或固定球内同测。
