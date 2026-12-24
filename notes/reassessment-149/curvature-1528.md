# 第 1528 轮　调和环最小曲率的内正性和边界线性增长

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [凸环的初步凸性](ring-630.md) · [平均方法](mix-1528.md)

设 \(I\Subset O\) 为三维有界光滑凸域，W 为其间的开环。h 在 W 调和，外壁零、内壁一。原点在 I 内。由 Hopf 引理和调和函数 \(-x\cdot\nabla h\) 的最小值原理，\(-x\cdot\nabla h\ge c>0\) 于闭环。超层体（含内芯）凸，见 [630 第一节](ring-630.md) 对 \(1-h\) 的中点证明。此处给出本次扰动所用的更强结论和推导。令 \(\lambda(X)\) 为过 X 的等值壁相对于指向 h 减小一侧的外法向的最小主曲率，球面取正。则
\[
              \lambda(X)\ \ge\ c_0\min(h(X),1-h(X)) .                \tag{1}
\]
常数可依赖两件。两端只需光滑、凸，允许平片。本节不涉及任何波数。

[Weinkove 的两点法](https://msp.org/pjm/2018/295-2/pjm-v295-n2-p13-s.pdf)给这一类问题的背景。下述计算直接给出零曲率端所需的单侧估计，并包括曲率重根。

## 一　最小主曲率的下测试

在每个内点 P 取正交坐标 \(X=(x_1,x_2,z)\)，原点在 P，z 朝外，第一、二轴为主方向。局部反解 \(z=f(x,t),\ t=h(x,z)\)。计算均在 \((x,t)=(0,h(P))\) 处取值，除非说明在邻域内。写 \(b=f_t<0,\ v=f_{1t}\)，则
\[
 f_i=0,\quad (f_{ij})_{1\le i,j\le2}=\operatorname{diag}(-\lambda,-\mu),
                    \qquad 0\le\lambda\le\mu .
\]
对任意光滑函数 \(\phi(x,t)\)，
\[
   L\phi=f_t^2\Delta_x\phi-2 f_t\sum_{i=1}^2 f_i\phi_{it}
                           +(1+|D_x f|^2)\phi_{tt}
      =f_t^2\,\Delta_X(\phi(x,h(X)))\big|_{z=f(x,t)} .             \tag{2}
\]
因 \(\Delta_Xh=0\)，直接用链式法则得出。特别 \(Lf=0\)，\(f_{tt}=b^2(\lambda+\mu)\)。设 L 的系数阵为 \(A(Df)\)，在 \((x,t)\) 中置
\[
  {\cal L}\phi=L\phi+\big(A'(Df)[D\phi]\big):D^2 f .
\]
对 \(Lf=0\) 连续作两次 \(\partial_1\)，得
\[
\begin{split}
 {\cal L}(-f_{11})
   &= 4 b v\,\Delta_x f_1 -4b\sum_i f_{i1} f_{it1}
       +2v^2\Delta_x f-4v\sum_i f_{i1} f_{it}
       +2\sum_i f_{i1}^2 f_{tt}\\
   &\le 4 b v(f_{111}+f_{221})-2 v^2(\lambda+\mu)+C\lambda .        \tag{3}
\end{split}
\]
缩小坐标盒所需的下界及全部三阶资料有统一界，由光滑紧闭环和非零梯度给出。常数不含主曲率差的倒数。

不对最小本征值求二次微分。把切向坐标向量续为
\(\xi=(1,c x_2)\)，c 为待定常数，取其实际法曲率
\[
      B(x,t)=\frac{-D^2_x f[\xi,\xi]}
          {(1+|D_x f|^2)^{1/2}(|\xi|^2+(D_x f\cdot\xi)^2)} .
\]
邻域上 \(B\ge\lambda\)，在 P 处相等。分母在该点为一、梯度零，故 \(DB=-D f_{11}\)。在 P 作二阶导，\(\xi\) 的变化产生
\[
  {\cal L} B
      \le {\cal L}(-f_{11})-4b^2 c f_{122}
                       +2b^2 c^2(\mu-\lambda) + C\lambda .          \tag{4}
\]
分子给 \(-4b^2 c f_{122}+2b^2 c^2\mu\)，分母的 \(|\xi|^2\) 给 \(-2b^2 c^2\lambda\)，其余二阶项乘 \(\lambda\)。取 \(c=v/b\)，交叉项精确抵消，余下的两项曲率为 \(-4v^2\lambda\)。由 (2) 及一阶系数的有界性，作为物理空间的函数，B 在 P 满足
\[
                       \Delta B\le C(|\nabla B|+B).
\]
于是任意在 P 从下接触 \(\lambda\) 的 \(C^2\) 函数 \(\varphi\) 也满足
\[
                 \Delta\varphi(P)\le C(|\nabla\varphi(P)|+\varphi(P)).
                                                                    \tag{5}
\]
确实 \(\varphi\le\lambda\le B\) 且三者在 P 相等。一阶相同且 \(\Delta\varphi\le\Delta B\)。重根时任取一组正交主方向即可。

## 二　不借助特征值可微性的屏障

等值壁为闭光滑面，每一张都有双主曲率严格正的一点，取任一外包球的接触点作二阶比较即可。因闭环光滑紧致，\(\lambda\) 连续。若 W 内有零点，则 \(\{\lambda>0\}\) 在 W 内有相对边界点。于正集内取足够靠近边界的一点 Z，使其到零集距离 R 小于到环壁距离。开球 \(B_R(Z)\) 正，球面上有零点。对 \(R/2\le r=|X-Z|\le R\) 取
\[
      \phi(X)=a(e^{-L_0r^2}-e^{-L_0R^2}) .
\]
取 \(L_0\) 足够大，\(4L_0^2 r^2-6L_0>C(2L_0r+1)\)，则对任意 \(a>0\) 有
\(\Delta\phi>C(|\nabla\phi|+\phi)\)。取 a 小，使内球面 \(\phi<\lambda\)。若环中 \(\lambda-\phi\) 有负最小值，则将 \(\phi\) 下移该常数给违反 (5) 的下测试。因此 \(\lambda\ge\phi\)。在大球面零点，\(\phi\) 于球外负，仍为下测试，也违反 (5)。内正性得证。

对 W 的两端取固定小半径 R 的内切球，球心沿流体环一侧的法线取，Z 到边界距离为 R。所有小球面 \(r=R/2\) 在同一紧内集上，故屏障 a 统一可用。沿每条内法线得
\(\lambda\ge c\operatorname{dist}(X,\partial W)\) 于边界管，内紧集由正性补全。h 一阶有界给 (1)。特别若在端点某一指定切方向的法曲率为零，它沿任何以 h 或 \(1-h\) 为内参数的光滑横截图，在该方向光滑续取时至少线性变正。

## 三　径向形式与稳定性

记等值面为 \(X=\theta/P(\theta,t),\ \theta\in S^2,\ 0\le t\le1\)。正函数 P 对 t 严格递增，\(P_t\) 上下有正界。令 \(\nabla_S^2\) 为单位球面共变 Hessian，\(\gamma\) 为圆度量。定义
\[
       A(\theta,t)=\nabla_S^2P+P\gamma .
\]
这是径向函数倒数的曲率检验。令 \(p(X)=|X|P(X/|X|,t)\)。在 \(p=1\) 上外法向为 \(\nabla p/|\nabla p|\)。D²p 的径向槽为零，正交切平面上为 \(A/|X|\)。对球面向量 e，径向图的切向量是 \(e/P-\theta P_e/P^2\)，故其第二基本型为 \(A[e,e]/(P|\nabla p|)\)。于是
\[
       A(\theta,t)\ge c\min(t,1-t)\gamma .                         \tag{6}
\]
反向只用凸性时，\(A\ge0\) 使 p 凸，由非零直线段的二阶导及过原点直线的正齐次性得出。\(A>0\) 给闭面正曲率。

参考两件作充分小 \(C^6\) 光滑法图变动，仍内外分离且关于原点严格星形。给定两件时的 P 在 \(C^3(S^2\times[0,1])\) 连续依赖这些图。具体将原环两侧的法管内沿法向加截断位移，拉回到原环。拉回调和算子收敛为 \(H^5\to H^3\) 的有界算子，因为只用到映射导至五阶及低阶逆。原环齐零逆由能量法、Poincaré 和 [Evans §6.3 Theorem 5](https://www.cs.mcgill.ca/~akroit/math/diffeq/Evans%20Partial%20Differential%20Equations.pdf#page=329) 有界。拉回解减去原解有齐零边值，由逆扰动得 \(H^5\) 收敛，三维嵌入 \(C^3\)。沿实径用下界 \(-x\cdot\nabla h\ge c\) 和隐函数逐阶求导得结论，两端只取闭环内极限。也可用不动坐标先作原环的固定径向参数化，将变环的径向插值同胚用作上述拉回映射。

若变动后的 I 仍凸，O 可非凸，则对每个预先给定的 \(0<\tau<1\)，变动充分小时
\[
        A(\theta,t)>0,\qquad \tau\le t<1.                          \tag{7}
\]
只需查 \(t=1\) 附近。在参考的单位切向丛上，对 \(A(1)[e,e]=0\) 的所有方向，由 (6) 得 \(\partial_t A(1)[e,e]\le-c\)。该负号在此紧集邻域及靠近一的一段上保持，对扰动也保持。新的 \(A(1)\ge0\)，由积分即得 (7)。其余端部方向由参考严格正性和紧性处理。中段直接用 (6)。

## 四　首次 Danus 复核要求的三个边界细节

[第一份提案](../../experiments/danus/signed-runs/round1528-curvature/proposal.json)的[回执](../../experiments/danus/signed-runs/round1528-curvature/gateway-01.json)拒绝了简写的两端论证。[第二份](../../experiments/danus/signed-runs/round1528-curvature/proposal-02.json)保留原量词并补足如下。

1. 由最大值原理，环内 \(0<h<1\)，取 \(h=1/2\)。内外任一径向线段上存在此值。该层为闭环中的闭集，避开两壁，所以为紧的内点集。梯度非零使它成为无边正则曲面。向 I 延 h 为一，则 \(\{h\ge1/2\}\) 的边界恰是该层，法向 \(-\nabla h/|\nabla h|\) 向外。自原点的最大半径 R 在此边界取得；由法向和内侧确定，垂直轴取向外半径方向时该层图在球图 \(\sqrt{R^2-|x|^2}-R\) 下方并在零处相切，故 \(-D^2 f\ge R^{-1}{\rm Id}\)，给所需正点。
2. 在整闭环可直接取 \(-D^2 h/|\nabla h|\) 在梯度正交面的限制，其较小本征值连续。内点为所用 \(\lambda\)，边界由闭包收敛给非负。对固定半径的内切球，外球面屏障为零，所有可能的接点均有 \(\lambda-\phi\ge0\)，内球面由紧内正性可取统一 a。闭球环上若有负最小值，它一定在两个球面之间，故是 W 内点，可用 (5)。不必将 (5) 用在原边界上。
3. 取 R 小于两端距离四分之一及两端法管半径。从任一壁向 W 内沿法向走距离 \(s\le R/2\)，屏障给
\[
 \lambda\ge a(e^{-L_0(R-s)^2}-e^{-L_0R^2})
                  \ge a L_0R e^{-L_0 R^2}s .
\]
每个这样的领内点均由法投影给出。分别从外零、内一出发沿该段积分，外领 \(h\le\|\nabla h\|_\infty s\)，内领 \(1-h\le\|\nabla h\|_\infty s\)。两领之外为内紧集，\(\lambda\) 有正最小值，取两种下界中较小者得到 (1)。
