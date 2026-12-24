# 第 1340 轮　用纯束方向消除面积条件的全频双壁排除

[旋量压力](spin-1340.md) · [777 径向条件](radial-777.md) · [779 距离条件](lipschitz-779.md) · [1338 标量通量](twist-1338.md)

## 一　可直接用在固定对上的几何条件

以同一中心为原点，取光滑正径向图 \(a(\omega)<b(\omega)\)，分别围成内件 I、外件 O。平移给入射增加的常相位不会影响结论。对实入射方向 d，记
\[
    t=d\cdot\omega,\quad d_T=d-t\omega,\quad
        L_f=\nabla_{S^2}\log f,\quad
        \sigma_f=|L_f|/\sqrt{1+|L_f|^2}.
\]
若
\[
 \boxed{\begin{split}
   &2\max_{S^2} a^2\ \le\ \min_{S^2} b^2(1-\sigma_b),\\
   &(1-t)|L_a|^2\le 1+t,\\
   & d_T\cdot L_b\le (1-t)|L_b|^2 ,
 \end{split}}                                                      \tag{1}
\]
则该方向的每个正波数均排除同测。后两式逐点检查。最后一条特别允许外半径沿所有从上游至下游的半经线不增。中间一条允许内壁在下游逼近切向。两壁均无需曲率符号、面积积分、谱隙或单束大小估计。

证明。反设某一频率同测。取 [旋量稿](spin-1340.md) 的 \(n=x/r,\ r=|x|,\ A=1/r,\ T=0\)，并取
\[
          F=H=\max(0,\log(r^2/C)),\quad C=\max a^2,\qquad Q=e^H-1 .
\]
在 K 的邻域避开原点，(2) 的导数条件成立。内端 Q 为零，因严格星形，\(-1<-\sigma_a\)。外端 \(s=1-2C/b^2\ge\sigma_b\)。按两壁实体法向 \(\nu\)，写 \(\gamma=n\cdot\nu,\ z=d\cdot\nu,\ B=1-t+2\gamma z\)。内端 \(M=\tau^2\)，故由 (1)
\[
       e^F\gamma(1+M)B=B/\gamma\ \le\ 2(\gamma+z),                  \tag{2}
\]
因为 \(1-t\le 2\gamma^2\)。外端置 \(\lambda=\sqrt{s^2-\sigma_b^2}\)，有 \(0\le\lambda<\gamma\)。用端点根公式或将 M 有理化，
\[
      e^F\gamma(1-M)B=2B/(\gamma-\lambda)\ \ge\ 2(\gamma+z).         \tag{3}
\]
事实上 \(\nu=\gamma(n-L_b)\)，所以
\[
 B-\gamma(\gamma+z)
       =1-\gamma^2-t+\gamma z
       =\gamma^2\big((1-t)|L_b|^2-d_T\cdot L_b\big)\ge0 .
\]
当 \(\gamma+z<0\) 时 (3) 只用 \(B\ge0\)。外端 \(Q=1,\sigma_b=0\) 亦符合 (3)。

另一方面，在壳 W 中取 \(X=n+d\)，\(A=1/r\) 调和。对 U 作散度计算，
\[
 \operatorname{div}\{2\Re[(X\cdot\nabla\bar U+A\bar U)\nabla U]
       +X(k^2|U|^2-|\nabla U|^2)-|U|^2\nabla A\}
           =2A|\nabla U-n\partial_r U|^2 .
\]
右端由 \(\operatorname{div}X=2A,\ DX=A(1-nn^t)\) 得到。两壁上 U 为零，所以
\[
 \int_{\partial O}(\gamma+z)|q|^2-\int_{\partial I}(\gamma+z)|q|^2
       =2\int_W r^{-1}|\nabla U-n\partial_r U|^2>0.                 \tag{4}
\]
严格性来自任一开球上角导数全零便会使全部绕原点的旋转导数由唯一延拓消失于 I 的整个外域。远处的纯束与衰减散射项不允许球对称。由 (2)(3) 和旋量稿 (4) 得相反的非严格不等式，矛盾。

**权的余量。** 外壁实际只须
\[
             B\ge(\gamma-\lambda)(\gamma+z).
\]
更一般地，对旋量稿 (1)–(3) 的任意 n,H,F，只要存在向量场 X 及 \(a_*=\operatorname{div}X/2\) 满足
\[
  2\Re(DX\nabla\bar U\cdot\nabla U)-\Delta a_* |U|^2
\]
对每个可能的真实壳场积分严格正，且 \(X\cdot\nu\) 在内壁不低于旋量稿 (4) 的内系数、在外壁不高于外系数，就得到相同矛盾。可直接用对称微分半正定、\(\Delta a_*\le0\) 与开区严格性保证。例 (4) 的微分有一维核，已单独处理。

## 二　同心标量比较的反向余量可任意大

令 \(d=e_3,\ y=1-t\in[0,2],\ f=\omega_1^2-\omega_2^2\)，取
\[
 \log a_\epsilon=\tfrac14\cos\log(y+\epsilon)+f/32,\qquad
 \log b=\log3+y/25+\frac{\sin(512y)}{80\cdot512}+f/500,\qquad
                       0<\epsilon<1 .                              \tag{5}
\]
两图实解析、严格星形，内外实体及外域连通。各方位依赖 f，因而都不是绕 d 方向任一直线的旋转体。事实上各自关于两个过轴坐标面对称，若有此类轴，必经过质心，从而只能是原竖轴，而在赤道上的半径并非常数。

球面上 \(|\nabla_S y|=\sqrt{y(2-y)}\)，
\(|\nabla_S f|\le2\sqrt{y(2-y)},\ d_T\cdot\nabla_S f=-2t f\)，\(|f|\le y(2-y)\)。故
\[
 |L_{a_\epsilon}|\le(1/4+y/16)\sqrt{(2-y)/y},\qquad
 |L_b|<0.06,\qquad
 d_T\cdot L_b\le(-1/25+1/80+2/500)y(2-y)\le0 .
\]
第一式在 \(y=0\) 用 (1) 原式。又 \(a_\epsilon\le e^{9/32}<1.4,\ b>2.9\)，所以 (1) 成立，任何正波数沿 d 的完整远幅不同。

外壁非凸。沿 \(\omega=(\sin\theta,0,\cos\theta)\) 取近赤道点，使 \(0.99<y<1.01,\ \sin(512y)=-1\)。这样的 y 存在，因为区间长度大于一周期。令 \(g(\theta)=\log b\)，则
\(g''\ge(512/80)y(2-y)-0.06|1-y|-2/500>6\)。
沿经线的曲线二阶导与未归一化外法向 \(\omega-L_b\) 点乘为 \(b(g''-1-(g')^2)>0\)，违反支撑平面条件。

最后
\[
 \int_{S^2}|\nabla_S a_\epsilon|^2\longrightarrow\infty .
\]
因为 a 有统一正下界，f 项的导数有界，而主项的导数二范数平方为常数乘
\[
  \int_0^2\frac{y(2-y)}{(y+\epsilon)^2}
                   \sin^2\log(y+\epsilon)\,dy .
\]
限制在 \(\epsilon<y<1\)，再令 \(s=\log(y+\epsilon)\)，下界为
\(\frac12\int_{\log(2\epsilon)}^{\log(1+\epsilon)}\sin^2 s\,ds\)，趋于无穷。故内壁最大斜率趋于无穷，其凸性也必失效，因为若凸，统一的内球半径及外球半径之比是 \(\gamma\) 的正下界。

对该中心的 [1338 标量判据](twist-1338.md)，不管怎样选允许的 H，内端 \(0\le Q<1\) 保证 \(M\ge\tau^2\)，外端 \(M\ge0\)。故内端单位模系数的面积分至少为
\[
           \int_{S^2} (a_\epsilon^2+|\nabla_S a_\epsilon|^2),
\]
外端至多为 \(\int_{S^2} b^2\)。这两项沿相反方向无限分离。式 (4) 使用旋量使这一困难消失。本例仅比较同心标量判据，没有排除其它换心或非径向通量也能判定某些成员。本文方向依赖于 d 的条件不能直接推广到全部方向，更没有处理任意固定非星形对。
