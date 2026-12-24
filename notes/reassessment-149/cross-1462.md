# 第 1462 轮　材料侧交叉恒等式、单实相预算与隐藏口袋

[1461 出射能量](energy-1461.md) · [1461 定量延拓](interior-1461.md) · [1368 弱测度](two-1368.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部纸笔候选。** 固定合法 B、指定 \(k,d\) 和放置球，任意合法 A 与 B 交叠体积至少 b 正。互不包含时可用反侧公开壁压力的**一个实相**代替两单件的远幅预算 D。这里仍有一个额外量。下文说明若连这个量都不设上界，则违反传递将如何迫使两个实相同时集中。没有证明仅用趋零的两份总变差就足以传递。

## 一　读数和结论

沿用[能量稿](energy-1461.md)的记号。设 \(X_C=\mathbb R^3\setminus\overline C\)，G 为 \(X_A\cap X_B\) 的无界分支，\(Q_A=X_A\setminus\bar G\)。物理单件总场是 \(U_A,U_B\)，u 是 G 上同一指定束的出射零迹总场，v 是 \(Q_A\) 中任意 \(H^1_0\) 齐次 Dirichlet 模。场均补零。置
\[
 W=v+u-U_A,\quad L=\Delta+k^2,\quad
 LW=\mu-\lambda,\quad \mu=(LW)|_{\partial A},\quad
 m=\|\mu\|_{\rm TV},\quad T=\|W\|_{H^1(B_R)} .
\]
\(B_R\) 是固定大球，其边界与材料有共同正距。所有接缝的面源都计入 \(\mu\)。令
\[
 \begin{array}{ll}
 E_A=\partial A\cap X_B\cap\partial G,&
 H_A=(\partial A\cap X_B)\setminus\partial G,\\
 E_B=\partial B\cap X_A\cap\partial G,&
 H_B=(\partial B\cap X_A)\setminus\partial G .
 \end{array}
\]
E、H 分别是公开、隐藏的独占壁片。法向从材料指向其外域。在 \(E_B\) 上令 \(q_u=\partial_{\nu_B}u,\ q_B=\partial_{\nu_B}U_B\)，以零补到固定壁后记
\[
 \gamma=\mathbf1_{E_B}(q_u-q_B),\qquad
 c_*=\min_{\theta\in\mathbb R}
     \|\Re(e^{-i\theta}\gamma)\|_{H^{-1/2}(\partial B)}.                \tag{1}
\]
若也做 B 侧装配，\(\gamma\,dS\) 正好是该侧材料残差 \(\mu_B\) 在 \(E_B\) 上的限制，与 B 侧选用的室模无关。特意先限制、再量范数。没有用任意开集的指示函数在临界阶 Sobolev 空间上的有界乘法。该限制对每一对均有定义，见第二节及第五节。取相位可依赖该对，但在整片 \(E_B\) 上用同一相位。

写 \(s=m/(1+m)\)。对每个 \(N>0\) 取 \(\Omega_N(s)=(1+\log(1/s))^{-N}\)，零端取零。若 B 实解析，可将下面 \(\Omega_N\) 换成某个正幂 \(s^\beta\)。有
\[
 \begin{split}
  T &\le C_N\big[(1+m)\Omega_N(s)+c_*\big],\\
  \|a_G-a_A\|_{C^l(S^2)}
    &\le C_{N,l}(1+m+c_*)\Omega_N(s).                                \tag{2}
 \end{split}
\]
常数只依赖 B、固定球、b、实验和所取阶数。未用 A 的形状导数、室谱位、界面面积或两单件的远幅先验。特别地，在 \(m\to0\) 的列上，

* 若有一个实相的 \(\gamma\) 在固定壁 \(L^{4/3}\) 有界，则完整远幅差 \(a_G-a_A\) 趋零。若相应实相趋零于 \(H^{-1/2}\)，则 \(T\to0\)。另一个实相可以不设预算。
* 若 B 侧也有 \(\|\mu_B\|_{\rm TV}\to0\)，一个实相的一致 \(L^p\) 界且 \(p>4/3\) 即给 \(T\to0\)。临界 \(p=4/3\) 不直接给 T 的消失。
* 若 \(\gamma\) 处处落在同一条过零实直线上，则 \(c_*=0\)，不论这一方向的压力失配有多大。

这是 A 侧到 G 的估计。未由此把 G 的远幅替换成 B 的远幅。若交换两件，常数改为依赖 A。固定两件时两套估计分别有效。

## 二　同时共用指定入射得到的双线性恒等式

令 \(Z=u-U_B\)。两份差场 Z、W 在外球以外均出射，其双线性第二 Green 公式在无穷远的通量为零。由 [1461 第三节](energy-1461.md) 的弱配对，有
\[
                  \langle LZ,W\rangle=\langle LW,Z\rangle
                                =-\int_{\partial A}U_B\,d\mu.        \tag{3}
\]
没有取复共轭。\(Z=0\) 于 B，\(Z=-U_B\) 于 A，故 \(\lambda\) 不出现。W 在 A 内为零，故 \(LZ\) 在 \(\partial A\) 上的全部限制与 W 的配对为零。\(LZ\) 在 \(E_B\) 为 \(\gamma\,dS\)，在 \(H_B\) 为 \(-q_B\,dS\)。由此
\[
        \int_{E_B}\gamma W\,dS-\int_{H_B}q_B W\,dS
               =-\int_{E_A\cup H_A} U_B\,d\mu .                    \tag{4}
\]
上式右边在 \(\partial A\cap\overline B\) 无贡献，因为补零 \(U_B\) 连续且在那里为零。上述 Borel 限制的总变差都在局部 \(H^{-1}\)，可由 [1368 第一节](two-1368.md) 的 Kato 测度支配及固定截断得到。支于光滑 B 壁上的限制因零迹稠密性而只依赖壁迹，配合固定迹右逆属于 \(H^{-1/2}(\partial B)\)。开壁积分也可理解为该对偶。

## 三　从所有隐藏口袋一起扣除

记 \(H=(X_A\cap X_B)\setminus G\)，它是有界开集，可空且不要求有限分支。在 H 中 W 为 \(v-U_A\)，齐次。单件场 \(U_B\) 也齐次，**没有认同两份场**。有
\[
         \int_{H_B}q_B W\,dS=\int_{H_A} U_B\,d\mu,\qquad
         \int_{H_B}q_B\bar W\,dS=\int_{H_A}U_B\,d\bar\mu .           \tag{5}
\]
在 \(H_A\) 上 W 为零，向流体的法导就是 \(\mu\) 的面积密度。在 \(H_B\) 上 \(U_B\) 为零，W 跨壁齐次，因为此处整个小盒在 \(Q_A\) 内。由 H 的外法向与两件的法向相反，第二 Green 公式中 \(U_B\partial_n W-W\partial_n U_B\) 的两项分别是 \(-U_B\,d\mu\) 和 \(W q_B\,dS\)。第二式只共轭 W 那一行。

为处理任意隐藏相切及可能无限多口袋，令 \(C=\partial A\cap\partial B\)，用光滑截断 \(\eta_\epsilon\) 在距 C 不超过 \(\epsilon\) 时为零，在距离 \(3\epsilon\) 外为一，梯度至多 \(C_0/\epsilon\)。若 C 空则不用截断。截断后由局部光滑壁盒、内部盒及有限分割可对 H 作散度积分，无需逐一对口袋计数。体内误差是
\[
       \int_H \nabla\eta_\epsilon\cdot
                         (U_B\nabla W-W\nabla U_B).
\]
在支撑带上 \(|U_B|\le C_B\epsilon,\ |\nabla U_B|\le C_B\)，带体积 \(O(\epsilon)\) 因靠近固定光滑 B 壁。第一项趋零。第二项用 \(W=0\) 于 A 和光滑 A 外领的 Hardy 界，\(W/\operatorname{dist}(\cdot,\partial A)\) 在外领平方可积，而支撑带到 A 壁的距离至多 \(3\epsilon\)，故第二项亦趋零。只在每对上先取极限，不把 A 的 Hardy 常数带入 (2)。边界项由有限测度和固定壁二范数迹取极限，即得 (5)。

代入 (4)，得到直接涉及公开片的约束
\[
                  \boxed{\int_{E_B}\gamma W\,dS
                                 =-\int_{E_A}U_B\,d\mu.}            \tag{6}
\]
等号两端只需另外一侧的真实单件解及公开壁误差。在 \(E_B\) 上 \(W=-U_A\)，故 (6) 也可写成
\(\int_{E_B}(q_u-q_B)U_A\,dS=\int_{E_A}U_B\,d\mu\)。
只要 \(\mu\) 在公开片上的限制为零，这个**双线性**量就是零。它没有给出能量所需的共轭等式。

## 四　去掉较强的实相

记 \(J=\int_{E_B}\gamma W\,dS,\ C_1=\int_{E_B}\gamma\bar W\,dS\)。则
\[
     C_1=2e^{i\theta}\int_{E_B}\Re(e^{-i\theta}\gamma)\bar W\,dS
                        -e^{2i\theta}\bar J .
\]
由 (6) 和固定 B 的迹估计，\(|C_1|\le C(c_*T+m)\)。另一方面 [能量稿 (4)](energy-1461.md) 给
\[
 {\cal E}(W)=-\Re\int_{E_B} q_u\bar W\,dS
   =-\Re\left(\int_{\partial B}q_B\bar W\,dS
                 -\int_{H_A}U_B\,d\bar\mu+C_1\right).
\]
这里在 \(\partial B\cap\overline A\) 上 W 的迹为零，第二节的测度配对也适用于 \(Lu\)。由上式及 [能量稿 (3)](energy-1461.md)，以 \(P=m+T,\ r=m/P\) 记，有
\[
 |{\cal E}(W)|\le C(P\omega(r)+c_*T),\qquad
 T^2\le C(P^2\omega(r)^2+P\omega(r)+c_*T).                           \tag{7}
\]
其中 \(\omega\) 可取任意对数负幂，解析 B 可取 \(r^\alpha,\ 0<\alpha<1\)。第二式由球面出射 DtN 实部非正、有限体积读数吸收负项得到。已将 \(m\le C P\omega(r)\) 吸收。若 \(m=0\)，[定量稿 (7)](interior-1461.md) 直接给 W 零。

为核对常数，设 \(m>0\)。若 \(T\le\sqrt{s}(1+m)\)，(2) 两行直接由 T 及固定外球表示成立，必要时取 \(\beta\le1/2\)。否则 \(P\le2T,\ r\le\sqrt s\)。当 s 充分小，(7) 的二次项吸收后 \(T\le C(\omega(\sqrt s)+c_*)\)。再以 \(P\le2T\) 用能量稿 (3) 的远幅行即得 (2)。若 s 不小，或 \(r\) 离零有正下界而 \(P\le C m\)，或 \(r\) 足够小可直接吸收，得 \(T\le C(1+m+c_*)\)。这完成 (2)。对解析 B 可先以零阶远幅确定正指数，再对独立的有限阶方向导数用空间解析估计，或分别按 l 选取正指数。对固定 l 足够。

## 五　只读两侧总变差时，失控必须出现在哪里

令 \(m_B=\|\mu_B\|_{\rm TV}\)，只要给定某一份 B 侧装配就有 \(\|\gamma\|_1\le m_B\)。固定壁的二维 Sobolev 迹嵌入给
\[
 c_*\le C\min_\theta\|\gamma_\theta\|_{L^{4/3}(\partial B)},\qquad
 \|\gamma_\theta\|_{4/3}
           \le m_B^{3/4}\|\gamma_\theta\|_\infty^{1/4},\qquad
 \gamma_\theta=\Re(e^{-i\theta}\gamma).                              \tag{8}
\]
特别地，若 \(m\to0\) 且 \(T\ge e>0\)，由 (2) 第一行可得对**每个**实相
\[
                   \|\gamma_\theta\|_\infty
                           \ge c\, T^4/m_B^3                         \tag{9}
\]
于充分晚项成立。\(m_B=0\) 时这种序列已经由 (2) 排除。

给出物理场的局部代价。写 \(D_h=\{x\in X_B:0<\operatorname{dist}(x,\partial B)<h\}\)，\(u_\theta=\Re(e^{-i\theta}u)\)。对 \(0<h\le h_0(B,k)\)，
\[
             \|(\partial_{\nu_B}u_\theta)|_{E_B}\|_\infty
                       \le C h^{-5/2}\|u_\theta\|_{L^2(D_{2h}\cap G)}. \tag{10}
\]
确实 \(|u_\theta|\) 补零后满足 \(L|u_\theta|\ge0\) 于全空间，见 [1368 第一节](two-1368.md)。四维次调和提升 \(e^{kx_4}|u_\theta|\) 的局部次均值给 \(D_h\) 内上界 \(S=C h^{-3/2}\|u_\theta\|_{L^2(D_{2h}\cap G)}\)。球越过 B 进入材料只见零值。记 \(t=\operatorname{dist}(x,\partial B)\)，在整个平滑外领 \(D_h\) 比较
\[
                         S(2t/h-t^2/h^2).
\]
其 L 像非正，因 \(-2/h^2\) 控制 \(\Delta t\) 项和 \(k^2\) 项。两端的迹给上界，小 h 时外领的第一 Dirichlet 根大于 \(k^2\)，以正部测试或法线 Poincaré 即得比较。逐个在公开壁点取法向差商得 (10)。这个证明不需 A 的曲率半径或 G 的统一壁图。也给出每一对的 \(\gamma\) 为有界密度，不表示沿列有共同上界。

所以若 \(m,m_B\to0,\ T\ge e>0\)，则对所有晚项、所有实相和上述任意 h，
\[
                 \|u_\theta\|_{L^2(D_{2h}\cap G)}
                             \ge c h^{5/2}T^4/m_B^3 .               \tag{11}
\]
B 的真压力有界，故在 (9) 中可扣去它。此结论排除了任何只有一份实相失控、另一实相在某固定领有界的失效机制。若更有 \(\|a_G-a_A\|_2\ge e>0\)，则由 (2) 第二行，在光滑情形 \(c_*\) 及 T 都必须超过 \([1+\log(1/m)]^N\) 的任意固定次幂量级，其中对 T 直接使用 [能量稿 (3)](energy-1461.md) 的 \(P\omega(m/P)\) 上界和 \(T\ge c e\) 即可。解析 B 时至少为正幂发散。

仅从抽象面测度的总变差不能得到临界负阶控制。例如在固定光滑图内取实非负光滑小团 \(\epsilon^{-3/2}g(x/\epsilon)\)，其一范数为 \(O(\sqrt\epsilon)\)，而用 \(\epsilon^{-1/2}g(x/\epsilon)\) 测试，后一族的 \(H^{1/2}\) 范数由缩放有界，配对不趋零。取两块固定相离小图分别放实部和虚部，对每一实相至少一片仍有固定下界。此为范数反查，没有证明这种集中可由真实散射压力实现。

## 六　未判定的步骤

任意同测 X 对在真实室取模时同时有 \(m=0,\gamma=0,W=0\)。本稿没有排除这样的固定对。另一方面，只要求两侧 m 小而不预算 D 时，尚未排除两个实相在同一固定外领都形成巨大场。不能由 [1075 的单件候选](cyclic-1075.md) 推出这件事可以发生，该例没有同时给出一个固定比较壁及两份趋零的材料误差。
