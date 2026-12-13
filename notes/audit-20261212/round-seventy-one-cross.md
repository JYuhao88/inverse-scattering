# 第七十一轮　光滑临界中心上的单次仿射收缩与对称继承

[上一轮临界双相](round-seventy-critical.md) · [第 69 轮静态能量](round-sixty-nine-energy.md) · [固定壁的有限相位检验](round-fifty-five-counter.md)

## 1　结论和适用范围

在三维固定 \(L>0\) 和参考中心 \(D\)，考察 \(J\Subset I\Subset B_L\)，且 \(D\Subset B_L\)。三个实体均为非空有界连通光滑开域，外域连通。对同一束 \(p=e^{ikd\cdot x}\)，\(k>0,\ d\in S^2\) 为实参数，总场零 Dirichlet 迹，散射修正满足 Sommerfeld 出射条件。匹配指 \(I,J\) 在全观测球的复远场相同。

对实体 \(X\)，令 \(V_X\) 在闭体为一、外域解衰减的 \((-\Delta+1)V_X=0\)，
\[
 \mu_X=\frac{(-\Delta+1)V_X}{4\pi},\qquad
 b(J,T)=4\pi\int(1-V_J(Tx))\,d\mu_J(x).
\]
测度包括体项。弱邻域按 \(\overline B_L\) 上的有限正测度取。Dirichlet 特征值从一开始，按重数计。

**单次检验。** 给定任一非空紧族 \(\mathcal T\) 的可逆仿射映射 \(T x=Ax+c\)，各有 \(|\det A|<1\)。存在 \(\mu_D\) 的弱邻域和 \(\delta>0\)，使得落在邻域内的 \(\mu_I\) 在 \(0<k^2\le\lambda_2(D)+\delta\) 若有匹配，必满足
\[
                       \inf_{T\in\mathcal T} b(J,T)\ \ge\ \delta.           \tag{1}
\]
于是，只要紧族中一个 \(T\) 有 \(T(\bar J)\subset\bar J\)，或其缺陷小于 \(\delta\)，即排除此类匹配。**中心 \(D\) 只需光滑。** [上一轮的单次仿射检验](../../experiments/danus/signed-runs/round70-defect/b632fc89e54f968d.md)要求中心实解析，任意光滑中心的版本需一组趋近恒等的同心收缩中的若干项。这里允许一次固定比例收缩、一部分轴完全不收缩、带剪切的收缩以及某些方向扩张的体积压缩。未指定各 \(T\) 共用同一中心。

**更强的支撑结论。** 设有一列匹配，\(\mu_{I_n}\rightharpoonup\mu_D\)，\(d_n\to d\)，\(\limsup k_n^2\le\lambda_2(D)\)。取 \(\mu_{J_n}\) 任一子列弱极限 \(\mu\)，令 \(Y=\operatorname{supp}\mu\)。则

1. \(Y\) 的仿射张成是 \(\mathbb R^3\)。
2. 若可逆仿射映射 \(T\) 满足 \(T(Y)\subset Y\)，则 \(T\) 有不动点，\(A\) 在复数域可对角化，全部特征值的模为一，并且 \(T(Y)=Y\)。
3. 若又有 \(A\) 正交、\(Ad=d\)，则 \(TD=D\)。即，只要求极限测度的**支撑**有保持照明方向的欧氏对称，中心就必须继承它。测度本身无需不变。

第 3 点也给出 (1) 的另一类应用。取不保持 \(D\) 的等距变换 \(T\)，照明方向满足 \(Ad=d\)。若 \(J\) 具有这一对称性，则 \(b(J,T)=0\)，在相应弱邻域和频带不可能匹配。更一般地，允许 \((d,T)\) 在紧集内变化，只要每对都违反第 2 点的代数条件或第 3 点适用时的中心对称条件。这里固定的是紧集，不能由逐个 \(T\) 的结论推出趋于恒等或趋于不可逆的映射族有共同正下界。

## 2　带有法导跳跃的场沿仿射流传播

[原生事实 ea57f388cd156bf8](../../experiments/danus/signed-runs/round71-cross-flow/ea57f388cd156bf8.md) · [核验 ed0af8ca6fb7bc98](../../experiments/danus/signed-runs/round71-cross-flow/verification.json) · [回执](../../experiments/danus/signed-runs/round71-cross-flow/receipt.json)

令 \(F\) 为两侧光滑到壁的实或复 Helmholtz 解，频率 \(k\)，内外两侧迹都为零。以指向流体的同一法向计算
\[
 j=\partial_\nu^+ F-\partial_\nu^- F,\quad
 P=\{j\ne0\}\subset\Gamma=\partial D,\qquad S=\operatorname{supp}(j\,dS)=\bar P.
\]
若实仿射向量场 \(b(x)=Bx+c\) 在 \(P\) 上处处切壁，记其流为 \(\Phi_s\)，则
\[
                                 \Phi_s S=S\qquad (s\in\mathbb R).          \tag{2}
\]
不需出射性，也不要求 \(B\) 是等距或各向同性膨胀的无穷小生成元。这里借用[上一轮膨胀证明](../../experiments/danus/signed-runs/round70-dilation/11e4343a1cdfa640.md)的四维提升，额外处理微分算子与 Laplace 算子不交换的项。

写 \(X=(x,t),\ H=e^{kt}F(x),\ H_m=(b\cdot\nabla_x)^mH,\ \Psi_s X=(\Phi_s x,t)\)。先在两开侧各自求导。\(P\) 内局部轨道保持在零壁上，故各 \(H_m\) 的两侧迹在 \(\bar P\times\mathbb R\) 都为零。在其余壁点，\(H\) 的 Cauchy 数据在邻域内完全匹配，分部积分后得到同一调和函数，任意阶导数都匹配。故各 \(H_m\in H^1_{\rm loc}\)。

记 \(L_s=\operatorname{diag}(e^{sB},1)\)，\(M(s)=L_s^{-1}L_s^{-T}\)。仿射拉回满足
\(\operatorname{div}(M(s)\nabla(H\circ\Psi_s))=0\)，这里暂只在开侧内点对充分小的 \(s\) 使用。求导给出
\[
 \operatorname{div}(\nabla H_m+R_m)=0,\qquad
 R_m=\sum_{i=1}^m\binom mi M^{(i)}(0)\nabla H_{m-i},\qquad
 \|M^{(i)}(0)\|\le C^i\quad(i\ge1).
\]
在两侧以 \(\chi^2\overline{H_m}\) 作测试，\(\chi\) 为实光滑紧支截断。边界上或者测试迹为零，或者包含低阶项在内的整个通量相合。取实部与 Cauchy 不等式得
\[
 \|\chi\nabla H_m\|_2\le C_0\big(\|H_m\nabla\chi\|_2+\|\chi R_m\|_2\big).
\]
没有对 \(P\) 边缘另作分部。

取 \(G_m(r)=\|\nabla H_m\|_{L^2(B_r^4)}\)，\(R\le r<u\le2R\)。因 \(\|H_m\|_{L^2(B_u^4)}\le\sup_{B_{2R}^4}|b|\,G_{m-1}(u)\)，得到
\[
 G_m(r)\le C_R\left((u-r)^{-1}G_{m-1}(u)
                   +\sum_{i=1}^m\binom mi C^i G_{m-i}(u)\right).
\]
固定 \(N\)，取 \(r_m=2R-mR/N\)。归纳给出
\(G_m(r_m)\le(KN)^mG_0(2R)\)，因为除去右边公共因子，所需的系数至多
\(C_R(1/(RK)+e^{C/K}-1)\)，可取固定的 \(K\) 使其小于一。令 \(m=N\)，用 \(N^N\le e^N N!\) 得
\(\|H_N\|_{H^1(B_R^4)}\le {C'_R}^{N+1}N!\)。

于是 \(s\mapsto H\circ\Psi_s\) 在每个固定球上是 \(H^1\) 值实解析函数。具体地，紧参数区间的轨道落在较大固定球，拉回算子一致有界且逐函数强连续。先在 \(H^1\) 光滑逼近 \(H_m\)，将拉回求导公式在参数上积分，以 \(L^2\) 收敛得到导数 \(H_{m+1}\circ\Psi_s\) 的积分恒等式。两侧实际都在 \(H^1\)，右侧被积函数在该空间连续，故可在 \(H^1\) 逐次求导。阶乘界使 Taylor 余项按几何级数衰减。

最后 \(\operatorname{div}(M(s)\nabla(H\circ\Psi_s))\) 在分布意义下实解析，其支撑恰为 \(\Psi_s^{-1}(S\times\mathbb R)\)。对任意支撑避开 \(S\times\mathbb R\) 的紧支测试，配对在 \(s=0\) 附近为零，故对所有 \(s\) 为零。再用负参数即得 (2)。若非空 \(S\) 落在一个平面，则任一平面内平移场都切于 \(P\)，违反紧性。特别是，若 \(b\) 为可对角化、各特征值非负且至少一个为正的线性膨胀场，非固定轨道无界，(2) 将 \(S\) 压入固定的低维仿射空间，同样不可能。

## 3　从实际入射得到跳支撑

沿第 1 节的子列，取 [第 70 轮临界等号](../../experiments/danus/signed-runs/round70-critical/1e1d22365b4cf6f6.md)和[屏蔽检验的光滑部分](../../experiments/danus/signed-runs/round70-screen/8199038135a27bfb.md)。有
\[
 k_n^2\to k^2=\lambda_2(D)=\lambda_3(D)>0,\qquad
 f_{in}\to f_i\quad\text{强于 }H^1(\mathbb R^3),\qquad c_{in}\to c_i,\quad i=1,2.
\]
这里 \(f_{in}=\Re(c_{in}U_{J_n})\) 在夹层中正交规范、向外补零，\(f_i\) 是 \(D\) 内两个正交规范实第二模态。系数 \(c_1,c_2\) 的实秩为零或二，且在 \(\Gamma\) 上同时满足
\[
             \Re(c_i\partial_\nu U_D)=\beta\partial_\nu f_i,\qquad
                         0\le\beta\le1\quad\text{几乎处处}.               \tag{3}
\]

用 \(V_X=1\) 在自身测度的支撑上测试，
\(\|V_X\|_{H^1}^2=4\pi\mu_X(1)\)。用固定截断等于一覆盖共同承载球，右侧至多 \(C\|V_X\|_{H^1}\)。故有弱 \(H^1\) 子列 \(V_{J_n}\rightharpoonup V\)，\((-\Delta+1)V=4\pi\mu\)。零延拓的 \(f_{in}\) 与 \(1-V_{I_n}\) 乘固定紧支测试后，均强收敛于 \(H^1\)，且在 \(J_n\) 上及内壁上为零。代入内体静态方程，得到
\[
 Y\subset\bar D,\qquad Y\cap D\subset Z=\{x\in D:f_1(x)=f_2(x)=0\}.      \tag{4}
\]
这里 \(1-V_D\) 在 \(\bar D\) 外严格正。

定义 \(F_i\) 为内侧 \(f_i\)、外侧 \(\Re(c_i U_D)\) 的拼接。精确匹配及强收敛给
\[
 \Re(c_{in}U_{J_n})=f_{in}+\Re(c_{in}U_{I_n})\ \longrightarrow F_i
                         \quad\text{局部强于 }H^1 .
\]
在左边的 Helmholtz 方程用 \((1-V_{J_n})\phi\) 测试，内壁源项消失。强弱配对过极限给 \(F_i\) 的法导跳乘以 \(1-V\) 的迹为零。\(Y\) 以外 \(1-V\ge0\) 光滑且满足 \((-\Delta+1)(1-V)=1\)，故严格正。

若系数秩零则 \(F=F_1+iF_2\)。若秩二则先作可逆实常矩阵重组，再合成使外场恰为 \(U_D\) 的 \(F\)。内侧两列仍独立。于是 \(F\) 在 \(Y\) 上为零，且
\[
                   \varnothing\ne S=\operatorname{supp}(j\,dS)\subset Y .
\]
若 \(S\) 为空，\(F\) 是全空间自由解，零外场违反唯一延拓。物理外场时减去入射波得到全空间出射解，故为零，与入射波不在壁上消失矛盾。由 (2)，\(S\) 不能落在平面内，故 \(Y\) 有仿射基。

## 4　一个前向映射为何足够

设可逆 \(T x=Ax+c\) 满足 \(T(Y)\subset Y\)。以 \(Y\) 的仿射基看其各次迭代，\(A^n\) 和 \(T^n\) 的平移项都有界。任一前向轨道的 Cesàro 均值的收敛子列给不动点 \(a\)。以 \(a\) 为原点，幂有界迫全部特征值模不超过一，模一者没有非平凡 Jordan 块。

在实线性坐标 \((y,v)\) 下，\(y\) 对应模一块，变换可写成正交矩阵 \(R_0\)。如无 \(v\) 块，则正交群紧性使 \(R_0^n\) 沿趋于无穷的子列回到恒等。看该子列的前一次幂，闭性给 \(T^{-1}Y\subset Y\)，故 \(TY=Y\)。

反设严格稳定块 \(v\) 非空。其线性作用写成三个交换因子 \(L R_1 N\)，其中 \(L\) 是各坐标按 \(e^{-w_j}\) 缩放的对角矩阵，\(w_j>0\)，\(R_1\) 正交，\(N\) 为单位阵加幂零矩阵。这由实 Jordan 形逐链提出公共缩放和二维旋转块得到。令
\[
              E_s v=(e^{s w_j}v_j)_j .
\]
选 \(n\to\infty\) 使 \(R_0^n,R_1^n\) 同趋恒等，例如取正交群内充分稀疏的收敛子列再作下标差。则
\[
 T^n(y,v)=(R_0^n y,E_{-n}N^nR_1^n v),\qquad
                     (y,v)\in Y\ \Rightarrow\ (y,0)\in Y.                 \tag{5}
\]

下面证明膨胀流 \((y,v)\mapsto(y,E_s v)\) 的生成元切于 \(P=\{j\ne0\}\)。只需在 \(P\) 每个非空开片找到更小的非空相切开片，再由连续性推广。若在该开片上投影到 \(y\) 的秩始终小于 \(\dim y\)，则二维切平面中的核维数至少 \(3-\dim y\)，故包含全部稳定方向。

其余情形取满秩子片，投影为开集 \(U\)。当 \(\dim y=0\) 时 \(U\) 为单点。取 \(f=f_1\) 在闭体上的光滑延拓用于 Taylor 展开，**此处不用补零延拓**。由 (4)、(5)，每个 \(y\in U\) 均有 \(f(y,0)=0\)。但在这些点 \(f\) 不会全阶平坦。内点用解析性，壁点用[第 55 轮的局部有限阶证明](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)第 1 步。该步只在光滑壁上一小块作调和提升、奇反射和球频率估计，对 \(D\) 本身的非零 Dirichlet 模态同样适用。

在以 \(v\) 为变量、\(y\in U\) 为参数的 Taylor 展开中，取首个权
\(\omega=\sum_j w_j\alpha_j\)，使某一 \(v^\alpha\) 的系数不在整个 \(U\) 上恒零。若无此权，则在整个 \(U\) 上横向各阶导数均为零，再沿 \(y\) 求导得全部混合导数为零。所有权为正权的非负整数组合，有界范围只有有限个。故 \(\omega>0\) 存在。以 \(P_y(v)\) 记权 \(\omega\) 的齐次部分。由于 \(N^n\) 对 \(n\) 是多项式且不混合不同权块，写
\[
             P_y(N^n v)=\sum_{h=0}^{h_*} n^h P_{h,y}(v),
\]
其中 \(h_*\) 为系数族在 \(U\) 上不恒为零的最高次，每项权仍为 \(\omega\)。

对满秩子片的每一点 \((y,v)\)，有
\[
                                  P_{h_*,y}(v)=0 .                           \tag{6}
\]
事实上 \(f(T^n(y,v))=0\)。沿前述回归子列在 \((R_0^n y,0)\) 展开，固定阶数 \(m\) 使 \((m+1)\min_j w_j>\omega\)。由于 \(R_0^n y\) 最终仍在 \(U\)，所有低权系数都严格为零。除以 \(e^{-n\omega} n^{h_*}\) 后，高权项和余项只带多项式增长乘指数衰减，均趋零。余下最高项为
\(P_{h_*,R_0^n y}(R_1^n v)\)，其极限即 (6) 左端。这里不需要旋转回归有任何预定速度，也没有扔掉 Jordan 链的最高剪切次。

因投影为整个 \(U\)，某个纯 \(v\) 偏导在子片某处非零。取此类偏导中阶数最低者，再少求其中一次导数。所得函数在整片为零，但其 \(v\) 梯度在更小片非零。它仍关于 \(v\) 加权齐次，所以正则零面局部与物理壁重合，膨胀流切于此片。由稠密性，生成元切于 \(P\) 的每一点。将该线性场换回物理坐标是仿射场。式 (2) 与 \(S\) 紧性迫 \(S\) 落在 \(v=0\) 的固定仿射空间中，矛盾。此步不沿多项式零面的奇点作解析延拓。

## 5　保持入射方向的刚体变换

设 \(T x=Ax+c\) 为等距映射，\(Ad=d\)，由上节 \(T Y=Y\)。若 \(\Gamma\subset Y\)，则 \(T\Gamma\subset\bar D\)。连通外域可通向无穷远而不通过 \(T\Gamma\)，故 \(TD\subset D\)。等体积及光滑性给 \(TD=D\)。

下设 \(\Gamma\) 有点不在 \(Y\)。先证 \(D\setminus Z\) 连通。若有两个分支，把两个第二模态限制到任一分支。其边界在 \(Z\cup\Gamma\)，故限制属于该分支的 \(H^1_0\)，可将各自的正负部在正小阈值截断，得到分支内部紧支逼近。两列限制仍独立，否则由唯一延拓在 \(D\) 全域相关。由连通域基态单重性，该分支第一特征值严格小于 \(\lambda_2(D)\)。将两个分支的基态分别补零回 \(D\)，产生二维空间违反第二特征值的极小极大性。这段论证没有要求共零集光滑。由 (4)，\(D\setminus Y\) 含连通稠密的 \(D\setminus Z\)，因而连通。再用 \(\Gamma\setminus Y\) 中的点的小球连接外域，得 \(\mathbb R^3\setminus Y\) 连通。

考虑归相的场
\[
                     F_T(x)=e^{-ikd\cdot c}F(Tx).
\]
两外场入射项严格相消，差场出射。其源为两张光滑曲面上的密度，支撑均在 \(Y\)。两个场在 \(Y\) 恒为零，故以差场的共轭测试时源配对为零。可分别对两张光滑壁使用迹定理，不用联合切割后每一室的迹常数。在大球上的通量恒等式取虚部，Rellich 给出远处 \(F_T=F\)。唯一延拓通过 \(\mathbb R^3\setminus Y\)，由连续性得全空间等式，因而 \(F\) 也消失在 \(T^{-1}\Gamma\)。

若 \(T^{-1}D\ne D\) 而两域有开交，等体积与光滑性保证 \(D\setminus T^{-1}\bar D\) 非空开。将 \(F\) 的内域两列限制于此，仍为独立的零迹特征函数。取非零实组合补零后正交于 \(D\) 的基态，商恰为 \(\lambda_2(D)\)，所以它是 \(D\) 的特征函数。但它在开交中为零，矛盾。

还需排除两开域不相交、仅共享壁片的情形。由于
\(Y\subset\bar D\cap T^{-1}\bar D\)，此时跳跃非零的开片 \(P\) 属于公共边界。\(T\) 将该片映到 \(\Gamma\) 上的开片，并交换内外两侧，理由是 \(TD,D\) 内部不交。记 \(F\) 的内外同向法导为 \(r,q\)。在 \(x\in P\) 处
\[
                 |r(x)|=|q(Tx)|,\qquad |q(x)|=|r(Tx)|.
\]
对两列使用同一常矩阵后 (3) 仍给 \(q\in[0,r]\)，此记号表示复平面上从 \(0\) 到 \(r\) 的闭线段。秩零时直接取系数零。连续性将此归属从几乎处处推广至每一点。于 \(x,Tx\) 分别用 \(|q|\le|r|\)，得 \(|q(x)|=|r(x)|\)，故 \(q(x)=r(x)\)，与 \(P\) 的定义矛盾。这里既需要真实入射的相位校准，也需要两列共用同一个**非负且不超过一**的因子。

## 6　小缺陷如何给出支撑的前向包含

设 \(T_n\to T\) 为可逆仿射映射且 \(b(J_n,T_n)\to0\)。记 \(V_n=V_{J_n}\)。离开 \(Y\) 的紧集上，\(V_n\to V\) 局部强于 \(H^1\)。事实上，对支撑在 \(Y\) 外的光滑紧支截断 \(\chi\)，测试差方程得
\[
 \int\chi^2\big(|\nabla(V_n-V)|^2+|V_n-V|^2\big)
 =4\pi\int\chi^2(V_n-V)\,d\mu_{J_n}
   -2\int\chi(V_n-V)\nabla\chi\cdot\nabla(V_n-V).
\]
右侧首项由 \(0\le V_n,V\le1\) 和 \(\mu_{J_n}(\operatorname{supp}\chi)\to0\) 控制。第二项由局部强 \(L^2\) 收敛和梯度有界趋零。这里不能把整个空间上的弱 \(H^1\) 收敛直接当作强收敛。

若 \(y\in Y\) 而 \(Ty\notin Y\)，取非负光滑紧支 \(\phi\)，在 \(y\) 处正，且其支撑被所有充分晚的 \(T_n\) 映入 \(Y\) 外的同一紧球。则
\[
 \phi(1-V_n\circ T_n)\longrightarrow \phi(1-V\circ T)
                       \quad\text{强于 }H^1.
\]
这是上段结论、可逆仿射变换给出的局部一致范数控制及光滑逼近的结果。与 \(4\pi\mu_{J_n}\) 的配对一方面被 \(\|\phi\|_\infty b(J_n,T_n)\) 控制，另一方面强弱配对给出严格正的极限，因为 \(1-V>0\) 于 \(Ty\) 附近。故必有 \(T(Y)\subset Y\)。这一步将一次小缺陷传到了**同一个闭支撑**，因而可以真正迭代同一极限映射。

若 (1) 失败，可在缩向 \(\mu_D\) 的弱邻域中依次选取匹配，\(k_n^2\le\lambda_2(D)+1/n\)，且对应变换的缺陷趋零。由紧性取方向、仿射映射和内体测度的收敛子列，应用上述支撑约束即矛盾。这里用到共同紧球上正测度弱拓扑可度量。

## 7　容量形式及边界

以下为未另送审的书面推论。取 \(\operatorname{Cap}_1\) 为非齐次容量，紧集 \(K\) 的容量是覆盖 \(K\) 的光滑非负函数中在其邻域至少为一者的 \(H^1(\mathbb R^3)\) 范数平方下确界，任意集合用外容量。则 (1) 在同样条件下给出
\[
         \operatorname{Cap}_1(T\bar J\setminus\bar J)\ge c>0
                              \qquad (T\in\mathcal T).
\]
确实，令 \(\eta=4\pi\mu_J|_K\)。由 Yukawa 核正性，
\(\|\eta\|_{H^{-1}}^2\le\int V_J\,d\eta\le\eta(K)\)。核能量公式也可由同一正核对 \(4\pi\mu_J\) 的有限自能量和正则化得到。与容量测试配对即得 \(4\pi\mu_J(K)\le\operatorname{Cap}_1(K)\)。由测度内正则性可对 Borel 集使用。缺陷的被积函数在 \(T^{-1}\bar J\) 上为零，其余处不超过一，故
\[
 b(J,T)\le\operatorname{Cap}_1(\bar J\setminus T^{-1}\bar J)
          \le C_{\mathcal T}\operatorname{Cap}_1(T\bar J\setminus\bar J).
\]
最后一步用紧可逆仿射族的换元估计。允许变换后有局部越界，约束的是泄漏部分的容量，不适合用体积直接替代。

单一收缩在光滑中心上的排除严格依赖临界谱窗。给定 \(D\) 时如 \(\lambda_3(D)>\lambda_2(D)\)，临界等号本身已排除这种序列，本篇新增内容在谱重合时生效。结论允许移动夹层高重数，它只提取其中两个物理相位。本篇还没有排除非嵌套比较，也没有证明所有几何都存在一个缺陷小的收缩。已构造的双相近匹配在外壁附近形成薄壳，单次收缩的像可以落在空心区域，不能从薄壳体积趋零推断本检验必通过。

## 8　预设弯曲坐标中的单次收缩

本节是书面补注，未另送审。固定一个全局实解析微分同胚 \(\chi:\mathbb R^3\to\mathbb R^3\)，逆也实解析。保持 (1) 的测度和缺陷均在物理坐标中计算。只将所测的映射族替换为
\[
            T(x)=\chi^{-1}(A\chi(x)+c),
\]
其中 \((A,c)\) 仍取自固定非空紧族，\(A\) 可逆，\(|\det A|<1\)。则 (1) 仍成立。线性块收缩的是所选坐标的体积，不要求真实空间中的 Jacobian 逐点小于一。

为核实，先将 (2) 的物理空间流改为 \(\chi^{-1}\circ\Phi_s\circ\chi\)，其中 \(\Phi_s\) 是所选坐标里的任意仿射流，额外坐标 \(t\) 不动。记提升后的流为 \(\Psi_s\)，\(L_s(X)=D_X\Psi_s(X)\)。拉回调和方程的正确矩阵是
\[
             M(s,X)=\det L_s(X)\,L_s(X)^{-1}L_s(X)^{-T}.
\]
行列式为正，因为从恒等流连续出发。这也可直接由弱形式换元得到。每个固定紧球上 \(M\) 关于 \(s,X\) 实解析，故在 \(s=0\) 的第 \(i\) 阶参数导数的模一致不超过 \(C_R^{i+1}i!\)。在第 2 节的分部中始终保留散度形式，变量系数不额外产生空间导数损失。只要生成元在 \(P\) 切壁，低阶项和边界消去方式完全相同。归纳估计中多出的 \(i!\) 满足
\[
 \sum_{i=1}^m\binom mi C_R^{i+1}i!(KN)^{-i}
       \le C_R\sum_{i=1}^m(C_R/K)^i,\qquad m\le N.
\]
取 \(K\) 足够大仍闭合，故 \(S\) 对此流不变。特别地，\(\chi(S)\) 不在任何仿射平面内，否则用该平面的非零平移流得到矛盾。

对 \(\chi(Y)\) 作第 4 节迭代，以 \(f_1\circ\chi^{-1}\) 作 Taylor 展开。非平坦性在光滑可逆坐标下不变，故证明给出切于 \(\chi(P)\) 的仿射膨胀场。拉回后由刚证的流不变性迫 \(\chi(S)\) 落在低维仿射空间，矛盾。第 6 节光滑复合的局部强收敛也仍成立，因为固定紧集及其像上 \(\chi,\chi^{-1}\) 的一阶导数有界，仿射参数在可逆紧族中变化。这里没有把 \(\chi\) 当作 Helmholtz 对称，更没有把第 5 节的保持入射方向条件换到曲线坐标中。

## 9　证据记录

* 仿射流引理见[原生事实 ea57f388cd156bf8](../../experiments/danus/signed-runs/round71-cross-flow/ea57f388cd156bf8.md)及[核验 ed0af8ca6fb7bc98](../../experiments/danus/signed-runs/round71-cross-flow/receipt.json)。
* 第 1、3 至 6 节见[原生事实 abbbab03c9235774](../../experiments/danus/signed-runs/round71-cross/abbbab03c9235774.md)、[核验 b2f9f17b4899eaa4](../../experiments/danus/signed-runs/round71-cross/verification.json)及[成功回执](../../experiments/danus/signed-runs/round71-cross/receipt.json)。[首次回执](../../experiments/danus/signed-runs/round71-cross/gateway-error/receipt.json)对应的[本地文本审查](../../experiments/danus/signed-runs/round71-cross/gateway-error/verification.json)为 correct，[网关返回 HTTP 500](../../experiments/danus/signed-runs/round71-cross/gateway-error/gateway.json)，首次未入图。原稿逐字不变重投一次后签收。

以上两项为 Danus 独立 AI 文字审查。第 7、8 节只作纸笔推论。均无本轮 Lean 内核证明。
