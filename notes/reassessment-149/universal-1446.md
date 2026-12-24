# 第 1446 轮　真实光学通量对变相角复零面的约束

[定角结论](universal-1445.md) · [三维取支](universal-1444.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　目标与记号

固定任意原题件 I，\(\bar I\subset\bar B_A\)，波数 \(k>0\)，真实单束 \(p=e^{ikd\cdot X}\)，实单位方向 d。取真实总场 U 的全纯延拓
\[
 F_+(X,r)=p(X)-\int_{\partial I}\frac{e^{ik r_y}}{4\pi r_y}\,dQ(y),
 \qquad dQ=\partial_\nu U\,dS,\qquad M=\|Q\|_{\rm TV}/(4\pi).
\]
沿用[三维取支](universal-1444.md)第一节的 \(b(X)>A,\ r^2=X\cdot X\)，\(r_y^2=(X-y)\cdot(X-y)\) 由 \(r_0=r\) 对源球连续地选择。实际远幅 F 按 \(e^{ik|x|}F(\hat x)/|x|\) 归一，故
\[
 F(\omega)=-\frac1{4\pi}\int e^{-ik\omega\cdot y}\,dQ(y),\qquad
 f=F(d),\qquad 4\pi\Im f=k\|F\|_{L^2(S^2,dS)}^2>0.
\]
最后一式是[定角稿](universal-1445.md)第一节的光学定理。以下只用这一件的场，不要求同测对能变形。

取实三维紧集 K，其补集无界分量记 G，\(H=\mathbb R^3\setminus G\)。要求 K 分隔指定闭球和无穷远，即该球与 K 不交且包含在 H 内。记 \(s=|x|,\ \omega=x/s\)。研究在 \(X=-Y(x)+ix\) 的变形切片上是否有
\[
                       F_+(X,r)=0\qquad (x\in K).                  \tag{1}
\]
这包括真正变相角的径向读数 \(X=(a+i s)\omega,\ r=a+i s\)，其中 \(a\) 是可变量。下文给出三类排除。第二、三节允许多值、高度无任何正则性，第四至六节允许有大幅变化的单值形变，甚至不限制沿 d 的斜率大小。

## 二　从无穷远穿入的负实部区域

先只看 \(X=ix,\ r=i s,\ s>A\)，写
\[
 W(x)=1-e^{k d\cdot x}F_+(ix,is),\qquad D=d\cdot\nabla.
\]
由 Helmholtz 方程及层势展开，
\[
 (\Delta-2kD)W=0,\qquad
 W(s\omega)=\frac{e^{-k s(1-d\cdot\omega)}}s
                   \left(i F(\omega)+O(s^{-1})\right).             \tag{2}
\]
余项在真实角上统一。尤其 \(\Re W(sd)=-\Im f/s+O(s^{-2})<0\) 对充分大的 s 成立。

**穿越结论。** \(\{\Re W<0,\ s>A\}\) 中包含远端正 d 射线尾部的连通分量 \(\mathcal N\) 与每个分隔 \(\bar B_A\) 的 K 相交。因此每个这样的 K 上均有点满足
\[
                     \Re\big(e^{k d\cdot x} F_+(ix,is)\big)>1.    \tag{3}
\]
确实，若不交，则 \(\mathcal N\subset G\)，其闭包离开源球，在所有有限边界点 \(\Re W=0\)。而 \(\Re W\) 在无穷端一致趋零，又满足实系数方程 (2)，在负极小点违反强极小值原理。

类似地，对每个方向 \(\omega\)，\(iF(\omega)\) 必在由 \(W(K)\) 生成的闭凸锥中。任一实线性泛函在 \(W(K)\) 上非负，按同一原理在 \(W(G)\) 上非负，再令 s 沿该射线趋无穷并乘上 (2) 的正倒因子即得。特别 (3) 用到了前向光学符号，其阈值一与散射有多弱无关。

## 三　无连续选支的显式相角限制

设 K 分隔 \(\bar B_A\)。对每个 \(x=s\omega\in K\)，若能随意取一个实数 \(a=a(x)\) 满足 \(F_+((a+i s)\omega,a+i s)=0\)，则在 \(K\cap\mathcal N\) 的**每一点**及那里的**每个**这种根都有
\[
           |a|>\frac{(s-A)^2}{4 M e^{k A}}\,
                          e^{k(s+A)(1-d\cdot\omega)/2}.           \tag{4}
\]
因而投影到 \(x=(\Im r)\omega\) 后只由不超过此界的根组成的集合不能分隔。这允许不规则的投影及多支之间的任意切换。

证明时在 \(\Im z>A\) 取
\[
 W_\omega(z)=1-e^{-ikz d\cdot\omega}F_+(z\omega,z).
\]
有 \(|r_y-z|\le |y|\)。确实令 \(t=r_y-z,\ c=|y|^2,\ \tau=\omega\cdot y\)，则 \(2z(t+\tau)=c-t^2\)。若 \(|\tau|<\sqrt c\)，从无穷远 \(t\to-\tau\) 到达 \(|t|=\sqrt c\) 的第一点将满足
\(|z|=\sqrt c\,|\Im t|/|t+\tau|\le\sqrt c\)，矛盾。平行时 \(t=-\tau\)。故
\[
 |W_\omega(z)|\le\frac{M e^{kA}}{|z|-A}
                         e^{-k\Im z(1-d\cdot\omega)} .
\]
围绕任一 \(a'+i s\) 用半径 \((s-A)/2\) 的圆作 Cauchy 估计，得
\[
 |W'_\omega(a'+i s)|\le \frac{4M e^{kA}}{(s-A)^2}
                           e^{-k(s+A)(1-d\cdot\omega)/2}.
\]
在 \(\mathcal N\) 内 \(\Re W_\omega(is)<0\)，根处 \(W_\omega(a+i s)=1\)。沿水平线积分即得 (4)。

## 四　变形切片的精确能量式

以下先取实光滑紧支向量场 Y，假定在 \(\bar G\) 上 \(b(-Y+ix)>A\)，有连续的 r 在远端为 \(i s\)。设
\[
 J=\mathrm{Id}+i\nabla Y,\quad (\nabla Y)_{ij}=\partial_jY_i,\qquad
 A_Y=(\det J)J^{-1}J^{-T},\quad b_Y=(\operatorname{adj}J)d,
 \qquad L=\Re A_Y.
\]
只要求 J 在 \(\bar G\) 可逆，\(b_Y\) 处处由余子式定义。取任意实光滑紧支 Z 满足
\[
       \nabla\times Z=\Im b_Y .
\]
总可以取 \(Z=d\times Y\)，因为三维余子式仅为二次，
\[
 \Im b_Y=(\operatorname{div}Y)d-(\nabla Y)d
                         =\nabla\times(d\times Y).
\]
亦可加紧支梯度。

**定理。** 若 (1) 成立，设
\[
 w=1-e^{-ikd\cdot X}F_+(X,r)\quad (x\in G),\qquad w=1\quad(x\in H),
 \qquad u=\Re w,\quad v=\Im w.
\]
则
\[
 \boxed{\displaystyle
 \int_G\!\left(L[\nabla u,\nabla u]+L[\nabla v,\nabla v]
                    -4k\,Z\cdot(\nabla u\times\nabla v)\right)
                       =-k\|F\|_2^2<0 .}                          \tag{5}
\]
故若几乎处处有
\[
        L>0,\qquad 4k^2 Z\cdot LZ\le\det L,                        \tag{6}
\]
则排除 (1)。另允许在部分点 \(L\ge0,\ Z=0\)。因在正定处令 \(p=L^{1/2}\nabla u,\ q=L^{1/2}\nabla v\)，则
\(\nabla u\times\nabla v=L^{1/2}(p\times q)/\sqrt{\det L}\)，从而被积式非负。

**推导。** 在变量 \(\xi=X/i\) 中，归一场满足 (2) 的常系数微分方程，导数作全纯解释。代入 \(\xi=x+iY(x)\)，用链式法则和 Piola 恒等式，
\[
        \operatorname{div}(A_Y\nabla w)-2k b_Y\cdot\nabla w=0
                    \quad\text{于 }G,\qquad
        \operatorname{div} b_Y=0\quad\text{于 }\mathbb R^3 .
\]
这里 J 的伴随矩阵各列散度为零直接由混合偏导相消，使用转置而无复共轭。

补常数后的 w 局部 Lipschitz。用 \(\bar w-1\) 在 \(G\cap B_R\) 上分部，R 足够大时外球附近 \(A_Y=\mathrm{Id},\ b_Y=d\)。在 H 处将测试函数按到 H 的距离截断，宽 \(\epsilon\) 外领的梯度误差由 \(|\bar w-1|=O(\epsilon)\) 和外领体积趋零控制，故无需 K 光滑。再用 \(b_Y\) 全空间无散及 w 在 H 上为常数，得到
\[
 \int_{G\cap B_R}\!(A_Y\nabla w\cdot\nabla\bar w
                           +2k b_Y\cdot\nabla w\,\bar w)
       =\int_{\partial B_R}\big((\bar w-1)\partial_s w
                                      +2k w\,d\cdot\omega\big).
\]
无穷端 w 仍为 (2)。令 \(h=1-d\cdot\omega\)。核提出指数和 \(1/s\) 后在 \(1/s=0\) 解析，余项可微，故
\[
 |\nabla w|=O(e^{-ksh}(s^{-2}+\sqrt h/s)),\qquad
 |\partial_s w|+|Dw|=O(e^{-ksh}(s^{-2}+h/s)).
\]
角积分按 \(2\pi\,dh\) 估计，给出 \(\nabla w\in L^2,\ |w||Dw|\in L^1\)，外球上 \(\int|w|^2=O(1/R)\)，第一项趋零。第二项取 \(t=kRh\) 后由控制收敛趋 \(4\pi i f\)。

取实部。对流项中 \(\Re b_Y\cdot\nabla |w|^2\) 全空间积分为零，留下
\[
 -2k\int(\nabla\times Z)\cdot(u\nabla v-v\nabla u)
                   =-4k\int Z\cdot(\nabla u\times\nabla v).
\]
此式可先将局部 Lipschitz 的 u、v 光滑化再过极限。右端 \(\Re(4\pi i f)=-k\|F\|_2^2\)，即 (5)。

以下两种显式形变也允许紧支 Lipschitz 系数。用通常的全空间光滑卷积逼近标量系数，函数一致收敛，一阶导数几乎处处收敛且一致有界。下文的行列式模均至少为一，取支在每个紧部稳定，故场、系数及弱方程在 G 内由有界收敛通过。只对极限场补常数和分部，不要求光滑化后的近似场有任何零迹。无散性同样弱通过，对含 w 的分部可先光滑化测试函数。

## 五　轴向偏移可以任意陡

取 \(Y=h(x)d\)。设 K 分隔 \(\bar B_{A+B}\)，在 K 上给定 \(|h|\le B\)，满足对某个任意大的有限 \(C\ge1\)
\[
       |h(x)-h(y)|\le |(x-y)_\perp|+C|d\cdot(x-y)|,
       \qquad z_\perp=z-(d\cdot z)d .                             \tag{7}
\]
则 \(X=-h(x)d+ix\) 在 K 上不可能全为正号场零点。取根从 \(is\) 沿偏移直段继续。

确实按 (7) 右端的距离作 McShane 延拓，先在足够大球外补零再延拓并截到 \([-B,B]\)，即得实紧支 Lipschitz 系数，\(|\nabla_\perp h|\le1\) 几乎处处。实平面两坐标的反三角不等式给 \(b(X)\ge s-B>A\)，对整个取支同伦也成立。此时
\[
 \det J=1+iDh,\qquad b_Y=d,\qquad Z=0,\qquad
             L=\mathrm{Id}-\frac{|\nabla h|^2}{1+(Dh)^2}\,d\otimes d .
\]
故 \(L\ge0\)，与 (5) 冲突。特别沿入射方向的斜率无需小，偏移量 B 与波长也无需可比。

## 六　变相角径向页

令 \(Y=\gamma(x)x\)，于是 \(X=(i-\gamma)x,\ r=(i-\gamma)s\)，\(b(X)=|r|\ge s\)。取 K 分隔 \(\bar B_A\)。写 \(\lambda=1+i\gamma,\ \mu=1+i(\gamma+x\cdot\nabla\gamma)\)。由
\[
 J=\lambda\mathrm{Id}+i x\otimes\nabla\gamma,\quad
 \det J=\lambda^2\mu,\quad
 J^{-1}=\lambda^{-1}(\mathrm{Id}-i x\otimes\nabla\gamma/\mu)
\]
得
\[
 L=\mathrm{Id}-\frac{|\nabla\gamma|^2}{1+(\gamma+x\cdot\nabla\gamma)^2}
                        x\otimes x,\qquad Z=\gamma\,d\times x.
\]
故若 K 上的实部读数 \(a=-s\gamma\) 能延拓到外侧，使 \(\gamma\) 为紧支 Lipschitz 函数，且几乎处处在 G 满足
\[
 \frac{|\nabla a-(a/s)\omega|^2}{1+(\partial_s a)^2}
                    +4k^2a^2|d\times\omega|^2\le 1,               \tag{8}
\]
则 \(F_+((a+i s)\omega,a+i s)\) 在 K 上不能恒为零。此处第一项是 \(1-\det L\)，又 \(LZ=Z\)，故包含退化等号在内均由 (5) 排除。

两个只需检查投影数据的推论如下。设 \(s_0=\min_{x\in K}|x|>A\)。

* 若 K 上 \(|a|\le B\)，欧氏 Lipschitz 常数至多为 \(C>0\)，且
\[
                  (C+B/s_0)^2+4k^2 B^2\le1 ,
\]
则排除。仍以球外补零、McShane 延拓和截值实现，G 中 \(s\ge s_0\)，除以 s 后在源球附近另加截断即可。

* 若 \(a=a(\omega)\) 是球面 Lipschitz 函数，令 \(s_*(\omega)=\inf\{s:s\omega\in G\}\)。若几乎处处
\[
 \frac{a(\omega)^2+|\nabla_{S^2}a(\omega)|^2}{s_*(\omega)^2}
               +4k^2 a(\omega)^2|d\times\omega|^2\le1 ,
\]
则同样排除。沿射线延拓 a，直到一个任意大的半径 R，再以径向截断在 \(2R\) 前降为零，截断导数 \(O(1/R)\)。因 \(s_*\) 一致有界，第二项由条件有统一严格小于一的上界，确实将第一项下界换为 \(a^2/(\sup s_*)^2\) 即得。故过渡环第一项为 \(O(R^{-2})\)，仍有 (8)。本情形完全不需虚部高度在角向有斜率界，允许同一方向多高度，只需投影分隔。

**适用边界。** 所有结论只涉及正号场，故也约束两行公共页。负号场由共轭反射得到相反半空间结论。第三节的厚度与真实压力相连，第四至六节的排除直接由真实总散射功率的严格符号给出。实壁仍在 \(\Im X=0\)，并无理由要求一般同测对的额外零页投影分隔，或能选到满足上述形变条件的代表。这里没有解决原题。

## 七　整体旋转后的变幅排除与精确斜率条件

第四节还可以带着变形整体旋转。取 \(0<\theta<\pi\)，改用
\[
               X=e^{i\theta}(x+iY),\qquad
               r=e^{i\theta}s\ \text{于远端},\qquad
               L_\theta=\Re(i e^{-i\theta} A_Y).
\]
维持第四节的取支和可逆条件。记 \(\phi=\arg f\in(0,\pi)\)。若
\[
        \phi/2\le\theta\le(\pi+\phi)/2,                            \tag{9}
\]
则在 (6) 以 \(L_\theta\) 代 L 时同样排除 (1)，包括退化例外。此变形结论的基准角区小于[定角稿](universal-1445.md)的排除区间，但形变有显式裕量。

事实上，令 \(\kappa=k e^{i\theta}\)。归一场的方程将 \(-2k b_Y\) 换成 \(2i\kappa b_Y\)，远端展开将 (2) 的 \(i F\) 换成 \(-e^{-i\theta}F\)，指数换成 \(e^{i\kappa sh}\)，仍以 \(\Im\kappa>0\) 保证可积。第四节外球第二项相应成为
\(-2i\kappa\int_{\partial B_R}w\,d\cdot\omega\)，极限为 \(-4\pi e^{-i\theta}f\)，用到
\(\int_0^\infty e^{i\kappa t}dt=i/\kappa\)。将复恒等式乘 \(i e^{-i\theta}\) 后再取实部，对流系数重新成为实数 \(2k\) 乘 \(b_Y\)，故
\[
 \int_G\!\left(L_\theta[\nabla u,\nabla u]+L_\theta[\nabla v,\nabla v]
                    -4k\,Z\cdot(\nabla u\times\nabla v)\right)
                 =4\pi\Im(e^{-2i\theta}f)\le0.                    \tag{10}
\]
即使右边等于零，被积式在充分大球外等于
\(\sin\theta(|\nabla u|^2+|\nabla v|^2)\)，其积分严格为正，因 w 趋零而前向首项非零。因此只要被积式非负就已矛盾，(9) 两端也允许退化例外。

以下给出两种应用。记 \(S=\sin\theta,\ C=\cos\theta\)。

* 对轴向形变 \(Y=h d\)，\(Z=0\)。在 \(d^\perp\oplus\mathbb R d\) 下，以 \(t=Dh,\ q=\nabla_\perp h\) 表示，
\[
 L_\theta=\begin{pmatrix}
   (S-Ct)\mathrm{Id}_2 & Cq\\
   Cq^t &(S+Ct)(1-|q|^2)/(1+t^2)
 \end{pmatrix}.
\]
故
\[
                        |q|^2+C^2t^2\le S^2
\]
即保证半正定。确实对角元非负，含 q 方向的二阶子式为
\((S^2-C^2t^2-|q|^2)/(1+t^2)\)。若 \(C\ne0\)，第五节的 (7) 可改为
\[
 |h(x)-h(y)|\le S\sqrt{|(x-y)_\perp|^2+|d\cdot(x-y)|^2/C^2}.
\]
按此距离延拓后即有上述梯度界。

* 对真实径向变角 \(Y=\gamma x\)，相应根为 \(r=e^{i\theta}(1+i\gamma)s\)；它与基准角的差为 \(\arctan\gamma\)。写 \(t=\gamma+x\cdot\nabla\gamma\)。第六节矩阵公式给出
\[
 L_\theta=(S-Ct)\mathrm{Id}
     +C(x\otimes\nabla\gamma+\nabla\gamma\otimes x)
     -\frac{S+Ct}{1+t^2}|\nabla\gamma|^2 x\otimes x .
\]
可直接用 (6) 检查，也有粗略而明确的充分条件
\[
 |C|(|\gamma|+3s|\nabla\gamma|)+s^2|\nabla\gamma|^2
                       +2k|\gamma|\,|d\times x|\le S .
\]
确实 \(|S+Ct|\le\sqrt{1+t^2}\)，故此时 \(L_\theta\ge 2k|Z|\mathrm{Id}\)，直接控制 (10) 的交叉项。若 K 上垂直基准射线的位移 \(s\gamma\) 的绝对值至多 B，Lipschitz 常数至多 \(P>0\)，则令 \(E=P+B/s_0\)，同第六节延拓。只要
\[
                   |C|(B/s_0+3E)+E^2+2kB\le S
\]
就已排除。以上推论没有对实际障碍物施加径向图条件。
