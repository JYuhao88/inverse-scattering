# 第 251 轮　按静电势分格，改进单束场差的容量指数

[第 250 轮的记号与静电估计](saturation-250.md) · [有限阶依据](exceptional-249.md) · [通量估计](flux-251.md)

## 1　结论

沿用第 250 轮的固定光滑体 \(B\)、壁 \(\Gamma\)、固定大球 \(D\) 和任意真实声软体 \(I\)。各场在自身实体内补零。令
\[
 \begin{gathered}
 C=\bar B\cup\bar I,\quad
 h=\delta+\operatorname{cap}(\bar I\setminus N_\delta(\Gamma)),\quad
 D_*=(\operatorname{cap}B-\operatorname{cap}I)_++h,\\
 w=p_C-p_I,\qquad g=\operatorname{Tr}_\Gamma w=1-p_I|_\Gamma,\qquad
 e=U_I-U_B,\qquad q=\partial_\nu U_B .
 \end{gathered}
\]
波数取固定正紧集，方向任意。令 \(n\ge0\) 为 \(q\) 在所有壁点的切向消失阶的一致上界，零阶计入。其存在性见下节。若 \(h\) 充分小，则
\[
          D_*\ge 2h\quad\Longrightarrow\quad
          \boxed{\ D_*^{\,1+n}\le C_0\|e\|_{H^1(D)}^2\ }.           \tag{1}
\]
本步不使用内非共振性。只估计补零场差，另由通量稿处理远幅。证明中 \(\lesssim\) 的常数与 \(I,\delta\) 无关。

由第 250 轮 (2)、齐次 Sobolev 不等式与迹定理，
\[
 \|w\|_{H^1(D)}^2+\|g\|_{H^{1/2}(\Gamma)}^2\lesssim D_*,
 \qquad g\ge0,\qquad
                   cD_*\le\int_\Gamma g\,dS\le C_1 D_* .           \tag{2}
\]
确实，记 \(-\Delta p_B=\rho\,dS_\Gamma\)。下界由
\(\int_\Gamma \rho g=\operatorname{cap}B-\int p_B\,d(-\Delta p_I)\ge D_*-h\)
及 \(\max\rho<\infty\) 得到。上界用 \(\min\rho>0\) 及
\[
 2\int_\Gamma \rho g
 =\|\nabla(p_B-p_I)\|_2^2+\operatorname{cap}B-\operatorname{cap}I
 \lesssim D_* .
\]
以下要构造一个在 \(I\) 内为零的测试，能量为 \(O(D_*)\)，在壁上按 \(q\) 的局部符号收集 \(g\) 的固定比例。

## 2　方格内的有限阶估计

单束总场不恒零。若某点 \(q\) 全阶平坦，则由[第 249 轮 §2 的边界有限阶论证](exceptional-249.md)对任一非零实列得到矛盾。仅此步不需要任何非解析点。固定光滑壁的正问题随波数和方向在各光滑范数下连续，故由紧性有统一的 \(n\)。可取有限组嵌套平面坐标方图 \(U'\Subset U\)，在相应参数邻域中每图有固定 \(|\alpha|=1\)、整数 \(0\le l\le n\) 和方向，使
\[
          f=\Re(\alpha q),\qquad \partial_v^l f\ge c_0>0
                        \quad\text{在 }U .                          \tag{3}
\]
正阶时可让 \(v\) 在一小簇单位方向内变化，零阶即 \(f\ge c_0\)。每组参数的适用小图覆盖整壁。由 (2) 可选一图使 \(\int_{U'}g\ge c_1D_*\)，图上积分用平面面积，光滑面元的权重上下有正界。沿用 \(g\) 表示拉回的函数。若 \(l=0\)，以 \(\alpha w\) 乘支于该图法管、在小图恒一的非负光滑截断，直接由 §4 的配对得 \(D_*\lesssim\|e\|_{H^1(D)}^2\)，故以下设 \(l\ge1\)。

取足够小的固定 \(r_0<1\)。对 \(U\) 内边长 \(r\le r_0\) 的任一正方格 \(Q\) 有
\[
 H_Q=\sup_Q |f|\gtrsim r^l,\qquad
                         \sup_Q|\nabla f|\lesssim H_Q/r.           \tag{4}
\]
第一式在格心过一条长 \(r\) 的 \(v\) 向线段，使用等距 \(l\) 阶差分及 (3)。第二式将格心 \(l\) 阶 Taylor 多项式缩放到单位格，使用有限维范数等价。函数和梯度余项分别为 \(O(r^{l+1})\)、\(O(r^l)\)，由第一式吸收。因而在格内有半径 \(\gtrsim r\) 的子盘，离格边 \(\gtrsim r\)，其中 \(f\) 同号且 \(|f|\ge H_Q/2\)。可从最大模点向格内移动小的固定比例再取盘。

**变号或相对起伏大的小格只占条带量级的面积。** 固定边长 \(R\le r_0\)，称 \(\operatorname{osc}_Q f\ge H_Q/2\) 的格为坏格。对任意不交格族，这些坏格的面积之和为 \(O(R)\)。

证明时在 (3) 允许的方向内取 \(l+1\) 个互不平行的 \(v\)。对 \(1\le j\le l\)，这些方向上的 \(j\) 阶导数控制所有同阶偏导，由二元齐次多项式插值即可。坏格中任一点 \(x\) 作 Taylor 展开至 \(l\) 阶，常数项不影响振幅，\(O(R^{l+1})\) 余项由 (4) 吸收。于是至少有一个 \(j,v\) 使
\[
                    |f(x)|\le C_2 R^j |\partial_v^j f(x)|.         \tag{5}
\]
固定 \(v\) 作平行截线。在每条图内线段，\(f,\partial_v f\) 合计至多 \(2l-1\) 个零点，由 (3) 和 Rolle 定理得到。若 \(x\) 离这些零点与线段两端都大于 \(M R\)，可从 \(x\) 朝 \(|f|\) 递减方向取长 \(M R\) 的段。段上最大模为 \(|f(x)|\)。沿线按 (4) 的差分和多项式估计，在端点有
\[
               |\partial_v^j f(x)|\le C_3 (M R)^{-j}|f(x)|.
\]
先固定足够大的 \(M\)，再取 \(R\) 足够小，使一维 Taylor 估计适用。上式与 (5) 矛盾。因此 (5) 所涉点在每条截线上总长度 \(O(R)\)。对有限个 \(j,v\) 用 Fubini 得坏格面积界。

## 3　按质量停止细分

取大常数 \(K\) 和小常数 \(\epsilon>0\)，稍后固定。最细格边长 \(R\) 取 \(r_0\) 的二进细分，满足
\[
             \tfrac12\epsilon\sqrt{D_*}< R\le\epsilon\sqrt{D_*}.
\]
因 \(D_*\) 一致有界，可使 \(R\) 满足 §2 所需小量。平移整套网格，取所有与 \(U'\) 相交的边长 \(r_0\) 的根格，事先令 \(r_0\) 足够小使其闭包均落在 \(U\) 内。固定小 \(\lambda>0\)，选平移使下述最细网格边带的 \(g\) 质量小于 \(c_1D_*/4\)
\[
       \{x\in U:\operatorname{dist}(x,\text{最细格边})<\lambda R\}.
\]
确实，在一个根格周期内均匀平移，每点落入边带的概率至多 \(4\lambda\)，再用 (2)。这里用完整最细网格，尚未决定哪些格提前停止。

逐格四等分，第一次遇到 \(\int_Q g\ge K r_Q^3\) 或 \(r_Q=R\) 就停止，\(r_Q\) 为当前边长。取 \(K\) 大到根格均未达质量门槛。对所有终格有
\[
 \int_Q g\le8K r_Q^3,\qquad
 \sum_{r_Q>R}r_Q^3\lesssim D_*/K,\qquad
 \sum_{\substack{r_Q=R\\Q\ {\rm 坏}}} r_Q^3\lesssim R^2.           \tag{6}
\]
第一项由父格未停，第二项由不交和 (2)，第三项由 §2。

对 \(r_Q>R\) 的格及最细坏格，在 (4) 的子盘内取非负光滑截断 \(\eta_Q\le1\)，在同心半盘为一。对其余最细格，\(f\) 在全格同号且 \(|f|\ge H_Q/2\)，取 \(\eta_Q\) 支于格内，离边至少 \(\lambda R\) 处恒一。所有截断都满足 \(|\nabla\eta_Q|\lesssim_\lambda r_Q^{-1}\)。以下证明
\[
                        \sum_Q\int_Q \eta_Q g\gtrsim D_* .         \tag{7}
\]
最细好格至多损失上述边带质量。其余格记 \(g_Q\) 为平均值，由
\[
   \|g-g_Q\|_{L^2(Q)}^2\lesssim r_Q [g]_{H^{1/2}(Q)}^2
\]
可得 \(\int_Q\eta_Qg\ge c_2\int_Qg-C_4r_Q^{3/2}[g]_{H^{1/2}(Q)}\)，因半盘有固定面积比例。所用不等式由平方差双积分除以 \(2|Q|\)，再用两点距离至多 \(\sqrt2r_Q\) 直接得到。不交格的半范数平方之和至多全图半范数平方。故由 (2)、(6) 和 Cauchy 不等式，总误差至多
\[
             C_5\sqrt{D_*}\,(D_*/K+R^2)^{1/2}
                 \le C_5(K^{-1/2}+\epsilon)D_* .
\]
先取 \(K\) 大，再取 \(\epsilon\) 小，相对 \(c_1c_2D_*\) 吸收，得到 (7)。

## 4　一次真实壁测试

在法线坐标 \((x,t)\) 中，取 \(\zeta\in C_c^\infty((-1,1))\)，\(\zeta(0)=1\)。令 \(\sigma_Q\) 为 \(\eta_Q\) 支撑上 \(f\) 的符号，取
\[
       \phi=\alpha w\sum_Q\sigma_Q\eta_Q(x)\zeta(t/r_Q)
\]
于图的法管内，其余处取零。可令 \(r_0\) 小到这些法柱均在固定光滑法管内且紧含于 \(D\)。各柱 \(Z_Q=Q\times(-r_Q,r_Q)\) 内部不交。由一维法线积分，
\[
 r_Q^{-2}\int_{Z_Q} |w|^2
      \lesssim \int_{Z_Q}|\nabla w|^2+r_Q^{-1}\int_Q g^2 .
\]
最后一项以同一局部半范数和 (6) 估计，
\[
 r_Q^{-1}\int_Q g^2\lesssim [g]_{H^{1/2}(Q)}^2+
       r_Q^{-3}\left(\int_Qg\right)^2
       \lesssim [g]_{H^{1/2}(Q)}^2+K\int_Qg .
\]
结合 (2) 得 \(\|\phi\|_{H^1_0(D)}^2\lesssim D_*\)。关键是大质量处允许柱宽超过 \(R\)，从而没有统一窄截断的额外损失。

由于 \(w=0\) 在 \(I\) 内，测试在真实壁上迹为零。用复双线性配对和各自补零方程，
\[
  C_6\|e\|_{H^1(D)}\sqrt{D_*}
  \ \ge\ -\Re\langle(\Delta+k^2)e,\phi\rangle
  = \sum_Q\int_Q |f|\,\eta_Qg\,dS
  \ \gtrsim\ R^nD_* .
\]
最后一步由 (4)、\(r_Q\ge R\)、\(l\le n\) 及 (7)。代入 \(R\asymp\sqrt{D_*}\) 即得 (1)。这是固定壁的纸笔估计，未声称指数最优。
