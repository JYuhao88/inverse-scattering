# 第 863 轮　固定真内件的单射线条件足以实现正增加体积的远幅逼近

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [861 单射线必要性](ray-861.md) · [121 §2 外部引理](../audit-20261212/round-121.md) · [636 §3 正势与小球](forward-636.md) · [165 §4](seed-165.md) · [179 §4](vacuum-179.md)

## 一　量词

单位波数，固定方向 \(d\)。取原题的两个光滑真件 \(D\Subset K\)，总场 \(U=u_D\)，\(\Gamma=\partial K\)，\(L=K\setminus\bar D\)。若有常数 \(\theta\in\mathbb R\) 使
\[
                      e^{-i\theta}U|_\Gamma=g\ge0
                      \quad\text{为实值},                           \tag{1}
\]
则存在合法真件
\[
 D\Subset C_j\Subset K,\qquad
 \liminf_j|C_j\setminus D|>0,\qquad
 a_{C_j}\longrightarrow a_D\quad\text{于 }C^\infty(S^2).
                                                                    \tag{2}
\]
在 \(\mathbb R^3\setminus\bar K\) 上实际总场也局部光滑趋于 \(U\)。充分性不要求第二根有下界。

所以当 \(\lambda_2(L)\ge1\) 时，下列三件事等价。

1. (1) 成立，允许 \(g\equiv0\)。
2. 有 (2) 的真空逼近列。
3. 有 [861 (1)](ray-861.md) 的逼近列，允许 \(D\subset C_j\subset K_{t_j}\)、\(t_j\downarrow0\) 与远幅仅在 \(L^2\) 趋同，并要求正增加体积下界。

确实 \(2\Rightarrow3\) 直接，\(3\Rightarrow1\) 由 861。此时可进一步断定 \(\lambda_2(L)=1\)。以下独立证明 \(1\Rightarrow2\)。没有假定这样的非零单射线在某一对原题几何上已知存在。

若 \(g\equiv0\)，外域唯一性给 \(u_K=U\) 于外侧。取 \(K\) 的小内平行缩小即可。光滑薄领内可用趋于恒等的微分同胚实现，拉回到固定大球的变分式在算子范数下收敛，由固定外域可逆性得场和远幅收敛。

下设 \(g\not\equiv0\)。记 \(U'=e^{-i\theta}U\)，\(\nu\) 为 \(K\) 的外法向。由 \(D\) 外域连通和 \(K\) 的连通内领可知 \(L\) 连通。这里光滑有界域与外域都连通，故边界连通，亦可由各闭边界分支的分离性得出。任一 \(L\) 内点沿 \(D\) 外域路径到 \(K\) 外，首次出 \(K\) 前经过内领。场 \(\Im U'\) 在 \(L\) 是非零 Dirichlet 本征函数，非零由外域唯一延拓及远处行波振荡给出。若 \(\lambda_1(L)=1\)，取正首模 \(q_L\)，则与 \(\Re U'\) 作 Green 配对给
\(\int_\Gamma g\,\partial_\nu q_L=0\)，违反 Hopf 引理。于是
\[
       \lambda_1(L)<1,\qquad
       \Im\int_\Gamma g\,\partial_\nu U'=0.                         \tag{3}
\]
后一式用 \(U'\) 自配对，内壁为零。由首根的紧支试验可取固定光滑小加厚 \(D'\) 满足
\[
 D\Subset D'\Subset K,\qquad
 G=K\setminus\overline{D'},\qquad \lambda=\lambda_1(G)<1 .
\]
加厚取在正常管半径内，保持两侧连通。下文还给出 \(|C_j|\to|D'|\)。求解时将入射乘 \(e^{-i\theta}\)，最后乘回 \(e^{i\theta}\)。

## 二　截断、内壁与有限部

取大球 \(T=B_R\supset\bar K\)，\(S=\partial T\)，\(\Omega=T\setminus\overline{D'}\)。在 \(S\) 记出射球外法导算子为 \(\Lambda_R\)，径向向外，令 \(p'=e^{id\cdot x-i\theta}\)，
\[
   F(z)=\int_S (\partial_r p'-\Lambda_Rp')\bar z,\qquad
   H=\{z\in H^1(\Omega):z|_{\partial D'}=0\}.
\]
积分包含相应面积或体积元，弱法导按对偶配对。型对第一变量线性。下文使用
\[
       \Re\int_S\bar f\Lambda_R f\le0,\qquad
       \Im\int_S\bar f\Lambda_R f>0\quad (f\ne0).
\]
在球谐阶 \(\ell\) 上乘子为 \(h_\ell^{(1)\prime}(R)/h_\ell^{(1)}(R)\)。虚部由 Wronskian 为 \(1/(R^2|h_\ell^{(1)}(R)|^2)\)。对实部，令 \(y=r h_\ell^{(1)}(r)\)，则 \(|y|^2=\sum_{m=0}^\ell c_m r^{-2m}\)，\(c_0=1\)。有限性与偶性由球 Hankel 显式有限展开得出。代入
\((|y|^2)'''+4(1-\ell(\ell+1)/r^2)(|y|^2)'+4\ell(\ell+1)|y|^2/r^3=0\)
给 \(c_{m+1}/c_m=(2m+1)(\ell(\ell+1)-m(m+1))/(2m+2)>0\) 对 \(m<\ell\) 成立。因此实部介于 \(-(\ell+1)/R\) 与 \(-1/R\)，也给出 \(\Lambda_R:H^{1/2}\to H^{-1/2}\) 有界。外侧自由环内的场一旦在 \(H^1\) 收敛，内点估计和固定外球的 Green 表示即给远幅各阶收敛。

令 \(q>0\) 为 \(G\) 上 \(L^2\) 单位 Dirichlet 首模，在球内其余部分补零，\(h=-\partial_\nu q|_\Gamma>0\)。对 \(t>0\) 小，在 \(G\) 置常数正势
\[
                   v_t=1-\lambda+t.
\]
方程采用 \((-\Delta+V-1)u=0\)，故 \(-\Delta+v_t\) 首根为 \(1+t\)。记
\[
 \begin{split}
 H_*&=\{w\in H:\int_G wq=0\},\\
 A_t(w,z)&=\int_\Omega\{\nabla w\cdot\nabla\bar z+
                         (v_t1_G-1)w\bar z\}
                   -\int_S(\Lambda_R w)\bar z,\\
 l(f)&=\int_\Gamma h f .
 \end{split}
\]
若 \(w\in H_*\)，\(f=w|_\Gamma\)，则
\[
          A_t(w,q)=-l(f),\qquad A_t(q,q)=t.                         \tag{4}
\]
第一式直接把导数移到 \(q\) 上，内壁项为零。

令 \(a_t\) 为 \(A_t\) 的 \(G\) 内体积部分。给定 \(f\in H^{1/2}(\Gamma)\)，取 \(w_t(f)\) 在 \(G\) 内满足内壁零、外壁 \(f\)、垂直 \(q\)，并对每个 \(z\in H^1_0(G)\cap q^\perp\) 满足 \(a_t(w_t(f),z)=0\)。先取固定有界迹提升，再减去 \(q\) 的分量。余下在零迹正交空间上由 \(\lambda_2(G)>\lambda\) 一致强制，故 \(w_t\) 直到 \(t=0\) 都有定义，且作为 \(H^{1/2}\to H^1\) 的算子收敛。设
\[
 \langle R_t f,s\rangle=a_t(w_t(f),w_t(s)).
\]
\(R_t\) 实、自伴，且 \(R_t\to R_0\) 于 \(H^{1/2}\to H^{-1/2}\) 范数。真正内解是
\(w_t(f)+t^{-1}l(f)q\)，由 (4) 得其法导为
\[
                 R_t f-t^{-1}l(f)h .                              \tag{5}
\]
检验时用 \(w_t(s)\) 作提升即可。这给出极点的负号和有限部的精确定义。

## 三　正面势抵消一个方向

令
\[
 g_t=g+t,\qquad A^{\rm surf}_t=\frac{h\,l(g_t)}{g_t},\qquad
 c=\frac{\int_\Gamma g\,\partial_\nu U'-\langle R_0g,g\rangle}
         {\int_\Gamma g^2},\qquad
 \sigma_t=t^{-1}A^{\rm surf}_t+c .
\]
(3) 保证 \(c\) 为实。即便 \(g\) 有零点，对每个固定 \(t>0\) 都有光滑乘子，且 \(A^{\rm surf}_t\) 有与小 \(t\) 无关的正下界，故 \(\sigma_t>0\)。带面势 \(\sigma_t\delta_\Gamma\) 的方程为
\[
           A_t(u,z)+\int_\Gamma \sigma_t u\bar z=F(z)
                        \qquad(z\in H).                            \tag{6}
\]
固定 \(t\) 下有 Gårding 估计，质量嵌入紧，齐次解由外球虚部在球外及 \(K\) 外为零，再用 \(G\) 首根 \(1+t\) 得内侧零，故 Fredholm 可逆。界面方向为外侧法导减内侧法导等于 \(\sigma_t f\)，法向均取 \(\nu\)。

以 \(q\) 测试，得 \(u=w+t^{-1}l(f)q\)，其中 \(w\in H_*\)，\(f=w|_\Gamma\)。余下正交测试给
\[
 A_t(w,z)+c\int_\Gamma f\bar s+t^{-1}B_t(f,s)=F(z),
 \quad z\in H_*,\quad s=z|_\Gamma,\qquad
 B_t(f,s)=\int_\Gamma A^{\rm surf}_t f\bar s-l(f)\overline{l(s)}.       \tag{7}
\]
由于
\[
 B_t(g_t,s)=0,\qquad B_t(f,f)=
 \int_\Gamma A^{\rm surf}_t
       \left| f-\frac{l(f)}{l(g_t)}g_t\right|^2 ,
\]
大项只允许极限迹在一维复空间 \(\mathbb Cg\) 中。所需估计仅使用乘子下界。

事实上 \(w\) 在 \(H^1(\Omega)\) 一致有界。反设沿子列发散，以其范数除 (7)，右端趋零。归一列弱 \(H^1\)、强 \(L^2(\Omega)\) 和强 \(L^2(\Gamma)\) 收敛。取自身测试用实部及球外符号，得 \(B_t(f,f)=O(t)\)，故极限迹属于 \(\mathbb Cg\)。每个 \(z\in H_*\) 且迹为 \(b g\) 的测试都能用迹为 \(b g_t\) 的 \(z_t\) 强逼近，只须加 \(bt\) 乘固定迹一提升，再减去 \(q\) 分量。此时 (7) 最后一项严格为零。记
\[
           H_g=\{z\in H_*:z|_\Gamma\in\mathbb Cg\}.
\]
于是归一极限 \(W\in H_g\) 满足
\[
                  A_0(W,z)+c\int_\Gamma W\bar z=0
                               \quad(z\in H_g).                    \tag{8}
\]
取 \(z=W\) 的虚部，得 \(W|_S=0\)，外球法导亦为零，由外域连通和唯一延拓得 \(W=0\) 于 \(T\setminus\bar K\)。在 \(G\) 内其迹为零且垂直首模，由余谱强制性也为零。回到 (7) 取自身测试，实部、非负 \(B_t\) 与强 \(L^2\) 收敛给梯度趋零，矛盾。

未归一列的极限恰满足 (8) 右端换成 \(F(z)\)，由上述齐次唯一性至多有一个解。令外部取 \(U'\)，内部取 \(w_0(g)\)，两侧等迹且属 \(H_g\)。外部积分在 \(\Gamma\) 上产生 \(-\partial_\nu U'\)。当 \(z|_\Gamma=b g\) 时，除 \(F(z)\) 外的余量恰为
\[
          \bar b\left(\langle R_0g,g\rangle
                      +c\int_\Gamma g^2-\int_\Gamma g\,\partial_\nu U'\right)=0.
\]
故极限已经求出。将 (7) 与极限式分别自配对取实部，利用体积与界面 \(L^2\) 强收敛和 \(-\Re\Lambda_R\) 型的弱下半连续性，还得 \(w\to W\) 强于 \(H^1\)。实际 \(u\) 在 \(K\) 外等于 \(w\)，在 \(G\) 内则有 \(t u\to l(g)q\)。这个失控方向与 861 一致。

## 四　固定面势换成支在 \(G\) 内的光滑正势

本节先固定 \(t>0\)。在 \(\Gamma\) 内侧的法向坐标 \(x=y-r\nu(y)\) 中取非负 \(\eta\in C_c^\infty((1,2))\)，\(\int\eta=1\)，记体积 Jacobian 为 \(J(y,r)\)。用
\[
           V_\delta^{\rm layer}(y-r\nu(y))=
           \frac{\sigma_t(y)}{\delta J(y,r)}\eta(r/\delta)
\]
取代面势，支撑紧含于 \(G\)。由沿法线的一维积分和迹估计，
\[
 \|z(\,\cdot-r\nu)-z|_\Gamma\|_{L^2(\Gamma)}
                \le C\sqrt r\,\|z\|_{H^1(\Omega)},\qquad
 \sup_{0<r<r_0}\|z(\,\cdot-r\nu)\|_{L^2(\Gamma)}\le C\|z\|_{H^1(\Omega)} .
\]
相应体势型与面势型在 \(H\times H\) 上的范数差为 \(O_t(\sqrt\delta)\)。将 \(v_t1_G\) 同时改成 \(v_t\) 乘紧含于 \(G\) 的非负光滑截断，使其在 \(L^{3/2}\) 上逼近。由 \(H^1\hookrightarrow L^6\)，体积型亦为算子范数收敛。因 (6) 固定 \(t\) 可逆，扰动得到非负 \(V\in C_c^\infty(G)\) 和固定声软核 \(D'\) 的总场，在 \(H^1(\Omega)\) 任意逼近 (6) 的 \(u\)。这里没有取对 \(t\) 一致的层厚或逆界。

## 五　固定声软核外的微球与细管

[636 §3](forward-636.md) 处理固定波数、固定有界光滑非负紧支体势、细网格微球和先固定网格再细化的连树。该稿构造中没有预放的声软核，也没有随微球网格同时变强的面势。这里补出有固定 \(D'\) 的版本。所需假设是 \(V\) 在细化前固定、实非负光滑且 \(\operatorname{supp} V\Subset G\)，波数一，入射固定。前两节的发散常数不参与以下极限。

对边长 \(a\) 的立方格 \(Q\) 在中心放半径
\[
             r_Q=\frac{1}{4\pi}\int_Q V
\]
的闭球，零半径略去。取 \(a\) 足够小，使所有相关格紧含于 \(G\)，且 \(r_Q=O_V(a^3)<b=a/4\)。固定这些球与 \(D'\) 的并集作暂时的声软体。令 \(w_a\) 在小球内为零，半径 \(b\) 外为一，环中径向调和。其每环能量为
\[
          m_Q=\frac{4\pi r_Q}{1-r_Q/b}.
\]
总能量有界，\(\|1-w_a\|_2=O_V(a)\) 由各半径 \(b\) 球上零外迹 Poincaré 得出。因此 \(w_a\rightharpoonup1\) 于 \(H^1(\Omega)\)。若 \(z_a\) 为任一 \(H^1\) 有界、补零于微球、弱收敛到 \(z\) 的列，\(\varphi\) 为固定光滑函数，则
\[
 \int_\Omega\nabla w_a\cdot\nabla(z_a\bar\varphi)
       =\sum_Qm_Q\fint_{\partial B_{Q,b}}z_a\bar\varphi
       \longrightarrow \int_\Omega V z\bar\varphi.                 \tag{9}
\]
内球边界项由零迹消失。外球均值换作格平均的误差逐格受
\(C m_Q a^{-1/2}\|\nabla(z_a\bar\varphi)\|_{L^2(Q)}\)
控制，来自单位格迹定理和 Poincaré 后缩放，总和 \(O_V(a)\)。系数 \(m_Q/a^3\) 在各格上一致逼近 \(V\)，故有 (9)。

微球问题补零解有一致 \(H^1(\Omega)\) 界。若无此界则除以发散范数，取弱 \(H^1\)、强 \(L^2\) 极限。用 \(w_a\varphi\) 作测试，其中 \(\varphi\) 光滑且在 \(\partial D'\) 上为零。由 (9) 得额外的 \(+\int V z\bar\varphi\) 项，展开时多出的 \(\int z_a\nabla w_a\cdot\nabla\bar\varphi\) 由强弱配对趋零。外球上 \(w_a=1\)，极限满足齐次出射势问题。球上虚部、外域连通和光滑势的唯一延拓给极限零。再以自身测试取实部，由 \(\Re\Lambda_R\le0\) 得归一梯度也趋零，矛盾。对未归一列同理得到极限是固定 \(D'\) 和 \(V\) 的总场。此处只求弱 \(H^1\) 与强 \(L^2\)，足以由自由外环和 Green 表示取得 \(K\) 外局部光滑与远幅光滑收敛。所加微球总体积为 \(O_V(a^6)\)。

最后固定有限格与微球，在 \(G\) 内用有限光滑弧把每个微球接到 \(D'\) 的不同边界小盘上，入壁正交，内部避开其余球与弧。可逐条选取。连通三维开集中绕开有限个内部闭球用其外小领，绕开已画的有限弧作小的横截扰动即可。将各弧加细管并光滑外圆整，保留原球和 \(D'\)，新加部分在弧的趋零邻域内。每根管连接不同连通分量，边界作两个去盘曲面间的圆柱连接，故最终边界连通，外域连通。几何紧含于 \(K\)。

弧的半径 \(\rho\) 邻域可用等于一的截断覆盖，其 \(H^1\) 范数趋零。在距弧 \(r\) 介于 \(\rho\) 与 \(\sqrt{\rho}\) 处按 \(\log r\) 线性变化，外面为零，管身梯度平方积分为 \(O(1/|\log\rho|)\)，端帽更小。对补零解取弱极限，它仍在原球及 \(D'\) 内为零。原问题的光滑有界零壁测试乘一减上述截断后可避开所有新加物，并强于 \(H^1\) 逼近原测试，光滑测试由固定几何下的密度足够。于是极限是未连管的问题。若有发散列，重复归一、齐次唯一性及外球实部的反证。故连管也保留所需极限，且新体积可任意小。

现在令 \(t\downarrow0\)，每一项依次选薄层与截断、网格、细管。用 \(K\) 外的紧集穷竭和递增阶数选取对角列，使每步外场及远幅的误差趋零，并令微球与管的体积趋零。乘回常相位即得 (2)，且 \(|C_j|\to |D'|\)。所有近似实体都在真空中满足声软条件，面势、体势只用于中间极限。

## 六　核验范围

三个符号互相制约。首根上移到 \(1+t\) 才有 (5) 的负极点。界面正势给 (7) 的正半定型。外部积分使用内边界法向 \(-\nu\) 才得到有限部常数 \(c\)。若 \(g\) 变号，正面势的平方完成失去所需下界。若 \(g\equiv0\)，本证明开头已另行处理。微球实现要求逐级固定，未证明同时取极限的速率。

这是纸笔的逼近充要条件，在 861 的谱窗内未给出具体的非零单射线几何。即使这一几何存在，也只产出变化实体的逼近列，不能据此断定某一项已精确同测。



独立 AI 起草，主线复查了 (3) 的首根严格性、(4)–(7) 的正负号、弱极限允许的测试、实非负势在固定核外的网格校正和逐级顺序。这里的“射线”总指同一个固定复数乘以非负实数，不能仅在每个边界片单独旋转相位。在 \(\lambda_2(L)\ge1\) 时若 \(g\ne0\)，各项均可取严格不同测，因为 [861 末段](ray-861.md) 的常列推论会令 \(C_j=K\)。
