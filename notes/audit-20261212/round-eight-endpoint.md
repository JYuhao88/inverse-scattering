# 第八轮　从闭圆盘的端点相切得到密度消失

[第七轮特征圆盘](round-seven-patch.md) · [向内积分](round-seven-disk.md) · [全频率参考体](round-eight-all.md) · [Danus 事实 f4c0343bb66efcd0](../../experiments/danus/signed-runs/round8-endpoint/f4c0343bb66efcd0.md)

## 1　几何固定后不限制频率

在实盒里整壁为一张小斜率图 \(x_3=f(p),\ p=(s,y)\)，流体在上。取第七轮多标点构造的一个标点，取 \(\delta>0\) 足够小使[圆盘几何估计](round-seven-patch.md)成立。准确说，使用一列中心值与中心斜率趋零的图，在实半宽 \(4\delta\)、虚半宽 \(\delta,3\delta\) 的闭复盒上有一致十阶界，\(\delta\downarrow0\)。下列论证适用于列中全部足够晚的图，指标只依赖几何。要求
\[
 f(i\delta,0)\in\mathbb R,\quad f_y(i\delta,0)=0,\qquad
 f(s,0)=G\big(s,\epsilon(\delta^2+s^2)^\beta\big)
\]
最后的公式取靠近 \(s=i\delta\) 的内侧。\(G\) 全纯、第二变量导数在 \((i\delta,0)\) 非零，\(\beta>10\) 无理，\(\epsilon\ne0\)，实轴上取正幂分支。记 \(U\) 为参考总场，\(A=(1+\nabla f\cdot\nabla f)\partial_3 U\) 为图的面积密度。

在图下取开区 \(\mathcal R\)。一点 \(x=(p,f(p)-h)\) 属于它，要求 \(h>0\)，整条竖直段在实盒内，且对所有 \(0\le h'\le h,\lambda\in[0,1],\theta\in S^1\)，从零出发的隐根
\[
 F=h'+f(p+i\lambda F\theta)-f(p)
\]
保持简单，\(|F|<3\delta/2\)，图函数的自变量严格留在开复盒内。紧参数集和隐函数定理保证这些性质在小扰动下保持。实际场通过[圆盘积分](round-seven-disk.md)沿每条竖直段向内延拓，在 \(\mathcal R\) 给出相容的实解析场。面积密度的全宽延拓由[局部复位移](round-eight-flow.md)保证。

若有严格内体 \(I\) 与该参考体同远场，则下列至少一项成立。

1. \(A(i\delta,0)=0\)。
2. 继续的总场在 \(\mathcal R\) 有一张光滑二维开零面片。

第七轮曾使用 \(|A(0)|\) 一致正下界与 \(k\delta\) 小来排除内壁。这里允许 \(k\) 任意大，转而直接检验两种失效方式。

## 2　第一接触与端点的区别

令
\[
 Z(t)=(it,0,f(it,0)),\qquad
 \mathcal D_t=\{x:(x-\Re Z)\cdot\Im Z=0,\ |x-\Re Z|\le|\Im Z|\}.
\]
只用第七轮修正后的[几何推导第 2、3 节](round-seven-patch.md)，包括第二横坐标的半径 \(t\sqrt{1+l^2}\)，其中 \(l=\Im f(it,0)/t\)。对 \(t<\delta\)，圆盘下方落在实体内的每一点都属于 \(\mathcal R\)。这里“下方”指在图面下方。此几何判断与 \(k\) 无关。

若第二项失败，\(\mathcal R\cap\bar I=\varnothing\)。否则沿一条竖直段从参考壁出发在 \(\mathcal R\) 内首次碰到 \(\partial I\)。相遇之前，内体真实总场与竖直延拓相等。接触点的小球内，内壁的流体侧连通，唯一延拓和连续取迹就给出第二项所述的整片零面，矛盾。图上方既无内体，故
\[
 \mathcal D_t\cap\bar I=\varnothing\quad (t<\delta),\qquad
 \mathcal D_\delta\cap I=\varnothing .
\]
后一条由圆盘随参数连续得出，允许圆周在最后时刻碰到内壁。此时没有复邻域内的核分母统一正下界，不能直接把第七轮的端点全纯论证套上去。

## 3　平坦体源代替壁密度

将内体的光滑散射修正从外侧光滑延入实体，保留外部不变。令 \(v\) 表示所得全局光滑函数，\(g=-(\Delta+k^2)v\)。则 \(\operatorname{supp}g\subset\bar I\)，且 \(g\) 在 \(\partial I\) 处所有阶导数为零。由整个空间出射唯一性，
\[
                    v(x)=\int_I \frac{e^{ik|x-y|}}{4\pi|x-y|}g(y)\,dy .
\]
沿 \(Z(t)=x+iV\) 从正距离开始延拓根。写 \(u\) 为 \(y-x\) 沿 \(V\) 的分量，\(\rho\) 为垂直分量的长度。对双线性平方 \(Q=(Z-y)\cdot(Z-y)\)，有
\[
 |Q|^2=\big(u^2+(\rho-|V|)^2\big)\big(u^2+(\rho+|V|)^2\big),
 \qquad |Q|\ge\operatorname{dist}(y,\partial I)^2 .
\]
因为第一因子恰是到特征圆周距离的平方，而圆周不进开实体。\(V=0\) 直接取点距离。每个固定阶的复核导数都由到壁距离的某个有限负幂控制，\(g\) 的平坦性可抵消该负幂。对每个 \(y\in I\)，延拓根在端点仍有非零极限。于是由支配收敛，沿该路径的总场 \(W\) 的全部固定阶环境导数都有有限极限。这里没有断言端点全纯。

因实图上的零迹及沿路径的全纯唯一性，
\[
  W(it,0,f(it,0))=0,\qquad
  A(it,0)=(1+\nabla f\cdot\nabla f)(it,0)\,\partial_3 W(it,0,f(it,0)) .
\]
取 \(m=\lceil\beta\rceil\)。对第一式沿 \(t\) 求导 \(m\) 次。路径低阶导数有界，而
\[
 \frac{d^m}{dt^m}f(it,0)\sim c(\delta-t)^{\beta-m},\qquad c\ne0 .
\]
这是 \(G\) 对第二变量的线性项和底数单零点产生的唯一最低非整数次幂。因此式中唯一可能无界的一项是这项乘 \(\partial_3 W\)，迫使后者趋零。密度连续到边，得到第一项。

该论证只用入射是整解及两场的出射修正相等，所以对复方向纯指数也成立。人工延拓入内的 \(v\) 只改变体源表示，未给实际障碍物增加介质或条件。
