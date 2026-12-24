# 第 1484 轮　混合应力排掉临界返回的整二次模，弱相仅留高角逃逸

[临界分割](equality-1483.md) · [定量漏出](leak-1484.md) · [压力分配](polar-1483.md) · [真实双侧乘积](stress-285.md) · [实压与整解](product-1297.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**纸笔候选，待独立复核。** 临界实球迹放大时，主投影的压力泄漏已迫使差室强相远大于公共场。这里检查任意另一投影。仅用弱相零阶压力会留下一份可穿球面的整二次模。真实两侧可在同一片把弱相的点值压力乘主相的积分压力，从而恢复第二条 Cauchy 条件，去掉该整模。无需真实壁的图、面积、净空或相位方向一致。

## 一　对任意实方向的二选一

沿用 [定量漏出](leak-1484.md) 的单位球 B、波数 \(x\to\rho\)、\(M\to\infty\)、\(F=\|A\|_2\)、\(d=(x^2-\rho^2)_++1/L(M)\)。以 \(\xi\) 表示平面波方向，球心移到零，入射相因子取一。按 G 和各差室补零记公共场 V 和差室场 \(W_i\)。固定 \(D\ge5\)，取任意随列变化的单位实投影 \(\ell z=\Re(e^{-i\theta}z)\)，记
\[
 v=\ell V,\quad g=\|v\|_{L^2(B_D)},\quad t=\sum_i\|\ell W_i\|_2,\quad
                 \mu=(\Delta+x^2)v .
\]
存在与投影无关的 \(c>0\)。对于沿列满足
\[
                   t\le e^{c/\sqrt d}(1+g+F)                         \tag{1}
\]
的任意方向，必有
\[
\begin{split}
 &F\longrightarrow\infty,\qquad
 g+\|\mu\|_{\rm TV}=o(F),\qquad A/F\rightharpoonup0
                                      \quad\text{于 }L^2(S^2),\\
 &\big\|e^{-i\theta}A(\omega)+e^{i\theta}\overline{A(-\omega)}\big\|_{C^m(S^2)}
                                         =o(F)\quad(m\text{ 固定}),\\
 &\int_{S^2}\big||A(\omega)|^2-|A(-\omega)|^2\big|\,d\omega=o(F^2).
                                                                    \tag{2}
\end{split}
\]
特别 F 有界，或归一远幅在某个固定有限角阶保留正比例二范数，或归一强度反足不对称有正下界时，**每个**单位实投影都须违反 (1)。严格嵌套时是同一完整夹层的最小奇异值也至少 \(e^{c/\sqrt d}\)。若两侧皆活动则按合计估量，不转成各侧分别增长。

对更小的右端还有信号尺度的结论。若
\[
                    t\le e^{c/\sqrt d}(1+g),                          \tag{3}
\]
则对每个固定 \(1<D'<D\) 及非负整数 J，
\[
\begin{split}
 \|v\|_{L^2(B_{D'})}+\|\mu\|_{\rm TV}&=o(1+g),\\
 \left\|\Pi_J A-\frac{2\pi i}{x}
       [K_J(\cdot,\xi)+e^{2i\theta}K_J(\cdot,-\xi)]\right\|_2&=o(1+g).
                                                                    \tag{4}
\end{split}
\]
这里 \(K_J\) 为通常球面积下的球谐投影核。故即使未预设 a 小，在 (3) 下若 g 有界，全部实压总变差也趋零，且每个固定角段有**绝对误差**趋零的两原子公式。若 g 发散，弱相自身的质量只能逃往人工包围球的最外层。

## 二　同一球帽上恢复零值和零法导

更一般地取任意 \(s\ge1+g\)，假设 \(t\le e^{c/\sqrt d}s\)。先证对每个 \(D'<D\)，
\[
                       v/s\to0\quad\text{强于 }L^2(B_{D'}).           \tag{5}
\]
反证并取子列。另选 [定量漏出](leak-1484.md) 中的主实投影，记除以自身 \(B_D\) 二范数后所得为 u。由 [临界分割](equality-1483.md) 第一节，旋转坐标后 G 在 B 中按体积趋于 \(\{X_1>0\}\cap B\)。主投影两符号各自归一后强一阶趋于这半球内按 \(X_2\) 分开的两象限首模。故 u 在固定内缩球强一阶趋于 U。至少在一象限内，U 是下式的非零常数倍，
\[
               Y(X)=j_2(\rho |X|)\frac{X_1 X_2}{|X|^2}.
\]
球外 U 为零。在该象限取 \(p=(1,\pm1,0)/\sqrt2\)，在另一象限取 \(p'\) 取相反的第二坐标。两点处 Y 球面法导都非零。

令 \(w=v/s\)。紧支截断乘 w 可测其在 G 的方程，故 w 有局部一阶界。取弱一阶、强二范数极限 f。两点附近各有固定小球 O，满足
\[
     \sum_i |O\cap Q_i|\le C d,\qquad
     \sum_i\|\ell W_i/s\|_{L^\infty(O/2)}
                                  \le C e^{-c_0/\sqrt d}t/s.          \tag{6}
\]
第一式用漏出稿 (3)(4)。另一点不要求主相在其象限留有质量，因为做五维投影时两号已**分别**归一，二次模在两点的梯度下界同样有效。第二式为 [1007 第三节](common-1007.md) 的球层估计。取 \(c<c_0/2\)。由 \(|(\Delta+x^2)w|\le(\Delta+x^2)\sum_i|\ell W_i/s|\)，f 在两个小球内缩后都是穿过球面的光滑 Helmholtz 解。

先在 p 的小球内用公共流体的双线性流，
\[
               \operatorname{div}(w\nabla u-u\nabla w)=0 .
\]
真解中交叉以截断乘对方作测试即可。极限给 \(\operatorname{div}(f\nabla U-U\nabla f)=0\)。在球面两侧分部，得到 \(f\partial_r U_{\rm in}=0\)，故 f 在此开片为零。下标 in 在这里表示从球内取迹，径向仍向外。

再用 [285 (1)](stress-285.md)。记 \(q_w,q_u\) 是从填充体向 G 的两实法导。每个公开独占面上，w 与相应的 \(\ell W_i/s\) 是同一真场的两侧。以小球内固定正半径使用该式，得
\[
          |q_w|^2\le C\|w\|_{L^2(O/2)}
                 \|\ell W_i/s\|_{L^2(Q_i\cap (O/2))}
                 \le C e^{-c_0/(2\sqrt d)}\quad\text{于 } O/4 .
\]
这里仅需在每个公开点有可匹配的单侧梯度。四维两相单调公式在更大球用**零延拓**的两支，不要求那个半径的整球内只有一张界面。另一方面 \( |(\Delta+x^2)u|\le(\Delta+x^2)|u| \) 与固定截断给 \(\int_{\partial G\cap(O/4)}|q_u|\le C\)。因而
\[
                     \int_{\partial G\cap(O/4)}|q_u q_w|=o(1).
\]
不需壁面积有界，也未用主相压力的点态界。共同接触的零压和公开交线处理同 [1007 第一节](common-1007.md) 与 [285 第三节](stress-285.md)。

对 \(T_x(a,b)=\nabla a\otimes\nabla b+\nabla b\otimes\nabla a-
(\nabla a\cdot\nabla b-x^2ab)I\)，真实分布式为
\[
         \operatorname{div} T_x(u,w)=q_u q_w\,\nu\,dS_{\partial G},
\]
\(\nu\) 指向 G。由 u 强一阶、w 弱一阶直接得到
\(\operatorname{div}T_\rho(U,f)=0\)。在这片球面，球内 U 零迹，球外恒零，故
\[
                  T_\rho(U_{\rm in},f)\,\omega
                         =(\partial_r U_{\rm in})\,\nabla f=0 .
\]
特别 f 的法导也为零。球面 Cauchy 唯一性给 f 在小球为零，因而在整个 \(1<|X|<D\) 为零。这一步不能仅由 f 穿过球面且在球面取零替代。

## 三　避免在另一个象限遗漏极限质量

由另一点 \(p'\) 处 (6) 及已经得到的外环零值，f 在 \(p'\) 的一小球中亦零。两个开象限内部各自有齐次方程。确实，取其中任一紧支光滑测试 \(\varphi\)，用对应归一符号部 \(b_j\) 及其严格正的极限 b。则 \(\varphi b_j/b\) 是 \(H^1_0(G_j)\) 测试，强一阶趋于 \(\varphi\)。在 w 的真方程中通过极限即可。不必假定移动的 G 最终包含所取紧块。由唯一延拓，f 在两象限内为零。另一半球内 G 的体积趋零，强二范数收敛保证 f 几乎处处零。得到 (5)。由 Kato 估计配固定截断还得
\[
                           \|\mu\|_{\rm TV}=o(s).                     \tag{7}
\]

## 四　去掉人造球缘的损失和识别高角项

取 \(s=1+g+F\)。以 \(\widehat\mu(\zeta)=\int e^{-i\zeta\cdot X}d\mu(X)\) 计，写
\[
 e^{-i\theta}(\Delta+x^2)V=\mu+i\gamma,\qquad
 e^{-i\theta}A=-(\widehat\mu(x\omega)+i\widehat\gamma(x\omega))/(4\pi).
\]
由 [1297 第一节](product-1297.md) 的实层公式，有
\[
 v =\int_{S^2} e^{ix\omega\cdot X}d\Lambda(\omega)
                         -\frac{\cos(x|\cdot|)}{4\pi|\cdot|}*\mu ,
 \qquad
 \Lambda=\tfrac12(e^{-i\theta}\delta_\xi+e^{i\theta}\delta_{-\xi})
                   +\tfrac{x}{16\pi^2}\widehat\gamma(x\omega)\,d\omega .
\]
固定球中的卷积二范数为 \(o(s)\)，由 (7) 和核局部平方可积。因 \(\widehat\gamma=i(4\pi e^{-i\theta}A+\widehat\mu)\)，连续部分除以 s 后二范数一致有界。故 \(\Lambda/s\) 可取子列使原子部分弱星收敛、连续密度弱二范数收敛。相应整解在每个紧集光滑收敛，尤其包括 \(|X|=D\)。由 (5) 极限整解为零，因而极限球面测度为零，例如取原点全部导数再用球面多项式稠密性。两颗反足原子不可能由二范数密度抵消，故 \(s\to\infty\)，且 \(A/s\rightharpoonup0\)。再由整解收敛及卷积界，\(g/s\to0\)，所以 \(F/s\to1\)。这给 (2) 首行。

反足共轭与原式相加，
\[
      e^{-i\theta}A(\omega)+e^{i\theta}\overline{A(-\omega)}
                                =-\widehat\mu(x\omega)/(2\pi).
\]
由支撑固定及 (7) 得每个固定阶的强界，强度式用二范数 Cauchy–Schwarz。特别在 (1) 下不能有两列夹角正弦有固定正下界的例外方向，因为这会使 \(A/F\) 强二范数趋零。

最后取 \(s=1+g\) 及 (3)。不再假设整解的球密度除以 s 后有界。用 (5)(7) 得整解在固定小球的二范数为 \(o(s)\)，故固定小球面上的前 J 阶投影亦然。取 \(x r_0<1/2\)，逐阶除 \(4\pi i^l j_l(xr_0)\) 时对固定 J 代价一致有界。代回两颗原子即得 (4)。

**保留的缺口。** (2) 容许远幅本身发散，归一后全部固定阶消失而反足近相消。(4) 也允许高阶整波的二范数向人工球缘逃逸。若所有真实差室方向都极大，(1) 可完全没有可选方向。两类情况都尚未得到矛盾，不据此判定原题。
