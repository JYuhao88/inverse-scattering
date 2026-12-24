# 第 1075 轮　任意简单腔模的有限小孔调谐与真实外部远幅

[原问题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1046 球面孔](model-1046.md) · [1074 轴向界](axis-1074.md)

**适用对象。** 以下只证明腔与外球通过小孔相接时的真实反馈。孔外重合部分为双面零迹的零厚屏，尚需转成光滑实体。可用任意实简单腔模，允许变号，不用内部面势或球对称腔。所有极限先固定整份几何、孔位和孔数，误差界无需对这些选择一致。

## 一　输入、归一化和结论

三维中设 \(\Omega\subset B_a\) 是连通有界光滑流体腔，\(S_a=\partial B_a\)。给定有限个不同点 \(y_i\in S_a\)，在各点固定邻域内 \(\Omega\) 与 \(B_a\) 相同。取腔内实 Dirichlet 归一模
\[
        -\Delta\phi=\phi,\qquad \|\phi\|_{L^2(\Omega)}=1,
        \qquad q=\partial_{\nu_\Omega}\phi .
\]
要求根 1 简单且 \(q_i=q(y_i)\ne0\)。给任意实权 \(w_i\) 满足 \(w_i/q_i>0\)，记
\[
  G=\sum_i w_i\delta_{y_i},\qquad
  \Phi=(P_1^+G)_\infty .
\]
\(P_\kappa^+\) 是球外出射 Dirichlet 解算子，远幅取 \(e^{i\kappa r}/r\) 的系数，球面二范数用单位球面的通常面积。对点质量按球外 Poisson 核及其远幅核作用，\(\Phi\ne0\)。记 \(U^B_{\kappa,d}\) 为实心球在纯束 \(e^{i\kappa d\cdot x}\) 下的真实总场，\(q^B_{\kappa,d}=\partial_rU^B_{\kappa,d}|_{S_a}\)，球的散射远幅记为 \(A^B_{\kappa,d}\)。

沿 \(y_i\) 开立体投影半径 \(\epsilon l_i\) 的圆孔，尺度 \(l_i\) 见第三节。球外与腔内都解真空 Helmholtz 方程，孔处值与法导连续，其余两侧分别取零迹。外部为原纯束加出射修正。存在实 \(\kappa=\kappa_\epsilon\to1\)（从下方），使共同孔迹 \(g_\epsilon\) 向球面补零后满足
\[
 \begin{aligned}
       g_\epsilon\,dS &\rightharpoonup
                     4\pi i\frac{\Phi(-d)}{\|\Phi\|_2^2}G,\\
       A_{\epsilon,d}-A^B_{\kappa_\epsilon,d}
             &\longrightarrow
                   4\pi i\frac{\Phi(-d)}{\|\Phi\|_2^2}\Phi .               \tag{1}
 \end{aligned}
\]
第一式为有限测度弱星且总变差一致有界，第二式在任意固定阶球面 \(C^k\) 中成立。外部场的相应差在 \(\{|x|>a\}\) 局部光滑收敛至 \(P_1^+\) 作用于第一式右端。修正远幅模为 \(4\pi|\Phi(-d)|/\|\Phi\|_2\)（二范数），出射相位为式 (1) 的正 i。没有多加共轭。所有这些收敛对实方向 d 一致，调谐本身与 d 无关。孔迹的整体标量由实验决定，不能自由指定。下面会另得未乘这个标量的归一孔迹。

## 二　取出唯一极点并比较固定球

以下 \([f,h]\) 是双线性积分或其对偶推广，能量取 \([f,\bar h]\)。全部 \(\kappa\) 在 1 附近固定小闭区间内，除 1 外避开腔谱。球外和腔内在孔处的导数均用同一径向 \(\partial_r\)。在球面取空间
\[
 \mathcal V_\epsilon=\{g\in H^{1/2}(S_a):g=0\text{ 于孔外，几乎处处}\}.
\]
同一 g 也可在 \(\partial\Omega\) 其余处补零，两种范数经固定图与截断一致可比。它恰是球面内孔紧支光滑函数的闭包。可按孔分开在平面图内缩向圆心，再磨光，平移及伸缩在 \(H^{1/2}(\mathbb R^2)\) 强连续。取整面范数，不能只取孔的内禀范数。

给定迹 g，腔内场按 Green 分解为
\[
        v_g=\frac{[q,g]}{\kappa^2-1}\phi+w_g,\quad
        w_g\perp\phi,\qquad
        (\Delta+\kappa^2)w_g=-[q,g]\phi,\quad
        w_g|_{\partial\Omega}=g .
\]
确实 \((\kappa^2-1)[v_g,\phi]=[g,q]\)。写 \(T_\kappa g=\partial_{\nu_\Omega}w_g\)，它是内 DtN 的正则部分。其算子从 \(H^{1/2}\) 到 \(H^{-1/2}\) 在 \(\kappa=1\) 也连续有界。具体地，取调和提升 \(h_g\)，再令 \(w_g=h_g-[h_g,\phi]\phi+z_g\)。则 \([h_g,\phi]=-[q,g]\)，在 \(\phi^\perp\) 用 Dirichlet 逆解
\((-\Delta-\kappa^2)z_g=\kappa^2(h_g-[h_g,\phi]\phi)\)。
由谱隙和光滑域的 \(H^2\) 估计，\(w_g-h_g\) 连续有界到 \(H^2\)，其法导给紧算子到 \(H^{-1/2}\)。\(T_\kappa\) 实且双线性对称，由非极点处的 Green 式和连续性得出。

令 \(\Lambda_\kappa=\partial_r P_\kappa^+\)，
\(B_\kappa=T_\kappa-\Lambda_\kappa\) 取孔压缩。它在两输入均支于固定小孔邻域时与
\[
               B_0^*=\Lambda_{B_a,0}^{\rm in}
                            -\Lambda_{B_a,0}^{\rm out}
\]
相差一个从 \(H^{1/2}\) 到 \(H^{-1/2}\) 的紧算子连续族，右侧为球内外 **Laplace** 算子，外解取衰减。星号只作标签。内侧，两个调和提升在固定接触片附近之差调和且同壁零迹，局部光滑边界估计给任意固定阶增益，截断在该邻域严格内部即可。外侧，\(\Lambda_\kappa\) 是双线性对称的球谐对角算子，第 n 阶符号为
\[
      \kappa\frac{(h_n^{(1)})'(\kappa a)}{h_n^{(1)}(\kappa a)}
      =-\frac{n+1}{a}
                  +\kappa\frac{h_{n-1}^{(1)}(\kappa a)}
                                  {h_n^{(1)}(\kappa a)} .
\]
大阶余项为 \(O(1/n)\)，在固定正实参数紧集上一致。可用 [DLMF 球 Bessel 递推](https://dlmf.nist.gov/10.51) 和 [1074 (3)](axis-1074.md) 的降幂估计，正则支由幂级数是阶乘小量。有限阶无实极点由 Wronskian 给出。故外侧差算子也是紧的。

\(B_0^*\) 的球谐符号为 \((2n+1)/a\)，正定控制整面 \(H^{1/2}\) 范数平方。任何支在缩孔内的范数有界序列均弱趋零，其极限只能是支于有限点的 \(L^2\) 函数。因此上述紧算子族在孔支撑上的范数为 \(o(1)\)，取参数收敛子列即得一致性。由强制性可逆，记
\[
                  A_\kappa=(B_\kappa|_{\mathcal V_\epsilon})^{-1}
                      :\mathcal V_\epsilon'\to\mathcal V_\epsilon .
\]
逆一致有界，连续依赖 \(\kappa\)，双线性对称。孔系数及逆都含 \(\epsilon\) 依赖。

## 三　每孔主项及权的指定

记 \(f_\kappa=A_\kappa q\)，先不代入真实入射。对每一份在固定孔邻域一致有界的光滑右端 p，有
\[
 \|p\|_{\mathcal V_\epsilon'}\le C\epsilon^{3/2}\|p\|_\infty,\quad
 \|A_\kappa p\|_{H^{1/2}}\le C\epsilon^{3/2}\|p\|_\infty,\quad
 \|A_\kappa p\|_1\le C\epsilon^3\|p\|_\infty .
\]
因 \(H^{1/2}(S_a)\hookrightarrow L^4\)，孔总面积 \(O(\epsilon^2)\)。特别所有测度 \(\epsilon^{-3}f_\kappa\,dS\) 总变差一致有界。

在 \(y_i\) 取立体投影逆图 \(X_i:\mathbb R^2\to S_a\setminus\{-y_i\}\)，原点映至 \(y_i\)，原点长度尺度一。设
\[
 \omega(z)=(1+|z|^2/(4a^2))^{-1},\quad
 dS_{X_i(z)}=\omega(z)^2 dz,\qquad
 |X_i(z)-X_i(x)|=\sqrt{\omega(z)\omega(x)}|z-x|.
\]
这些式子由
\(X_i(z)=\omega(z)[z+(1-|z|^2/(4a^2))y_i]\)
直接得，z 视为切平面中的向量。孔取 \(X_i(\{|z|<r_i\})\)，\(r_i=\epsilon l_i\)。

球面 \(B_0^*\) 的逆为 Newton 单层 \(S_0\)，核 \(1/(4\pi|x-y|)\)，由调和跳跃或分球谐直接得。对同孔支撑的 u,v，置 \(\tilde u(z)=\omega(z)^{1/2}u(X_i(z))\)，v 同样，则
\[
                       [B_0^*u,v]=[2|D|\tilde u,\tilde v].              \tag{2}
\]
此处 \(|D|\) 为平面 Fourier 乘子 \(|\xi|\)。先取光滑 u，写 \(u=S_0 f\)，代入距离公式后 \(\tilde u\) 是 \(\omega^{3/2}(f\circ X_i)\) 与 \(1/(4\pi|z|)\) 的平面卷积。后者乘子为 \(1/(2|\xi|)\)，可从三维 Laplace 基本解沿前两坐标 Fourier 变换求解 \((-\partial_3^2+|\xi|^2)\widehat G=\delta_0\) 得。乘回 \(2|D|\) 并配对即 (2)，半阶密度给一般情形。不同孔间 \(B_0^*\) 的块紧，因为 \(B_0^*=(-4\Delta_{S_a}+a^{-2}) S_0\) 由逐模核查，离对角为光滑核。故对缩孔的**对角**模型逐个取 (2)，其余全部误差作为 \(\mathcal V_\epsilon\) 到其对偶的算子为 \(o(1)\)。分孔可用固定截断，范数不损失。

在单位盘 \(\mathbb D\) 取平面整空间 \(H^{1/2}\) 中支于其闭包者为 \(\mathcal H\)，用范数 \([2|D|f,\bar f]^{1/2}\)。此范数控制 \(L^2\)，例如用半阶双重积分的盘内对盘外固定圆环部分，或 Fourier 低频用 \(\|\hat f\|_\infty\le\sqrt\pi\|f\|_2\) 在小频盘吸收。令 \(u_*\in\mathcal H\) 满足
\[
       [2|D|u_*,v]=\int_{\mathbb D} v,\qquad
       C_*=\int_{\mathbb D}u_*=[2|D|u_*,u_*]>0 .
\]
存在唯一且实，由强制性及常数右端非零。

在第 i 孔对 \(\tilde f_\kappa\) 使用缩放
\[
       F_i(Y)=r_i^{-1}\omega(r_iY)^{1/2} f_\kappa(X_i(r_iY)),
           \qquad |Y|<1 ,
\]
盘外补零。令单孔测试满足 \(\tilde v(r_iY)=v_0(Y)\)，\(v_0\in\mathcal H\)。由 (2)，
\(\|v\|_{H^{1/2}}\le C r_i^{1/2}\|v_0\|_{\mathcal H}\)。方程
\([B_\kappa f_\kappa,v]=[q,v]\)
的对角项为 \(r_i^2[2|D|F_i,v_0]\)，误差至多
\(o(1)O(\epsilon^{3/2}) O(r_i^{1/2})\|v_0\|_{\mathcal H}\)。右端为
\[
     r_i^2\int_{\mathbb D}\omega(r_iY)^{3/2} q(X_i(r_iY))v_0(Y)\,dY .
\]
除以 \(r_i^2\) 后用 \(l_i\) 固定正及强制性，得到 \(F_i\to q_i u_*\) 于 \(\mathcal H\)，对区间内所有 \(\kappa\) 一致。故选择
\[
             l_i=(w_i/(C_*q_i))^{1/3}>0
 \quad\Longrightarrow\quad
             \epsilon^{-3}f_\kappa\,dS\rightharpoonup G .                \tag{3}
\]
这里包括 \(q_i\) 正负不同及给定权大小差距任意大的情形，但必须先固定它们。若某个有限旋转群保持腔与孔位并保持权，则由简单模其对 \(\phi\) 的作用只能为正负号，由 \(w_i/q_i>0\) 排除负号，孔尺度逐轨道相同。更一般地，若 q 与 w 在群作用下同乘一个符号特征，孔尺度仍不变。没有几何对称时仅由孔位及权的对称性保证目标测度 G 有相应对称，不能要求不同 \(q_i\) 的孔径也相同。

## 四　恢复真实纯束和全部反馈

球外的出射解 \(P_\kappa^+ f\) 由外部 Green 公式有
\[
 (P_\kappa^+ f)_\infty(\xi)
   =\frac{1}{4\pi}\int_{S_a}
       (f\,\partial_r e^{-i\kappa\xi\cdot y}
                -e^{-i\kappa\xi\cdot y}\Lambda_\kappa f)\,dS_y
   =\frac{[f,q^B_{\kappa,-\xi}]}{4\pi}.                               \tag{4}
\]
后一式用 \(\Lambda_\kappa\) 的双线性对称性。球面核对 y、方向及正频率光滑，对固定正频率紧集有一致导数界。也可由球谐逐模看出，角阶 n 的出射解的径向因子为
\(h_n^{(1)}(\kappa r)/h_n^{(1)}(\kappa a)\)，远幅乘子为
\((-i)^{n+1}/(\kappa h_n^{(1)}(\kappa a))\)，每个都非零且大阶超指数衰减。故 (4) 对测度输入仍可定义，\(\Phi\ne0\)，否则 G 消去所有球谐，矛盾。实空间 \(r>a\) 的核同样局部光滑，因径向比值在紧子集按 \(C(a/r)^{n+1}\) 衰减，导数只损失多项式。因此当 \(\epsilon\to0,\ \kappa\to1\)，由 (3) 与连续测试函数紧族得到
\[
             \epsilon^{-3}(P_\kappa^+ f_\kappa)_\infty\to\Phi
\]
及任意固定角导数收敛。

令 \(J_\kappa=[q,A_\kappa q]\)。由 (3)
\[
          \epsilon^{-3}J_\kappa\to\sum_i q_i w_i=:b>0
\]
在固定闭频率区间内一致。其虚部有**精确**表达式
\[
       \Im J_\kappa
           =\Im[\Lambda_\kappa f_\kappa,\bar f_\kappa]
           =\kappa\|(P_\kappa^+ f_\kappa)_\infty\|_2^2>0 .               \tag{5}
\]
确实 \([B_\kappa f_\kappa,\bar f_\kappa]=\bar J_\kappa\)，而 \(T_\kappa\) 实对称，球外通量给末式。非零性由 \(q\) 在孔上非零及外域唯一性。按连续性在
\(1-\kappa^2=b\epsilon^3/2\) 和 \(1-\kappa^2=2b\epsilon^3\)
之间选实 \(\kappa_\epsilon\) 使
\(1-\kappa_\epsilon^2=\Re J_{\kappa_\epsilon}\)。
该值严格在极点一侧，以下只用这份真实有限参数。

球外总场为 \(U^B_{\kappa,d}+P_\kappa^+g\)，内场为第二节的 \(v_g\)。内外法导在每孔相等正好要求
\[
        B_\kappa g-q\frac{[q,g]}{1-\kappa^2}=q^B_{\kappa,d}
                             \quad\text{于 }\mathcal V_\epsilon' .
\]
同迹给局部 \(H^1\)，等法导给跨孔弱解。其余壁取零迹，孔缘无额外边值。反向任一这样的有限能量解由测试函数稠密性也给此式。用一次标量消元求出
\[
         g=A_\kappa q^B_{\kappa,d}
            +f_\kappa\frac{[q,A_\kappa q^B_{\kappa,d}]}
                                   {1-\kappa^2-J_\kappa}.
\]
分母由 (5) 非零。调谐后代入 (4)、(5)，用 \(A_\kappa\) 双线性对称，得
\[
 g=A_\kappa q^B_{\kappa,d}+
       \frac{4\pi i}{\kappa}\,
       \frac{(P_\kappa^+ f_\kappa)_\infty(-d)}
            {\|(P_\kappa^+ f_\kappa)_\infty\|_2^2}\ f_\kappa .           \tag{6}
\]
第一项的 \(L^1\) 范数为 \(O(\epsilon^3)\)。第二项用 (3) 的测度收敛与远幅收敛即可得到 (1)。若 \(\Phi(-d)=0\)，同样得到零修正，没有统一除以该值。若改变归一化实腔模的符号，所有权也须相应反号，(1) 不变。

**限制。** 结论保留了有限孔处的真实通量方程及 Sommerfeld 条件。它只说明开孔体系能在极限达到指定方向分布和由纯束固定的复标量。任何面向原题的反例仍须核验有限光滑实体、连通性和两个不同实现的精确同测。以上为待独立核对的纸笔证明。
