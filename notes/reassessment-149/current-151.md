# 第 151 轮补证　用平移导数的流辨认隐藏势

[截面负指数](phase-cut-151.md)对 R133 的非负势不敏感。以下先给一个会区分它的真空恒等式，再说明只读外侧为什么仍无效。[第 119 轮](../audit-20261212/round-119.md)使用原场 \(J\) 的旋度，这里还用导数场自己的流。全程只对同一束的总场取空间导数。

## 1　五个实方向的局部检验

设在连通开域中 \((\Delta+k^2-V)U=0\)，实 \(C^1\) 势，解足够光滑。记
\[
 J=\Im(\bar U\nabla U),\quad
 J_e=\Im(\overline{\partial_e U}\nabla\partial_e U),\quad
 T=\sum_{j=1}^3 J_{e_j}
\]
最后的基正交规范。对每个固定实方向，
\[
           \operatorname{div} J_e=-(e\cdot\nabla V)(e\cdot J).       \tag{1}
\]
直接微分方程后取虚部即可。故在真空所有这些流均守恒。在任一 \(J\ne0\) 的点，要从守恒推出 \(\nabla V=0\)，只需预选任意五个每三根都线性独立的方向，例如 \((1,s,s^2)\) 归一化，\(s=0,1,2,3,4\)。否则五根均在两个过原点的平面并中，不可能。对这种逐点乘积判别，四根总能分两对并各取垂面法向，代数上不能保证。

若该实际场的两实相在每个非空开集独立，则 \(J\ne0\) 稠密，否则在某个非零小球上相位恒定。连续性给出五流同时守恒蕴含势恒定。有共用真空领时常数只能为零。对光滑实局部势外散射、连通流体和行波加出射渐近，所需独立性由实标量方程的弱唯一延拓及远区振荡给出。特别是发生非平凡过渡的 [R133](../audit-20261212/round-133-window.md) 型光滑势，至少一个预定方向在某开球中会失败。该论证不涵盖改变主系数或非局部积分势。

## 2　边壁和相位耦合

任一光滑 Dirichlet 壁上 \(\partial_\nu^2 U=-(\operatorname{div}\nu)\partial_\nu U\)。取常正交标架在一点分解成法向和两个切向，由切导为零得
\(T\cdot\nu=\Im(\overline{\partial_\nu U}\partial_\nu^2 U)=0\)。
单个 \(J_e\) 未必有此性质，故不能逐个跨真壁补零。置 \(U=u+iv\)，\(C=\nabla u\times\nabla v,\ R=|U|\)，以及全域光滑的 \(\alpha_t=J/(R^2+t^2),\ t>0\)。有
\[
 \operatorname{curl}J=2C,\quad
 \operatorname{curl}\alpha_t=\frac{2t^2 C}{(R^2+t^2)^2},\quad
 \operatorname{curl} C=(k^2-V)J-T .
\]
第二式用 \(\nabla R^2\times J=2R^2 C\)，第三式用 \(\operatorname{div}J=0\) 和 \(\Delta J=2(V-k^2)J+2T\)。故在任意有界光滑流体窗 \(L\)，外法向为 \(\nu\)，
\[
 \begin{split}
 &\int_L(k^2J-T)\cdot\alpha_t
 -\int_{\partial L}(\nu\times C)\cdot\alpha_t
 -2t^2\int_L\frac{|C|^2}{(R^2+t^2)^2}\\
 &\hspace{32mm}=\int_L V\frac{|J|^2}{R^2+t^2}.                      \tag{2}
 \end{split}
\]
这是旋度分部积分，真壁边项为零。截面边项只需值、法导和切向一阶数据。真空右边严格为零。若 \(V\ge0\) 且在某开集为正，满足 §1 的独立性时右边对每个 \(t>0\) 严格为正。因而这条**等式**确实能区分 [R133](../audit-20261212/round-133-window.md)。没有令 \(t\to0\) 或把高阶涡线当作正则曲线。

## 3　单平面波在此多给一个严格符号

对任何真实非空声软体，\(C\) 不可能在外域任何非空开集恒零。否则实解析性给全外域为零。远区将
\(\nabla U=ik d e^{ikd\cdot x}+ik\omega e^{ikr}A(\omega)/r+O(r^{-2})\)
代入 \(C=(2i)^{-1}\nabla\bar U\times\nabla U\)，得到
\[
 C(r\omega)=\frac{k^2}r(d\times\omega)
       \Im\!\left(e^{ikr(1-d\cdot\omega)}A(\omega)\right)+O(r^{-2}).
\]
导数余项由紧壁层势在远区直接微分给出。存在 \(\omega\ne\pm d\) 使 \(A(\omega)\ne0\)，否则连续性、Rellich 和行波不消失矛盾。沿这一射线取使虚部达模的半径列即可反证。

因此若真实严格嵌套同测，取整个夹层 \(L\)，(2) 成为对所有 \(t>0\) 的恒等式及严格上界
\[
       \int_L \frac{T\cdot J}{R^2+t^2}
       =k^2\int_L\frac{|J|^2}{R^2+t^2}
            -2t^2\int_L\frac{|C|^2}{(R^2+t^2)^2}
       < k^2\int_L\frac{|J|^2}{R^2+t^2}.                           \tag{3}
\]
“严格”指最后的不等号，未断言左边为正。对 X 的单个差室，只要分片光滑 Lipschitz 且实际场光滑至各片，同样可用，真壁和公开零片均无边项。没有在口袋里交换两场。令 \(t\to\infty\) 并乘 \(t^2\)，也给 \(\int_L (k^2J-T)\cdot J=2\int_L|C|^2>0\)。抽象实驻波、R143 纯虚夹层均无法给这份严格性。

## 4　何处仍然循环

(1) 与 (2) 需要窗内导数信息。若只用 \(\operatorname{div}T=0\) 和壁上法通量为零，则在局部势模型中
\(\operatorname{div}(T+VJ)=0\)，该修正流在真空领与 \(T\) 完全相同。在 (2) 左边也可用 \(T+VJ\) 吸收右侧。故仅从另一个真空领积分返回，得不到辨认真空的体项。一般外件物理场不得向内跨过未知源继续而不验证分支。同样，纯真空夹层中的任意两实模已满足 (1)–(2) 的局部 PDE 关系，排掉介质并不排掉真双壁。

**下一步检验。** 取 \((\partial_e-ik e\cdot d)U\)，这三个平移校正场在无穷远全出射。其在两壁的值均为 \((e\cdot\nu)\partial_\nu U\)。要尝试在固定 N 或 X 上不用已匹配的内场信息就控制 (3) 中 \(T\cdot J\) 的带权体积项。先测试去权的三方向总通量是否只给旧的动量式，若是则弃掉去权版本。

## 5　先做去重，再保留相位与模长分辨率

去权试验可以直接结案。上节三个校正场的远幅分别为 \(ik(\omega_j-d_j)A\)。令真壁朝流体的法向为 \(n\)，总场法导为 \(q\)。三个通量相加，切向项由 \(\sum n_j(e_j-n_j n)=0\) 消去，得到
\[
        -k\int_{\partial D}(d\cdot n)|q|^2
             =k^3\int_{S^2}|\omega-d|^2 |A(\omega)|^2\,dS.
\]
保留矩阵的各项也已包含在[第 78 轮的联合 Gram 公式](../audit-20261212/round-seventy-eight-gram.md)。不计作新结论。

保留权则有一组更精确的窗内等式。取同测反设下任一完整差室 \(L\)，\(s=|U|^2\)，\(p=J/s\) 于 \(s>0\)。对任意正的正则值 \(\ell\) 及任意实光滑周期函数 \(a\)，
\[
 \int_{\{s>\ell\}\cap L}a(\theta)(k^2J-T)\cdot p\,dx
       =2\int_{\{s=\ell\}\cap L}a(\theta)
             \frac{|C|^2}{|\nabla s|}\,dS .                          \tag{4}
\]
零壁使超水平集紧含于室内，不需要隐蔽边界的曲率或跨口袋的单值相位。在其上 \(\operatorname{curl}(a(\theta)p)=0\)，取 \(\nu=-\nabla s/|\nabla s|\)，
\((\nu\times C)\cdot p=C\cdot(\nabla s\times p)/|\nabla s|=2|C|^2/|\nabla s|\)。由旋度分部积分即得。允许光滑实势时右边另加 \(\int_{s>\ell}a V|J|^2/s\)。

对 \(a\ge0\) 非恒零，真空 (4) 的右边对正测的一组 \(\ell\) 严格为正。事实上在整个零壁室对 \(\operatorname{div}J=0\) 用[截断论证](phase-cut-151.md)得到角能量为正倍均匀测度，故某非零开片上 \(a(\theta)>0\)。由 §3 实解析性，开片内可取 \(C\ne0\)，因而 \(\nabla s\ne0\)，对应一段高度并避开 Sard 零测临界值。这里不要求每个水平面都看到每个相位。

再对 \(t>0\) 取 \(g(s)=1/(s+t^2)\)。用 \(a(\theta)g(s)J\) 作测试，\(a\) 的梯度项同 \(J\) 平行，故
\[
 \int_L a(\theta)\frac{(k^2J-T)\cdot J}{s+t^2}
       =2t^2\int_L a(\theta)\frac{|C|^2}{(s+t^2)^2}>0                \tag{5}
\]
对上述每个非负非零 \(a\) 成立。测试在零点补零是 Lipschitz 复合，也可先在 \(R\le\epsilon\) 切掉，切断导数与 \(J\) 相乘有一致可积界。式 (5) 因此避开涡线奇异极限。它给带符号体积项逐角的约束，不给 \((k^2J-T)\cdot J\) 逐点非负。

**下轮首检。** 在 (4) 的等模面上有 \(|C|^2=|\nabla s|^2|\nabla_{\rm tan}\theta|^2/4\)。研究两端的切向相位能量能否单靠同一真实行波的 Cauchy 数据给出相反上界，先查特殊介质中多出的体项是否可以任意小。若只在已知整室解上重新积分 (4)，将循环。
