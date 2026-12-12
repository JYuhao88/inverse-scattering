# 第三十一轮 · 横交双壁的调制谱、可移动极点和差室总场质量

**问题和进展。** [上轮谱恒等式](round-thirty-phase.md)对严格嵌套取内体中的探针点，夹层能量空间处处非奇异。这一轮允许任意两个不同的光滑连通实体，保留所有有界公共外域分支。关键是把两边差室分开计重，再将公开壁的**复**法导积分相加。探针点甚至可以位于一个或两个差室内部。接缝两侧调和边值有跳跃，普通 Dirichlet 能量可能发散，因而需要另外处理。

## 1　假设和以两壁数据表述的结论

设 \(D_1,D_2\) 为三维有界、非空、连通的光滑域，各自外域连通。比较同一真实单位平面波 \(e^{ikd\cdot x}\) 的声软总场 \(U_i\)，散射修正均满足 Sommerfeld 出射条件。假定两体不同，某个 \(k>0\) 和某个实单位 \(d\) 给出相同的完整复远场。定义
\[
 G=\text{两闭体外的无界连通分量},\quad K=\mathbb R^3\setminus G,\quad
 \Omega_i=\operatorname{int}K\setminus\bar D_i,\quad
 E_i=\partial D_i\cap\partial K .
\]
空差室略去。两个 \(\Omega_i\) 作为不同副本，若有共同空腔则分别计入两份，绝不预设空腔里的场相等。法向 \(\nu_i\) 由各自实体指向外部，\(q_i=\partial_{\nu_i}U_i\)。记
\[
 \begin{aligned}
 M_k&=\sum_i\int_{\Omega_i}|U_i|^2dx,\\
 P_k&=\sum_i\left(\int_{E_i}-\int_{\partial D_i\setminus E_i}\right)
                      (x\cdot\nu_i)|q_i|^2dS.
 \end{aligned}
\]
这是**两差室中的总场质量**，与[上轮计算的散射修正质量](round-thirty-audit.md)不同。只用一次真实照明即可分别计算它和壁上的带符号压力。

对任意 \(z\in\operatorname{int}K\) 且 \(z\notin\partial D_1\cup\partial D_2\)，置 \(r=|x-z|\)。在每个差室取有界调和函数 \(W_i\)，在外面片 \(\partial K\setminus\bar D_i\) 上取 \(1/r\)，自身面片 \(\partial D_i\cap\operatorname{int}K\) 上取零。接缝曲线不指定值。令
\[
 h_i=rW_i,\qquad V_z=\sum_i\int_{\Omega_i}r^{-2}|\partial_r h_i|dx .
\]
则 \(0<V_z<\infty\) 且
\[
 \boxed{\quad
 P_k=2k^2 M_k>
 \max\left\{\frac{32\pi^2}{k^2\sum_i\int_{\Omega_i}r^{-2}dx},
                   \frac{16\pi^2}{k V_z}\right\} .\quad} \tag{1}
\]
若两实体关于同一内点 \(z\) 星形，则 \(V_z=4\pi\)，从而
\[
                    M_k>2\pi/k^3,\qquad P_k>4\pi/k.
\]
这尤其覆盖具有内部交叠的任意凸体对，允许两壁横交。一般体仍可直接使用 (1)，无需星形、频率上界、非陷获或模态重数条件。

## 2　真实公开面的拼合法

[Danus 事实 902e6ecd2a0d4c4d](../../experiments/danus/signed-runs/round31-phase/902e6ecd2a0d4c4d.md) · [核验 30afa55cfe7e8c8c](../../experiments/danus/signed-runs/round31-phase/verification.json)

由[可达相切排除 bc4270826eed634a](../../experiments/danus/single-wave-uniqueness/first-results/bc4270826eed634a.md)，公开接缝 \(C=\partial D_1\cap\partial D_2\cap\partial K\) 处必为横交。局部把两个独立定义函数用作坐标，公共外域象限连通且遇到 \(G\)，故整个局部象限在 \(G\) 中。于是 \(C\) 是紧光滑曲线集，允许为空。\(K\) 局部是公共外域象限的闭补集，\(\Omega_i\) 局部各为一个相邻开象限。远离 \(C\)，\(\partial K\) 上只有一张公开真壁。在 \(\operatorname{int}K\) 内，即使两物理壁隐藏相切，\(\Omega_i\) 的边界也只由自身的光滑壁决定。因此两差室有 Lipschitz 边界，接缝面测度为零。光滑域是正则开的，故两个实体不同时至少一个差室非空。

由 Rellich 与唯一延拓，两个物理总场在 \(G\) 相同。\(U_i\) 在 \(\Omega_i\) 的自身面片为零，在外面片 \(E_{3-i}\setminus C\) 上也由公共外域连续零迹而消失。外面片处 \(U_i\) 可跨过对方的壁光滑延拓，故其法导等于 \(q_{3-i}\)。差室的自身面片法向恰与 \(\nu_i\) 相反。用
\[
 (\Delta+k^2)((x-x_0)\cdot\nabla U_i)=-2k^2 U_i
\]
与 \(\bar U_i\) 或 \(U_i\) 作第二 Green 恒等式，逐室相加，得到
\[
 P_k=2k^2 M_k,\qquad N_k=2k^2\sum_i\int_{\Omega_i}U_i^2dx .
\]
其中 \(N_k\) 是把 \(P_k\) 中 \(|q_i|^2\) 改成 \(q_i^2\) 得到的复数。两式均与 \(x_0\) 无关。每个非空差室内的两实相都独立，否则实关系延拓到相应物理外域会与入射在无穷远的振荡矛盾。故
\[
   G_k=\frac{1}{2k^2}\begin{pmatrix}P_k&N_k\\\bar N_k&P_k\end{pmatrix}
           \succ0 .
\]

仅把 \(G\) 内的公共场补零到 \(K\)。它的分布 \(\Delta+k^2\) 等于公开面密度 \(\sum_i q_i\,dS|_{E_i}\)，零迹和 Lipschitz Green 公式保证没有另加边缘分布。由出射唯一性，散射修正是相应负单层势。因此同一探针下
\[
       y_k=\sum_i\int_{E_i}\frac{e^{ikr}}r
                 \binom{q_i}{\bar q_i}dS,\qquad
                 (y_k)_1=4\pi e^{ikd\cdot z}.                \tag{2}
\]
这是针对填充区域 \(K\) 的恒等式，只用公开面。它适用于 \(z\) 在空腔或差室中的情形。第二项仍用同一出射相位，通常与第一项的共轭不同。一般 Herglotz 入射在内点的值未必有单位模，不能从相同两份零迹推得这里的固定幅度。

## 3　极点在室内时的能量空间

暂略室标。写 \(a=r^{-2}, b=1/r\)。取
\[
 \mathcal H=\overline{C_c^\infty(\Omega\setminus\{z\})}^{\|\cdot\|_a},\qquad
 (u,v)_a=\int_\Omega a\nabla u\cdot\nabla\bar v\,dx .
\]
乘以 \(b\) 把 \(\mathcal H\) 等距映到普通 \(H^1_0(\Omega)\) 的梯度范数空间。对核心测试函数，展开 \(\nabla(bu)\) 再用 \(\Delta b=0\) 分部积分即可。像包含整个避开 \(z\) 的测试核心，而把普通光滑测试函数在半径 \(\varepsilon\) 的点邻域截去，所需梯度平方积分为 \(O(\varepsilon)\)。故像是整个 \(H^1_0\)，并未对普通本征函数额外设置点零值。相应的 \(\mathcal H\hookrightarrow L^2(a\,dx)\) 紧嵌入也由此成立。

在 \(\mathcal H\) 上定义
\[
 (Tu,v)_a=2i\int_\Omega a\,\partial_r u\,\bar v\,dx .
\]
避开极点时 \(\operatorname{div}(a\nabla r)=0\)，分部积分后由稠密性可知 \(T\) 自伴，导数移到测试函数后用紧嵌入知其紧。若 \(\partial_r u=0\)，在避开 \(z\) 的环带上向外补零并按射线切片，补零后函数几乎每条射线上常值且有界支撑，故核平凡。

对实 \(\kappa\ne0\)，\(Tv=v/\kappa\) 在极点外等价于
\[
       \Delta v-\frac2r\partial_r v+2i\kappa\partial_r v=0,
       \qquad w=b e^{i\kappa r}v,\quad (\Delta+\kappa^2)w=0 .
\]
相位因子 Lipschitz，\(w\in H^1_0\)，普通方程由测试核心稠密延伸过极点。反向也先在避点核心上测试，再作连续延伸。由紧自伴谱定理，对普通实 \(L^2\) 正交归一 Dirichlet 基 \(w_j\)，本征值 \(k_j^2\) 按重数计，得到完整正交归一基
\[
       v_j^\pm=\frac{r e^{\mp ik_j r}w_j}{\sqrt2 k_j},\qquad
       Tv_j^\pm=\pm\frac1{k_j}v_j^\pm .
\]
重根处用等距变换，普通梯度和相位各贡献 \(k_j^2\) 倍的 \(L^2\) 内积。交叉项对同频实模态 \(u,w\)，用 \(rw,ru\) 分别测试本征方程并作差即为零。最后对两差室取正交直和。

## 4　边值跳跃、物理读数和完整求和

令 \(W_i\) 由有界调和延拓给出。具体可将外面片边值乘光滑截断，靠近接缝取零，其余单调增加到一。每一步有光滑提升，可用 Dirichlet 能量法求解。极限由最大值原理和局部正则性给出，在离开接缝的开面片上光滑。若 \(C\ne\varnothing\)，曲线弧长测度的牛顿势在接缝外调和，靠近接缝一致发散，用其任意小正倍数控制两个有界解之差并令倍数趋零即可得唯一性。比较 \(1/r\) 还得 \(0\le h_i\le1\)，且在室内极点附近 \(h_i=O(r)\)。

定义
\[
      (g_i,v)_a=-\int_{\Omega_i}a h_i\partial_r\bar v\,dx,\qquad
      B_z=\sum_i\|g_i\|_a^2 .
\]
右端不出现 \(\nabla h_i\)。因 \(\int a\partial_r v=0\) 在避点核心成立，可将 \(h_i\) 换成 \(h_i-1/2\)。故
\[
       B_z\le\sum_i\int_{\Omega_i}a(h_i-1/2)^2dx
                     <\frac14\sum_i\int_{\Omega_i}a\,dx.
\]
若后一式不是严格不等式，各 \(h_i\) 在每一连通分量都取常数零或一，所有 \(g_i=0\)，与下述 (2) 的非零读数矛盾。

对室内任一普通模态 \(w\) 和对应正波数 \(\kappa\) 定义线性量
\[
      C(w)=-2i\kappa\,(g_i,r e^{-i\kappa r}\bar w)_a .
\]
对 \(w=U_i,\bar U_i\) 且 \(\kappa=k\)，这个量等于该室外面片上 \(b e^{ikr}\partial_\nu w\) 的积分，\(\nu\) 为室外法向。为核对它，取 \(Y=e^{ikr}W_i=b e^{ikr}h_i\)。有 \((\Delta+k^2)Y=2ik b e^{ikr}\partial_r h_i\)。将 \(w\) 乘截断 \(\chi\)，在距接缝和室内极点 \(\varepsilon\) 内为零、超过 \(2\varepsilon\) 处为一，前二阶导数分别 \(O(\varepsilon^{-1}),O(\varepsilon^{-2})\)。Green 公式得
\[
 \int_{\text{外面片}}\chi b e^{ikr}\partial_\nu w
          =\int_{\Omega_i}Y(\Delta+k^2)(\chi w)
                -\int_{\Omega_i}\chi w(\Delta+k^2)Y .
\]
第一项趋零。接缝管体积 \(O(\varepsilon^2)\)，其中 \(w=O(\varepsilon)\)，极点球体积 \(O(\varepsilon^3)\)，两处 \(Y,\nabla w\) 有界。第二项连同负号分部积分后恰为 \(-2ik(g_i,\chi r e^{-ikr}\bar w)_a\)。由等距变换和相同截断估计，\(\chi e^{-ikr}\bar w\to e^{-ikr}\bar w\) 于普通 \(H^1_0\)。边界积分亦收敛。此处只对真实光滑数据识别边界积分，不要求一般楔角本征函数的法导已可直接作该积分。

记 \(C_j=C(w_j)\)。由 \(g_i\) 实值，正负两个基向量各给出平方系数 \(|C_j|^2/(8k_j^4)\)。故 Parseval 恒等式及同频投影给
\[
 \sum_j \frac{|C_j|^2}{k_j^4}=4B_z,\qquad
 \frac{16\pi^2}{M_k}\le y_k^*G_k^{-1}y_k\le\sum_{k_j=k}|C_j|^2 . \tag{3}
\]
后一行的推导是把两份总场在直和空间展开为列 \(\alpha\)，以 \(\alpha^T,\bar\alpha^T\) 构成矩阵 \(Z\)。有 \(ZZ^*=G_k\)、\(Z(C_j)_{k_j=k}=y_k\)。分别将 \(C\) 列投影到 \(Z^*\) 的第一列及完整值域，用 (2) 即得。若两室合计完整重数为二，右端取等号。真正横交且两室都非空时，每室各有两独立实相，合计重数至少四，不可借用二重等号。

每个匹配皆属于离散谱。对固定几何任选不同的匹配频率，每个只取一个方向，得
\[
 \sum_{k\ \mathrm{匹配}}\frac{32\pi^2}{k^2P_k}
 \le\sum_{k\ \mathrm{匹配}}\frac{y_k^*G_k^{-1}y_k}{k^4}
 \le 4B_z<\sum_i\int_{\Omega_i}r^{-2}dx .
\]
原问题只取一个频率，给出 (1) 第一项。

## 5　正参数和穿过极点的射线

[Danus 事实 6b2e7b3723fc5e95](../../experiments/danus/signed-runs/round31-phaseflow/6b2e7b3723fc5e95.md) · [核验 6a0964a71f0c5008](../../experiments/danus/signed-runs/round31-phaseflow/verification.json)

令 \(W_{\tau,i}\) 是有界解 \((\Delta-\tau^2)W_{\tau,i}=0\)，自身片取零、外面片取 \(e^{-\tau r}/r\)。令 \(H_{\tau,i}=r e^{\tau r}W_{\tau,i}\)。最大值原理给 \(0\le H_{\tau,i}\le1\)，在室内极点附近 \(H_{\tau,i}=O(r)\)。有界解唯一性仍可用曲线牛顿势作上解。避开极点，
\[
  \bigl(\operatorname{div}(a\nabla)-2\tau a\partial_r\bigr)H_{\tau,i}=0,\qquad
                  \operatorname{div}(a\nabla h_i)=0 .
\]

首先说明 \(V_z<\infty\)。极点附近 \(\partial_r h_i\) 有界且 \(a\,dx=dr\,dS_\theta\)。靠近接缝，距 \(C\) 介于 \(\delta\) 和 \(2\delta\) 的带体积为 \(O(\delta^2)\)，可用 \(O(\delta^{-1})\) 个半径 \(c\delta\) 的小球覆盖。取 \(c\) 足够小，二倍球至多碰到一张面片。边界球内令 \(W_i\) 减去局部数据 \(0\) 或 \(1/r\)，内点球直接用 \(W_i\)。以截断平方乘该函数测试调和方程，截断导数 \(O(\delta^{-1})\)，局部零迹与有界性给每个球的梯度平方积分 \(O(\delta)\)。整个带内梯度平方积分 \(O(1)\)，故梯度的一次积分为 \(O(\delta)\)。逐二进带求和，因接缝离开 \(z\)，即得所需可积性。

其次，两份不一定有有限能量的边值解之差 \(R_{\tau,i}=H_{\tau,i}-h_i\) 却满足
\[
 R_{\tau,i}\in\mathcal H_i,\qquad (1-i\tau T)R_{\tau,i}=-2\tau g_i .
\]
用相同边缘截断近似两道边值问题。每一步 \(e^{\tau r}W_{\tau,i,n}-W_{i,n}\) 的普通迹为零，属 \(H^1_0\)，即使极点在室内也因指数为 Lipschitz 而成立。由第三节等距性，近似差属于 \(\mathcal H_i\)。先在避点核心上写弱方程，再由连续性扩张。由有界收敛 \(h_{i,n}\to h_i\) 于 \(L^2(a\,dx)\)，故 Riesz 向量强收敛。自伴性给逆范数不超过一，故近似差在能量范数中收敛，极限即上式。

展开正负频率基，并以实解测试得到
\[
 \begin{aligned}
 \sum_j\frac{\tau^2|C_j|^2}{k_j^2(k_j^2+\tau^2)}
   &=\sum_i\|R_{\tau,i}\|_a^2,\\
 \tau^{-1}\|R_{\tau,i}\|_a^2
   &=2\int a h_i\partial_r R_{\tau,i}
    =-2\int a(H_{\tau,i}-h_i)\partial_r h_i
    =\int a(1-2H_{\tau,i})\partial_r h_i .
 \end{aligned} \tag{4}
\]
逐射线分部积分，\(R_{\tau,i}\) 及 \(h_i^2-h_i\) 在两端均为零，包括可能的初端点 \(r=0\)。由径向一阶导可积与有限差能量可换序。合计后第二式严格小于 \(V_z\)，因为发生两端转接的分量上 \(0<H_{\tau,i}<1\)（极点除外），并且正测度的射线存在转接。取 \(\tau=k\)，(3) 说明匹配频块至少贡献 \(16\pi^2/P_k\)，故得 (1) 第二项。

## 6　精确的径向计数及共同星形情形

一般射线与两壁横交且避开 \(C\)，这是将两壁投影到球面后用 Sard 定理及接缝投影面积为零得到的。每条一般射线上只有有限多个室区间。在各室中，自身壁端点标零，外面片端点标一，若射线从室内的 \(z\) 开始则初端点也标零。令 \(L_z\) 为两份差室中两端标号不同的区间总数关于普通球面积的积分。第一次离开 \(\operatorname{int}K\) 处必在公开面片，紧靠其内侧的差室区间从自身壁或极点开始，前面不可能已有外面片。故每条一般射线至少一次转接，\(4\pi\le L_z\le V_z\)。

现证固定一般区间内的 \(H_{\tau,i}\) 在 \(\tau\to\infty\) 时趋于其下端标号。取内点半径 \(r_0\) 和在它稍上方的 \(r_1\)，在小角盘内取下端点图 \(r=f(\theta)\)，直到 \(r_1\) 均在室内。若 \(f>0\)，除以 \(a\) 的算子为 \(\partial_r^2-2\tau\partial_r+r^{-2}\Delta_{S^2}\)。用
\[
 Q(\theta)+\tfrac C\tau(r-\min f)+e^{2\tau(r-r_1)}
\]
控制与下端常值之差的模，\(Q\) 是距角盘中心的坐标距离平方除以盘半径平方。底边上非负，顶和侧边至少为一，算子作用后非正，因角导有界且 \(C\) 可取大。比较后在中心点令 \(\tau\to\infty\)。

若从极点出发，不能沿用角导系数有界的论证。取 \(r_*=\tau^{-1/2}\)，以极角 \(\gamma\) 表示距中心射线角度，令 \(Q=(1-\cos\gamma)/(1-\cos\gamma_0)\) 在 \(\gamma<\gamma_0<\pi/2\) 上。改用
\[
  Q+\frac{C_1}{\tau r_*}-\frac{C_1}{\tau r}
   +e^{2\tau(r-r_1)}+\sup_\theta H_{\tau,i}(r_*,\theta)
             \qquad (r_*\le r\le r_1).
\]
径向附加项在算子下给 \(-2 C_1/r^2-2C_1/(\tau r^3)\)，可压住角项。选 \(B_{a_0}(z)\) 在室内，由 \(\Delta-\tau^2\) 的最大值原理，球内 \(W_{\tau,i}\le e^{-\tau a_0}/a_0\)。故最后一项至多为 \((r_*/a_0)e^{-\tau(a_0-r_*)}\)，亦趋零。

由 (4) 支配收敛，各区间的极限贡献为
\[
 -2\int_{r_-}^{r_+}(h_i(r_-)-h_i(r))\partial_r h_i(r)\,dr
                   =(h_i(r_+)-h_i(r_-))^2.
\]
故 \(\tau^{-1}\sum_i\|R_{\tau,i}\|_a^2\to L_z\)。对原子质量为 \(|C_j|^2/k_j^2\) 的正测度套用[第30轮第四节的紧区间矩证明](round-thirty-phase.md)，得
\[
 \lim_{R\to\infty}\frac1R\sum_{k_j\le R}\frac{|C_j|^2}{k_j^2}
         =\frac{2L_z}{\pi},\qquad
 \limsup_{R\to\infty}\frac1R\sum_{\substack{k\le R\\k\ \mathrm{匹配}}}
                  \frac{32\pi^2}{P_k}\le\frac{2L_z}{\pi}.
\]
所用正测度变换仅要求 \(\int\tau/(x^2+\tau^2)d\mu\to L_z\)，未使用接缝光滑性或额外实验。

共同星形时，\(K\) 为两闭体的并，体外点可沿径向逃逸。几乎每条射线只剩较近壁和较远壁之间的一段，两室合计恰转接一次。比较 \(h_i(x)\) 与 \(h_i(z+t(x-z))\)，\(t>1\)，在两点皆入室的区域，二者解同一加权方程。远离接缝和其缩放原像，边界大小由星形性决定。较小半径点在外壁，则较大点不在填充内部，较大点在自身壁，则较小点在自身闭体。其余两种由 \(0\le h_i\le1\) 得到。差除以 \(r\) 是有界调和函数，减去两组例外曲线的牛顿势任意小正倍数后使用最大值原理，令倍数趋零，因此 \(h_i\) 径向不减。于是 \(V_z=L_z=4\pi\)。

## 7　平面探针读出的是哪些投影

[Danus 事实 50952af10c322cb2](../../experiments/danus/signed-runs/round31-plane/50952af10c322cb2.md) · [核验 a67ce0e465dfdcf9](../../experiments/danus/signed-runs/round31-plane/verification.json)

改取实单位观测方向 \(\omega\)，\(X=-\omega\)，相位 \(-\omega\cdot x\)，权 \(a=1\)。本节的 \(h_i\) 重新定义为自身面片为零、外面片为一的有界调和函数。以 \(H_{\tau,i}\) 表示相同面片数据的 \((\Delta-2\tau X\cdot\nabla)\) 解。定义 \(N_\omega(p)\) 为直线 \(p+\mathbb R\omega,\ p\in\omega^\perp\) 与 \(\operatorname{int}K\) 的各个区间中，同时遇到 **\(D_1\) 和 \(D_2\)** 的个数。记
\[
 L_\omega=2\int_{\omega^\perp} N_\omega(p)\,dp,\qquad
 S_{\rm in}=\sum_i \operatorname{area}(\partial D_i\cap\operatorname{int}K).
\]
设共同远场按 \(s(r\omega)=e^{ikr}A_k(\omega)/r+O(r^{-2})\) 归一，\(\sigma_k=\int_{S^2}|A_k|^2dS\)。则
\[
 \begin{aligned}
 \limsup_{R\to\infty}\frac1R\sum_{\substack{k\le R\\ k\ \mathrm{匹配}}}
     \frac{32\pi^2|A_k(\omega)|^2}{P_k}
       &\le\frac{2L_\omega}{\pi},\\
 \limsup_{R\to\infty}\frac1R\sum_{\substack{k\le R\\ k\ \mathrm{匹配}}}
                \frac{\sigma_k}{P_k}
       &\le\frac{S_{\rm in}}{8\pi^2},\\
 \sum_{\substack{k\le R\\ k\ \mathrm{匹配}}}\frac{\sigma_k}{P_k}
       &\le\frac{R}{8\pi}\sum_i\int_{\Omega_i}|\nabla h_i|,\qquad R>0 .
 \end{aligned} \tag{5}
\]
最后一式可单独取 \(R=k\) 和一个匹配频率。

在普通 \(H^1_0\) 梯度内积中令 \((Tu,v)=2i\int(X\cdot\nabla u)\bar v\)，\((g_i,v)=-\int h_i X\cdot\nabla\bar v\)，
\[
 C_j=-2ik_j(g_i,e^{ik_j\omega\cdot x}w_j).
\]
分部积分、紧嵌入和补零沿直线的常值性质同样给出紧自伴和零核。基向量为 \(e^{\pm ik_j\omega\cdot x}w_j/(\sqrt2 k_j)\)。以避开接缝的 \(U_i\) 截断和 \(e^{-ik\omega\cdot x}h_i\) 使用第四节 Green 步骤，得
\[
 \sum_{k_j=k}\alpha_j C_j=-4\pi A_k(\omega),\qquad
 \frac{32\pi^2|A_k(\omega)|^2}{P_k}\le\sum_{k_j=k}|C_j|^2/k_j^2 .
\]
接缝梯度一次可积、相同截断后的差属零迹空间，均同第五节。按 \(s=-\omega\cdot x\) 分部积分，有
\[
 \sum_j\frac{\tau |C_j|^2}{k_j^2(k_j^2+\tau^2)}
 = -2\sum_i\int_{\Omega_i}(H_{\tau,i}-h_i)X\cdot\nabla h_i
 \le V_\omega:=\sum_i\int_{\Omega_i}|X\cdot\nabla h_i|.
\]
取 \(\tau=R\)，得 \(R^{-1}\sum_{k_j\le R}|C_j|^2/k_j^2\le2 V_\omega\)。令 \(\tau\to\infty\)，前述无极点的管内比较直接适用，区间极限贡献仍是两端标号差的平方。

为说明转接发生在哪里，固定一条横交且不遇公开接缝的一般直线，取其在 \(\operatorname{int}K\) 内的一个分量 \(J\)。任一端点都在某实体的公开面。紧靠该端点，在 \(J\) 内已经进入此实体。对另一差室来说，该端点给一次转接，当且仅当另一实体也在 \(J\) 内出现，否则这个差室的区间从一个公开端点直达另一个公开端点，两端都是一。若一段差室完全处于 \(J\) 内，则两端都是自身壁，均为零。故 \(J\) 中两个实体都出现时两端各贡献一次，只有一个实体出现时完全不贡献。极限正是 \(L_\omega\)。用第六节同一正测度论证得 (5) 首式。

每个有贡献的 \(J\) 至少有四次墙命中，每个实体至少两次，重合的隐藏接触按两体分别计。仅两个端点公开，故至少两次命中隐藏壁。用正则投影坐标按重数换元，得
\[
             L_\omega\le\sum_i\int_{\partial D_i\cap\operatorname{int}K}
                                        |\nu_i\cdot\omega|\,dS .
\]
又 \(\int_{S^2}|\nu\cdot\omega|\,dS_\omega=2\pi\)。利用统一控制 \(2V_\omega\le 2\sum_i\int |\nabla h_i|\) 对上极限作积分，并对有限窗直接积分，分别得到 (5) 后两式。

**凸体与口袋的差别。** 两个凸体外任一点均可取垂直于两条分离法向的射线逃至无穷，所以 \(K\) 就是闭并。若一条一般直线穿过两凸体但两段分离，它在填充内给两个独立区间，每个只遇一个实体，计数为零。只有两段相交才贡献，故 \(L_\omega\) 恰为**实体交集的投影面积**的两倍，\(S_{\rm in}\) 也恰为交集的边界面积。一般几何则可能由有界口袋连接同一直线的两段，这时它们即使不重叠仍可计入。同一条直线若有多个符合条件的填充区间，也需逐一计重。

## 8　隐藏壁容量给出的单频检验

本节为书面推论，未单独送审。沿用第七节的平面函数，令 \(\phi_i=1-h_i\)，\(R_i=(3|\Omega_i|/(4\pi))^{1/3}\)，\(c\) 为 \(\bigcup_i(\partial D_i\cap\operatorname{int}K)\) 的闭包的牛顿容量，按球半径归一。有
\[
  \sum_{k\ \mathrm{匹配}}\frac{\sigma_k}{k^2P_k}
   \le\frac1{6\pi}\sum_i\int_{\Omega_i}\phi_i^2
   \le\frac23 c^2\sum_i R_i .
\]
对单频可只保留该频率的一项。这个静态界也不要求预先给出空腔的几何类型。

事实上，平面探针的 Parseval 恒等式仍给 \(\sum_j|C_j|^2/k_j^4=4\sum_i\|g_i(\omega)\|^2\)。每个 \(g_i(\omega)\) 关于实单位向量 \(\omega\) 线性，并且其定义中的 \(h_i\) 可换为 \(-\phi_i\)，因为常数项配对为零。对由三个零迹分量组成的测试向量 \(v\)，由两次分部积分或补零后的傅里叶变换有 \(\|\operatorname{div}v\|_2\le\|\nabla v\|_2\)。因此将三个坐标方向的 Riesz 表示联立，得 \(\sum_{j=1}^3\|g_i(e_j)\|^2\le\|\phi_i\|_2^2\)。球面积分再乘 \(4\pi/3\)，与第七节的匹配频块下界合用即得第一项。

取隐藏壁闭包的光滑紧邻域，容量 \(c'\) 取到任意接近 \(c\)。例如可在任意小外邻域内用正则水平集包住该紧集，容量收敛由平衡概率的弱紧性和牛顿能量的下半连续性得到。其平衡势 \(V(x)=\int |x-y|^{-1}d\mu(y)\)，其中 \(\mu\) 质量为 \(c'\)。邻域内 \(V=1\)，邻域外由比较原理 \(0\le\phi_i\le V\)，因为 \(\phi_i\) 在外面片为零，接缝也在该邻域内。由 Cauchy–Schwarz 及等体积球的径向重排，
\[
 \int_{\Omega_i}\phi_i^2\le c'\int d\mu(y)\int_{\Omega_i}|x-y|^{-2}dx
                      \le4\pi(c')^2R_i .
\]
令 \(c'\to c\) 即可。若隐藏壁为空，则各室的 \(\phi_i\) 恒零，直接得结论。

## 9　适用边界

Danus 核验指独立的自然语言数学审稿。本文未将连续偏微分方程、调和延拓和谱定理论证标记为 Lean 内核证明。

所有求和都可在固定形状下逐个匹配取必要条件。判定原命题不要求额外方向或多频数据。高频总量恒等式限制可出现的匹配集合，并没有证明匹配集合为空。即使完整双重时的复读数占满相应频块，若真实压力足够大，以上各个门槛仍可能同时通过。一般光滑唯一性以及严格反例都没有由这些估计解决。
