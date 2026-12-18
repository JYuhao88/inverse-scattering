# 第 116 轮　零阈值的单侧导数、两实相壁源预算与严格外包计数

[第 115 轮有向面积 §7](round-115.md) · [第 24 轮公开片重合](round-twenty-four-area.md) · [第 110 轮容量](round-110-capacity.md) · [第 100 轮窗口](round-hundred.md)

## 1　原物理坐标下的单体检验

固定一次原题实验 \(k>0,\ |d|=1\)，已知参考体 \(I\) 及其总场 \(U=P+s,\ P=e^{ikd\cdot x}\)。\(X_I=\mathbb R^3\setminus\bar I\)，\(\nu\) 从实体指向外域，\(q_I=\partial_\nu U\)。只用相对入射的两个实相
\[
  \beta=\pm\pi/4,\quad a_\beta+i b_\beta=e^{-i\beta}\bar P U,\qquad
  g_{I,\beta}=\Re(e^{-i\beta}\bar P q_I),\qquad
  E_\beta=\{x\in X_I:a_\beta<0\}.
\]
记 \(r_-=\max(-r,0)\)，下标 \(t\) 指沿 \(d\) 求导。两负区都在 \(\Re(e^{-i\beta}\bar P s)<-1/\sqrt2\) 处，故有界。对参考场计算
\[
 B_I=\sum_\beta\left(2k\int_{E_\beta}(b_\beta)_t\,dy
                   -\int_{\partial I}(g_{I,\beta})_-\,dS\right),                 \tag{1}
\]
\[
 B_I(x)=\sum_\beta\left(2k\int_{E_\beta}\frac{(b_\beta)_t(y)}{|x-y|}\,dy
         -\int_{\partial I}\frac{(g_{I,\beta})_-(y)}{|x-y|}\,dS_y
         -4\pi(a_\beta)_-(x)\right),                                           \tag{2}
\]
其中 \(a_\beta\) 向内补零。为区分总量和点值，下面把 (1) 写作 \(B_I^{\rm mass}\)。积分保留纵向导数的符号。两式均非负，(2) 在全空间连续。

**结论。** 对任意 \(n\ge1\) 个不同原题严格外包同测体 \(I\Subset O_j\)，不用它们之间有任何次序或间距，有
\[
\begin{aligned}
 B_I^{\rm mass}&\ \ge\ \sum_j\int_{\partial O_j}|q_{O_j}|\,dS
                           >4\pi n\,\operatorname{cap}(\bar I), \\
 B_I(x)&\ \ge\ \sum_j\int_{\partial O_j}\frac{|q_{O_j}(y)|}{|x-y|}\,dS_y
                 \ \ge\ 4\pi\,\#\{j:x\in\bar O_j\}.                           \tag{3}
\end{aligned}
\]
这里 \(\operatorname{cap}\) 是核 \(1/|x-y|\) 的 Newton 容量，球半径即容量。只要 \(x\) 在任一 \(O_j\) 的内部，最后一式严格。因此任一 \(B_I(x)\le4\pi\) 的 \(x\in\bar I\)，或 \(B_I^{\rm mass}\le4\pi\operatorname{cap}(\bar I)\)，都排除全部严格外包同测体。更一般地，可用
\[
 n< \frac1{4\pi}\min\left\{B_I^{\rm mass}/\operatorname{cap}(\bar I),
                       \min_{x\in\bar I} B_I(x)\right\}                        \tag{4}
\]
检验任何声称存在的非空族。所有这些常数都显式，单次计算不需未知外壁、未知绝对常数或第二束实验。任一候选的内部必须在 \(\{B_I>4\pi\}\) 包含 \(\bar I\) 的同一连通分支中。

## 2　壁的代价来自哪里

暂取任意固定 \(\cos\beta>0\)，略去下标。令 \(w=a_-\) 在实体内也取零。室外两实相满足 \(\Delta a=2k b_t,\ \Delta b=-2k a_t\)。在全空间分布意义下有分解
\[
     \Delta w=-2k1_E b_t+(g_I)_-\,dS_{\partial I}+\rho_\beta,\qquad
       \rho_\beta\ge0,\quad
       \rho_\beta(\bar I)=0,\quad
       \operatorname{supp}\rho_\beta\subset\{a=0\}.                           \tag{5}
\]
最后的支撑按补零后的 \(a\) 读，允许支撑接触壁。实外域中每张正则零面上 \(\rho_\beta=|\nabla a|\,dS\)。

先在外域用凸截断得到正测度 \(\rho_\beta=\Delta w+2k1_E b_t\)，正则零面上的值用两侧分部即得。说明补零的边界系数。令 \(s>0\) 为沿外法线的壁距，\(\chi(s/\epsilon)\) 在 \(s<\epsilon\) 为零、\(s>2\epsilon\) 为一，光滑单调。对全空间紧支光滑测试 \(\varphi\)，在外域测 \(\chi\varphi\)。因
\[
       w(p+s\nu)=s(g_I(p))_-+O(s^2)
\]
一致成立，展开 \(\int w\,\Delta(\chi\varphi)\) 后，含一次截断导数的项趋零，含二次导数的项趋于
\(-\int_{\partial I}\varphi(g_I)_-\,dS\)，用 \(\int_0^\infty t\chi''(t)\,dt=-1\)。对非负测试单调收敛，得到外域正测度到壁有限且以零质量添壁后正是 (5)。远区 \(w=0\)，故 \(\rho_\beta\) 紧支。证明不需假设壁上 \(g_I\) 的零点正则。

由 (5) 的总积分和与 \(1/|x|\) 的卷积，(1)、(2) 分别等于两测度之和的质量和 Newton 势。后者的分布等式也逐点成立。确实 (2) 右侧连续，由体势、光滑面单层的局部可积界和 \(w\) 连续即知。在中心 \(x\) 取球面平均，半径 \(\delta\) 对几乎每个正值可用，Newton 核变为 \(1/\max(\delta,|x-y|)\)。沿一列半径降到零，单调收敛即得逐点相等。

这些质量正是[第 115 轮 §7](round-115.md)的有向面积累计量在零阈值的左导数扣去已知壁项。在原坐标记
\[
 {\cal M}_I^\beta(c)=-2k^2\int_{\Re z<c}\sum_\gamma A_d(\gamma)\,d^2z,
\]
曲线按 \(a+ib=z\) 定向。对 \(c<0\)，由前轮 (14) 或直接分部，
\[
  {\cal M}_I^\beta(c)=k\int_{a<c}|\nabla a|^2
           =2k^2\int_{X_I}(c-a)_+ b_t .
\]
故
\[
     k^{-1}({\cal M}_I^\beta)'(0-)
       =2k\int_{E} b_t
       =\int_{\partial I}(g_I)_-\,dS+\rho_\beta(\mathbb R^3).                  \tag{6}
\]
左导数用有界负区内的支配收敛，不必假设零为正则值。未知壁在 \(a=0\) 层上的代价由 (6) 看见，直接令负区的体积分阈值趋零而不取导数则没有这一项。

## 3　为什么对所有严格外包者能同时求和

若 \(I\Subset O\) 同测，则 \(U=U_O\) 于整个 \(X_O\)，\(U\) 解析穿过 \(\partial O\) 且在该壁为零，\(\partial_{\nu_O}U=q_O\)。因此 (5) 给出
\[
     \rho_\beta\ \ge\ |g_{O,\beta}|\,dS_{\partial O},
       \qquad g_{O,\beta}=\Re(e^{-i\beta}\bar P q_O).
\]
在 \(g_{O,\beta}\ne0\) 处直接是正则零面，余下位置右端密度为零。

两个不同的严格外包同测体的边界不可能相切。这里它们在整壁上共享**同一**外域解析函数 \(U\)，故可去掉[第 24 轮 §2](round-twenty-four-area.md)的法向同向要求。具体地，若相切，写成同切平面上的图 \(z=f(y),g(y)\)，原点为切点。若在任意近处不同，则光滑函数
\[
      H(y)=\int_0^1 U_z(y,g(y)+t(f(y)-g(y)))\,dt
\]
在开集 \(\{f\ne g\}\) 上为零，故原点的全部导数为零。然而 \(U\) 非零的首个齐次项 \(P_m\) 调和且在切平面上为零，\(H\) 的 \(m-1\) 次项为 \(\partial_z P_m(y,0)\)，它不恒为零，否则沿法向递推得 \(P_m=0\)。所以两壁局部重合。两壁相切点集闭且由此在每张壁上开。原题两侧连通保证单壁连通，故两壁相同，体也相同。不同壁只允许横交，交集的面测度为零。

于是 \(\rho_{+\pi/4}+\rho_{-\pi/4}\) 同时支配所有这些壁上 \(|q_O|\) 的和，因为两实相正交，两个绝对值之和至少是模。若需更一般的有限角组和非负权 \(\lambda_\beta\)，可把正测度换为
\[
       \frac{\sum \lambda_\beta\rho_\beta}
       {\min_{\phi\in\mathbb R}\sum\lambda_\beta|\cos(\phi-\beta)|}
\]
只需分母正，每个所用 \(\cos\beta>0\)。这也允许按负区有界程度来选角。

## 4　真正的单束输入

记 \(V_O(x)=\int_{\partial O}|q_O(y)|/|x-y|\,dS_y\)。把物理场补零后作单层表示，实体内部和边界上均有
\[
        4\pi P(x)=\int_{\partial O}
                      e^{ik|x-y|} q_O(y)/|x-y|\,dS_y .                         \tag{7}
\]
这一步也可由补零后 \((\Delta+k^2)U_O=q_O\,dS\) 与出射唯一性直接得到。因为单束模处处为一，\(V_O\ge4\pi\) 于 \(\bar O\)，而在内部严格大于 \(4\pi\)。否则由内部调和性和强最小值原理它处处取等。三角不等式在每个内点取等，故对 \(|q_O|\,dS\) 几乎每个 \(y\)，
\(e^{ik(|x-y|-d\cdot x)}q_O(y)/|q_O(y)|=1\)
在一组可数稠密内点同时成立。连续性与对 \(x\) 求导将迫使 \((x-y)/|x-y|=d\) 在整个开体上成立，矛盾。

对 \(\bar I\) 的平衡测度积分，因 \(\bar I\Subset O\)，得到 \(\int |q_O|>4\pi\operatorname{cap}(\bar I)\)。由 §3 即得 (3)–(4)。还可用远幅再检验
\(B_I^{\rm mass}\ge 4\pi n\sup_\omega |A_I^\infty(\omega)|\)，直接逐壁用相同远幅的单层表达。


## 5　横交、相切与有界口袋

现在 \(O\) 为任一同测体，\(G\) 为公共外域无界分支。记
\[
 K=\mathbb R^3\setminus G,\quad S=\partial I\cap\bar G,\quad
 T=\partial I\setminus S,\qquad \Gamma=\partial O\cap\bar G\cap X_I .
\]
只把 \(G\) 内共同场向其余部分补零，得到
\[
  (\Delta+k^2)(1_G U)=q_I\,dS|_S+q_O\,dS|_\Gamma .                            \tag{8}
\]
这里和下文 \(U\) 自身仅向 \(\bar I\) 补零。为核对 (8)，共同场连续零迹，补零后局部 Lipschitz，弱梯度为 \(1_G\nabla U\)。在 \(X_I\) 内靠近公共边界时，光滑外侧小半球整块属于 \(G\)，按 \(O\) 的场计算即可。在 \(p\in\partial I,\ q_I(p)\ne0\) 处，沿壁距分解 \(U=s(q_I+O(s))\)，可取没有零点的连通小外领。外领内不会出现 \(\partial G\)，故全在 \(G\) 或与之无交。两种情形都给 (8)。剩下的紧集 \(Z_c=\{p\in\partial I:q_I(p)=0\}\) 用在其 \(\epsilon\) 邻域为零、\(2\epsilon\) 以外为一的 Lipschitz 截断去掉。梯度项的误差以
\(C\epsilon^{-1} O(\epsilon)\sup_{\operatorname{dist}(y,Z_c)<2\epsilon,\,y\in G}|\nabla U(y)|=o(1)\)
控制，用到光滑壁管体积与梯度连续至壁。右侧在 \(Z_c\) 无质量。这一分解无需给有界口袋的两场指定相同值。

写 \(K_k(x,y)=e^{ik|x-y|}/|x-y|\)，\(\sigma=\rho_{\pi/4}+\rho_{-\pi/4}\)。单层势之差及 \(\sigma\ge|q_O|\,dS|_\Gamma\) 给出
\[
 \left|4\pi U(x)+\int_T K_k(x,y)q_I(y)\,dS_y\right|
 =\left|\int_\Gamma K_k(x,y)q_O(y)\,dS_y\right|\le B_I(x)
 \qquad (x\in K).                                                            \tag{9}
\]
实际在取模前两边相等，因 \(4\pi(U-1_GU)=\int_\Gamma K_k q_O-\int_T K_k q_I\)。截取光滑面上有界密度的单层势仍连续。远区同样有 \(\left|\int_T e^{-ik\omega\cdot y}q_I\,dS\right|\le B_I^{\rm mass}\)。对有限个不同候选，在同一点仅对 \(x\in K_j\) 的各项求和，上界改为 \(2 B_I(x)\)；远区允许逐体选方向，上界 \(2 B_I^{\rm mass}\)。这是因为[第 24 轮 §2](round-twenty-four-area.md)给公开片同向相切时两体相同，横交部分面测度为零，故几乎处处重数至多二。

给一组怀疑同时被遮蔽的点 \(x_l\in K\) 与任意复数 \(\lambda_l\)，令 \(F(y)=\sum_l\lambda_l K_k(x_l,y)\)。消去未知 \(T\)，得
\[
 4\pi\Re\sum_l\lambda_l U(x_l)
 -\int_{\partial I}\big(\Re(F q_I)\big)_-\,dS
 \le\int |F|\,d\sigma\le\sum_l|\lambda_l| B_I(x_l).                             \tag{10}
\]
可直接给 \(F\) 加任意有限个远区指数的复线性组合，左端第一项不变，此时中间积分仍作上界，最右侧需另加各远区系数模之和乘 \(B_I^{\rm mass}\)。原因为远区两片贡献相等。特别若单点检验失败，该点对**所有**同测比较体都在无界公共外域。

## 6　去掉单个实相的假零面

记 \(\Sigma\) 为 \(X_I\) 内 \(U=0\) 且 \(\nabla U\ne0\) 的点中，零集局部为一张光滑实超曲面的部分。不要求零面闭合、连通或避开附近的奇点。令
\[
 R=|U|,\qquad j=\Im(\nabla U/U)\quad(U\ne0),\qquad
 \sigma_* =|\nabla U|\,\mathcal H^2|_\Sigma .
\]
则有全空间测度等式
\[
  2\sigma_*=(\Delta+k^2)R
       -1_{\{U\ne0\}}R|j|^2\,dx-|q_I|\,dS_{\partial I}.                         \tag{11}
\]
其中相位能量在任一紧集可积，且 \(\sigma_*\le\sigma\)。因而 (3)、(4)、(9)、(10) 可把原先总量和点势全部换成 \(\sigma_*\) 的质量及 Newton 势。测度可只从已知场的体积分和内壁积分恢复，不需事先求出复零面。比如取紧支光滑 \(\chi\) 在含 \(\bar I\) 及全部外域零点的大球上为一，
\[
 2\sigma_*(\mathbb R^3)
  =\int R(\Delta+k^2)\chi-\int_{\{U\ne0\}}\chi R|j|^2
     -\int_{\partial I}|q_I|\,dS .
\]
球的选取可用 \(\operatorname{dist}(x,\bar I)>\|q_I\|_{L^1}/(4\pi)\) 时 \(|s(x)|<1\)。点势可先对截平的核用连续逼近再单调取极限。

**证明。** 实值版见 [Sogge 与 Zelditch，命题 1 式 (4)](https://arxiv.org/pdf/1009.3573#page=2)。这里直接证明含实体补零和复相位的版本。旋转的是原场而非相对场，取 \(v_\theta=\Re(e^{-i\theta}U)\)，\(0\le\theta<\pi\)。如 (5) 对正负两部分分别分部，
\[
 (\Delta+k^2)|v_\theta|=
 |\Re(e^{-i\theta}q_I)|\,dS_{\partial I}+2\mu_\theta,
 \qquad \mu_\theta=|\nabla v_\theta|\,
 \mathcal H^2|_{\{v_\theta=0,\,\nabla v_\theta\ne0\}\cap X_I}.
\]
此处只取紧支测试，实相负区无须有界。说明临界层没有遗漏。外域紧子集内以临界零点为心的半径 \(r\) 小球上，正余项质量至多 \(C r^3\)，取两倍球内的标准截断并用 \(|v_\theta|\le C r^2\) 即得。非恒零实解析函数的零集体积为零，故以临界点为心的小球覆盖可使这些质量之和任意小。恒零实相直接给零测度。逼近内壁时沿用 §2 的单侧截断。

在 \(U\ne0\) 处局部写 \(U=R e^{i\phi}\)，则每点恰有一个模 \(\pi\) 的角使 \(v_\theta=0\)，且此时 \(|\nabla v_\theta|=R|\nabla\phi|\)。在相位坐标片上用余面积公式，得 \(\int_0^\pi\mu_\theta\,d\theta\) 限于该区就是 \(R|\nabla\phi|^2\,dx\)。单一坐标片可取相位振幅小于 \(\pi\)，对半开角区间按周期切分。角平均对紧支测试有限，由上式左端及壁项的一致有界性即知，故给出直至零层和内壁的局部可积性。

在 \(U=0\) 处，固定 \(\theta\) 的正则实零面上，另一实分量的限制实解析。取可数个连通坐标片，除非该限制在整片为零，否则共同零点只占面零测集。整片为零时恰属 \(\Sigma\)。取局部单位法向 \(n\)，写 \(q_\Sigma=n\cdot\nabla U\)，于是 \(|q_\Sigma|=|\nabla U|\)。该部分的角平均密度为
\(\int_0^\pi|\Re(e^{-i\theta}q_\Sigma)|\,d\theta=2|q_\Sigma|\)，包括某个角投影为零的情形。对左侧与内壁同样积分并除以二即 (11)。最后，在 \(\Sigma\) 上对 §2 的两个相对实相应用正则面公式，有 \(\sigma\ge\sigma_*\)。任一同测外露片上 \(\nabla U\ne0\) 时，某个实分量局部以该片为整个正则零面，所以 (9) 所需支配仍成立。

**适用限度。** (11) 对一般的复 Helmholtz 解是局部分解。单入射真正进入排除条件的是 (7) 及入射模为一。只检测 \(\sigma_*=0\) 等同于检测不存在正则共同零片，不能据此预设一般外域没有共同零片。

## 7　从单向检验到分类及本轮局限

* [室图 §§2–5](round-116-cut.md)用场非零区的分支给有向零面编号。包括横交和有界口袋，所有向参考体外突出的同测体数至多为有界室数。分组后，有限个观测方向的最优积分检验等于从指定室到无穷的最少穿越次数。这也指出了单用线性检验会在哪里停下。
* [奇弧稿](round-116-seam.md)给出禁止跨片切换的 Stokes 条件。[闭壁稿 §§1–4](round-116-walls.md)用实解析零面芽在任意奇点处作完整分类，给出从参考场到严格外包同测体总数的精确公式。若给定内体与单束场，先检查哪些室对不能作为界面，再看剩余各类是否切断内领。尚无一例来自真实物理场且计数为正，亦未证明普遍为零。
* 两个独立的复延拓检验分别涉及[全阶逃逸时的必要距离](round-116-model.md)及[反演直线的全触点方向](round-116-lines.md)。另见[正交交圈的高阶排除](round-116-cross.md)与[共轴论文推论 5.2](../../papers/coaxial/review-116.md)。

[Lean](../../InverseScattering/ChamberCut.lean)只证明有限树的首个遮蔽点、计数注入及实流的三角不等式下界。复流取实部即可用最后一项。见[完整构建及公理报告](../../experiments/devcloud/20261215T183033Z-71a4626b/run.log)。解析和几何论证为纸笔推导，做过交叉 AI 复核，未做外部同行评审。本轮不把图的精确性当成原题进展的全部依据，新增的排除还包括主稿 (3)–(4)、(9)–(11)、奇点的禁用边、横交高阶条件与全阶复接触限制。
