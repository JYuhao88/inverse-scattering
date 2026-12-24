# 第 1517 轮　同角双端单叶反模型及穿越的最佳平均常数

[1500 长段变差](slow-1500.md) · [1500 矩形](rect-1500.md) · [1456 极限双倍图](limit-1456.md)

**独立纸笔候选。** 双倍开柱单叶、右半平面值域和前半柱的离轴有界性允许第 1500 轮所余的两种行为**在同一角同时发生**。内半径甚至可以收敛到 Jordan 内壁一点。每个实际逼近环可取正余宽、同一解析中圈。另给一个对所有开柱都必要的穿越不等式，并在这个模型中取到首项等号。本文只构造几何，不构造声场或临界谱。

## 一　结论

给定 \(0<\alpha<1/2,\ b>0,\ c\ge\pi b\)。存在 \(T>0\) 及保向全纯单叶图
\[
 G:\quad 0<\Re z<T,\qquad z\bmod 2\pi i,
               \qquad \Re G>\rho_*>0 .
\]
前半柱像为离轴有界解析中圈内去掉一个闭 Jordan 盘。适当取角原点，写
\[
        p(s)=G(e^{-s}),\qquad u(s)=G(T-e^{-s}).
\]
有实常数 \(C>0,\ A,B\)，使
\[
\begin{split}
 p(s)&=C+e^{i\lambda} v^{-\alpha}\exp(i v^\alpha),
                      \qquad v=s+A+O(e^{-s}),\\
 u(s)&=C+c w+i b w^2,\qquad w=s+B+O(e^{-s}).                       \tag{1}
\end{split}
\]
v 和 w 允许指数小虚部，余项各固定阶导数同界。特别
\[
\begin{split}
 p(s)&\to C,\qquad |p'(s)|\sim\alpha/s,\qquad
 \int_{\kappa S}^{S}|p'|\to\alpha\log(1/\kappa)\quad(0<\kappa<1),\\
 \Re u(s)&=c s+O(1),\quad\Im u(s)=b s^2+O(s),\quad
                  (\Im u)'(s)=2b s+O(1).
\end{split}                                                        \tag{2}
\]
第二行在所有充分晚时刻成立。第一行的 \(\int_{\kappa S}^{S}|p'|^2\sim \alpha^2(\kappa^{-1}-1)/S\)，恰是变差下界对应的阶。前半柱面积有限，内径无限长。在第七节也可把收敛内端换成没有极限的轨迹。

## 二　先证必要的平均穿越不等式

对任何右半平面值的全纯双倍图，函数
\[
                   U(v)=G(T-e^{-v}),\qquad v=s+i\tau
\]
在 \(\Re v\) 充分大、\(|\tau|<\pi/2\) 全纯。写 \(x(s)=\Re U(s), y(s)=\Im U(s)\)。固定 \(0<d<\pi/2\)。右半平面 Schwarz 估计沿定长竖段积分，得
\[
 |U(s+i\tau)-U(s)|\le C_d x(s)\qquad(|\tau|\le d)
\]
对充分晚的 s 成立。用 Cauchy–Riemann 关系沿矩形积分，
\[
 \int_{s_1}^{s_2}\Re U(s+i\tau)\,ds
 =\int_{s_1}^{s_2}x(s)\,ds
      -\int_0^\tau \Im\!\left(U(s_2+i r)-U(s_1+i r)\right)\,dr .
\]
左边正。按高差符号选 \(\tau=\pm d\)，故
\[
 \boxed{\ \int_{s_1}^{s_2}x(s)\,ds
       \ge d\,|y(s_2)-y(s_1)|-C'_d\big(x(s_1)+x(s_2)\big).\ }       \tag{3}
\]
若 \(x(s)=O(s)\)，先令 S 大再令 \(d\uparrow\pi/2\)，即得
\[
 \limsup_{S\to\infty} |y(S)|/S^2\ \le\
                 \pi^{-1}\limsup_{S\to\infty} x(S)/S .               \tag{4}
\]
在任一 \(s_1,s_2=O(S)\)、高差至少 \(c_*S^2\) 的穿越段，积分除以高差的下极限至少 \(\pi/2\)。以下构造允许 \(c=\pi b\)，故 (3) 的渐近常数及 (4) 都最佳。仅有 \(x\le C_*(1+\sqrt{|u|})\) 不与 (1) 矛盾，取 \(b>0\) 充分小、\(c=\pi b\) 可令 \(c/\sqrt b\) 任意小。

## 三　两条显式共形通道

取 \(\Pi=\{\sigma+i\tau:\sigma>\sigma_0,\ |\tau|<\pi/2\}\)，\(\sigma_0\) 足够大。在局部坐标原点附近定义
\[
       P(v)=v^{-\alpha}\exp(i v^\alpha),\qquad
       W(v)=c v+i b v^2 .
\]
在 \(\bar\Pi\) 有限部两图均单叶，且不临界。对 W，因
\(W(v)-W(v')=(v-v')(c+i b(v+v'))\) 即知。并且
\[
 \Re W=(c-2b\tau)\sigma\ge0,\qquad
 |W|=b|v|\,|v-i c/b|
\]
随 \(\sigma\) 严格增大。对 P 置 \(q=v^\alpha\)，则
\[
 |\Im q|=O(\sigma^{\alpha-1}),\qquad
 |P|^{-1}=|q|e^{\Im q}=\Re q+O(\sigma^{2\alpha-1}) .
\]
因此同一 \(|P|\) 上两个点的 \(\Re q\) 相差 \(o(1)\)，其提升角 \(\Re q-\arg q\) 也相差 \(o(1)\)，均一致于大下限 \(\sigma_0\)。若 P 相同则 \(i q-\log q\) 完全相同。此函数在 \(\Re q>2\) 单叶，因对数项的 Lipschitz 常数至多 \(1/2\)。由幂支的单叶性得结论。另有
\[
             \partial_\sigma\log |P|=
              -\alpha\sigma/|v|^2-\Im(\alpha v^{\alpha-1})<0
\]
在大下限后成立。

选 \(0<r<\min_\tau|P(\sigma_0+i\tau)|\)，再取
\(R>\max_\tau|W(\sigma_0+i\tau)|+\sup_{\Pi}|P|+2\)。先以零为心作图
\[
       K=\{|z|\le r\}\setminus P(\Pi),\qquad
       E=\{|z|<R\}\cup W(\Pi).
\]
K 是闭 Jordan 盘，E 是黎曼球面一条经过无穷的 Jordan 曲线的内域。具体地，两图在每个目标小圆 \(0<|z|\le r\) 或大圆 \(|z|\ge R\) 上截出一条开弧。对固定 \(\tau\) 由径向严格单调得到唯一 \(\sigma\)，随 \(\tau\) 连续，两端不同且全弧无回转重合。K 的边界由 \(|z|=r\) 上剩下的闭弧和两条 \(\tau=\pm\pi/2\) 的螺旋侧边组成，两侧只在极限点零相接。E 同理，两侧在无穷相接。圆弧端点的角不影响后续，也可在紧部磨圆。

取实数 \(C>R+2\)，用下式作整环
\[
        \Omega_\lambda=C+\big(E\setminus e^{i\lambda}K\big),
                             \qquad \lambda\bmod2\pi .
\]
全环在 \(\Re z>C-R\) 内。所有 \(\lambda\) 共用自由圆环 \(r<|z-C|<R\)。内端深处是 \(C+e^{i\lambda}P(\Pi)\) 的尾部，外端深处是 \(C+W(\Pi)\) 的尾部。两通道独立，接下来要让它们在同一保角角度上对应。仅有两条端部通道本身并不能保证这一点。

## 四　端点的角与余项

取双连通域的标准保角图
\[
        f_\lambda:\Omega_\lambda\longrightarrow
               \{1<|w|<e^{T_\lambda}\}
\]
使内端对应单位圆，并使自由环上一固定点 \(z_0=C+r_0,\ r<r_0<R\) 的像为正实数。此图唯一。写 \(h_\lambda=\log |f_\lambda|\)。在内通道换元 \(\zeta=e^{-v}\)。右半小圆盘上
\[
 H_{\rm in}(\zeta)=
       h_\lambda(C+e^{i\lambda}P(-\log\zeta))
\]
正调和且在直径连续取零。在外通道作
\[
 H_{\rm out}(\zeta)=
       T_\lambda-h_\lambda(C+W(-\log\zeta))
\]
亦然。事实上到环的一端时对应模趋至端圆，由环同胚的端对应或紧内子环的逆像紧性可知。此处只用模，甚至不用边界上的保角同胚定理。

沿直径奇反射后，圆心实法导由 Hopf 严格正。于是局部取对数，内外分别有
\[
\begin{split}
 \log f_\lambda(C+e^{i\lambda}P(-\log\zeta))
     &=i\theta_{\rm in}+a_\lambda\zeta+O(\zeta^2),\\
 \log f_\lambda(C+W(-\log\zeta))
     &=T_\lambda+i\theta_{\rm out}-b_\lambda\zeta+O(\zeta^2),
\end{split}                                                        \tag{5}
\]
其中 \(a_\lambda,b_\lambda>0\)。这也定义了各自端点角。若两角模 \(2\pi\) 相同，取共同角为新的角原点，\(G(z)=f_\lambda^{-1}(\exp(z+i\theta_{\rm in}))\)。将 (5) 反解，内端有 \(\zeta=e^{-s}/a_\lambda+O(e^{-2s})\)，外端有对应 \(b_\lambda\) 式。得到 (1)，包括各阶余项。中圈 \(t=T_\lambda/2\) 是紧正则解析嵌入圈，包住紧内盘，给出所述夹层。

## 五　为何必有同角

先说明 \(T_\lambda\)、环内图值及 (5) 的端点角皆连续。局部将 \(\lambda\) 变为 \(\lambda+\delta\)，用以 C 为心的径向截断旋转，内盘附近转 \(\delta\)，远在 \(z_0\) 之前已为恒等。这是全平面趋于恒等的光滑双 Lipschitz 同胚，导数和逆导数一致趋于恒等。容量极小量 \(2\pi/T_\lambda\) 因此连续。具体可用在两端分别恒零和恒一、只在紧区变动的光滑试验取能量下确界，保角变到圆环即可检验公式。

归一高度 \(h_\lambda/T_\lambda\) 是同一仿射能量空间中的唯一极小者。把邻环的高度拉回固定环后，能量趋向原最小值，由正交分解得梯度强收敛。函数本身在每个固定内紧部亦收敛，这可将差在两端补零后对固定有界区域用 Poincaré 不等式，利用内盘内一块固定正面积的零区。补零合法性由紧支差的能量逼近得出，在标准圆环只需把线性高度在两端截平。返回共用内紧部再由调和内估计得各阶收敛。沿从 \(z_0\) 出发的内紧路径积分共轭微分，得 f 的内点连续性。两端局部反射的高度由一致有界性和内点收敛在小整盘各阶收敛，积分共轭微分并在固定 \(\zeta>0\) 处定相，得到 (5) 直到圆心的连续性。此论证只需局部参数邻域，参数一整圈后由规范唯一性自动闭合。

外端单位相位环路 \(\lambda\mapsto e^{i\theta_{\rm out}}\) 的度为零。沿外通道实 v 从无穷回到公用内点，再沿公用区域内路径走到 \(z_0\)，得到常环路的同伦。内端环路 \(\lambda\mapsto e^{i\theta_{\rm in}}\) 则沿 P 的实 v 回到某个 \(|P(v)|>r\) 的位置，再在自由环内径向移到半径 \(r_0\)。得到
\[
                \lambda\longmapsto
 \frac{f_\lambda(C+r_0e^{i(\lambda+\gamma)})}
      {|f_\lambda(C+r_0e^{i(\lambda+\gamma)})|}
\]
其中 \(\gamma\) 固定。二变量环面映射 \((\lambda,\omega)\mapsto
 f_\lambda(C+r_0e^{i\omega})/|f_\lambda(C+r_0e^{i\omega})|\) 沿第一坐标的度为零，因为在 \(\omega=0\) 是规范点。沿第二坐标的度为一，因为保角图取内端到内端。对角环路度即为一。故两端相位比的度为一，必在某个 \(\lambda\) 取值一。这完成同角证明。


## 六　逐件合法的解析双倍几何

取任意 \(\epsilon_j\downarrow0\)，令
\[
    G_j(z)=G(\epsilon_j+z),\qquad
           0\le\Re z\le T-2\epsilon_j .
\]
每张图在闭柱外有正余宽，内圈、中圈、辅助圈均是解析嵌入 Jordan 圈。三圈围盘严格嵌套，半径坐标有统一正下界，中圈逐件是同一条几何曲线。内盘闭集从外向内递减，其交正是 \(C+e^{i\lambda}K\)，从而 Hausdorff 收敛。将内盘、中圈盘绕轴旋转给有界连通、外域连通的光滑实心环体。辅助盘逐件有界，但没有要求它们整体留在固定有界集。于是从合法光滑双倍几何取极限本身也不能排除此种同角行为。这里没有保证室谱位置、方向条件或 Cauchy 数据。

## 七　内轨迹可不收敛

若只要求填充连续统，在第三节换成
\[
                    P(v)=\exp(i\log v+20/v).
\]
此时
\[
 \log|P|=-\arctan(\tau/\sigma)+20\sigma/(\sigma^2+\tau^2)
        =(20-\tau)/\sigma+O(\sigma^{-3})
\]
对大 \(\sigma\) 严格递减至零，提升角为 \(\log\sigma+O(\sigma^{-2})\)。同一模的两点 \(\sigma\) 比值最终在 \(1/2\) 与 2 之间，所以若 P 相同，提升角完全相等。令 \(q=\log v\)，\(i q+20e^{-q}\) 在大实部半平面单叶，因扰动项的 Lipschitz 常数严格小于一。仍得单叶通道。取 \(1<r<\min_\tau|P(\sigma_0+i\tau)|\)。K 包含闭单位盘，\(1<|z|\le r\) 上每圈余下一条闭弧，连续依赖半径，因此 K 连通。其补集是 \(\{|z|>r\}\cup P(\Pi)\)，同样连通。虽然极限壁不再 Jordan，第四、五节仍只用环的端对应，故全部同角和外端结论成立。此时
\[
             p(s)=C+e^{i\lambda}e^{i\log s}(1+O(1/s)),\qquad
                       |p'(s)|\sim 1/s .
\]
内径的极限集是完整单位圆。故即使能把第 1500 轮中的长段弧长条件强化为长段振幅不退化，也仍须使用额外物理或谱约束。

