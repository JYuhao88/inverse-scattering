# 第 1365 轮　任意固定对的两侧严格谱窗与同一序号的 Robin 穿越

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1364 包围球两窗](stress-1364.md) · [168 复根](support-168.md) · [335 双向波束](beam-335.md) · [1306 粘合空间](crossing-1306.md) · [1309 双实相](window-1309.md)

## 一　量词与结论

给定不同的原题真件 \(D_1,D_2\)。按[严格嵌套或公开横交](../ordered-or-crossing-loop.md)，只须考虑 N、X 两种情形。记 \(X_i=\mathbb R^3\setminus\bar D_i\)，G 为 \(X_1\cap X_2\) 的无界分量，\(H=\mathbb R^3\setminus G\)。定义
\[
 K=(\bar D_1\cap\bar D_2)\ \cup\
     \overline{(X_1\cap X_2)\setminus G}.
\]
在 N 中 K 是内件闭包。在 X 中 K 包括全部口袋。将 \(X_1,X_2\) 仅沿 G 认同，得 M。它在 K 外就是普通欧氏空间，口袋各有两份。取中心和长度单位使
\[
       K\subset B_1,\quad e\perp d,\quad |e|=1,\qquad
              1<a<b<s<h_H(e)=\max_{x\in H} e\cdot x .              \tag{1}
\]
这样的球和区间对**每个固定对、每个方向**都存在，不要求一整个真件包含在球内。以下 k 为缩放后的波数，入射已去掉平移造成的常相。球面和体积积分均除以 \(4\pi\)。

取任意 \(a\le t\le b\)，在 \(M_t=M\cap\{|x|<t\}\) 的内边界取 Dirichlet 条件。在 \(S_t\) 上分别取 Dirichlet、普通 Robin \(\partial_r+\beta\)，或
\[
       \partial_r+\tau B,\qquad B=-\Re\Lambda_{\rm out}(k,t),
                  \qquad \tau\ge0.                                \tag{2}
\]
B 为实正球谐乘子。每次固定 k 后它是固定的，谱参数只在体内变动。后者的谱按重数递增列作 \(\lambda_j(\tau)\)。在 N 中 \(M_t=B_t\setminus\bar I\)，I 为内件。在 X 中无口袋时 \(M_t=B_t\setminus K\)。有口袋时不能只扣掉 K。

**结论。** 若同测，则对充分大的 k 有如下必要条件。常数 \(c>0\) 可缩小，高频门槛可提高，均对整个 t 区间一致。记 \(W_+=(k^2,k^2+e^{-ck}]\)，\(W_-=[k^2-e^{-ck},k^2)\)。以下先取 \(m=1\)。

1. Dirichlet 谱在 \(W_+\) 内至少 m 根，所有 \(0\le\beta\le c k\) 的普通 Robin 谱在 \(W_-\) 内各至少 m 根。按重数计，等根不能代用。
2. 有至少 m 个序号 j，**同一序号**同时满足
   \[
        \lambda_j(1-e^{-ck})< k^2<\lambda_j(1+e^{-ck}),\qquad
          |\lambda_j(\tau)-k^2|\le 4k^2 e^{-ck}
             \quad (|\tau-1|\le e^{-ck}).                          \tag{3}
   \]
   每个这样的序号在此参数区间内精确穿过 \(k^2\)。不预设内域 Dirichlet 问题在该能量可逆。
3. 给定固定对、固定 \(e,d\)。若某一达到 \(h_H(e)\) 的真件在所考实验满足
   \[
                  \|\partial_\nu U_i\|_{L^1(\partial D_i)}
                      \le C(1+k)^N,                                \tag{4}
   \]
   给定 C、N，则可在以上两项**同时取 \(m=2\)**，允许重选常数。特别是严格嵌套中外件严格星形即够，内件可任意俘获。不需两个球迹实相的大小可比。也可用第五节的远场条件代替 (4)。

第一、二项不要求 (4)，常数只需 (1) 中的数值。给定未缩放的一对，可取有限组中心、单位和区间覆盖所有入射方向，各组对所覆盖方向一致地取 \(m=1\)。第四节还给**单个波数**的穿越检验。此处没有证明两窗或穿越在所有真件上都不可能。

例如，外件严格星形，内件任意，固定方向的高频列中，某一允许的 \(M_t\) 的 Dirichlet 谱即使每次都有一条任意贴近的严格上根，只要第二条严格上根（计重）的距离下界为 \(e^{-o(k)}\)，该列充分后期就排除同测。也可以让两侧普通谱都成簇，改查 \(\tau=1\) 时距 \(k^2\) 第二近的根有相同下界。这些检验均无须估计内件的真实压力。

## 二　两份口袋和一个球面

粘合法沿用 [1306 §一](crossing-1306.md)，这里不要求交棱二阶。G 在 \(X_1\cap X_2\) 中开闭，故两图粘合后的内部是 Hausdorff 平坦流形。具体说，投影点不同可用欧氏开集分隔，同一投影的两个点有不交 G 的共同小球。两图的像均开，识别处变换为恒等。K 之外每一点至少有一张图，有两张时已识别，故确为普通空间。这里 \(|x|\) 指投影的半径。

在 \(h_H(e)\) 处达到最大值的点都是公开点。若同时属两闭实体，则两法向均为 e，与公开横交矛盾。若是口袋极限点，因仅属一张真壁且在另一件外，局部公共流体为连通半盒，它与 G 相交故全属 G，亦矛盾。因此 \(h_K(e)<h_H(e)\)。任选这两值之间的 h，在原坐标取中心 \(-Le\)、半径 \(L+h\)。由 \(|x+Le|=L+e\cdot x+O(1/L)\) 在紧集上一致，取 L 充分大再以此半径缩放，得到 (1)。严格性给方向邻域，保持 e 垂直时只需把它投影到新方向的横平面再单位化。紧性给所述有限覆盖。

将 \(S_t\) 添为外边界，以支集紧于 \(M_t\cup S_t\) 的光滑函数的 \(H^1\) 闭包为内侧零迹型域 \(\mathcal V\)。其球面迹算子 \(\gamma\) 满射到 \(H^{1/2}(S_t)\)，有界右逆只需普通球领。Dirichlet 型域再取 \(\ker\gamma\)。\(\mathcal V\) 紧嵌入 \(L^2(M_t)\)。事实上在球领向外作有界延拓及截断，选充分大的 \(B_R\) 包含两件和截断支集；分别限制到 \(B_R\cap X_i\)，得两个通常光滑有界域的有界 \(H^1\) 列。由紧嵌入抽共同子列，再用两图积分之和至少是 M 上的积分即可。这一论证不要求球面与原壁横截。

在同测下，两个真实总场在 G 相等，故给 M 上的单值光滑解 U。其限制属于 \(\mathcal V\)。确实，乘以 \(\chi(|U|/\epsilon)\)，其中 \(\chi\) 在 \([0,1]\) 为零、在 \([2,\infty)\) 为一且光滑。支集紧性可逐图取子列，因各图逼近其真壁时该图的 U 趋零。梯度误差受 \(C|\nabla U|\mathbf1_{\{|U|\le2\epsilon\}}\) 控制，零集上梯度几乎处处为零。故 \(H^1\) 收敛。对紧支测试再取极限，得
\[
   \mathcal Q(U,v):=\int_{M_t}(\nabla U\cdot\overline{\nabla v}
                   -k^2 U\bar v)\,\frac{dx}{4\pi}
        =\langle g,\gamma v\rangle,\qquad g=\partial_r U|_{S_t},
                         \quad v\in\mathcal V.                      \tag{5}
\]
这避免对隐藏接触作分部积分。M 连通且 \(M_t\) 连通，因各点可在 M 中通向无穷，第一次到达外球领即接到同一个连通领。

## 三　任意正支撑差都迫使球迹指数大

写 \(U=P+V,\ P=e^{ikd\cdot x}\)，V 在 \(r>1\) 为单值出射波，远幅 \(A\) 取 \(r^{-1}e^{ikr}\) 归一。记
\[
 X=\|V\|_{S_t},\quad h=U|_{S_t},\quad p=\|A\|_{S^2},
 \quad w=s-b,\quad \delta=h_H(e)-s .
\]
取径向截断 \(\eta\) 在 \(b+w/3\) 以下为零，在 \(b+2w/3\) 以上为一，中间按 \(3u^2-2u^3,\ 0\le u\le1\) 过渡。在整个欧氏空间取
\(F=(-\Delta-k^2)(\eta V)\)。由出射球谐模长的单调性，\(\|V\|_{L^2(b<r<s)}\le\sqrt w X\)。在这层取两端线性切至零、中段为一的截断作能量测试，得中段梯度范数至多 \(\sqrt{k^2+9/w^2}\sqrt w X\)。故
\[
 \int |F|\,\frac{dx}{4\pi}\le C_* X,\quad
 C_*=\sqrt{s^3 w/3}
    \left(\frac{12}{w}\sqrt{k^2+9/w^2}
                       +\frac{54}{w^2}+\frac{12}{bw}\right).
\]
这里用 \(|\eta'|\le6/w,\ |\eta''|\le54/w^2\)，接合处无奇异荷。

在 \(r>s\) 有 \(V=\Phi*F,\ \Phi=e^{ik|x|}/(4\pi|x|)\)。在 \(e\cdot x>s\) 的任一公开壁点，由 G 一侧取极限给 \(P=-\Phi*F\)，因为该处在 K 外。于是 [168 §二、三](support-168.md) 的共同复根论证，取凸集 \(\bar B_s\)、测度 \(-F\,dx\)，给
\[
         X\ \ge\ X_*=\frac{\delta}{\sqrt2 C_*}
            \exp\!\left(\frac{k\delta^3}{8\sqrt2(\delta+2s)^2}\right). \tag{6}
\]
具体而言，对 \(X'\in d^\perp,\ u=e\cdot X'-s>0\)，用 \(x=X'+zd\) 复化，所有源点的横距都至少为 u。平方根最小模等于 \(u/\sqrt2\) 时，[168 式 (4)](support-168.md) 的增长差至少 \(u^3/(8\sqrt2(u+2s)^2)\)。根投影含内点是因为高于任一 \(s+\delta'\)、\(0<\delta'<\delta\) 的 H 有内部，沿 d 取末点即得公开零迹。若 (6) 失败，可令 \(\delta'<\delta\) 充分近，使整个 \(u>\delta'\) 上无根到达截断等号，遂与该稿的真投影延拓矛盾。此论证对有限体荷直接成立，积分的全纯性只需紧支和离开根零点。没有把粘合的 U 延拓到口袋两图之外。

记 \(G_\ell(z)=z^2|h_\ell^{(1)}(z)|^2\)，按 [1364 式 (4)–(5)](stress-1364.md)，任取整数 \(L\ge0\)，
\[
 p\le (L+1)/k+\sqrt{J_* X/k},\qquad
 J_*^2=\sum_{\ell>L}(2\ell+1)/G_\ell(kt).                           \tag{7}
\]
光学定理对真件使用一次即可，因 A 为同一远幅。取 \(L=\lfloor\rho k\rfloor,\ \rho>b\)，按该稿第五节 \(J_*\) 一致指数小。令
\[
 B_\ell=-\Re\Lambda_\ell,\qquad
 \frac1t\le B_\ell\le\frac{\ell+1}{t},\qquad
           \Im\Lambda_\ell=k/G_\ell(kt).
\]
实球谐基中 \(B\) 保实，且
\[
             \|g+Bh\|\le1+2kt+kp=:R_* .                            \tag{8}
\]
确实 V 部分为 \(i\Im\Lambda\,V\)，其范数平方为
\(k^2\sum_\ell\|A_\ell\|^2/G_\ell(kt)\le k^2 p^2\)。P 部分用 \(\|\partial_r P\|\le kt,\ \|BP\|\le1+kt\)。故 (8) 也控制每一单位实投影的余项，不要求其共轭相小。

## 四　压缩球面法导及精确穿越

固定 t、k。若 \(H_0>0\) 是 \(\|h\|\) 的下界，取 \(m=1\)。若它还是所有 \(\|\Re(e^{-i\theta}h)\|\) 的下界，可取 \(m=2\)。取
\[
               \epsilon>tR_*/H_0,\qquad 0<\epsilon<1/2.             \tag{9}
\]
则 (3) 成立，其中 \(e^{-ck}\) 换为 \(\epsilon\)。特别是不知道 A 时，由 (6)(7) 及单调性，\(m=1,\ X_*>t\) 时 (9) 中的比值可用
\[
             t\frac{1+2kt+L+1+\sqrt{kJ_*X_*}}{X_*-t}
\]
代替。它在上述选取下一致指数小。

证明。以 \(\mathcal Z\) 表示 Dirichlet 算子在 \(k^2\) 的核，允许非零。每个 \(z\in\mathcal Z\) 通过 \(\mathcal Q(z,v)\) 定义球面泛函 \(n_z\)，只依赖 \(\gamma v\)。\(z\mapsto n_z\) 单射，因零 Cauchy 数据可在球领外补零后由唯一延拓推出 z 为零。记
\[
          \mathcal C=\{f\in H^{1/2}(S_t):
                                  \langle n_z,f\rangle=0,\ z\in\mathcal Z\}.
\]
对 \(f\in\mathcal C\)，取迹 f、与 \(\mathcal Z\) 体积正交的解 \(u_f\)，其方程对全部零迹测试成立。先用球领右逆提升，再在零迹型域中求解，紧嵌入的 Fredholm 二择给存在唯一及固定 k 下的有界性。该解算子到体积二范数是紧的。

在 \(\mathcal C\) 用内积 \((f,f')_B=\langle Bf,f'\rangle\)。它的范数等价于 \(H^{1/2}\) 范数。上界见第三节，下界由 [1364 §六](stress-1364.md) 同一系数递推得，固定 \(kt\)，对充分大 \(\ell\) 有 \(B_\ell\ge c_t\ell\)。定义有界自伴算子 D 为
\[
                   (Df,f')_B=\mathcal Q(u_f,u_{f'}).
\]
它是非负算子减紧算子，故任一远离零的负谱段只有有限重离散谱。真实 h 由 (5) 属 \(\mathcal C\)，U 与 \(u_h\) 的差在 \(\mathcal Z\)，从而
\[
              ((D+1)h,f)_B=\langle g+Bh,f\rangle
                       \quad (f\in\mathcal C).
\]
由 \(B\ge 1/t\)，有 \(\|(D+1)h\|_B/\|h\|_B\le tR_*/H_0\)。当 \(m=2\) 时用相同论证于每个实投影。所有实线性组合经归一都是这种投影，且下界保证实维数为二。D 保实，故由谱定理，区间 \((-1-\epsilon,-1+\epsilon)\) 内至少 m 根。

每个 \(Df=-\tau f\) 的解给 (2) 在 \(k^2\) 的精确模。因为 \(u_f\) 的 Robin 余量在 \(\mathcal C\) 上消失，故是某个 \(n_z\)，减去 z 即可。反向也成立，零迹的 Robin 模必为零。由此对应保重数。

最后，(2) 的体积型为 \(\int|\nabla v|^2+\tau\|\gamma v\|_B^2\)，写积分时仍用约定归一。正参数递增时每个序号严格递增。若两参数同一序号等值，在大参数前 j 个模张成的空间中取一向量正交于小参数前 \(j-1\) 个模，极小极大夹逼给零迹且为小参数本征模，与零 Cauchy 唯一性矛盾。又
\[
           \lambda_j(\tau')\le(\tau'/\tau)\lambda_j(\tau)
                                     \qquad (\tau'\ge\tau>0).
\]
所以从不同穿越值读到的序号不相交，单个穿越按重数给出相同数目的不同序号。比较区间两端的比值即得 (3)。这是把两端约束系在同一序号上的步骤。

## 五　从一个支撑点族到每个实相的高角阶

真实远场可直接给出双实相检验。置 \(\Theta A(n)=\overline{A(-n)}\)，\(\Pi_{>L}\) 为高于 L 阶的球谐投影，令
\[
 b_L=\min_\theta
       \left\|\Pi_{>L}\frac{e^{-i\theta} A+e^{i\theta}\Theta A}{2}\right\|.
\]
若 \(G_{L+1}(kt)\ge (kt)^2\)，则
\[
 \min_\theta\|\Re(e^{-i\theta}h)\|
      \ge \sqrt{G_{L+1}(kt)-(kt)^2}\ b_L-kt\,p-t.                  \tag{10}
\]
事实上实球谐基中 \(V_\ell=k i^{\ell+1}h_\ell^{(1)}(kt)A_\ell\)，其中 \(h_\ell^{(1)}=j_\ell+i y_\ell\)。取实投影后乘 \(y_\ell\) 的向量为 \(-k\Re(e^{-i\theta}i^\ell A_\ell)\)，其去掉 \(-k\) 后的高阶范数至少为 \(b_L\)，因为 \(\Theta A_\ell=(-1)^\ell\overline{A_\ell}\)。乘 \(j_\ell\) 的向量为 \(-k\Im(e^{-i\theta}i^\ell A_\ell)\)。由 Legendre 平面波积分公式、\(|P_\ell|\le1\) 知 \(|j_\ell|\le1\)，且 \(G_\ell\) 随阶不减，故在 \(S_t\) 上得 (10)。这给第四节中 \(m=2\) 的有限检验，无需 (4)。

在 (4) 下，固定
\[
                   b<\rho<h_H(e),\qquad L=\lfloor\rho k\rfloor .
\]
以下证明 \(b_L\ge c_0>0\)。固定对若一次同测也没有则结论空真。否则在达到支撑值的所选件上，法向 e 的全部支撑点都在另一件的开外域中，且是公开点。每一点附近该片都是另一真场的解析环境中的光滑零图，故壁实解析，见[光滑零图解析性](../analytic-boundary.md)。这个几何性质一旦成立便与考察的 k 无关。取过任一此种支撑点、平行 d 的直线。其与所选件壁的最高、最低两处接触均为有限阶，否则由解析性在极端点继续出一段直线，矛盾。

于是 [335 §四有限阶接触](beam-335.md) 给同一小横盘的上下两图，横盘可以取得充分靠近该支撑线，使盘内 \(u\in d^\perp\) 均满足 \(e\cdot u>\rho\) 并留固定余量。取实非负非零光滑紧支 \(\psi\) 在盘内，\(\widehat\psi(\xi)=\int e^{i\xi\cdot u}\psi(u)\,du\)。令 \(\chi\) 为原点附近等于一的小支集光滑实偶截断，记
\[
 \mathcal T_k F=(2\pi)^{-2}\int_{d^\perp}
     \widehat\psi(\xi)\chi(\xi/k)
       F\!\left(\sqrt{1-|\xi|^2/k^2}\ d+\xi/k\right)d\xi .
\]
由 [335 §§一至三](beam-335.md)，在 (4) 下
\[
      \mathcal T_k A=\frac{ik}{2\pi}\int\psi+O(1),\qquad
                         \mathcal T_k\Theta A=O(1).                  \tag{11}
\]
这是对同一单束的两次接收端积分。由变量代换及 Cauchy，\(\|\mathcal T_k\|_{L^2\to\mathbb C}\le Ck\)。

关键是 (11) 的低角阶不能承担主项。写球面变量 n，\(\pi\) 为向 \(d^\perp\) 投影。积分核是 \(k^2\) 乘固定光滑小帽截断（含面积因子 \(n\cdot d\) 和常数）乘
\(\int e^{ikn\cdot u}\psi(u)\,du\)。绕轴 \(d\times e\) 取旋转角 v 和轴向坐标 z，面积为 \(dv\,dz\)。在帽中心 \(\partial_v n=e\)，故缩小截断后 \(\partial_v n\cdot u>\rho+\eta\)，\(\eta>0\)，对全部支集成立。低阶函数 \(F=\Pi_{\le L}F\) 在每个 z 圆上有展开
\[
                F(n(v,z))=\sum_{|j|\le L} F_j(z)e^{ijv},
\]
因球谐是多项式的限制。对每项的相位 \(kn\cdot u+jv\)，v 导数至少为 \(k\eta\)。固定 z、u 分部积分任意多次，所得核系数均为 \(O_M(k^{2-M})\)。再用 Parseval 和 Cauchy 于 j、z，多付 \(O(\sqrt{L+1})\)，因此
\[
               \|\mathcal T_k\Pi_{\le L}\|=O_N(k^{-N})
                         \quad\text{对任意 }N.
\]
由 (4) 和整壁单层远场表示，p 至多多项式增长。于是 (11) 在每个实相组合的高阶投影后，读数模仍至少为 \(c_1 k\)。这证明 \(b_L\ge c_0\)。

由 [1364 §五](stress-1364.md)，\(G_{L+1}(kt)\) 有一致正指数增长下界。(10) 给所有实相的球迹都至少为 \(e^{c_2 k}\)，故第四节能取 \(m=2\)。整个推理也适用于直接给定 \(p\le e^{o(k)},\ b_L\ge e^{-o(k)}\) 的列。若仅知几何而没有 (4)，则前面的波束误差未必能与真实压力配对到所需量级，不能据此升为二。

## 六　两侧计数与连续参数

这里补证第一节第一项。令 W 为 m 等于一时的复 U，或 m 等于二时任一单位实投影。记 \(h_W,g_W\) 为其球迹和法导，\(H_W=\|h_W\|\)。取
\(J=\lfloor(t+\epsilon_0)k\rfloor\)，其中 \(\epsilon_0>0\) 充分小且固定。由 (6)–(8) 或 (10)–(11)，存在 \(\alpha>0\) 使
\[
       \|\Pi_{\le J}h_W\|+\|g_W+B h_W\|
                                    \le e^{-\alpha k}H_W .          \tag{12}
\]
确实低阶范数至多 \(t+\sqrt{G_J(kt)}p\)，且
\(\sqrt{G_J(kt)}\le\sqrt{J+1}\exp(C\epsilon_0 k+C)\)。在单列情形用 (7) 及 \(H_W\ge X-t\)，双列时用 p 的次指数上界。高阶上有 \(B_\ell\ge c_3 k\)，由 [1364 §六](stress-1364.md) 给出。故对 \(0\le\beta\le c_3 k/4\)，
\[
        \mathcal Q_\beta(W)=\mathcal Q(W,W)+\beta H_W^2
                              \le -c_3 k H_W^2/2 .
\]

使用 [1364 §§三、六](stress-1364.md) 的提升。该处只用 \(1<r<t\) 这段普通球领，故适用于 M。为明确与实投影的接口，高阶写成 \((t/r)\eta(r)y_\ell(r)\) 乘以
\[
        h_{W,\ell}\quad\text{或}\quad
        \frac{g_{W,\ell}+\beta h_{W,\ell}}{y_\ell'(t)-1/t+\beta}
\]
分别作 Dirichlet、普通 Robin 提升。这里 \(\eta\) 为该稿的内截断，\(y_\ell''=(\ell(\ell+1)/r^2-k^2)y_\ell,\ y_\ell(1)=0,\ y_\ell(t)=1\)。分母在高阶至少为 \(c(\ell+1)\)，由一维比较和 \(\ell>(t+\epsilon_0)k\) 得出。故 (12) 及 \(B_\ell\le(\ell+1)/t\) 给整组系数范数 \(O(H_W)\)。截断区离 t 有正距，残差除以 \(H_W\) 后指数小。低阶将 \(y_\ell\) 和系数的乘积分别换为 \(h_{W,\ell}\) 及 \((r-t)(g_{W,\ell}+\beta h_{W,\ell})\)，由 (12) 它们及其任一固定阶所需导数除以 \(H_W\) 后均指数小。记相应提升 l、\(f=(-\Delta-k^2)l\)，于是
\[
 \|l\|\le C H_W,\quad \|f\|\le e^{-\alpha' k}H_W,\qquad
                  \mathcal Q(l,l)\ge-e^{-\alpha'k}H_W^2
\]
对某 \(\alpha'>0\) 成立。末式由高阶角能量非负余量得到。

令 \(v=W-l\)，T 为相应自伴算子。根据 (5) 对全部型域测试，有 \((T-k^2)v=-f\)。在 Dirichlet 情形，
\(\mathcal Q(v,v)=\mathcal Q(l,l)-\mathcal Q(W,W)\ge c_4 k H_W^2\)。在 Robin 情形，
\(\mathcal Q_\beta(v)=\mathcal Q_\beta(W)-\mathcal Q_\beta(l)+2\Re(f,l)\le-c_4 k H_W^2\)。
相应二次型都等于
\[
                 \sum_{\lambda_j\ne k^2}
                       \frac{|(f,\phi_j)|^2}{\lambda_j-k^2}.
\]
若所需一侧的窗内根数小于 m，单列时即为空，双列时用实本征基并选择单位实投影，使 f 在这些根上的系数全零，这由提升的实线性给出。其余同号项绝对值之和至多 \(e^{ck}\|f\|^2\)，取 \(c<2\alpha'\) 矛盾。严格两窗得证。

**界限。** 普通 Robin 的下根与 Dirichlet 的上根没有在本证明中按序号配对。(3) 的同序号只用于可由球面计算的乘子 B 附近。两条精确穿越可以重合，计的是维数。一般固定对未证明缺少所需穿越，也没有从满足这些谱条件推出真实单束匹配。本稿为纸笔推导。
