# 第四十一轮　单壁半正定判据的独立对抗审查

[待审命题原文](../../experiments/danus/signed-runs/round41-cross/proposal.json) · [主稿](round-forty-one-cross.md) · [完整拼接前驱](../../experiments/danus/signed-runs/round38-joint/d2bdc43b5f38550b.md)

本稿从原始定义重算，不以 Danus 的结论作为论据。第 1 至 6 节是书面复核，第 7 节是新的支撑限制。有限阶的独立推导和式 (2) 未作独立 Danus 审稿或 Lean 验证。

**结果。** 对给定的两个不同光滑实体和给定 \(k>0\)，按原文构造的精确半正定二择成立。我没有发现辐射列相关、接缝退化或非交换矩阵引起的伪零点。最易误用的三个步骤是遗漏一个剩余平方、把局部消失当成逐室相等、把对每个固定输入几乎处处有效的采样说成对全部几何同时有效。零成本可能性的数学排除仍待证明。有限维来自完整 PDE 拼接空间的维数，不能据此声称已有从有限精度边界网格无条件判定原题的算法。

## 1　几何与量词

固定非空有界连通 \(C^\infty\) 域 \(D_1\ne D_2\)，三维中各 \(X_i=\mathbb R^3\setminus\overline D_i\) 连通。固定 \(k>0\)。方向 \(d\) 为实单位向量，入射为同一束 \(p_d=e^{ikd\cdot x}\)。总场零 Dirichlet，修正满足出射条件，比较的是完整复远场。记 \(\Gamma_i=\partial D_i\)，\(G\) 为 \(X_1\cap X_2\) 的无界连通分支，
\[
  K=\mathbb R^3\setminus\overline G,\qquad Q_i=K\cap X_i,\qquad P=-\Delta-k^2.
\]
这里 \(K\) 开且有界。因每个实体的内点有邻域避开 \(G\)，有 \(D_i\subset K\)。公共外域中每个点都有连通小球，故 \(\partial G\subset \Gamma_1\cup\Gamma_2\)。同测只给出总场在 \(G\) 内相等。不能越过实体延拓到任意有界公共口袋。

**若 \(K\) 不连通。** 每个分支必与一个实体相交。否则它作为开集也不碰任一壁，因而就是公共外域的某个有界分支。由其中一点沿 \(X_1\) 内的道路到无穷，首次离开这个分支碰到 \(\Gamma_2\cap X_1\)。在 \(X_1\) 内取小壁图，整个外侧连通并属于刚才的有界分支，内侧是 \(D_2\)，故全图避开 \(\overline G\)，在 \(K\) 内把此分支接到了 \(D_2\)，矛盾。

故不连通时恰有两个分支 \(K_i\supset D_i\)。若 \(K_i\) 含某 \(X_i\) 内点，沿 \(X_i\) 去无穷，首次退出 \(K_i\) 时到达 \(\partial K_i\subset\partial G\) 上的另一张壁。小图的外侧在 \(G\)，内侧在另一分支 \(K_{3-i}\)，矛盾。于是 \(K_i=D_i\)。没有开放共壁片，因不交实体在共壁片两侧相反，局部会把两实体接在 \(K\) 内。第 3 节的全空间分布式于是给出 \(q_i=\partial_{\nu_i}w_{3-i}\)，这里 \(w_{3-i}\) 为 \(Q_{3-i}=D_i\) 的内部 Dirichlet 模态。先在另一张壁之外读出此式，再由稠密性和光滑性推广。Green 公式给它对所有实平面波的远幅为零。但真实同测的 \(q_i\) 给出各自物理远幅，若为零则入射本身在实体壁上消失，矛盾。这个论证不要求接触集面积为零。

## 2　暴露共同壁片是否真能排除

这里独立核对[共同实相前驱](../../experiments/danus/signed-runs/round15-patch/2bc0f7aeb864fa20.md)在本题所用的部分，给出一条不需预设有限消失阶的核验。

若两壁有共同相对开片在 \(\overline G\) 中，同维光滑嵌入性使它们在那里局部一致。局部外域必须同向，否则没有共同外域可从该处逼近。若同测，实部 \(v_i=\Re U_i\) 在 \(G\) 一致，且各自在自己外域非平凡，这由沿 \(d\) 方向入射振荡而散射衰减可见。

### 2.1　壁点有限阶

对一侧的 \(v_i\) 作四维调和提升 \(e^{kt}v_i(x)\)。在原点附近的光滑产品壁用法向距离和壁内局部坐标展平，使原点的坐标基正交归一。法向与切向无混合度量项。提升函数作奇反射，散度型系数矩阵 \(A=\sqrt{\det g}\,g^{-1}\) 作偶反射。所得 \(v\) 在整球中满足 \(\operatorname{div}(A\nabla v)=0\)，因为两侧法向通量匹配。系数实对称、一致正定、Lipschitz 且 \(A(0)=I\)。反射后的函数分片光滑，一阶导数连续。

在这个四维球中记 \(n=4,\ \nu=x/|x|,\ \mu=\nu^T A\nu\)，
\[
 H(r)=\int_{\partial B_r}\mu v^2,\qquad
 D(r)=\int_{B_r}\nabla v\cdot A\nabla v,\qquad N=rD/H .
\]
对充分小的正半径 \(H>0\)，否则零 Dirichlet 能量恒等式迫使在半球中恒零。令 \(J=A\nabla v\cdot\nu\)。有
\[
 D=\int_{\partial B_r}vJ,\quad
 H'=\tfrac{n-1}{r}H+2D+O(H),\qquad
 D'=\tfrac{n-2}{r}D+2\int_{\partial B_r}J^2/\mu+O(D).
\]
第二式将 \(A\nu=\mu\nu+\tau\) 代入求导，\(\tau\) 为切向量且 \(\tau=O(r),\ \nabla_{\partial B_r}\tau=O(1)\)，分部积分消去其与切导的乘积。第三式取 \(Z=Ax/\mu\)，有 \(Z\cdot\nu=r,\ Z\cdot\nabla v=rJ/\mu,\ DZ=I+O(r)\)。在球内对
\[
   Z(\nabla v\cdot A\nabla v)-2(Z\cdot\nabla v)A\nabla v
\]
求散度，二阶导项相消，余项为 \((n-2)\nabla v\cdot A\nabla v+O(r)|\nabla v|^2\)。可在两半球分别积分，界面通量相消。Cauchy–Schwarz 给 \(N'\ge-CN\)，所以向内 \(N\) 有界，继而 \(H(r)\ge c r^{C'}\)。全平坦与此矛盾，故原始三维场在壁点的单侧 Taylor 首项存在。

### 2.2　沿壁接续

在同向相切且属于 \(\overline G\) 的点，令两图为 \(z=f(y),g(y)\)，公共上方通过顶部薄层连通，故在 \(G\) 中。若任意近处有两图不同，交换标号后可在积聚到原点的开集取 \(g>f\)。属于下壁的非平凡实相 \(v\) 在两图均为零。在这个开集上
\[
 A_0(y)=\int_0^1\partial_z v(y,f(y)+t(g(y)-f(y)))\,dt=0 .
\]
令 \(m\) 为有限首阶，\(P_m\) 为首个齐次多项式。只为微分作任意光滑延拓，则上式至 \(m-1\) 阶导数在原点全零。但两图为 \(O(|y|^2)\)，首项是 \(\partial_zP_m(y,0)\)，不能为零。因为 \(P_m\) 调和且在切平面消失，若法导亦为零，按 \(z\) 次数递推即得 \(P_m=0\)。故壁图局部同一。

每个实体的壁连通。任一紧壁分支分离空间，连通实体和连通外域分别在它两侧。若有另一壁分支，取其一点的小球避开第一分支，却同时接触前两侧，不可能。现在同向局部一致且外侧在 \(G\) 的点在第一壁上相对开，极限点由同向相切论证也属于该集，故它是全壁。两张壁和实体相等，违反题设。这里没有把无限阶相切当作预设的解析相同。

## 3　完整拼接的两次注入

以下排除前两种情形。按前驱取 \(w_i\in H^1_0(Q_i)\) 的弱 Dirichlet 核，\(W_i\) 为零延拓，\(q_i\in C^\infty(\Gamma_i;\mathbb C)\)。完整拼接空间用
\[
 PW_i=-q_i\delta_{\Gamma_i}\quad\text{在 }K,\qquad
 P(W_1-W_2)=-q_1\delta_{\Gamma_1}+q_2\delta_{\Gamma_2}
                    \quad\text{在全空间} . \tag{1}
\]
零延拓等距进入固定大球的 \(H^1_0\)。模态能量给 \(\|\nabla w_i\|^2=k^2\|w_i\|^2\)，紧嵌入排除无限正交序列。若两个 \(w_i\) 全零，局部式消去 \(K\) 内两壁密度，全局式消去非共同壁密度。剩下暴露共同部分没有相对内点，光滑密度只好为零。因此投影到室内模式对单射，拼接空间 \(E\) 有限维。只用第二式会放过未暴露共壁片上互相抵消的密度。

写 \(S_i^+\) 为核 \(e^{ik|x-y|}/(4\pi |x-y|)\) 的单层势。因 \(PS_i^+q_i=q_i\delta_{\Gamma_i}\)，(1) 给
\[
                    F=W_1+S_1^+ q_1=W_2+S_2^+q_2
\]
为同一分布，两边之差为全空间的出射齐次解。其限制在 \(K\) 解 Helmholtz，负单层远幅一致。若任一实体 \(D\) 内的限制 \(f=F|_D\) 为零，连通 \(K\) 内唯一延拓使两层势在各自实体内均零。由值迹连续和出射唯一性，两层势外部也零，跳式给 \(q_i=0\)，从而 \(W_i=0\)。这证明第二次注入 \(E\to f\)。没有宣称 \(E\to\) 单层远幅单射。

若真实同测，取物理法导 \(q_i\) 和总场在 \(Q_i\) 的限制。实体内补零后的总场是 \(p_d-S_i^+q_i\)。它在自身壁零，在 \(\partial G\cap X_i\) 也由从 \(G\) 逼近另一张壁而零。由于 \(\partial Q_i\) 全在这些壁上，局部 Lipschitz 性给 \(|w_i|\le C\operatorname{dist}(x,\partial Q_i)\)。用边界距离作厚度 \(\epsilon\) 的截止，梯度损失 \(O(1/\epsilon)\) 抵消线性距离，而内距离带体积趋零。再对紧支函数磨光，得 \(w_i\in H^1_0(Q_i)\)。在 \(K\) 内 \(W_i=p_d-S_i^+q_i\)。在 \(G\) 内真实总场相等，而 \(W_1=W_2=0\)。余下 \(\partial G\) 三维体积零，故差式全局成立，得到 (1)。

反过来若 \(f=c p_d\) 在任一实体内成立，\(c\ne0\)，则由 \(K\) 连通在两实体内均成立。\(p_d-S_i^+(q_i/c)\) 给两份真实总场，相同远幅由 (1) 给出。法导跳式及第二次注入使元组必为该方向物理元组的 \(c\) 倍。此步骤没有在可能粗糙的 \(\partial K\) 上取迹。

## 4　负号、采样与奇异辐射

在一张指定的实体壁 \(D\) 上，取实体外法向。以 \(E\simeq\mathbb C^m\) 的输入 \(z\) 记 \(f_z,q_z\)。外 Dirichlet 远幅算子为 \(G_D\)，\(Bz\) 是负单层远幅。外层势导数的振幅是 \(-ik\omega_j Bz\)，内侧导数迹等于外侧导数迹加 \(\nu_j q_z\)。所以
\[
 Bz=-G_D(\gamma f_z),\qquad
 T_jz=\omega_jBz-G_D(\nu_j q_z)/(ik)
      =-G_D(\gamma\partial_j f_z)/(ik).
\]
代入 \(f_z=p_d\)，两负号给 \(T_j z=d_j Bz\)，不是 \(-d_jBz\)。若 \(Bz=T_1z=T_2z=T_3z=0\)，由 Rellich 和外域连通得到内部零 Cauchy 数据，故 \(z=0\)。因此 \(M=B^*B+\sum T_j^*T_j\succ0\)。若只知 \(Bz=0\)，此时 \(f_z\) 仍可为非零 Dirichlet 模态。

每个 \([B,T_j]\) 的列空间由不超过 \(2m\) 个解析函数张成。任意开角窗足以分离它，几乎任意 \(2m\) 个点也足够。先为一组基逐点选评价以降低核维数，某个最大阶子式非恒零，解析零集为零测。对三个 \(j\) 取有限并即可。这样选好点以后对**所有**变量、方向、秩和线性组合同步有效。先固定的是几何、频率、壁和角窗。没有证明同一组点能为任意未知几何和频率服务。这些采样都是辅助场，原题实验没有增加入射束。

## 5　箭头正半定及从壁到体的独立验算

对厄米变量 \(X,Y_j\) 设
\[
 H=\begin{pmatrix}X&Y_1&Y_2&Y_3\\Y_1&X&0&0\\Y_2&0&X&0\\Y_3&0&0&X\end{pmatrix}
 \succeq0,\quad L=\operatorname{Tr}(MX)-\sum_j\operatorname{Tr}((B^*T_j+T_j^*B)Y_j).
\]
若 \(X=0\) 则 \(H=0\)。否则写 \(X=CC^*\)，\(C\) 为 \(m\times r\) 满列秩。由正半定及每个对角块均为 \(X\)，有 \(\ker X\subset\ker Y_j\)，因而
\[
        Y_j=CD_jC^*,\quad D_j=D_j^*,\qquad E_0=I-\sum_jD_j^2\succeq0 .
\]
最后一步先用 \(C^*\) 满射压缩，再仅对下方三个单位对角块取 Schur 补，完全不要求 \(D_j\) 交换。此处 \(D_j\) 仅指压缩矩阵。

按 Hilbert–Schmidt 范数展开并循环移动迹内因子，得到
\[
 L=\sum_j\|T_j C-BC D_j\|_{\mathrm{HS}}^2+\|BC E_0^{1/2}\|_{\mathrm{HS}}^2 .
\]
平方中二次项之和是 \(\operatorname{Tr}(C^*B^*BC\sum_jD_j^2)\)。交叉项为负的 \(\operatorname{Tr}(C^*(B^*T_j+T_j^*B)C D_j)\)，无额外转置。若 \(L=0\)，令 \(f=(f_{C_1},\ldots,f_{C_r})\) 为行向量，得
\[
       b_j=\partial_j f-ik fD_j=0,\qquad fE_0^{1/2}=0
                    \quad\text{在 }\Gamma .
\]
这里只知道末式在壁上。若删去末个平方，[球壳反例](round-forty-one-cross.md#62不能任意删去最后一个平方项)会放过不应有的解。

**整体验算。** 对任何行向量 Helmholtz 解和常厄米 \(D_j\)，即使边界残差不为零，也有
\[
\begin{aligned}
 \sum_j\int_D |b_j|^2+k^2\int_D fE_0 f^*
 =\int_\Gamma\Big\{2\Re[(\partial_\nu f)(f+x\cdot b)^*]
                  -(x\cdot\nu)(|\nabla f|^2-k^2|f|^2)\Big\}\,dS . \tag{2}
\end{aligned}
\]
这里 \(v^*\) 是共轭转置。左边展开为
\[
  \int_D (|\nabla f|^2+k^2|f|^2)
  -2k\int_D\sum_j\Im[(\partial_j f)D_j f^*] .
\]
负号来自 \((ik fD_j)^*=-ikD_j f^*\)。对于右侧第一项所需的能量，使用无散度应力
\(P_{\ell j}=2\Re[(\partial_\ell f)(\partial_j f)^*]-\delta_{\ell j}(|\nabla f|^2-k^2|f|^2)\)。
其迹为 \(-|\nabla f|^2+3k^2|f|^2\)，与所求能量的差是两倍 Green 边界项。于是能量等于
\[
 \int_\Gamma \{2\Re[(\partial_\nu f)(f+x\cdot\nabla f)^*]
             -(x\cdot\nu)(|\nabla f|^2-k^2|f|^2)\}.
\]
另外 \(J_\ell^{(j)}=\Im[(\partial_\ell f)D_j f^*]\) 无散度，因 \(D_j\) 厄米且 \(\Delta f=-k^2f\)。对 \(x_jJ^{(j)}\) 用散度定理，将 \(x\cdot\nabla f\) 换成 \(x\cdot b\)，便得 (2)。若边界两残差为零，则在壁上 \(\Re[(\partial_\nu f)f^*]=0\)，且 \(|\nabla f|^2=k^2|f|^2\)。因此 (2) 右边逐点为零，左边非负。体内同时得到 \(b=0,\ fE_0^{1/2}=0\)。没有使用 \(x\cdot\nu\) 的符号。

## 6　交换、方向和严格证书

由于 \(C\) 满列秩且 \(E\to f\) 单射，行 \(f\) 的列函数在整个实体上独立，不要求在每一点取值独立。因此 \(E_0=0\)。混合导数交换给 \(f[D_i,D_j]=0\)，同一独立性才推出 \(D_iD_j=D_jD_i\)。同时酉对角化后，每列有 \(\nabla g=ik d g\)，其中 \(d\) 为实三元组，\(\sum d_j^2=1\)。连通性迫使每列在整个实体上为其对应方向平面波的非零复倍数。重复方向使列函数相关，因而方向互异。由第 3 节，这些列都是物理元组。

反向每个匹配元组 \(z_d\) 给出 \(X=z_d z_d^*,\ Y_j=d_j X\)，标量 Schur 补是 \(1-|d|^2=0\)，并有 \(L=0\)。不同方向相加仍可行。若预设一个方向并加 \(Y_j=d_jX\)，则满列秩迫使 \(D_j=d_j I\)，仅可能秩一。用 \(\operatorname{Tr}(MX)=1\) 归一化恰能排除零解。

严格证书也不需额外 Slater 条件。令 \(\mathcal W\) 为全体厄米箭头矩阵的实线性空间，\(\mathcal W_0=\mathcal W\cap\{L=0\}\)。若无匹配，把全体迹一正半定矩阵组成的紧凸集正交投至 \(\mathcal W_0^\perp\)，其不含原点。最短向量 \(Z\) 与原紧凸集中一切矩阵的实迹配对都不小于 \(\|Z\|_{\mathrm{HS}}^2>0\)，测试秩一矩阵得 \(Z\succ0\)。在 \(\mathcal W\) 上其泛函是 \(L\) 的正倍数，倍数正性由 \(X=I,\ Y_j=0\) 给出。除掉倍数后比较任意厄米块的系数即得
\[
           \sum_{i=0}^3 Z_{ii}=M,\qquad Z_{0j}+Z_{j0}=-(B^*T_j+T_j^*B).
\]
反之，对任一非零正半定箭头，严格证书迫使 \(L>0\)。这里只验明二择成立，未给所有不同几何构造出严格证书。

## 7　从辐射列相关反推方向分布

[Danus 事实 61b26b21ba2ecf6a](../../experiments/danus/signed-runs/round41-support/61b26b21ba2ecf6a.md) · [核验 aa26ee93b1daa5b5](../../experiments/danus/signed-runs/round41-support/verification.json) · [原生回执](../../experiments/danus/signed-runs/round41-support/receipt.json)。此节获独立 AI 文字审查，未做 Lean 核验。

[单壁八维前驱](../../experiments/danus/signed-runs/round38-eight/80bc58128ff98bc0.md) · [已有稳定空间维数界](round-thirty-eight-assembly.md) · [代数壁片结果](round-thirty-four-moment.md)

对一张任意光滑紧壁，设非零有限和
\[
 F(x)=\sum_{\ell=1}^n\alpha_\ell e^{ikd_\ell\cdot x}
\]
在整壁上为零，其中 \(d_\ell\) 是各不相同的实单位向量，各复系数非零。则支撑方向在球面次数至多二的多项式空间上的评价有**九维满秩**。等价地，不能有非零实对称矩阵与向量组成的一对 \((H,b)\) 使全部方向满足
\[
                 d_\ell^T H d_\ell + b\cdot d_\ell=0 .
\]
常数项已吸收到 \(H\) 的标量部分。评价矩阵为实，复秩与实秩相同。

证明时不能把复场默认成常相位实场。若存在上述约束，逐项微分得
\[
                  H:\nabla^2 F+ik b\cdot\nabla F=0 .
\]
记 \(q=\partial_\nu F,\ h=\nu^TH\nu,\ W=H\nu-h\nu\)。以 \(S=\nabla_\Gamma\nu\) 为球面正号约定，零值迹的切向 Hessian 等于 \(qS\)，混合项为 \(\nabla_\Gamma q\)，法法项为 \(-q\operatorname{tr}S\)。又 \(\operatorname{div}_\Gamma W=(H_{\mathrm{tan}}-h I):S\)。代入得
\[
            2W\cdot\nabla_\Gamma q+(\operatorname{div}_\Gamma W+ik b\cdot\nu)q=0 .
\]
与实一阶项不同，这里的 \(ik b\cdot\nu\) 在乘 \(\bar q\) 取实部后完全消失，留下 \(\operatorname{div}_\Gamma(|q|^2W)=0\)。

令 \(\lambda\) 为 \(H\) 的最大特征值，\(L\) 为对应特征空间。取单位 \(e\in L\)。在整个壁的最高支撑点，实体外法向均为 \(e\)，故存在高帽 \(x\cdot e>s\) 使其上 \(\nu\cdot e>1/2\)。取在 \(s\) 以下为零、在 \(s\) 以上严格递增的光滑截止 \(\chi\)。用 \(\chi(x\cdot e)\) 试验此散度式，得
\[
         0=\int_\Gamma |q|^2\chi'(x\cdot e)(\lambda-h)\nu\cdot e\,dS .
\]
由非负性与 \(q\ne0\) 的稠密性，整帽上 \(\nu\in L\)。这里若 \(q\) 在任一开片恒零，零 Cauchy 数据将迫使 \(F\) 恒零，违反有限个不同平面波的线性独立。若 \(L\) 为真子空间，任取非零 \(v\perp L\)，它在整帽上相切且保持支撑高度。由最高点出发的积分曲线因紧性可无限延续，成为留在壁上的整条直线，不可能。故 \(H=\lambda I\)。原方程在壁上给 \(b\cdot\nu=0\)，取 \(b\) 方向的支撑点即得 \(b=0\)，再由方向关系得 \(\lambda=0\)。

对零成本箭头，令 \(U=\operatorname{ran}X\)，\(r=\dim U,\ \rho=\operatorname{rank}(B|_U)\)。若 \(B\) 的物理匹配列有非零线性依赖，则取其非零系数支撑，Rellich 迫使相应平面波和在整张壁消失。故每份依赖至少涉及九个方向，还须满足上述满秩条件。于是
\[
                  \rho\ge\min(r,8).
\]
所有落在任一非平凡球面二次零集的方向都给出独立的辐射列，数量至多 \(\rho\)。例如任意两个纬圈之并适用。此处限制的是实际匹配子空间上的辐射秩。它既不排除某一真实单方向，也不保证全拼接空间的 \(B\) 单射。
