# 第 1464 轮　每条出路都要穿过两实相承压的正尺度外壁

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [单壁有向弦](sheets-950.md) · [内壁短法向弦](pressure-1092.md) · [压力与整壁到达半径](pressure-1374.md) · [全壁实相代价](pressure-1442.md) · [公开交线](front-1069.md)

**纸笔推导，待独立审查。** 对固定异对，以下用原方向的整份物理压力。重点是严格嵌套。没有对称、凸性、谱位、无临界零、体表面积或统一图半径条件。不从内件推测外件必有某种特殊形状。

## 一　结论

设严格嵌套 \(I\Subset O\) 的两件同测。记 \(q=q_O\) 为指定束 \(p=e^{ikd\cdot x}\) 的真实外件法导，法向从材料指向外域。选
\[
 \Gamma=\partial O\subset B_R(0),\qquad
 0<\Delta\le{\rm dist}(\bar I,\Gamma),\qquad
 M\ge\int_{\partial I}|q_I|\,dS.
\]
给定 \(0<\eta<\Delta/8\)，取任意 \(y\in\bar I\) 和任意从 y 去无穷的连续路径 \(\gamma\)。记 \(T=\{x:{\rm dist}(x,\gamma)<8\eta\}\)。路径在全空间取，允许反复穿墙。对任意单位复数 a 令 \(q_a=\Re(aq)\)。存在仅依赖 \(k,R,\Delta,M,\eta\) 的显式正数 \(b,h,A_*\)，使
\[
 \mathcal H^2\{x\in\Gamma\cap T:\ |q_a(x)|\ge b,\
            \text{内外两侧均可在 x 处放半径 h 的开切球}\}
                         \ \ge\ A_* .                               \tag{1}
\]
这表示某个外壁集合在任意指定的空间分辨率上必须隔开内件和无穷远。对每个实相分别成立，不能要求所有 a 用同一批点。外压真实二维性在每条走廊内都留下定量约束。例如在其中先选 \(|q(x)|\ge b\) 的一处，再选使 \(q_a(x)=0\) 的 a，便有另一处 \(x'\) 使 \(|\Im(\overline{q(x)}q(x'))|\ge b^2\)。只用切球面积也能直接拒绝给定候选，不必先算 \(q_O\)。

[950](sheets-950.md) 配对同一实体的入弦端与出弦端，读的是模方之差。[1092](pressure-1092.md) 在固定真壁由压力控制到第二零点的法向距离。[1374](pressure-1374.md) 在压力模正下界及额外控制下要求整壁正到达半径。这里利用**内件解在外壁两侧是同一解析解**，把一条线上的所有交点同时除掉，控制小压力集合的总荷，即使面积无界。随后从外件的同一份复 Cauchy 数据单独移走一条走廊的一份实荷。没有从一个任意夹层本征模推出 (1)。

## 二　无面积因子的线交点估计

固定 \(0<r<\Delta\)，例如 \(\Delta/2\)，记
\[
 B=e^{kr}\left(1+\frac{M}{4\pi(\Delta-r)}\right),\quad
 L=3\pi R^2\lceil4R/r\rceil\,B/r,\qquad
 H(\tau)=\sup_{n\ge1}n\min(\tau,2^{1-n}),\quad0<\tau\le1 .
\]
有 \(H(1)=1,\ H(\tau)=O(\tau\log(2/\tau))\)。则
\[
 \|q\|_\infty\le B/r,\quad \int_\Gamma |q|\le L,\qquad
       \int_{\Gamma\cap\{|q_a|\le\tau B/r\}} |q_a|\le L H(\tau).       \tag{2}
\]
最后一式也可把 \(q_a\) 换成 q。若 \(|q(x)|\ge\tau B/r\)，则在 x 有双侧半径 \(r\tau/2\) 的开切球。

确实，内件总场 \(U=U_I=p-S^+q_I\) 在 \(\Gamma\) 为零，且 \(\nabla U=q\nu_O\)。这里 \(S^+\) 用 \(e^{ik|x-y|}/(4\pi|x-y|)\)。对每个 \(x\in\Gamma\)、实单位向量 e，\(f(z)=U(x+ze)\) 在复盘 \(|z|\le r\) 有解析延拓，\(|f|\le B\)。对每一源点 Y，平方距离关于 z 的两根模均为 \(|x-Y|\)，故取实轴正支的距离模至少 \(\Delta-r\)。其虚部模至多 \(|\Im z|\)，由 \(|(u+iv)\cdot(u+iv)|\le |u|^2+|v|^2\) 即得。全盘的单层和入射界随之成立。

对同线其余实零点 \(x+s_j e\) 取任意有限组，\(0<|s_j|<r\)，互不相同。除去中心及这些零点的盘 Blaschke 因子，最大模给
\[
        |e\cdot\nu_O(x)|\, |q(x)|=|f'(0)|
              \le \frac B r\prod_j\frac{|s_j|}{r}.                  \tag{3}
\]
空组并取法线得首界。若 \(x'\in\Gamma\setminus\{x\}\)，用过这两点的直线得
\[
 |\nu_O(x)\cdot(x'-x)|\le |x'-x|^2/(r\tau)
              \quad\text{当 } |q(x)|\ge\tau B/r .
\]
远于 r 时直接成立。展开两颗切球的距离平方，即知球内无别的壁点，沿法线的局部侧别决定全开球的侧别。

取任一正交标架 \(e_1,e_2,e_3\)。对 \(g=|q_a|\) 或 \(|q|\)，任意可测壁集 Z 有
\[
 \int_Z g\,dS=\sum_{i=1}^3\int_{e_i^\perp}
    \sum_{x\in Z\cap(u+\mathbb R e_i)}
                       |e_i\cdot\nu_O(x)|\,g(x)\,du .               \tag{4}
\]
投影面积公式在每项再给一因子 \(|e_i\cdot\nu_O|\)，三者平方和为一。几乎每条线与紧光滑壁横交于有限点。沿线把 \([-R,R]\) 分成 \(\lceil4R/r\rceil\) 段，每段长至多 \(r/2\)。某段有 n 个所计点时，每点在 (3) 可用其余 \(n-1\) 点。若还要求 \(g\le\tau B/r\)，该段内和至多 \(BH(\tau)/r\)。投影面积至多 \(\pi R^2\)，得到 (2)。若不用小量要求，直接取 \(\tau=1\)。这一步没有除以可能很小的投影余弦。

## 三　移走一条出路上的一实相

仅在本节，允许任意合法单件 O，取 \(y\in O\)，要求 \({\rm dist}(y,\Gamma)\ge\Delta\)，并给定 \(\int_\Gamma|q|\le L\)。对同样的 T、a 有
\[
                       \int_{\Gamma\cap T}|q_a|\,dS\ge m_*>0.       \tag{5}
\]
给出一套常数，不追求最优。以 \(S_c,S_s\) 分别记单层核的实部与虚部，\(b_a=\Im(aq)\)。在路径周围用
\[
         V=\Re(ap)-S_c({\bf1}_{\Gamma\setminus T}q_a)+S_s b_a .
\]
正弦核在全空间解齐次 Helmholtz 方程，含原点。故 V 在距路径小于 \(8\eta\) 的区域解同一方程。由材料内 \(p=S^+q\)，在 \(B_\eta(y)\) 上恰有
\[
 V=S_c({\bf1}_{\Gamma\cap T}q_a),\qquad
 |V|\le \frac{m}{4\pi(\Delta-\eta)},\qquad
 m=\int_{\Gamma\cap T}|q_a|.
\]
把整份 q 直接换成一份实投影来重现平面波并不成立，保留的正弦项不可少。

令 \(R_0=R+8\eta+L/\pi\)。截取路径至首次出 \(B_{R_0}\)，再沿 d 或 \(-d\) 中朝外的一条直线延长不超过 \(\pi/k\)，使终点 z 满足 \(|\Re(ap(z))|=1\)。延长段到整壁至少 \(8\eta\)，故仍可传播，且 \(|V(z)|\ge 1-2L/(4\pi(R_0-R))\ge1/2\)。

作四维调和提升 \(W(x,t)=e^{kt}V(x)\)。在上述紧路径各中心 \((x,0)\) 的半径 \(4\eta\) 球上，
\[
 \|W\|_\infty\le C:=e^{4k\eta}
          (1+L/(16\pi\eta)+kL/(4\pi)).
\]
前一源项距球至少 \(4\eta\)，后一源项用 \(|\sin ku|\le ku\)。沿这条路可选步长至多 \(\eta\) 的中心链，步数至多
\[
 N=\left\lceil (1+8(R_0+\pi/k)/\eta)^3\right\rceil+2 .
\]
取路径上极大 \(\eta/4\) 分离网，比较不交的八分之一半径球体积，按覆盖球在连通路径上的相接图取简单链，再添两端即可。

记各中心的四维半径 \(\eta\) 球上确界为 \(A_j\)。调和函数的球体二次平均开方对半径作对数凸比较，直接展开齐次调和项，均方是非负系数幂级数。用半径 \(\eta,3\eta,4\eta\) 及下一球各点的半径 \(\eta\) 球均值，有
\[
 A_{j+1}\le 9 A_j^\alpha C^{1-\alpha},\qquad
                  \alpha=\log(4/3)/\log4 .
\]
取 \(D=9^{1/(1-\alpha)} C\)，则 \(A_{j+1}/D\le(A_j/D)^\alpha\)。首球上界和终点下界给出可用的
\[
                 m_*=4\pi(\Delta-\eta)e^{-k\eta}
                         D(2D)^{-\alpha^{-N}} .                      \tag{6}
\]
于是任选 \(0<\tau<1\) 使 \(L H(\tau)\le m_*/2\)，由 (2)(5) 可在 (1) 取
\[
                b=\tau B/r,\qquad h=r\tau/2,\qquad A_*=m_*r/(2B).
\]
这些常数可能极小。结论是每条管内有指定面积的好点，不是整壁有统一正到达半径。

## 四　排除一类解析皱壁，允许面积无界

固定任意内件 I、正频率 k 和一件包住它的光滑参考体 \(O_0\)。设从某个 \(y\in I\) 沿一条射线只横穿外壁一次。在固定正交坐标 \((u,v,w)\) 中取 w 沿射线，交点附近外壁为 \(w=F(u,v)\)。选充分小但固定的 \(\eta>0\)，使射线的 \(10\eta\) 邻域所遇外壁都在这个图盒内部。修改外件为下列全空间解析剪切的像
\[
          (u,v,w)\longmapsto (u,v,w+a_\epsilon\sin(u/\epsilon)),
  \qquad 0<a_\epsilon\le a_0,\quad a_\epsilon/\epsilon^2\to\infty .
\]
\(a_0\) 取小于 \(\eta\) 及原净距的四分之一。取 \(\eta\) 时也令 \(8\eta\) 小于净距的一半。新外件仍为合法严格外包，体积不变，可取实解析参考壁。**对所有充分小 \(\epsilon\) 均排除同测**，不需预先知道参考对的判定。常振幅时局部面积趋无穷，若 \(a_\epsilon=\epsilon^{3/2}\)，则图还在一阶范数趋于参考壁。

验证。管内各点都有统一图盒余量。记 \(s=u/\epsilon,\ a=a_\epsilon\)，新高度 \(f=F+a\sin s\)。在图点 x 的两侧切球半径 H 若可用，则对任意近图点 \(x'\) 有
\[
       2H\,|\nu(x)\cdot(x'-x)|\le |x'-x|^2 .
\]
若 \(a\le\epsilon\)，在 \(u'=u\pm\pi\epsilon\) 中选使
\(|-2\sin s\mp\pi\cos s|\ge1\) 的一侧。减线性项后高度差的模至少 \(a-O(\epsilon^2)\)，梯度有界，点距 \(O(\epsilon)\)，故 \(H=O(\epsilon^2/a)\)。若 \(a>\epsilon\) 且 \((a/\epsilon)|\cos s|\ge1\)，用 \(u'=u+2\pi\epsilon\)，点距仍 \(O(\epsilon)\)，法向分量至少 \(c\epsilon\)，得 \(H=O(\epsilon)\)。余下 \(a>\epsilon\) 且 \((a/\epsilon)|\cos s|<1\)。若 \(a\le2\epsilon\) 仍用第一种检验。若 \(a>2\epsilon\)，取 \(u'=u+\epsilon\sqrt{\epsilon/a}\)。因 \(|\sin s|\ge\sqrt3/2\)，在此角步内正弦保持同号且模有正下界。二阶余项的模至少 \(c\epsilon\)，梯度有界，点距 \(O(\epsilon)\)，仍给 \(H=O(\epsilon)\)。各估计在管内一致。因 \(k,R,\Delta,M,\eta\) 可共同选定，违反 (1)。同样的排除允许管外任意重新设计，只要整件合法、包围球与净距界仍在、管内留足上述图盒余量。

## 五　互不包含时的公开壁版本

设两件不同且同测。用 G 表示公共流体无界分量，K 为其闭补集，\(\Gamma=\partial G\)，用两件分别在公开面上的真压力组成 q。由 [1069](front-1069.md) 可达交线只有有限条横交圈。G 中共同场在 K 内补零给 \(p-S^+q\)，因从 G 取零迹、分片分部时两场及一阶导数在接缝有界，挖管不留线荷。故第三节原样成立，取 \(y\in{\rm int}\,K,\ {\rm dist}(y,\Gamma)\ge\Delta\)，L 可用两整壁真压力一范数之和。此处没有把公共有界口袋内两总场相认。

若某一条管内的公开壁全部在一件的面上，且距另一闭件至少 \(\Delta\)，第二节只对 \(\Gamma\cap T\) 计点，用另一件总场作 U，(2) 的局部上界可与第三节给定的 L 分开选。于是该管仍有 (1)，切球按 K 的两侧理解。确实任一所查壁点的 r 邻域均避开另一闭件，邻域内其余公开壁点也有同一 U 零值。对穿过接缝的管，(5) 依旧成立，不能照搬统一解析盘。未证明每一固定异对均有一条管违反这些界。

