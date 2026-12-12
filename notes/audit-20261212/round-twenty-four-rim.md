# 第二十四轮　焦盘两面不同，盘缘必有平方根分支

[本轮报告](round-twenty-four.md) · [精确焦盘](round-twenty-three-disk.md) · [横截积分](round-twenty-three-double.md) · [支撑管与球面均值](round-twenty-two-carrier.md) · [单射线计数](round-twenty-four-count.md)

## 1　主张

固定一件参考体 \(D<0\)，
\[
 D(x)=x^{\mathsf T}Qx+a(x\cdot x)^2-1,\quad
 Q=\operatorname{diag}(q_1,q_2,q_3),\quad 0<q_1\le q_2<q_3,\quad a\ge0.
\]
在同一束 \(P=e^{ikd\cdot x}\)、\(k>0,\ d\in S^2\) 下，总场为零 Dirichlet 迹，加在入射上的修正满足 Sommerfeld 条件。令 \(F\) 为总场从远区在最小凸载体外的单值延拓。上轮已得
\[
 K=\{x_3=0,\ H_0(x)=a|x|^4+\textstyle\sum_{j=1,2}
        (q_3 q_j+4a)x_j^2/(q_3-q_j)\le1\}.
\]

* 盘内每点的上、下两面各有实解析延拓。两面在任何内点都不可能是同一个芽，尽管个别点的值可以相等。
* 取任意盘缘点 \(p=\gamma(0)\)，\(\gamma\) 是盘缘的局部弧长参数，\(n\) 是向外的平面内单位法向，\(n'=\kappa\gamma'\)，\(\kappa>0\)。取 \(e=e_3\)，使用复坐标
\[
 Z=\gamma(s)+(w+b)n(s)+i(w-b)e,\qquad J=1+\kappa(s)(w+b).
\]
在附近的实割域上
\[
 \boxed{\sqrt J F=A(w,b,s)+\sqrt w\,B(w,b,s)+\sqrt b\,C(w,b,s).}
\]
右侧三系数全纯越过原点。实割域上 \(w,b\) 共轭，取主平方根。两个奇项中至少一个非零为芽。场值有界，但存在一个固定有限阶微分表达式，其模沿盘外趋近 \(p\) 的**每一条路径**发散。这个性质把凸载体的不可延拓加强到连很窄的实侧通道也不容许光滑场。

## 2　折叠点处只传播奇部

[Danus 事实 565eee4978bc42a5](../../experiments/danus/signed-runs/round24-fold/565eee4978bc42a5.md) · [核验 57cb5eab16a67958](../../experiments/danus/signed-runs/round24-fold/verification.json)

这一节可单独用于解析平面弧。设沿 \(0<w\le c,\ b=s=0\) 附近，场在
\[
 \Delta=n(0)\cdot(\Re Z-p)-|\operatorname{proj}_{n(0)^\perp}\Im Z|>0
\]
一侧全纯并满足 Helmholtz 方程。假设存在 \(h(0,0)=c>0\) 的全纯图
\(w=h(\zeta,s),\ b=\zeta^2\)，在一列 \(\zeta>0\) 趋零、\(s=0\) 的点有场为零的整个图芽。只需一个确定的图支。

度量为 \(4\,dw\,db+J^2 ds^2\)，取 \(Q'=\sqrt J F\)。方程变为
\[
 Q'_{wb}=\mathcal L Q',\qquad
 \mathcal L=-k^2-\frac{\kappa^2}{4J^2}
       -J^{-1/2}\partial_s J^{-1}\partial_s J^{-1/2},
 \qquad Q'_{w\zeta}=2\zeta\mathcal L Q'.
\]
最后一个微分算子中各乘子与导数按书写顺序复合。对正 \(w\) 的紧子段，\(\Delta=2\Re b+O(|s|^2)\)。在正实 \(w\)、\(b=s=0\) 展开，二次项为
\(-\kappa J(\Re s)^2/2-J(\Im s)^2/(2w)\)。所以局部 \(\Delta>0\) 蕴含 \(\Re b>0\)。

先定小 \(\rho\)，再取上述序列中的小 \(\varepsilon\)。固定小 \(a_0>0\) 后，\(|w-c|\le\rho,\ |s|\le a_0\varepsilon,\ |\zeta-\varepsilon|\le\varepsilon/4\) 安全。在放大的 \(\zeta\) 半径 \(2\varepsilon\) 上令 \(|h-c|\le\rho/4\)。记 \(f(w,s)=Q'(w,\varepsilon,s)\)，则小盒中
\[
 Q'=f(w,s)-f(h(\zeta,s),s)+TQ',\qquad
 Tu=\int_\varepsilon^\zeta d\beta\int_{h(\zeta,s)}^w
   2\beta\mathcal L(\alpha,\beta^2,s,\partial_s)u(\alpha,\beta,s)\,d\alpha .
\]
使用直线段，先对独立变量微分再代端点。令 \(\eta=a_0\varepsilon/(2N),\ z=|\zeta-\varepsilon|,\ r=|w-h(\zeta,s)|\)，\(L\ge1\) 控制图的 Lipschitz 常数。若输入上界为 \(M\)，在 \(s\) 缩小 \(j\eta\) 的盒上有
\[
 |T^j u|\le M(C_0\varepsilon/\eta^2)^j
       z^j[r+L(z+j\eta)]^j/(j!)^2,\qquad 0\le j\le N .
\]
归纳时 \(|2\beta|\le6\varepsilon\)，Cauchy 损失至多常数乘 \(\eta^{-2}\)。移动图的偏差至多 \(L(|\zeta-\beta|+\eta)\)，与前一步的 \(L(|\beta-\varepsilon|+(j-1)\eta)\) 相加受 \(L(z+j\eta)\) 控制。两个积分各给一个 \(1/j\)。在 \(j=N\) 时几何比至多
\[
 \frac{8e^2 C_0}{a_0^2}
       [5\rho/4+L(2\varepsilon+a_0\varepsilon/2)]<1/2 .
\]
这就得到跨 \(\zeta=0\) 的收敛级数。小安全盒内对原场用同一余项估计，故级数确实给原芽。沿正实段和连通的管侧作解析唯一延拓即可，无须控制原场在管边界的增长。

设延拓后关于 \(\zeta\) 的奇部为 \(V\)。其在 \(\zeta=0\) 处有已知零迹，满足
\[
 V(w,\zeta,s)=V(c,\zeta,s)+\int_0^\zeta d\beta\int_c^w
             2\beta\mathcal L V(\alpha,\beta,s)\,d\alpha .
\]
现在 \(w\) 可遍历 \([0,c]\) 的有界凸邻域。取固定 \(s\) 半径 \(\sigma\)，每步损失 \(\sigma/(2N)\)。在 \(|\zeta|\le b_0\) 时迭代上界为
\(M(C_0 b_0/\eta^2)^N|\zeta|^N|w-c|^N/(N!)^2\)，收小 \(b_0\) 就够。于是 \(V=\sqrt b\, C(w,b,s)\) 一直延拓到 \(w=0\)。在 \(w=c\) 附近，减去奇部后的余项关于 \(\zeta\) 偶，因而关于 \(b\) 正则。对任一正 \(w\) 紧子段，沿管内平移 \(\epsilon n(0)\) 的直线作有限次三圆估计。初始 Taylor 半径 \(D_0>0\)，其余处至少 \(c_0\epsilon\)，传播后至少 \(D_0^\theta(c_0\epsilon)^{1-\theta}\)，\(\theta>0\) 与平移量无关。它大于两倍平移量时就把余项延拓至该段。单个折叠尚不能给出原点的全部展开。

## 3　为什么本题恰有两个例外方向

[Danus 事实 6c12a77879f05795](../../experiments/danus/signed-runs/round24-rim/6c12a77879f05795.md) · [核验 d9427df80473091b](../../experiments/danus/signed-runs/round24-rim/verification.json)

记
\[
 \delta=-D(p)>0,\quad G=(Q+2a|p|^2)p,\quad
 A_0=Q+4app^{\mathsf T}+GG^{\mathsf T}/\delta .
\]
由上轮行列式公式，平面块满足
\(\delta\det((A_0-q_3)_{\rm pl})/\det((Q-q_3)_{\rm pl})=1-H_0(p)\)。
盘内由从中心的连续性知平面块严格小于 \(q_3\)，在盘缘其 \(q_3\) 特征方向正是 \(n\)，另一个特征值严格较小。竖直特征值为 \(q_3\)。

取支撑方向 \(n\)，实单位切向 \(t\)，\(L=n+it\)。沿 \(p+\tau n\) 从原壁实出口退向盘点。在这些点把 \(D\) 限制到方向 \(L\) 的直线，是至多二次式。用[上轮所用的可达根构造](round-twenty-three-disk.md)沿
\((D_L+\sqrt{D_L^2-2D D_{LL}})/(-2D)\) 的倒数取接触，根号实部非负。正高度内 \(D_n>0\)，支撑管内的场和反射场给出确定的零图芽。盘内选 \(n=\pm e_3\)，极限判别式为 \(4\delta(q_3-t\cdot A_0t)>0\)，即使端点的 \(D_n=0\) 仍是可达的简单根。用横截积分、三圆传播及球面均值，得到各自一面的延拓。

盘缘取平面内的 \(n\)。仍有上述判别式，例外恰为 \(t=\pm e_3\)。以正号为例，
\[
 D(p+wL)=-\delta+2wG\cdot n+
 w^2(n\cdot Qn+4a(p\cdot n)^2-q_3).
\]
重根 \(c=\delta/(G\cdot n)>0\)，接触处梯度非零且平行 \(L\)，故 \(D_b\ne0\)。这些恒等式沿解析弧成立。代 \(b=\zeta^2,\ w=c(s)+\zeta v\)，除 \(\zeta^2\) 后对 \(v\) 有两个不同单根。前述正高度的可达根对应 \(b=\tau/2,\ w=\tau/2+c_\tau,\ c_\tau\to c\)。抽取一列固定图支，便满足第 2 节的假设。反号同理，给出 \(\sqrt w B\)。

两项可以同时减去。在局部平面直角坐标 \(x,y\) 沿 \(n,\gamma'\) 写有符号距离
\(\rho=w+b=x+y^2a_1(x,y)\)，其中 \(a_1(0,0)=\kappa(0)/2>0\)。故
\(\Re\rho\ge\Re x+c_1(\Re y)^2-C_1(\Im y)^2\)。
管内 \(\Re x-|\Im Z_3|\) 至少为 \((\Im y)^2/(2\Re x)\)，收小邻域后两根都有正实部的自变量。在小高度 \(h>0\) 的虚切圆 \(p+h(n+it)\) 上，非例外方向有 \(\Re\rho\ge h-C_1h^2(1-t_3^2)>h|t_3|\)。例外方向则用上述奇部传播。因而减去两项再除 \(\sqrt J\) 的 Helmholtz 余项在整个圆周有延拓。球面均值将其带过 \(p\)，乘回 \(\sqrt J\) 得 \(A\)。这里用的是[支撑管中文稿](round-twenty-two-carrier.md)中的球面均值论证，对应事实 81cd4cba6bdabd31 的**第 5 步**，送审稿中的节号需依此读。

## 4　发散、两面以及障碍物的限制

若两奇部都不存在，\(F\) 在唯一暴露点 \(p\) 正则，可削去一小块支撑帽，与最小凸载体矛盾。设 \(\sqrt w B\) 的首项为 \(w^{j+1/2}f(b,s)\)。由方程中 \(w^{j-1/2}\) 的系数得 \(f_b=0\)。取 \(l\) 使 \(f^{(l)}(0)\ne0\)，则 \(\partial_w^{j+1}\partial_s^l(\sqrt J F)\) 有非零的 \(w^{-1/2}\) 主项。另一奇项和正则项经这些导数仍有界。交换 \(w,b\) 即为另一个情形。实割域上这给出有界解析系数的实坐标微分组合，不能靠改变接近方向消除发散。

若某盘内点两面同芽，沿连通盘内部的 Cauchy 迹解析延拓使处处同芽。在盘缘附近的负实 \(\rho\) 射线上，两根同时反号，因而两奇项之和须恒零。分别提升两个平方根变量后可只翻转其中一个，得两者各为零，矛盾。

**附记，未单独送审。** 若同测比较体 \(O\) 的外域去掉 \(K\) 后连通，则 \(K\subset\bar O\)。否则一个实外域小球见到两面，或从外域到盘缘的发散，与比较场的光滑性冲突。盘缘甚至不能在壁上。盘内接触时 \(K\subset\bar O\) 迫使局部壁与盘相切，比较场外侧可取对应一面解析延拓。于是整张比较壁局部包含在非平凡解析场的零集内，由 [Malgrange 定理](https://arxiv.org/abs/0710.3801)得壁解析。若 \(O\) 凸，去盘外域连通也可直接看出，在每个开半空间内都能沿水平截面绕开有界凸截面走向远区。此时盘内点若在支撑面上，整个盘必在该面上，与盘缘在体内矛盾。对一般非凸比较体不能擅自删除连通前提。
