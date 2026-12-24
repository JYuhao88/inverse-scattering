# 第 1445 轮　由前向光学相位排除三分之二角区间内的复径向分隔页

[同一份径向表](universal-1444.md) · [多页截面](sheets-1443.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　直接用真实前向远幅

考虑任意固定原题件 \(I\subset B_A\) 的指定单束 \(p=e^{ikd\cdot X}\)，\(k>0,\ d\in S^2\)，真实总场记为 U，远幅按 \(e^{ik|X|}F(\hat X)/|X|\) 归一。记
\[
     f=F(d),\qquad \phi=\arg f\in(0,\pi).
\]
这里用光学定理 \(4\pi\Im f=k\|F\|_{L^2(S^2,dS)}^2>0\)。它来自在外域对 U 的虚通量恒等式，出射项给 \(k\|F\|^2\)，与平面波的交叉项给 \(-4\pi\Im f\)。远幅为零将使非消失的平面波在真壁上为零。

沿用[上轮](universal-1444.md)的平方根覆盖与两场 \(F_\pm\)，其中 \(F_+\) 是 U 的全纯延拓。固定 \(0<\theta<\pi\)，看下列实三维切片
\[
             X=e^{i\theta}x,\qquad r=e^{i\theta}|x|,\qquad |x|>A .
\]
这恰好同时使用各方向 \(\omega=x/|x|\) 的复径向读数 \(z=e^{i\theta}|x|\)。设一个紧集 \(K\subset\{|x|>A\}\) 的所有点在该页上满足 \(F_+=0\)，且 K 分隔 \(\bar B_A\) 与无穷远。以 G 为 \(\mathbb R^3\setminus K\) 的无界分量，\(H=\mathbb R^3\setminus G\)。下文以球的容量为其半径，即
\[
 \operatorname{cap} H=\inf_{v\in C_c^\infty(\mathbb R^3;\mathbb R),\
                    v\ge1\ {\rm near}\ H}
                   \frac1{4\pi}\int|\nabla v|^2 .
\]

**定理。** 必有
\[
 \boxed{\quad 0<\theta<\phi/3
           \quad\text{或}\quad (2\pi+\phi)/3<\theta<\pi .\quad}    \tag{1}
\]
还必须满足
\[
       \frac{\Im(e^{-3i\theta} f)}{\sin(2\theta)}
                         >\operatorname{cap} H\ \ge A .            \tag{2}
\]
因此整个闭区间 \([\phi/3,(2\pi+\phi)/3]\) 的分隔页都已排除。无需 K 是流形、可写成单值图、只有一支或是球外真实零壁本身。对两行公共页，在下半复径向平面取共轭即给另外的排除。完整球面上连续的一张半径图给出分隔。更一般地，若多页的实半径投影含有一个从闭定向曲面连续映来的像，且方向映射到球面的总度非零，就已分隔。确实沿避开该像的路径移动方向映射的中心，度数不变，而在无穷远处度数为零。

定理还允许将切片换成
\[
                   X=i\eta+e^{i\theta}x,\qquad \eta\in\mathbb R^3, \tag{3}
\]
此时要求 K 位于 \(|x|>A+|\eta|\) 并将该闭球与无穷远分隔，(2) 右端可改为 \(A+|\eta|\)。根号从 \(\eta=0\) 沿直段继续。后面统一证明。

## 二　从真实层势到复波数的全空间恒等式

记 \(\kappa=k e^{i\theta}=\alpha+i\beta\)，\(\beta>0\)，\(D=d\cdot\nabla\)。取任一包含 x 和 \(\eta\) 的实二维平面。按上轮的 u、v 坐标，(3) 的两坐标模至少为 \(|x|-|\eta|>A\)，所以整条选择路径上都是同一份实际压力，且 \(r_y^2=(X-y)\cdot(X-y)\) 对所有实源 y 不为零。在 \(G\) 及其边界的小领取
\[
  U_\theta(x)=e^{k d\cdot\eta}F_+(X,r)
      =e^{i\kappa d\cdot x}
         -e^{k d\cdot\eta}\int_{\partial I}
                        \frac{e^{ik r_y}}{4\pi r_y}\partial_\nu U(y)\,dS_y .
\]
这是 \((\Delta+\kappa^2)U_\theta=0\) 的解。令 \(s=|x|,\ \omega=x/s\)。因
\(r_y=e^{i\theta}s+\omega\cdot(i\eta-y)+O(s^{-1})\)，其出射项为
\[
 U_\theta-e^{i\kappa d\cdot x}
   =\frac{e^{i\kappa s}}s
        \left(\mathcal F_\theta(\omega)+O(s^{-1})\right),\qquad
 \mathcal F_\theta(\omega)
     =e^{-i\theta}e^{k(d-\omega)\cdot\eta}F(\omega).
\]
核提出 \(e^{i\kappa s}/s\) 后在 \(1/s=0\) 解析，可作固定阶角导和径导。特别
\(\mathcal F_\theta(d)=e^{-i\theta}f\)，没有平移因子。

令
\[
 w=1-e^{-i\kappa d\cdot x}U_\theta\quad\text{于 }G,\qquad
 w=1\quad\text{于 }H,\qquad w=u+i v .
\]
\(\partial G\subset K\) 上 U 的该延拓为零。因场在整个边界邻域光滑，补常数后 w 局部 Lipschitz，且
\[
                (\Delta+2i\kappa D)w=0\quad\text{于 }G.             \tag{4}
\]
为核实无穷端所有积分，写 \(h=1-d\cdot\omega\)。对大 s，
\[
 |w|\le C e^{-\beta s h}/s,\quad
 |\nabla w|\le C e^{-\beta s h}(s^{-2}+\sqrt h/s),\quad
 |Dw|\le C e^{-\beta s h}(s^{-2}+h/s).
\]
故 \(\nabla w\in L^2,\ |w|\,|Dw|\in L^1\)，且球上 \(\int_{|x|=s}|w|^2\,dS=O(1/s)\)，由角积分 \(2\pi\,dh\) 即得。这里无需 w 自身平方可积。

设 \(T=(\Delta+2i\kappa D)w\)，分布支于 \(\partial G\)。有
\[
                         \langle T,\chi\rangle=4\pi e^{-i\theta}f  \tag{5}
\]
对每个在 H 邻域为一的实光滑紧支截断成立。确实
\(-e^{i\kappa d\cdot x}w\) 满足
\((\Delta+\kappa^2)(-e^{i\kappa d\cdot x}w)=-e^{i\kappa d\cdot x}T\)，
在全空间等于基本解 \(e^{i\kappa |x|}/(4\pi |x|)\) 与 \(e^{i\kappa d\cdot x}T\) 的卷积。两者在远端指数衰减，差为全空间温和分布解，由 \(\kappa^2\notin[0,\infty)\) 的 Fourier 乘子即得零。卷积的前向系数为 \(\langle T,\chi\rangle/(4\pi)\)，可直接在紧支源上展开核，包括其源导数。

下面测试 T 时，可将 \(\chi\) 换成 \(\bar w\)，且与 v 的配对为零。为严格解释，先用等于一于半径 R 内、支于两倍球、梯度 \(O(1/R)\) 的截断作用在测试函数上。所得差或 v 的截断在 H 上为零，在 G 侧局部 Lipschitz。它们可在 \(H^1\) 由 G 中光滑紧支函数逼近。先按到 H 的距离截去宽 \(\epsilon\) 的领，函数值为 \(O(\epsilon)\) 抵消截断导数，外侧领体积趋零，再作光滑化即可。令 \(R\to\infty\)，额外梯度项由前述界趋零。因而没有使用 K 的边界正则性。

## 三　实虚交叉能量与角扇区

写
\[
 E_u=\int|\nabla u|^2,\quad E_v=\int|\nabla v|^2,\quad
 C_{uv}=\int\nabla u\cdot\nabla v,\quad B=\int v D u .
\]
所有积分取全空间。由无穷端界可分部，\(\int vDv=\int uDu=0\)，\(\int u Dv=-B\)。以 v 测试 T，分出实虚两行，再以 \(\bar w\) 测试 (5)，得到
\[
 E_v=2\alpha B,\qquad C_{uv}=-2\beta B,\qquad
 4\pi e^{-i\theta}f=-E_u-E_v+4\kappa B .                            \tag{6}
\]
特别 \(\theta=\pi/2\) 时 \(E_v=0\)，又 v 在无穷端消失，故 \(v=0,\ B=0\)。此时 \(\Im f=-E_u/(4\pi)<0\) 矛盾。

设 \(\alpha\ne0\)。这时 \(E_v>0\)。否则 v 恒零，由 (4) 的虚部 \(Du=0\)，在一条由 H 的最前端沿 d 伸向无穷远的射线上，u 应恒为一，违反衰减。于是
\[
 \begin{split}
 4\pi e^{-i\theta} f
     &=-E_u+E_v+2i\tan\theta\,E_v,\\
 4\pi\frac{\Im(e^{-3i\theta} f)}{\sin(2\theta)}
     &= E_u-\tan^2\theta\,E_v
       =\int |\nabla(u+\tan\theta\,v)|^2 .                         \tag{7}
 \end{split}
\]
第二行的最后一步用 \(C_{uv}=-\tan\theta\,E_v\)。此处的角倍数三来自前向远幅本身的一次缩放及实虚交叉能量的两倍角。

函数 \(u+\tan\theta\,v\) 在 H 上为一，其能量至少为 \(4\pi\operatorname{cap}H\)。严格地说，先在无穷端截断，一阶能量误差趋零，再乘 \(1+\epsilon\)，由连续性和光滑化可得容量定义中的试验函数。若取等，任意 G 内光滑紧支扰动的一阶变分为零，此函数在 G 调和。然而由 (4)
\[
              \Delta(u+\tan\theta\,v)
                         =2|\kappa|^2 Dv/\alpha .
\]
于是 \(Dv=0\)。沿每一条平行 d 的直线在 G 中的各段，v 在有限端点和无穷端都为零，故 v 恒零，矛盾。即得 (2)。

当 \(0<\theta<\pi/2\)，(7) 第一行给 \(\phi>\theta\)，第二行给 \(\sin(\phi-3\theta)>0\)。因 \(-\pi<\phi-3\theta<\pi\)，故 \(\phi>3\theta\)。当 \(\pi/2<\theta<\pi\)，同理 \(\phi<\theta\) 且 \(\sin(\phi-3\theta)<0\)，此时 \(-3\pi<\phi-3\theta<-\pi\)，故 \(\phi<3\theta-2\pi\)。证毕。

## 四　不必精确共角与单片的拓扑约束

在同一固定 I、k、d 上，取 \(a>A+|\eta|\)。存在 \(\epsilon>0\)，使如下更宽的情形也不可能。在 (3) 里允许角由点而变，要求有一个
\(\theta_0\in[\phi/3,(2\pi+\phi)/3]\)，使紧分隔集 \(K\subset\{|x|\ge a\}\) 的每一点都有某个 \(|\theta-\theta_0|<\epsilon\) 满足 \(F_+=0\) 的上述取支条件。这里要求分隔原点和无穷远，既不需要角连续，也不需要预设 K 的直径界。

确实在该闭角区间稍大一点的紧内区间上，第二节无穷端展开使 \(|w|<1/2\) 在统一大球外成立，这里 w 用尚未补常数的原公式。对每一固定 \(\theta_0\)，闭环 \(a\le|x|\le R\) 上的该片全部零点组成紧集，R 取足够大。由 (1) 它们不能分隔，故可从内侧沿路径避开零点走至 R 球外。在路径与闭环相交的紧部上该支场模有正下界，故对邻近角的所有零点仍能使用此路。对闭角区间取有限覆盖和 Lebesgue 数即得。

另有不依赖 (1) 的拓扑限制。对任一固定 \(0<\theta<\pi\)，该片零集不能围出闭包在 \(|x|>A+|\eta|\) 的非空有界开域。若有，真实延拓 \(U_\theta\) 在其边界为零，按第二节的距离截断即属该域的 \(H^1_0\)。但 \(\kappa^2\notin[0,\infty)\)，零迹能量式迫它为零，违反唯一延拓和无穷端式。

因此即使角度在 (1) 的允许区间内，也不能有两份互不相交的同相紧分隔集。设它们的无界外域为 \(G_1,G_2\)。两闭包不同，否则其公共闭包的非空边界同时属于两分隔集。于是至少一个 \(G_i\setminus\overline{G_{3-i}}\) 是非空开集。它有界，闭包离开源球，每个分量的边界都在两分隔集的并上，正是上段已排除的情形。

## 五　虚平移的实频端点

当 \(\theta=0,\ \eta\ne0\)，要求分隔集上的两行 \(F_+,F_-\) 同时为零，则这样的 K 亦不存在。事实上共轭反射给出 \(X=x+i\eta,\ x-i\eta\) 两份正号行零迹，根号都从实正根继续。以各自的 \(e^{\pm k d\cdot\eta}\) 归一后的两场在 G 解同一实频率方程、入射相同且在 \(\partial G\) 上同时为零。差是出射解，取截断后以其共轭测试，仍可用第二节的距离截断处理粗糙边界。虚通量在大球上为零，故远幅相等。于是
\[
       (e^{k(d-\omega)\cdot\eta}-e^{-k(d-\omega)\cdot\eta})
                                  F(\omega)=0\qquad(\omega\in S^2).
\]
因 \(F(d)\ne0\) 及连续性，\((d-\omega)\cdot\eta=0\) 在球面一个开片成立，不可能。

**适用边界。** 这些约束只使用固定 I 的真实单束场，无需另一件可变形。若发生在[径向表](universal-1444.md)上的额外支恰好构成上述分隔，即无法用它们支付截面矩缺额。真实公开壁本身在 \(\theta=0,\eta=0\)，不受这里的非实页结论约束。一般分歧页仍可能只覆盖部分角、以大幅变化的相角闭合或先碰 \(b=A\)，尚无理由强制出现所需分隔。原题未决。
