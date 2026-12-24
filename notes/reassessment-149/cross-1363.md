# 第 1363 轮　互不包含时把单束角矩流与两张公开壁的压力合并

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [402 室的边界](wedge-402.md) · [1360 角矩](normal-1360.md) · [1361 守恒旋量](stress-1361.md) · [1362 闭曲线障碍](global-1362.md)

**纸笔稿，本轮已作独立复核。** 给出一类固定 X 对的全正频率排除。对手没有星形要求，不用两室全等或低谱假设。允许任意多个隐藏口袋，无需口袋内等场。关键在于参与压力比较的单件自身也有公开面，该面在室的 Rellich 公式中缺席，在整件的出射比较中却有代价。用公共外域中的守恒流修正同时支付此面和对手靠近交棱的公开面。

## 一　判据

取互不包含的两件 \(I,J\)。\(X_I,X_J\) 为原件外域，G 为无界公共流体。记
\[
 P_I=\partial I\cap X_J\cap\partial G,\qquad
 P_J=\partial J\cap X_I\cap\partial G,\qquad
 T_I=\partial I\setminus\bar G .
\]
只要考虑公开接触均横交的情形，[1069](front-1069.md) 已排除其余同测可能。设 I 关于原点严格星形，即 \(n\cdot\nu_I>0,\ n=x/r,\ r=|x|\)，取 \(R>\max_{\bar I}r,\ l=r/R\)。在各壁均用本件实体外法向 \(\nu\)，固定单位实入射方向 d，记
\[
 \gamma=n\cdot\nu,\quad z=d\cdot\nu,\quad y=\gamma+z,\quad
 B=1-n\cdot d+2\gamma z,\quad W=1-z^2 .
\]
在 \(\bar G\) 取两个局部 Lipschitz 实函数 \(\chi,g\)。在 \(r\le R\) 取 \(\chi=0,\ \nabla g=0\)，在 \(r>R\) 要求
\[
              r|\nabla\chi|\le1/8,\qquad
          |\nabla g|^2\le \frac{7e^{-\chi}}{8R}\,\partial_r g .        \tag{1}
\]
梯度条件均在开区内几乎处处。g 在充分大球外为零。

在 \(P_J\) 上 \(\chi\ne0\) 的点要求
\[
        l>2,\qquad \chi\gamma>0,\qquad
                         \sqrt{1-\gamma^2}\le 1-2/l .
\]
在这些点置
\[
 Q=l-1,\quad \tau=\sqrt{1-\gamma^2}/|\gamma|,\quad
 M=\frac{2\tau^2}{Q-1+\sqrt{(Q-1)^2-4Q\tau^2}},\qquad
 D=|1-e^{-\chi}|\,|\gamma|(1-M)(l B+l^{-1/4}W) .
\]
其余点取 \(D=0\)。若有 \(C>0\) 使
\[
 \boxed{\begin{array}{rll}
       (B+W)/\gamma &\le C y &\text{在 }T_I,\\
       (B+W)/\gamma &\le -2gz &\text{在 }P_I,\\
       D-2gz &\ge C y &\text{在 }P_J ,
 \end{array}}                                                       \tag{2}
\]
则对这一 d 的全部正波数均排除同测。这里允许对手的未公开部分完全不受上述权和斜率的限制。

## 二　不在交棱上取角矩的极限

反设同测，记 \(U=p+V\) 为 I 的总场，V 出射。U 在 \(\partial I\) 及 \(P_J\) 上为零，法导分别为真实的 \(q_I,q_J\)，统记 q。按 [402 §二](wedge-402.md)，\(A=X_I\setminus\bar G\) 是有限个有界 Lipschitz 室的并，边界开面为 \(P_J,T_I\)，在后者室外法向为 \(-\nu_I\)。注意 A 包括不等场口袋。它非空，因为 J 伸到 I 外部。对 U 在 A 中用 [1360 §三](normal-1360.md) 的 \(X=n+d,\ a=1/r\) Rellich 恒等式得到
\[
 \int_{P_J}y|q|^2-\int_{T_I} y|q|^2
       =2\int_A r^{-1}|\nabla U-n\partial_r U|^2>0.                    \tag{3}
\]
严格性由角导数若在一室为零则延至整个 \(X_I\)，与无穷远纯束不符。真场光滑到 I 壁且可跨 \(P_J\)，棱不贡献面积项。

下面始终只用 I 上的 V 源。在整个 \(X_I\) 取 [1360 §二](normal-1360.md) 的角矩流。具体为两列 \(f_b=\partial_{e_b}V\) 的零阶流 \(J_{0,b}\)，\(e_1,e_2\) 为 \(d^\perp\) 的正交单位基，及一列 \(\psi=(\Sigma(\nabla)-ik)V c\) 的一阶流 \(J_1\)，\(\Sigma(d)c=c,\ |c|=1\)，矩阵见 [1340 §二](spin-1340.md)。令
\[
     H=\log_+ l,\qquad
     Y=e^{-H/4}\sum_{b=1}^2 J_{0,b}+2e^H J_1,\qquad
                 S\cdot v=\psi^*\Sigma(v)\psi .
\]
各角矩流均用参数 \(Q=e^H-1\)。严格星形排除 \(r\le R\) 的源线南极，\(r>R\) 采用同一包围球控制。只在开外域使用矩级数。在两类零壁上，若 \(\alpha\) 为 n 标架中旋量的正行，则
\[
       \sum_b|f_b|^2=W|q|^2,\qquad 2|\alpha|^2=B|q|^2,\qquad
                   S\cdot\nu=z|q|^2 .
\]
这里前两项在 \(\partial I\) 仅使用第零矩的真迹。由 [1360 式 (6)–(7)](normal-1360.md) 及 [1361 §二](stress-1361.md)，
\[
             \operatorname{div}Y\le0\text{ 在 }X_I,\qquad
             \operatorname{div}(e^{-\chi}Y+2g S)\le0\text{ 在 G}.
\]
确实 \(r>R\) 时一阶列负散度留下至少 \(7e^{-\chi}|\alpha|^2/(8R)\)，而 (1) 给 \(\nabla g\cdot S\) 不超过此数，且 \(\operatorname{div}S=0\)。在 \(r<R\) 修正的散度为零。

为处理接触，另置
\[
                   Z=(e^{-\chi}-1)Y+2gS\quad\text{仅在 G}.
\]
在 \(r\le R\) 只有不要求任何高阶矩的 \(2gS\)。故 Z 在 G 的有界截断中有通常的散度公式，直至交棱。确实在 \(\partial I\) 邻域 S 光滑至壁，远离该壁时 Y 局部 Lipschitz；在 \(r=R\) 两侧连续。

令 \(I_\epsilon=(1+\epsilon)I\Subset B_R\)，取足够大的球 \(B_L\) 使 g 在外球为零且两件都在其内部。则
\[
    \int_{B_L\setminus\bar I_\epsilon}\operatorname{div}Y+
       \int_{G\cap B_L}\operatorname{div}Z\le0.                       \tag{4}
\]
的确在共同积分部分用第二个散度不等式，在仅第一项的区域用第一个，仅第二项的区域在 \(r<R\) 而 \(\operatorname{div} Z=0\)。无需切开 \(\partial I_\epsilon\) 与两张真壁的交集。外球上合计为 \(e^{-\chi}Y\cdot n\ge0\)，由 [1360 §三](normal-1360.md) 的球面配方成立。

在 \(P_I\) 上 \(-Z\cdot\nu=-2gz|q|^2\)。在 \(P_J\) 上由同一节的倾角配方，
\[
               -Z\cdot\nu=(1-e^{-\chi})Y\cdot\nu-2gz|q|^2
                              \ \ge (D-2gz)|q|^2 .
\]
在 \(\partial I_\epsilon\) 上 \(Y\cdot\nu\le(\sum_b|f_b|^2+2|\alpha|^2)/\gamma\)，这里仅用 \(Q=0\) 时 \(K_0\cdot\nu\le |a_0|^2/\gamma\)，并未向该面代入零迹。右边可光滑回到 I 壁，故由 (4)
\[
        \int_{P_J}(D-2gz)|q|^2+\int_{P_I}(-2gz)|q|^2
                     \le\int_{\partial I}(B+W)|q|^2/\gamma .          \tag{5}
\]
于是 (2) 的第二行支付掉 I 的整份公开面，余下两行与 (3) 矛盾。没有将 J 的总场拿到 G 以外计算。

## 三　可直接检验的全频 X 族

缩放到 \(R=1\)，令 \(d=e_3,\ \theta=\arccos(n\cdot d)\)。设 I 的半径 \(a(n)<1\) 满足
\[
 |\nabla_S\log a|^2\le (1+n\cdot d)/4,\qquad
       z_I\ge1/2\quad(\theta\le\pi/6).
\]
则 \(C=26\) 足以支付 (2) 第一行，且 \(\gamma_I^2\ge2/3\)，见 [1360 §一](normal-1360.md)。固定 \(\eta>0\)，取充分大的 N。假定
\[
 \begin{array}{ll}
   P_I\subset\{\theta\le\pi/6\},\\
   z_J\ge1/3 & (P_J,\ r\le 23N/10),\\
   \gamma_J\ge\eta & (P_J,\ r\ge 11N/10).
 \end{array}                                                         \tag{6}
\]
则 (2) 成立。为此取径向函数 \(\chi=0\) 至 \(11N/10\)，随后按 \(\log r\) 线性增至 \(8N/5\) 处的 \(\delta>0\)，再保持常数。先选固定小 \(\delta\) 满足 (1) 第一式。取 \(g=-3C\) 至 \(8N/5\)，随后按 r 线性升至 \(23N/10\) 处的零，再取零。因正斜率为 \(O(C/N)\)，(1) 第二式成立。第二行 (2) 由 \(B+W\le3\) 即得。在 \(P_J\) 上 \(r\le8N/5\) 时 \(-2gz\ge2C\ge Cy\)。其余 \(r\ge8N/5\) 时，若 g 非零仍有 \(-2gz\ge0\)。又在整个 \(\chi\ne0\) 区 \(r\ge4/\eta^2\)，故满足倾角界，\(M\le1/2\)。在 \(\chi=\delta,\ y>0\) 处，按 [1360 §四](normal-1360.md)
\[
 D\ge(1-e^{-\delta})\,(\eta/2)\min(r/2,r^{3/8})\, y\ge Cy .
\]
这给出 (6) 的结论。

**几何实现。** 令 \(\theta_0=\pi/6,\ \theta_1=\pi/4,\ \theta_2=\pi/3\)。先取 I 在 \(\theta\le\theta_1\) 上半径 \(a_0=1/2\)，其余部分可取 \(\log a=\log a_0+f(n)\)，f 光滑支于 \(\pi/2<\theta<3\pi/4\)，一阶范数充分小。允许非凸且无旋转对称。J 先取径向图，半径为 b，令
\[
 \log b=u(\theta)+(\log N-c) v(\theta)+w(\theta)+e(n).
\]
u 在北极附近为常数，非减，仅在 \(\theta_0\) 取 \(\log a_0\)，在该点导数为一，在 \(\theta_0\) 与 \(\theta_1\) 间已变为常数 \(c\in(\log a_0,0)\)。v 在 u 达到 c 后才由零非减过渡到一，在 \(\theta_1\) 达到一并保持，w 在 \([\theta_1,\theta_2]\) 由零非减过渡到 \(\log3\)，区间外为相应常数。均取固定光滑过渡。e 是支在 \(\theta>\theta_2\) 的任意小光滑扰动，可破坏轴对称。这样两壁在 \(\theta=\theta_0\) 横交，互不包含，G 取两图之高者以外。对 \(\theta_0<\theta\le\theta_2\)，写 \(s=(\log b)'\ge0\)，有
\[
 z_J=\frac{\cos\theta+s\sin\theta}{\sqrt{1+s^2}}\ge1/2 .
\]
在 \(\theta\ge\theta_1\) 处 \(|\nabla_S\log b|\) 有与 N 无关的界。更南的 \(\theta\ge\theta_2\) 处 \(b>23N/10\)，更北的 \(\theta\le\theta_1\) 处 \(b\le N\)，故 (6) 全部成立。

这些条件并不要求球面开片。可同时对 \(\log a,\log b\) 作任意够小的一阶光滑改动，在交圈保留两图值和一阶导数，并令 \(\log a\) 在南极梯度仍为零且二阶改动充分小，以保持其梯度条件。取 I 在北帽上的改动使 \(z_I>1/2\)。在过渡段，原斜率可随 N 极大，但映射 \(\xi\mapsto(n-\xi)/\sqrt{1+|\xi|^2}\) 在切平面有一致 Lipschitz 界，原来的 z 余量足够。对每个 N 改动可依赖 N 并保留所有交圈、次序和严格余量。也可在 J 的隐藏壁向内挖通路制造任意多个口袋。具体从北帽内 \(b<a\) 的一块 J 壁开片出发，沿 \(I\cap J\) 内简单光滑弧，到达 \(T_I\) 上一块严格位于 J 内的光滑片，横穿该片一次后在 \(J\setminus\bar I\) 中一小球内终止。取充分细的管形凹入和圆整末端，入口及穿壁处相距交圈和 \(P_J\) 正距离。凹入与原 J 外部仅在 I 内相接，穿出 I 的段给一个新的有界公共袋。各有限条弧可选互离，因开交集星形连通，三维内对弧作一般位置小扰动即可。细管从边界入内盲端终止，连通的管侧和端帽薄领允许原材料内路径绕过，故 J 仍连通；外域只增加连到原外域的凹入，亦连通。G 及 (6) 不变。这些比较不要求 J 的任何整体对称。

## 四　任一截球上的有符号压力上界

另给一条不需 (2) 任何点态压力比较的固定对后果。仍只假设 I 严格星形，\(L\ge2R\)。若同测，则
\[
 \boxed{\quad
 \int_{P_I}z|q_I|^2+
       \int_{P_J\cap B_L} z|q_J|^2
     +\int_{G\cap\partial B_L}|\beta|^2
          \ \le\ \frac{R^2}{2L^2}\int_{\partial I}\frac{B}{\gamma}
                                                        |q_I|^2 .
 \quad}                                                              \tag{7}
\]
\(\beta\) 是第二节在 n 标架中的旋量负行，取自 I 的实际单束。在截球和壁非横交时，下文说明积分约定。

事实上在 \(X_I\) 仅取一阶角矩流，改成 \(e^{2H}J_1\)。按 [1360 §二](normal-1360.md)，当 \(r>R\) 时，负散度公式中第一个和的每项括号成为 \(2A_{j+1}\ge0\)，第二个和非负；当 \(r<R\) 时流不变。这里 \(A_j\) 为正行第 j 矩的模平方。在半径 L 上 \(Q=L/R-1\ge1\)，故
\[
              J_1\cdot n=A_0+(Q-1)\sum_{j\ge1}Q^{j-1}A_j
                                   \ge|\alpha|^2 .
\]
如 (4) 内边界取缩放极限，得
\[
            (L/R)^2\int_{\partial B_L}|\alpha|^2
                         \le\int_{\partial I}\frac{B}{2\gamma}|q_I|^2.
\]
另一方面在 \(G\cap B_L\) 积分 \(\operatorname{div}S=0\)。公开面外法向为负实体法向，球面通量为 \(|\alpha|^2-|\beta|^2\)，相加即得 (7)。严格地说，先对几乎处处的半径 \(s>R\) 用守恒公式，把右边估成全截球 \(\int_{\partial B_s}|\alpha|^2\)。对任意 \(L\ge2R\) 从下方取好半径，公开面按开球 \(B_L\) 读数，负行平方的球面积分可由开集 G 的下半连续性和 Fatou 保留，正行的全截球积分连续。最后只在 L 使用角矩界。从上方取好半径则还得到公开面按闭球读数的版本。

例如 \(z_J\ge0\) 在 \(P_J\cap B_L\)，同时 \(P_I\) 含已知子片 E 且整个 \(P_I\) 上 \(z_I\ge0\)，若
\[
         \int_E z_I |q_I|^2 >
             \frac{R^2}{2L^2}\int_{\partial I} \frac B\gamma|q_I|^2 ,
\]
则排除该对手，毋须对更远外壁作任何假设，亦不要求远处的 \(\gamma\) 保持正号。对固定 I 和固定 k、d，若 \(z_I>0\) 于非空开片 E，左项严格正。这条检验只需 I 的正问题。它利用整张截球的正行上界，允许截球处的 G 有任意多块。

**范围。** (2) 在 \(P_I\) 要求合适的压力符号，(7) 在 \(P_J\) 的负向部分可能抵消。一般 X 对没有理由自动通过这些检验。这里也没有得到互不包含的精确同测反例。
