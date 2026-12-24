# 第 1489 轮　整环两相检验、差室的遗漏体积与临界球双壁覆盖

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [两列填充](angled-1489.md) · [单点射流](../audit-20261212/round-twenty-one-double.md) · [固定核心](core-1371.md) · [两号偶极](sign-854.md) · [外球](twosign-1483.md)

**内部纸笔候选。** 长度按 k 伸缩，球心任意，去掉入射常相。记 \(\rho,\sigma\) 是球 Bessel \(j_1,j_2\) 的首个正零点。设原题相异同测两件均在 \(\bar B_R\) 中，\(\epsilon=R^2-\rho^2\)。则 \(\epsilon>0\)，且当它充分小时：

1. 每个非空差室 Q 都满足 \(|B_R\setminus Q|\le C\sqrt\epsilon\)。径向外露不足的方向和在不同方向上的共同采样见第 1 节。
2. **两件各自**都满足
   \[
       \sup_{x\in S_R}\operatorname{dist}(x,\partial D_i)
            \le C\epsilon^\beta,\qquad
       \inf_{|e|=1} {\rm width}_{e}(D_i)\ge 2R-2C\epsilon^\beta .     \tag{1}
   \]
   \(S_R=\partial B_R\)，C、\(\beta>0\) 为绝对常数。此项不要求有任何一件小于半径 \(\pi\)。证明在第 3 节，用公开外场的球压和一个真实差室实相同时测试球帽，容许材料退化为极薄屏。
3. 若一件位于同心 \(\bar B_a,\ a<\pi\)，第 2 节另给**可计算**的正下界 \(\epsilon\ge\delta(a)>0\)。用环带上的全部两列场与填充正型，毋须点上曲率或另设法图。因而任一独立上界即使只把同测对装至 \(R\le\rho\) 附近，仍可保留一段可检验的上侧余量。这里不声称对所有 \(a<\pi\) 已有相配的上界。

## 1　体积由偶极及其梯度一起控制

记 \(X_i\) 为各外域，G 为无界公共分支，Q 为任一 \(X_i\setminus\bar G\) 的连通分支。至少一侧有此分支。按 [1474 第一节](heat-1474.md) 的逐室论证，\(U_i\) 的实虚部分在 Q 中是两份独立 \(H^1_0(Q)\) 实本征函数。由球的第二根知 \(R\ge\rho\)。本节用体积元 \(dx/(4\pi)\)，球面方向用概率测度。选单位实列 x，使
\[
 u=x^t(\Re U_i,\Im U_i)^t,\quad v=N^{-1}u\mathbf1_Q,\quad
 N=\|u\|_{L^2(Q)}>0,\quad v\perp\text{球基态}.
\]
取 \(R\le R_0=(\rho+\sigma)/2\)。球的第二簇是三份一次偶极，再下一簇波数 \(\sigma/R\)，由径向商和 \(j_2\) 在 \(2\pi\) 前已有零点可知。记 h 为 v 在第二簇的投影。逐模减去 \(\rho^2/R^2\)，用 \(\|\nabla v\|_2^2=\|v\|_2^2=1\)，有
\[
 \begin{split}
 \|h\|_2^2&\ge 1-\epsilon/(\sigma^2-\rho^2),\\
 \|v-h\|_{H^1}^2&\le D_R:=\frac{R^2+\sigma^2}{R^2(\sigma^2-\rho^2)}\,\epsilon .
 \end{split}                                                        \tag{2}
\]
h 非零时写成 \(b f_R(r)p\cdot\omega\)，p 为单位向量，b 为 h 的二范数，\(f_R\) 为 \(j_1(\rho r/R)\) 乘正的二范数归一常数，使 \(f_R p\cdot\omega\) 二范数为一。

在遗漏集 \(B_R\setminus Q\) 上 v、\(\nabla v\) 几乎处处为零。因此只要 \(b^2\ge1/2\)，
\[
 \int_{B_R\setminus Q}\big((R-r)^2+(p\cdot\omega)^2\big)\,\frac{dx}{4\pi}
 \le C D_R .                                                       \tag{3}
\]
确实 \((|h|^2+|\nabla h|^2)/b^2\) 等于
\((f_R^2+f_R'^2)(p\cdot\omega)^2+(f_R/r)^2(1-(p\cdot\omega)^2)\)，前系数一致正，后系数至少为 \(c(R-r)^2\)。括号小于 t 的区域体积至多 \(Ct\)，取 \(t=\sqrt{D_R}\) 即得体积界。若 \(\epsilon=0\)，遗漏集测度为零，与该侧实体非空矛盾。

任取 \(\rho/2<s<R\)，令 \(r_*(\omega)\) 为射线上两闭件并的最外半径与 s 的较大者，无点时取 s。其外整段在 G。故 (3) 给
\[
 \int_{S^2}\big[(R-r_*)^3+(p\cdot\omega)^2(R-r_*)\big]\,d\mu
          \le C\epsilon .                                         \tag{4}
\]
例如若一件在 \(B_a\) 且 \(s>a\)，则除至多 \(C\epsilon/(R-s)^3\) 的方向外，另一件必在半径 \([s,R]\) 留下从无穷远可达的壁点。首件总场在所有这些点同时为零。不能把两件不同测量的逐点极值拼成一个实现。

## 2　已知一件在半径 a 内时的整环正间隙

设 \(I\subset\bar B_a,\ a<\pi\)。取 \(X_i=X_I\)。此侧必有室，否则另一件也在小球中，球第二根已矛盾。固定 \(a<s<t<\rho\)，取 \(\mathcal A=\{s<r<t\}\)。以下各量可按 a 预选。设
\[
 m=\min_{\rho\le R\le R_0,\ s\le r\le t}
             \min(f_R^2+f_R'^2,(f_R/r)^2)>0,\quad V=|\mathcal A|/(4\pi).
\]
令 M 上界 \((|U_I|^2+|\nabla U_I|^2)^{1/2}\) 于此环。若
\(b^2\ge1/2,\ D_R\le mV/8\)，由 (2) 得
\[
 |\mathcal A\setminus Q|/(4\pi)\le 2D_R/m,\qquad
 N^2\le 8M^2/m .
\]
第二式用 \(\|v\|_{H^1(\mathcal A)}\ge\sqrt{mV/2}-\sqrt{D_R}\)。记 \(\Pi\) 为保留所有角阶 \(\ell\ge2\) 的投影。由 h 是纯一次偶极，
\[
 \|\Pi u\|_{H^1(\mathcal A)}^2
 \le\|u-Nh\|_{H^1(\mathcal A)}^2
 \le 2N^2D_R+2 M^2|\mathcal A\setminus Q|/(4\pi)
 \le 20 M^2D_R/m .                                                 \tag{5}
\]
离开 Q 时真实 u 仍在整环定义，第二项正是这部分的代价。

### 同一份两相系数给出 (5) 左边的正下界

用 [两列填充 (2)](angled-1489.md) 的实二维系数 \(A_{\ell m'}, B_{\ell m'}\)、直角旋转 J、椭球 \(P_\ell,b_{\ell m'},E\)。下文 m' 仅为角模下标。可取任意正定填充乘子和使所有 \(P_\ell\succ0\) 的参数。标量版取乘子 I、
\[
 P_\ell=W_\ell I,\qquad W_\ell=\alpha-y_\ell(a)/j_\ell(a)>0,
 \qquad \alpha>1+\max(0,-\cot a).
\]
这是因为 \(\phi_\ell(a)\in(0,a]\)，\(y_\ell/j_\ell=-\cot\phi_\ell\)，见 [1488 §4](operator-1488.md)。对于标量版，\(\sum W_\ell |B_{\ell m'}|^2\le4E\)，一个可用 M 是
\[
 \sqrt2+2\sqrt{E}
 \left[\sum_{\ell\ge0}\frac{2\ell+1}{W_\ell}
 \max_{s\le r\le t}\{(1+\ell(\ell+1)/r^2)|h_\ell(r)|^2+|h_\ell'(r)|^2\}\right]^{1/2}.
                                                                    \tag{6}
\]
由球谐加法和及其切向导数平方和即得。这里 \(h_\ell=j_\ell+i y_\ell\)。E 和 (6) 都只需收敛上界。为给出可截的尾部，l 足够大时 \(j_l(a)\le a^l/(2l+1)!!\) 由交错级数得，且
\[
 (2l-1)!!\,r^{-l-1}\le |h_l(r)|\le
   e^{t^2}(2l-1)!!\,r^{-l-1}\qquad(0<r\le t).
\]
下界取 [1488 §4](operator-1488.md) 模方的最高项。模方逐项由最高项向下，第 \(j\to j-1\) 项比为 \(2j r^2/((2j-1)(l+j)(l-j+1))\le 2t^2/(l-j+1)\)，给上界。利用 \(y_l(a)<0\) 对所有充分大 l 成立，可在第一次 \(|h_l(a)|>2a^l/(2l+1)!!\) 且已验 \(y_l(a)<0\) 后按阶单调相位推广，故 \(1/W_l\le 2j_l(a)/|h_l(a)|\)。\(h'_l=l h_l/r-h_{l+1}\) 处理导数，(6) 的尾被多项式乘 \((a/s)^{2l}\) 控制。E 的尾更快。非标量版可直接利用最小本征值与 \(W_l\) 的最终可比性。

选任一有限阶集 \(L\subset\{2,3,\ldots\}\)，令 \(g_\ell=(j_\ell,y_\ell)^t\)，
\[
 C_\ell=\int_s^t \big[(r^2+\ell(\ell+1))g_\ell g_\ell^t
                              +r^2 g'_\ell (g'_\ell)^t\big]\,dr\succ0,
 \quad L_x B=(x^tB,x^t JB)^t .
\]
单位实列 x 时 \(L_x\) 正交。每项写
\(c_{\ell m'}(x)=(x^t A_{\ell m'},0)^t+L_x b_{\ell m'}\)。
对任意 \(\mu>0\) 有
\[
 \|\Pi u\|_{H^1(\mathcal A)}^2\ge
 \sum_{\ell\in L,m'} c_{\ell m'}(x)^t
 \big(C_\ell^{-1}+\mu^{-1}L_xP_\ell^{-1}L_x^t\big)^{-1}
                    c_{\ell m'}(x)-\mu E.                          \tag{7}
\]
证明是在每个角模把 \(\mu\) 倍椭球成本加到环能量，再对 \(B-b\) 无约束取极小，最后扣除一次总成本。取 \(L_xP_\ell^{-1}L_x^t\) 的上界 \(\lambda_{\min}(P_\ell)^{-1}I\) 即得到 x 的二次式，可直接用二阶矩阵最小根。也可逐 x 选乘子，再对单位圆取下确界，各约束都作用于同一个真实场。

**必能得到统一严格正数 \(\zeta\)。** 仅用标量版，取一高偶阶和一高奇阶。固定这两阶时 (7) 右端除以 \(\mu\) 在 \(\mu\downarrow0\) 一致趋于
\(\sum W_\ell|c_{\ell m'}(x)|^2-E\)。因 \(\sum_{m'}|A_{\ell m'}|^2=2\ell+1\)，偶阶在第一实轴，奇阶在第二实轴，而 \(|b_{\ell m'}|\le C_\alpha |A_{\ell m'}|/W_\ell\)，上述极限的最小值随所选相邻两阶趋无穷而趋无穷。先固定能使极限严格正的两阶，再取充分小的正 \(\mu\)。由此所得统一下界记为 \(\zeta\)，实际可用更多低阶加强。

记 \(D_R\le C_0\epsilon,\ C_0=(R_0^2+\sigma^2)/(\rho^2(\sigma^2-\rho^2))\)。于是一个显式选择为
\[
 \boxed{\quad
 \epsilon\ \ge\ \delta(a)=\min\left\{R_0^2-\rho^2,\
    (\sigma^2-\rho^2)/2,\ mV/(8C_0),\ m\zeta/(20M^2 C_0)\right\}>0 .
 \quad}                                                           \tag{8}
\]
正性不依赖有限区间程序。本稿没有对这个量作数值优化。概念上，若某一族 \(a\uparrow a_*<\pi\) 的射流上界只能推出 \(R\le\rho+o(1)\)，可统一用任一略大的 \(a'<\pi\) 代入 (8)，已足排除。

## 3　不限制内件，球帽局部反查实际两壁的位置

现在取消 \(a<\pi\)。对任一有室侧 i，由 (3) 和 Faber–Krahn 可知充分近临界时这一侧只有一室 Q，因为另一室有固定正体积。记
\[
                  T=|B_R\setminus Q|\le C\sqrt\epsilon .
\]
将 G 中共同总场向 G 外补零为 W。它的局部一阶资格可直接用两单件补零场的连续性、在 \(\partial G\) 的零值及两实相去小值截断。以下各式可恢复普通面积、体积，常数吸收归一因子。记 \(U_B\) 为半径 R 球的真实总场，\(q_R\) 为球外法向压力，\(f=\gamma W\) 为 \(S_R\) 的迹。以外球精确出射 DtN 记 \(\Lambda_R\)，则
\[
  \int_{B_R}(|\nabla W|^2-|W|^2)
      =\Re\int_{S_R}\bar f(\Lambda_R f+q_R).
\]
可先在略大球以截断后的 W 测 G 方程，再扣除自由球环的同式，故允许任意贴球。由于 W 在 \(B_R\) 内仅支于体积至多 T 的集合，Sobolev 给
\(\|W\|_2\le C T^{1/3}\|W\|_{H^1(B_R)}\)。同时有
\[
 \|f\|_{L^1(S_R)}
 \le C\int_{B_R}(|W|+|\nabla W|)
 \le C\sqrt T\,\|W\|_{H^1(B_R)} .
\]
首式可对 \(|W|\) 使用径向向量场的散度公式。导数在零集几乎处处为零。球 DtN 实部非正，\(q_R\) 一致有界，故
\[
             \|W\|_{H^1(B_R)}\le C\sqrt T,\qquad
             \|W\|_{L^1(B_R)}+\|f\|_{L^1(S_R)}\le CT .              \tag{9}
\]

取任一紧支于 \(B_{R_0+2}\setminus\bar D_i\) 的实光滑测试 \(\psi\)。因只有一个室，真实实相在此开集上等于 \(N v+x^t(\Re W,\Im W)^t\) 几乎处处。若一点在 \(\partial G\) 上，W 和本侧场都为零。以 \((\Delta+1)\psi\) 测之，v 用 (2) 换成 h，W 用 (9) 在球内丢掉，在球外换成 \(U_B\)。最后这一步的误差为
\(\int_{S_R} f(\Lambda_R\psi-\partial_r\psi)\)，用双线性互易及
\(\|\Lambda_R\psi\|_\infty\le C\|\psi\|_{C^3}\) 控制。后式可由球谐乘子 \(O(1+\ell)\) 及球面 \(H^2\) 嵌入得到。球内 h 和球外 \(U_B\) 的零迹使其余两项只剩球压力，符号相反。于是
\[
 \left|\int_{S_R}\psi\,
       \frac{x^t(\Re q_R,\Im q_R)^t-N\partial_r h}{1+N}\right|
                      \le C\sqrt\epsilon\,\|\psi\|_{C^3}.           \tag{10}
\]
该估计同时容许所选室相的质量 N 任意小或大。整个论证没有向隐藏袋套用 \(U_1=U_2\)。

(10) 中的归一压力属于以下紧参数解析族
\[
  H(\omega)=\Re(c q_R(\omega,d))+b'\cdot\omega,\qquad
  c\in\mathbb C,\quad b'\in\mathbb R^3,\qquad
               c_0\le |c|+|b'|\le C_1 .
\]
下界由 \(b^2\ge1/2\) 和 \(|f_R'(R)|\) 一致正得。此族无恒零元。事实上由球上零迹及 Wronskian，
\[
 q_R=-\frac{i}{R^2}\sum_{\ell\ge0}
       \frac{(2\ell+1)i^\ell}{h_\ell(R)}P_\ell(d\cdot\omega).
\]
由第 2 节的模方下界，级数在任意固定复角紧集正常收敛。高阶 \(-i/h_\ell(R)\) 除以模趋向正实一，因为实部 \(j_\ell(R)\) 相比负虚部趋于可忽略。偶、奇阶同时消失迫 \(c=0\)，再得 \(b'=0\)，矛盾。

故存在绝对整数 m 和正数 \(c_2\)，在任意点、任意一份 H，局部正交球坐标中至 m 阶某一导数的模至少 \(c_2\)。否则取参数、点和正交标架的收敛子列，极限函数有全零射流。若一个球面点 \(P\in S_R\) 满足 \(B_l(P)\cap\bar D_i=\varnothing\)，l 充分小，在该球内取测试，得
\[
           c_3 l^{m+2}
             \le \left|\int_{S_R}\psi H\right|,
                       \qquad \|\psi\|_{C^3}\le C l^{-3}.
\]
具体可取球面切平面图的半径 \(l/4\) 圆盘，将 H 乘面积 Jacobian，按其 m 次 Taylor 多项式中某一大系数取矩。固定单位圆盘内一个非负光滑小帽上，各至 m 次单项式的 Gram 矩阵正定，取相应对偶测试，故其余各项精确消去。缩放后的积分至少为常数乘 \(l^{j+2}\)，\(j\le m\)，余项 \(O(l^{m+3})\)。沿法向以同尺度截断延拓成所需 \(\psi\)。于是 (10) 给 \(l\le C\epsilon^{1/(2m+10)}\)。这就得到有室侧的 (1)。

若 i 侧没有室，则另一件包含于 \(\bar D_i\)。事实上对方任一在 \(X_i\) 的材料开片必属于 \(X_i\setminus\bar G\)。对另一件应用已证结果，由包含关系即得 i 侧球面距离上界。球面点不能位于任一件内部，故到闭件和到真壁的距离相同。取两个反足支撑方向给出宽度结论。特别是若一件在某一方向宽度至多 \(2\rho-\tau\)，则所有包围同测异对的球均须有 \(R^2-\rho^2\ge c\min(1,\tau^{2m+10})\)。

**边界。** (1) 不给出内接球。互不包含时可有两份体积极小而贴近整球的材料，两个差室还可借隐藏袋在空间中重叠。第 3 节的指数与常数未作数值认证。第 2 节的可计算量只在 \(a<\pi\) 的前提下使用。未获得一般固定异对矛盾。

