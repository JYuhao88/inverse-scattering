# 第三十四轮　无曲率控制的局部改动和远场下界

[本轮总报告](round-thirty-four.md) · [上轮局部长度](round-thirty-three-length.md) · [公开点全阶检验](round-thirty-four-public.md) · [固定壁片与光滑除法](round-thirty-four-face.md) · [双壁矩阵](round-thirty-four-gram.md)

以下为书面论证。每节链接到原生 Danus 中的命题和证明，Lean 覆盖范围见文末。

## 1　原始实验的可调参数只能解释哪些远场

三维两个不同的非空有界连通光滑声软域，各自外域连通。固定同一束入射 \(e^{ikd\cdot x}\)，\(k>0\)，\(d\) 实单位，零总场迹和 Sommerfeld 散射修正，按 \(e^{ikR}/R\) 取复远场。记两体的差为 \(F\)。取一次假设的完整匹配 \(e=(k_0,d_0)\)，局部实验坐标 \(z=(s,y)\) 为波数差和两入射角的改变量。令 \(R=\mathbb C\{z\},\ \mathfrak m=(z)\)，\(I\) 由各观测方向的 \(F\) 芽生成，\(\ell=\dim R/I\)。考察有限维角函数空间
\[
 V=\{b(F): b\in (R/\mathfrak m I)^*\}.
\]
这里用 \(V\) 表示远场函数空间，区别于夹层本征空间。上轮给出 \(s\in I,\ \mathfrak m^\ell\subset I\)。模 \(\mathfrak m I\) 投影到有限阶 Taylor 代表后，远场距 \(V\) 在全球一致范数下为 \(o(\|F\|_{L^2})\)。理由是余项为 \(O(|z|^{\ell+1})\)，理想乘积中的固定多项式由有限个观测配对生成，代入后是 \(O(|z|\,\|F\|_{L^2})\)。应用上轮的局部长度下界即可。任意非空开观测片给同一理想。

设 \(q_i=\partial_{\nu_i}U_i\) 是实际总场在各自壁上的实体外法向导数。每张壁至多选一个点 \(p_i\)，不同壁选点也要相异。假定 \(q_i(p_i;e)\ne0\)。则如下各列模 \(V\) 复线性独立，
\[
 H_i(\omega)=q_i(p_i;e)\,q_i(p_i;k_0,-\omega)/(4\pi).
\]
**隐藏壁也满足这个结论。** 令 \(G\) 为公共外域的无界分量，\(K=\mathbb R^3\setminus G\)。若存在关系，写 \(v_i=b(U_i)\)。由 \(b(sg)=b(s)g(0)\) 得
\[
 (\Delta+k_0^2)v_i=-2k_0 b(s)U_i,\qquad v_i|_{\partial D_i}=0.
\]
相减后在 \(G\) 中齐次出射。加入相应的单壁 Dirichlet 点源 \(a_iq_i(p_i;e)\delta_{p_i}\) 后两边在 \(G\) 相等。公开点的源场具有 \(r^{-2}\) 奇性，其余项在该处有界，故其系数为零。非零梯度还排除了匹配时该点为双壁横交点的可能。

对隐藏点，取 \(L\) 为 \(\operatorname{int}K\setminus\overline D_i\) 中紧邻它的室，记 \(w=U_i|_L\)。修正场在该室边界除点源外为零。分别用 \(h=w,\bar w\) 弱配对，
\[
 -2k_0 b(s)\int_L wh=a_i q_i(p_i;e)\partial_{\nu_i}h(p_i).
\]
这里室的外法向为 \(-\nu_i\)。先扣除在点源附近截断的 Poisson 解，余下的函数是 \(H^1_0(L)\) 元。对截断部分用光滑近似点源，只在截断环带传极限，无须将奇性本身当作有限能量解。右端两次模长相同。左端有严格缺口 \(\left|\int w^2\right|<\int |w|^2\)，否则恒相位关系延拓到单体整个外域，违反无穷远的行波。故 \(b(s)=a_i=0\)。允许每室一个隐藏点时也成立。两点若落在同一室，不能照搬这一步。

[参数理想与点源证明 d9fe48cc83cc172a](../../experiments/danus/signed-runs/round34-cone/d9fe48cc83cc172a.md) · [复核](../../experiments/danus/signed-runs/round34-cone/verification.json)

## 2　任意单侧改动的一致首项

在固定大球内把总场向各自实体内补零。记 \(V_D\subset H^1\) 为在实体内为零的函数空间，取实内积及其复双线性延拓
\[
 b(u,v)=\int_B(\nabla u\cdot\nabla v+uv)-\int_{\partial B}v\Lambda_0u.
\]
\(\Lambda_0\) 为球外衰减 Laplace 的 Dirichlet-to-Neumann 算子。将 \(+uv\) 换成 \(-k^2uv\) 并改用出射 \(\Lambda_k\)，得 \(a_k\)。二者之差紧。球谐阶 \(l\) 的外部乘子差由 Hankel 商给出，高阶为 \(O(1/l)\)，有限阶在紧正频带连续。体积和球面 \(L^2\) 紧嵌入足够。\(b\) 的范数与 \(H^1\) 等价。

在 \(B_r(p)\) 内把一壁 \(D\) 改成 \(D'\)，保持题设类别且按集合包含只向一侧改动。**没有统一斜率、曲率、厚度及拓扑限制。** 小实体和大实体记为 \(C_-,C_+\)，令 \(W_d=U_{C_-}(d)-U_{C_+}(d)\)。两体解都由同一外球加载给定，\(W_d\) 对 \(V_{C_+}\) 是 \(a_k\) 正交的，故
\[
 4\pi(A_{C_-}-A_{C_+})(\omega;k,d)=a_k(W_d,W_{-\omega}).
\]
当 \(r\downarrow0\)，变化空间的有界弱极限归入旧空间，旧空间中每个测试又可由切去点邻域的光滑零迹函数强逼近。因此逆算子一致有界。否则取范数一的近核向量，弱极限由外域唯一性为零，用紧差和共轭测试便与范数一矛盾。

构造一个实向量 \(P\) 和纯几何量 \(E_p=\|P\|_b^2\)。

* 扩张时取旧壁外法向距离正部在 \(p\) 附近的固定延拓，减去它到 \(V_{D'}\) 的 \(b\) 正交投影。所得 \(P\) 的能量至少是新增体积，截断到 \(2r\) 给 \(O(r^3)\) 上界。旧总场局部为距离乘光滑函数，其因子减去 \(q_d(p)\) 再截断是 \(O(r)\) 的 \(H^1\) 乘子。这里用到 \(\|v\|_{L^2(B_{2r})}\le Cr\|v\|_{H^1}\)。
* 挖入时取 \(v\mapsto\int_{\partial D}v\) 在 \(V_{D'}\) 上的实 Riesz 代表。由新外域连通，有一片旧壁进入新外域，故能量正。固定壁的 \(L^4\) 迹界给 \(E_p=O(r^3)\)。实际加载是 \(v\mapsto\int_{\partial D}q_d v\)。减去点值倍的误差，用代表作用于 \(|v|\) 可得 \(O(r\sqrt{E_p})\) 的对偶范数界。

两种 \(P/\sqrt{E_p}\) 都弱趋零，故紧差项是小量。应用一致逆界得到 \(W_d=q_d(p)P+o(\sqrt{E_p})\)。于是
\[
 4\pi(A_{D'}-A_D)=\sigma E_p q_d(p)q_{-\omega}(p)+o(E_p),
 \qquad \sigma=+1\ \text{挖入},\quad \sigma=-1\ \text{扩张}.
\]
即使几何能量比 \(r\) 的任意幂都小，误差仍是相对于该能量的小量。这个式子没有复共轭。若 \(q_d(p)=0\)，它本身不给严格下界。

[无图形假设的首项 b0ce0333b411d824](../../experiments/danus/signed-runs/round34-notch/b0ce0333b411d824.md) · [复核](../../experiments/danus/signed-runs/round34-notch/verification.json)

## 3　同时改两壁，实验可以重新选择

固定紧正频带，要求每个选点在原始的每个匹配实验上法导非零。原始匹配有限，故此条件在每张壁的开稠密集成立。每壁至多一个固定点且相异，在各自小球内独立单侧改动，挖入和扩张可任意组合。未改动一侧能量计零。任意预定非空开观测片内存在有限个固定方向 \(\omega_j\)，使所有充分小的改动在整个频带、所有实入射方向均满足
\[
 \max_j |F'(k,d;\omega_j)|
 \ \ge c\big(\|F(k,d)\|_{L^2(S^2)}+E_{p_1}+E_{p_2}\big).
\]
证明用前两节的有限维直和，选点直到联合核为零，吸收余项。离开原始匹配点的紧集由有限覆盖处理。常数和选点可以依赖原几何及频带。

若另有三个固定实仿射场 \(V_0,V_1,V_2\)，各自对称导数半正定且非零，要求新旧两对几何按各自填充体与法向满足
\[
 V_i\cdot\nu_i\ge0\quad(\partial D_i\cap\operatorname{int}K),\qquad
 (V_0-V_{3-i})\cdot\nu_i\ge0\quad
 ((\partial D_i\cap\partial K)\setminus\partial D_{3-i}),
\]
则可用统一频率截止将**不相等**推广到所有 \(k>0\)。低端用包含球第一谱，高端用分区乘子给总场局部 \(L^2\) 范数 \(O(k)\)。取与极限方向垂直、避开标记法向的支撑平面，沿极限射线找第一个接触。此处有固定未动的外露图，另一体的截断散射源 \(L^1\) 为 \(O(k^2)\)。将零迹表示乘以逆入射相位，沿入射方向分部积分三次给 \(1\le C/k\)，矛盾。严格嵌套时三个场可相同，只需内壁维持符号。没有推出与全频率无关的统一正下界。

[双侧改动 3c434a52cca35a4d](../../experiments/danus/signed-runs/round34-rough/3c434a52cca35a4d.md) · [复核](../../experiments/danus/signed-runs/round34-rough/verification.json)

## 4　法导零点与例外数

在一张指定壁上令 \(T_p\) 为接收法导 \(q(\cdot;k_0,-\omega)\) 在 \(p\) 的所有有限阶壁内导数所张的空间。各点各阶的列共同线性无关。若有有限关系，相应的壁上点分布作用于出射 Dirichlet Green 函数的法导将给零远场，故消去一切外部光滑紧支体源解的法导。任给光滑壁面法导，在领圈取零迹函数并按方程递推高阶法向导数，使体源在壁上消失到任意预定阶。再切去薄层，由固定壁正则性，所需有限阶法导被上述体源逼近。这会迫使该点分布为零。

因 \(\dim V=\dim I/\mathfrak m I\) 有限，全部有限点关系只涉及有限个例外点和有限阶。初界为每次匹配至多 \(\ell+2\) 个单点例外。[公开点附录](round-thirty-four-public.md)改进为 \(2+\lfloor(\sqrt{1+8\ell}-1)/2\rfloor\)，另一侧还有差异室时再减一。公开点没有例外。这个数约束各自满足 \(T_p\cap V\ne0\) 的点数，多点关系全部支点的并集只保证有限。共同旋转体的例外必在轴上。

只改一壁的一个非例外点。令 \(C=\|U_D-U_{D'}\|_{H^1(B)}^2\)，在当前 \(k,d\) 计算。由[双壁矩阵附录](round-thirty-four-gram.md)的时间反转测试，对单体远场改变量有 \(\|\Delta A\|_\infty\ge c C\)。将接收加载近似到壁内 \(L\) 阶，挖入用迹估计，扩张用方程将法向高阶导数转回壁内导数后截断体内余项。所得远场误差至多
\[
 C_L\sqrt C\,r^{L+5/2}.
\]
若 \(C\ge r^N\)，取 \(L+5/2>N/2\) 即得 \(o(C)\)。按第 3 节的直和证明得到同样的有限读数结论，右端改为 \(c(\|F\|_2+C)\)。对频带内的有限原匹配取例外并集。新增区含半径 \(r^\gamma\) 的球，或新外域含以旧壁点为心、半径 \(r^\gamma\) 的球，任意固定 \(\gamma>1\) 均足以给出某个 \(N\)。证明用旧壁法导的有限消失阶 \(m\)，在小球上对非零的导数作缩放测试并分部积分，给 \(C\gtrsim r^{\gamma(2m+3)}\)，再以参数紧性统一。上述仿射场符号和几何厚度条件一起给出全频排除。

[全阶有限例外 8cccfa5928c0a8d2](../../experiments/danus/signed-runs/round34-sites/8cccfa5928c0a8d2.md) · [临界点定理 b17311b45ab3a530](../../experiments/danus/signed-runs/round34-critical/b17311b45ab3a530.md) · [第一次退回，补明局部长度和仿射场假设](../../experiments/danus/signed-runs/round34-critical/original/verification.json) · [网关未入图](../../experiments/danus/signed-runs/round34-critical/gateway-error/receipt.json) · [最终核验](../../experiments/danus/signed-runs/round34-critical/verification.json)

[ConcentratedWall.lean](../../InverseScattering/ConcentratedWall.lean) 验证频率求值恒等式、两相误差界和点源系数消失、变分响应差、共同能量展开与余项吸收。解析理想成立、PDE 迹配对、出射逆、紧性和渐近估计仍由本页及链接的书面证明提供。
