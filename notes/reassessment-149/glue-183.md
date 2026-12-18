# 第 183 轮　横交公壁源、实预解的半径变化与两相相对估计

[第 175 轮弱源](compression-175.md) · [第 180 轮单束方向比较](single-180.md) · [第 182 轮隐藏壁检验](fixed-182.md)

固定原题真空声软不同对，\(k>0,\lambda=k^2\)。用接触约化后的公开横交 X，允许任意有界公共口袋。严格嵌套 N 略去空侧后也成立。本稿的球要包住**整个填充体**。外域 \(X_i=\mathbb R^3\setminus\bar D_i\)，无界公共部分 \(G\)，\(H=\mathbb R^3\setminus G\)，\(\Gamma=\partial G\)，\(Q_i=X_i\cap\operatorname{int}H\)。记
\[
       \Sigma_i=\Gamma\cap X_i,\qquad H\Subset B_{R_0},\qquad
       \Omega_{i,R}=X_i\cap B_R,\quad R>R_0 .
\]
\(\Sigma_i\) 是**另一件**在本件外域内的全部公开面。令 \(U_G,U_i\) 分别为实际声软正问题总场，\(A_G,A_i\) 为出射修正的 \(e^{ik|x|}/|x|\) 系数。入射为单束 \(e^{ikd\cdot x}\)，\(q=\partial_n U_G\)，法向 \(n\) 从 \(H\) 指向 \(G\)。

## 1　公开横交时源确实是面二范数密度

先给局部正则性细节，避免把预期的同测用在定义源时。对任意方向有 \(q\in L^2(\Gamma)\)，且 \(d\mapsto q\) 在此范数中实解析。

取 \(u=\chi U_G\)，紧支截断在 \(H\) 附近为一，在更大固定球壁之前为零。于是 \(u\in H_0^1(G\cap B_L)\)，\(f=-\Delta u\in L^2\)。沿有限条紧横交棱向域内圆整，得到光滑子域 \(G_\epsilon\subset G\cap B_L\)。具体地，棱旁用两件向外为正的有号距离 \(a,b\)，把 \(\min(a,b)>0\) 换成
\[
               a+b-\rho_\epsilon(a-b)>0,
\]
其中 \(\rho_\epsilon\) 为绝对值与支于 \((-\epsilon,\epsilon)\) 的偶光滑概率密度的卷积。修改只在棱的 \(O(\epsilon)\) 邻域，因横交而两梯度的凸组合一致离零，局部可用固定方向作一致 Lipschitz 图。新旧面片改动面积为 \(O(\epsilon)\)。可取固定光滑向量场 \(Y\)，与所有这些边界的外法向内积均 \(\ge c>0\)。在每个棱点选同时与两外法向正配对的常向量，再以有限图和单位分解组合即可。

取 \(-\Delta u_\epsilon=f\) 的零迹解，补零后强收敛到 \(u\) 于 \(H^1\)。它是梯度内积下的正交投影，任一紧支光滑测试最终都在子域。对 \(u_\epsilon\) 积分向量场
\[
  2\Re((Y\cdot\nabla\bar u_\epsilon)\nabla u_\epsilon)
                               -Y|\nabla u_\epsilon|^2
\]
的散度得到法导平方积分一致受 \(C(\|\nabla u\|_2^2+\|\nabla u\|_2\|f\|_2)\) 控制。对固定环境光滑函数用 Green 公式取极限，光滑测试在各边界的二范数收敛，故弱法导在极限边界也有同样二范数界。环境光滑迹稠密，棱上没有额外线荷。将该估计用于固定截断及正问题连续解算子即得方向解析性。对各差室 Dirichlet 模的法导同样成立，横交处改用该室对应的两个有号距离符号。

对 \(g\in L^2(\Sigma_i)\) 定义复线性分布
\[
        \sigma_i[g](\varphi)=\int_{\Sigma_i}g\,\varphi\,dS,
                   \qquad \varphi\in H_0^1(\Omega_{i,R}).
\]
用 \(\varphi\) 的全空间零延拓取迹。自身壁测试迹为零，故 \(g=q|_{\Sigma_i}\) 给出的正是第 175 轮源。用无共轭弱配对有
\[
        (-\Delta-\lambda)(\mathbf1_G U_G)=-\sigma_i[q|_{\Sigma_i}]
                                  \quad\text{在 }X_i .                \tag{1}
\]
这里 \(\mathbf1_G U_G\) 在其余处补零，负号来自 \(G\) 的外法向为 \(-n\)。测试支撑进入口袋也成立。

取另一件整壁的双侧单射法管，半宽 \(\rho>0\)，面积 Jacobian 下界 \(J>0\)。对任意实正交规范 Dirichlet 谱基 \((\lambda_j,\phi_j)\) 有
\[
 \boxed{\quad \sum_{\lambda_j\le l^2}|\sigma_i[g](\phi_j)|^2
     \le J^{-1}\big((2\rho)^{-1}+2l\big)\|g\|_{L^2(\Sigma_i)}^2 .\quad} \tag{2}
\]
在相应谱子空间取二范数一的复向量 \(\varphi\)，零延拓后梯度范数至多 \(l\)。沿每条法线取 \(|\varphi(0)|^2\) 的区间平均上界加 \(2\int|\varphi\partial_t\varphi|\)，再用 Cauchy 即证。该常数不依赖球半径。按二进带相加可见源在 Dirichlet 谱定义的 \(H^{-s}\) 中对每个 \(s>1/2\) 都有界。下文仅需 \(H^{-1}\)。

## 2　实预解、符号及真正的零空间

令 \(P_{i,R}=-\Delta^D_{\Omega_{i,R}}\)。取紧区间 \(\mathcal J\Subset(R_0,\infty)\)，其中两件均无 \(\lambda\) 极点。这样的开间隙在每个非空开区间中都存在。事实上各 \(\Omega_{i,R}\) 连通，因在大球外的路径段可改走内侧自由环带。各序号 Dirichlet 值随半径严格下降。若两半径间同序号相等，从小域前若干模的零延拓中取非零元正交于大域严格低值空间，Rayleigh 等号给大域模，与其在外环带为零矛盾。紧半径段内只涉及有限个序号。

以下暂省 \(i\)，令
\[
 W_R g=(P_R-\lambda)^{-1}\sigma[g],\qquad
 a_R g=\partial_r W_Rg|_{\partial B_R},\qquad
 s_R(g,h)=\int_{\Sigma}\bar g\,W_Rh .
\]
逆按形式空间 \(H^{-1}\to H_0^1\) 理解，\(s_R\) 为实对称型的复化，第一变量共轭。外球法导光滑。对 \(g,h\) 固定有
\[
        \boxed{\quad \frac{d}{dR}s_R(g,h)
                  =\int_{\partial B_R}\overline{a_R g}\,a_Rh .\quad}   \tag{3}
\]
取径向流在含 \(H\) 的邻域不动、球面附近速度为单位外法向。拉回后固定源不变，形式及可逆算子随参数光滑，球面附近由无源光滑边值估计可逐次求导。固定空间点导数 \(Z=\partial_R(W_Rh)\) 弱解齐次方程，因流动只在无源环带，内壁迹零，球面迹为 \(-a_Rh\)。以 \(W_Rg\) 测其方程，再对 \(W_Rg\) 作 Green 分部，得到 \(\int_\Sigma\bar g Z=-\int_{\partial B_R}\overline{a_Rg}Z\)，证得正号。区间内的 \(W_R,a_R\) 到能量范数及外球面二范数的算子界一致有界。

记
\[
 \mathcal N_i=
 \{\,\partial_n v|_{\Sigma_i}:\ 
     v\in\ker_{\mathbb C}(-\Delta_{Q_i}^D-\lambda)\,\}
       \subset L^2(\Sigma_i).
\]
在不同连通室各取一个完整模，同一室的不同面须共用一个模。由 (3)，对每个正则半径及任意 \(R_1<R_2\) 属于同一 \(\mathcal J\)，有
\[
 \ker a_{i,R}=\ker s'_{i,R}
      =\ker(s_{i,R_2}-s_{i,R_1})=\mathcal N_i,\qquad
             s_{i,R}(\mathcal N_i,L^2(\Sigma_i))=0 .                 \tag{4}
\]
确实，外球零 Cauchy 数据给 \(W_Rg\) 在 \(G\cap B_R\) 为零，该域连通同样由自由环带可见。故 \(W_Rg\) 在室内为零迹模。公共面内侧法向指向 \(G\)，分部给 \(\partial_n v=g\)。反之模的补零在 \(H_0^1(\Omega_{i,R})\) 且源正是 \(\sigma_i[g]\)。其公开面值迹为零，给最后一式。差室在交棱局部为横截楔形，其余边界光滑，以上可用通常的零迹定理。对单个半径只看不定型的数值 \(s_R(g,g)=0\)，不能推出 (4) 的核条件。

## 3　与实际两件远差的精确配对

记 \(W_i^+g\) 为 \(X_i\) 上同源、内壁零迹、无入射的出射解，\(\mathcal F_i g\) 为其远幅。由 (1)
\[
    W_i^+(q|_{\Sigma_i})=U_i-\mathbf1_G U_G,\qquad
    \mathcal F_i(q|_{\Sigma_i})=A_i-A_G .
\]
Rellich 和 §2 的补零论证给 \(\ker\mathcal F_i=\mathcal N_i\)，只观测任意固定非空开帽 \(\mathcal O\) 也一样。对任意 \(g\in L^2(\Sigma_i)\)，
\[
 4\pi\mathcal F_i g(\omega)=
   \int_{\Sigma_i}g\,U_i(-\omega)
       =-\int_{\partial B_R} U_i(-\omega)\,a_{i,R}g .                 \tag{5}
\]
首式在大球上用出射解和反向总场作双线性互易。两出射项相消，余下自由场的表示公式给 \(4\pi\)。第二式对有界域的零迹解作相同分部，外球只余负的法导项。特别令 \(F=(A_1-A_2)|_{\mathcal O}\)，则
\[
 \|F\|^2\le \frac{1}{16\pi^2}
       \left(\sum_i\int_{\mathcal O}\int_{\partial B_R}|U_i(x,-\omega)|^2\,dS_x\,d\omega\right)
       \sum_i\|a_{i,R}(q|_{\Sigma_i})\|^2 .                          \tag{6}
\]
这是任一半径的显式一侧常数。由 (4) 或 (5) 可见，两侧法导同时为零恰当且仅当两件同测。反向用到两件在 \(G\) 相等时公共场有公开壁零迹，按出射唯一性等于 \(U_G\)。从未把两件口袋内的总场认同。

## 4　相对估计可同时保留任意两实相组合

设 \(g_i(d):\mathbb C^2\to L^2(\Sigma_i)\) 的两列为 \(\Re q,\Im q\) 在相应面上的限制。定义矩阵及二列响应
\[
  (\mathsf S_{i,R})_{\alpha\beta}=s_{i,R}(g_{i,\alpha},g_{i,\beta}),
  \qquad Y_i(d)=\mathcal F_i g_i(d)|_\mathcal O,\qquad
  Z_i(d)=(I-\Pi_{\mathcal N_i})g_i(d).
\]
\(Y_i\) 的两列分别由实部源、虚部源做出射求解，通常不等于远差的实部、虚部。矩阵 \(\mathsf S_{i,R}\) 是实对称的。对每个非空侧，按 Hermitian 矩阵序，有
\[
  \boxed{\quad
    Y_i^*Y_i\ \asymp\ Z_i^*Z_i\ \asymp\ \mathsf S'_{i,R}\
       \asymp\frac{\mathsf S_{i,R_2}-\mathsf S_{i,R_1}}{R_2-R_1},
     \qquad
     -C\mathsf S'_{i,R}\preceq\mathsf S_{i,R}
                   \preceq C\mathsf S'_{i,R} .\quad}                 \tag{7}
\]
这里 \(\asymp\) 表示双向差一个固定正常数倍。常数对所有实方向、所有两列复组合及 \(\mathcal J\) 内的半径统一，依赖几何、波数、观测开帽和无极点区间。特别在某一实相恰好通过检验时，沿该核方向仍有相对估计。

**证明。** 暂省 \(i\)。由 (4)–(5) 和紧半径段上的算子界，
\[
 \|Yc\|\lesssim\|a_R g(d)c\|\lesssim\|Zc\|,\qquad
              |c^*\mathsf S_R c|\lesssim\|Zc\|^2 .
\]
最后一式因 \(s_R\) 两个槽均可减去 \(\mathcal N\) 投影。只剩 \(\|Zc\|\lesssim\|Yc\|\)。若对任意面源尝试此步会遇到紧算子的不稳定逆，以下只在平面波两列上作。

在任意 \(d_0\) 取实解析坐标 \((x,y)\)，按[第 180 轮 §§3–4](single-180.md)作到 \(l\) 阶的导数映射，但现在允许每个多重指标配一个独立的 \(c_\alpha\in\mathbb C^2\)，输出为
\(\sum_{|\alpha|\le l}\partial^\alpha Y(0)c_\alpha/\alpha!\)。其核和 \(Z\) 的对应核一致。且核维数至多
\[
                m=\min_{C\ {\rm 为该侧连通室}}
                         \dim_{\mathbb C}\ker(-\Delta_C^D-\lambda).
\]
事实上，若单片上两列所有这些法导的组合为零，同样的 \(\Re U_G,\Im U_G\) 方向导数组合在该片有零 Cauchy 数据，故在 \(G\) 恒零。无穷远主部是 \(e^{ikd_0\cdot x}P_+(x)+e^{-ikd_0\cdot x}P_-(x)\)，修正项仍为 \(O(1/|x|)\)。沿一般射线将最高次除去，再作长区间均方，两个相反频率的系数均须为零。最高次的两个切向线性坐标独立，实虚两列到正反频率两列的变换也可逆，故所有组合系数为零。这样原法导组合在每张面上都是单射。导数映射的核必须由每个室单独容纳，取最小值即可。每个室都触及一张公壁开面，沿 \(X_i\) 中通向 \(G\) 的路径首次离开室即知。

取 \(l=m\)。有界复线性泛函作用于 \(Y\) 后的两列 Taylor 行，在全部二列次数 \(\le m\) 的多项式行中余维至多 \(m\)。对每个列号分别取仅在该列非零且只含 \(x\) 的子空间，维数 \(m+1\)，故有非零行属于两者。对 \(y\) 亦然。这四个固定泛函给邻域估计
\[
                   \|Y(d)c\|\ge c_0 |d-d_0|^m |c|
                      \qquad (0<|d-d_0|\ll1).
\]
确实选绝对值较大的列系数和绝对值较大的坐标，非零一元多项式在原点附近至少为该坐标的 \(m\) 次幂乘正常数，余项为 \(O(|d-d_0|^{m+1}|c|)\)。\(m=0\) 时是通常的一致下界。由两个导数映射核相同，存在有界算子 \(D\) 将 \(Y\) 的全部这些系数同时送到 \(Z\) 的相应系数，只需先在有限维像上定义。于是
\[
                Z(d)c=D Y(d)c+O(|d-d_0|^{m+1}|c|).
\]
吸收余项并在中心点用相同分解，再由球面紧性得所需界。式 (3) 积分即证 (7)。同一证明还给每侧秩小于二的实方向仅有限个。

## 5　单个入射方向只须比较两个半径

取 \(c=(1,i)^t\)，有 \(Y_i c=(A_i-A_G)|_{\mathcal O}\)，且 \(c^*\mathsf S_{i,R}c=\operatorname{tr}\mathsf S_{i,R}\)。因此
\[
 \boxed{\quad
    \sum_i\operatorname{tr}\mathsf S'_{i,R}
      \ \asymp\
    \sum_i\frac{\operatorname{tr}(\mathsf S_{i,R_2}-\mathsf S_{i,R_1})}{R_2-R_1}
      \ \asymp\ \| (A_1-A_2)(\,\cdot\,,d)\|_{L^2(\mathcal O)}^2 .\quad} \tag{8}
\]
最后一步的上界不能从三角不等式反推。用[第 180 轮 §§3–4](single-180.md)，对任何入射方向的任意有限阶导数组合，两件远差和两件分别减去 \(A_G\) 的直和有相同的核。因在 \(G\) 相等必给相同的零壁解。故在单束上二者范数线性可比。也可按该稿 §5 对给定几何的几乎每组三个实观测方向使用 (8)。

再令 \(s(R)=\sum_i\operatorname{tr}\mathsf S_{i,R}\)。任取区间中相距至少 \(\delta>0\) 的两个半径，由 (7)–(8)
\[
        \max\{|s(R_1)|,|s(R_2)|\}\asymp_\delta\|F\|^2 .
\]
所以两个实有界域读数可以有符号，测试相对尺度仍为远差平方。仅一个读数可能因不定型抵消。以上均为固定几何的纸笔分析。相对估计不对任意源给统一逆，也没有推出两件不同就必有某个读数非零。

