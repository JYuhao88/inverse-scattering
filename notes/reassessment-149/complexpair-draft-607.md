# 第 607 轮　复共轭双点源的实奇环与三变量区间检验

[333 整实相代价](size-333.md) · [582 真壳像](tangent-582.md) · [602 四维试验](cylinder-602.md) · [603 双实点源](baseline-603.md) · [588 完整行波](centers-588.md)

**状态。** 对下述第一相候选，虚位移 \(0\le\tau\le0.9\) 和 \(\tau\ge3.55\) 有解析排除。中间段的轴向估计已给出，横向估计归约至 §6 的紧盒不等式 (14)。**该紧盒已由 120 位 Arb 区间运算覆盖，故全参数排除 (2) 的共轭复单极对。** 各小数阈值均按有理数理解。只研究正距严格嵌套。

## 1　同一真实夹层上的问题

缩放至 \(k=1\)。沿用 [582 §1](tangent-582.md) 的实 Dirichlet 核 \(E\)，内件 \(I\Subset O\)，壳 \(W=O\setminus\bar I\)。设
\[
 R(x)=\Re(\xi e^{id\cdot x})+H(x),\qquad
 H(x)=\mathbb E_\omega g(\omega)e^{i\omega\cdot x},\quad
 |\xi|=1,\quad d\in S^2,\quad
 R|_{\partial I\cup\partial O}=0,\quad g\in GE.                      \tag{1}
\]
球面积取概率归一，\(g(-\omega)=\overline{g(\omega)}\)。只问 (1)，不要求第二相。假设校正谱来自两个复共轭单极，中心 \(c\pm i\tau e\)，其中 \(c\in\mathbb R^3,\ |e|=1,\ \tau\ge0\)。平移到 \(c=0\)，相位吸收到 \(\xi\)。因实结构，两个系数共轭，所以
\[
            g(\omega)=A\cosh(\tau\mu)+iB\sinh(\tau\mu),
            \qquad A,B\in\mathbb R,\quad \mu=e\cdot\omega.           \tag{2}
\]
在 \(\tau=0\) 时直接用 [603](baseline-603.md)，下文取 \(\tau>0\)。

用 [333 §§1–3](size-333.md) 的零壁下界及 [582 (2)](tangent-582.md) 的自配对，得
\[
    3<\sigma:=\|g\|_2^2=-\Re(\bar\xi g(d))\le|g(d)|.
\]
下界在取得完整实零壁后不需第二相，见 [603 §1](baseline-603.md)。记
\[
 p=\tau|e\cdot d|,\quad
 \lambda=\frac12\left(\frac{\sinh(2\tau)}{2\tau}-1\right),\quad
 \sigma=(1+\lambda)A^2+\lambda B^2 .
\]
则 \(\sigma\le\max\{\cosh^2 p/(1+\lambda),\sinh^2p/\lambda\}\)。前一商是后一商与一的加权平均。因此
\[
         \sigma\le\frac{\sinh^2p}{\lambda},\qquad
         (A^2+B^2)^{1/2}\le\frac{\sinh p}{\lambda}
                          \le K(\tau):=\frac{\sinh\tau}{\lambda}.   \tag{3}
\]

以下用 \(z=d\cdot x,\ \rho=|x-zd|,\ r=|x|\)。写 \(N(x)^2=H^2+(\partial_d H)^2\)。在外壁上凡 \(d\) 切壁处有 \(N=1\)，因为在该点 \(R=\partial_d R=0\)。

### 四维试验允许的高度

由 [602 §2](cylinder-602.md)，\(\lambda_4(O)\le1\)。内件的 \(R\) 延零提供一条方向。夹层中 \(R\) 是非辐射模，\(g\ne0\) 的原像给同频独立模，连通壳的简单首模另给一条低于一的方向。因此下列两条不等式不能同时成立，
\[
        N(x)<1\quad(\rho\ge3.9),\qquad
        |H(x)|<1\quad(|z|\ge2\pi).                                  \tag{4}
\]
事实上最大横半径点为相切点，第一条使横半径小于 \(3.9\)。达到 \(|\Re(\xi e^{iz})|=1\) 的水平面相距 \(\pi\)，在 \(|z|\ge2\pi\) 的这些平面不能碰壁，也就不能碰外件。夹住 \([-2\pi,2\pi]\) 的最近两张此类外侧平面相距严格小于 \(6\pi\)，故至多 \(5\pi\)。恰在端点的平面也可用。若外件落在更远处，由连通性至多占一个长度 \(\pi\) 的间隔。

半径 \(3.9\)、高 \(5\pi\) 的圆柱至多容纳三个 Dirichlet 值不超过一，按重数计。横截面首模与第四纵阶配对给严格大于 \((2.4/3.9)^2+16/25>1\)。非首横模至少给 \((3.825/3.9)^2+1/25>1\)。这里用普通 Bessel 的 \(j_{0,1}>2.4,\ j_{1,1}>3.825\)。令 \(y=t^2/4\)，\(2J_1(t)/t\) 在 \(0\le t\le3.825\) 的下界为
\[
   1-y/2+y^2/12-y^3/144+y^4/2880-y^5/86400.
\]
由交错余项即得。其导数至多 \(-1/2+y/6-y^2/64<0\)，右端点函数值大于 \(0.0007\)。由 \(J_0'=-J_1\) 及 \(J_0(2.4)\ge\sum_{m=0}^5(-1.44)^m/(m!)^2>0\) 得另一界，也可知 \(J_0\) 第二根在 \(J_1\) 首根之后。更高角阶由径向势单调即可。这个高度比 602 增加了 \(\pi\)，故在此重新核查了两条圆盘根界。

## 2　小虚位移

设 \(0<\tau\le0.9\)。令 \(x_0=(1+\lambda)A^2/\sigma\) 为偶项在总平方范数中的比例。保留两种奇偶权给
\[
  \sigma\le x_0\,\frac{\cosh^2\tau}{1+\lambda}
             +(1-x_0)\,\frac{\sinh^2\tau}{\lambda}
       \le 3.33-1.77x_0 .                                           \tag{5}
\]
两商均递增，因对 \(0<u<1\) 而言 \(\cosh(\tau u)/\cosh\tau\) 和 \(\sinh(\tau u)/\sinh\tau\) 均递减，分别用 \(v\tanh v,\ v\coth v\) 递增。将比值平方在 \([0,1]\) 上积分再取倒数即可。在 \(0.9\) 两商分别小于 \(1.56,3.33\)。

令 \(q\) 为 \(g\) 去掉零及一次球谐后的余项。偶项除掉常数后的相对二范数至多
\[
      \frac{\tau\sinh\tau}{\sqrt{45(1+\lambda)}}
      \le\frac{\tau\sinh\tau}{\sqrt{45(1+\tau^2/3)}}<0.123 .
\]
因为 \(\cosh(\tau\sqrt y)\) 对 \(y\in[0,1]\) 的 Lipschitz 常数为 \(\tau\sinh\tau/2\)，而 \(\operatorname{Var}(\mu^2)=4/45\)。奇项除掉一次谐波后的相对二范数至多
\[
 \frac{\sqrt3}{\tau}
   \left(\frac{\tau^3}{6}\frac2{\sqrt{175}}
       +\frac{\sinh\tau-\tau-\tau^3/6}{\sqrt{11}}\right)<0.039 .
\]
确实 \(\|\mu^3-3\mu/5\|_2=2/\sqrt{175}\)，余下高项以 \(|\mu|^5\) 控制，\(\sqrt\lambda\ge\tau/\sqrt3\)。两条纯数上界均在 \(0.9\) 代入递增函数。于是
\[
           \frac{\|q\|_2}{\sqrt\sigma}\le
        \sqrt{0.039^2+(0.123^2-0.039^2)x_0}\le0.039+0.175x_0 .
\]
由 [602 §3](cylinder-602.md)，在 (4) 各自区域，低阶输入到所需读数的算子范数至多 \(\sqrt{49/200}<0.495\)，余项至多一。这里轴向区域已缩小，低阶值读数仍有同一上界。两种读数均至多
\[
          (0.534+0.175x_0)\sqrt{3.33-1.77x_0}<1.
\]
平方后求导，最大值的参数在 \(0.237<x_0<0.238\)，上式小于 \(0.983\)。与 (4) 的几何结论矛盾。

## 3　复点源的实奇环和整波估计

### 奇环必须留在内件闭包

这是使用真实壳像的另一处。令 \(Q_\pm(x)=(x\mp i\tau e)^2\)，平方双线性。两者共同的实零集为
\[
                 \mathcal C=\{e\cdot x=0,\ |x|=\tau\}.
\]
有 \(\mathcal C\subset\bar I\)。取实现 \(g\) 的实模 \(b\)，则内件外域的出射单层 \(S_I^+q_I(b)\) 远幅为 \(g\)。记 \(\gamma=(A+iB)/2\ne0\)。在远处由 Rellich，该单层等于
\[
       \gamma\,e^{i\sqrt{Q_+}}/\sqrt{Q_+}
         +\bar\gamma\, e^{i\sqrt{Q_-}}/\sqrt{Q_-} ,
\]
根从远处实部为正的支开始，两根互为共轭。若有环点在内件开外域，避开实环从远处沿实外域路径逼近它。删去光滑圆环不破坏开域的道路连通性，可在沿路小球内用折线微扰。两根沿路径仍互为共轭。环点附近 \(\Re Q_+,\Im Q_+\) 的梯度独立，可作两个实坐标。在小穿孔扇区内取同一支，则主项为 \(2\Re(\gamma/\sqrt{Q_+})\)，其余有界。选扇区内一般辐角趋近原点，主项无界，与单层在那里光滑矛盾。没有假设在整个删环外域上能预先选定单值根。

故任取单位 \(v\perp e,d\)，外件最大 \(v\cdot x\) 处有 \(v\cdot x\ge\tau\)，且 \(d\) 切壁。下节只需排除这样的一个点。此结论对 \(e\parallel d\) 亦适用。

### 实点处的复参数

取
\[
  w^2=\tau^2-r^2+2i\tau e\cdot x,\quad w=s+i u,\quad s\ge0,\qquad
  D=|w|^2=r^2-\tau^2+2s^2 .
\]
有 \(su=\tau e\cdot x,\ 0\le s\le\tau\)。后者由
\[
           |x-(e\cdot x)e|^2
             =(\tau^2-s^2)(1+u^2/\tau^2)                           \tag{6}
\]
得到。球平均及其整延拓给
\[
 \psi=\mathbb E e^{\tau\mu+i\omega\cdot x}=\frac{\sinh w}{w},\quad
 H=A\Re\psi-B\Im\psi,\qquad
 \partial_d\psi=(-z+i\tau d\cdot e)b(w),\quad
 b(w)=\frac{w\cosh w-\sinh w}{w^3}.
\]
两函数在 \(w=0\) 都按可去奇点取值。由 (3) 得
\[
    N^2\le\frac{\sinh^2 p}{\lambda^2}
             \left(|\psi|^2+(z^2+p^2)|b(w)|^2\right).               \tag{7}
\]
对 \(D>0\) 有
\[
 |\psi|^2\le\frac{\cosh^2 s}{D},\qquad
 |b(w)|^2\le\frac{\cosh^2 s}{D^2}
             \left(1+\frac{1-2s\tanh s}{D}\right).                  \tag{8}
\]
第二式写 \(w\cosh w-\sinh w=((w-1)e^w+(w+1)e^{-w})/2\)，以 \(e^{\pm s}\) 为权用 Cauchy，再用 \(|w\mp1|^2=D+1\mp2s\)。括号非负。

## 4　大虚位移

设 \(\tau\ge3.55\)。在上述支撑点 \(v\cdot x\ge\tau\)，故
\[
 z^2\le r^2-\tau^2=D-2s^2,\qquad
 D\ge\tau^2 f(t)^2,\quad t=s/\tau<1,\quad
                 f(t)^2=\frac{t^2(2-t^2)}{1-t^2}.                  \tag{9}
\]
第二个不等式由 (6) 的左端至少为 \(\tau^2\) 得到。

先取 \(0\le s\le1.65\)。用 \(\psi=\int_0^1\cosh(yw)\,dy\)，
\(wb(w)=\int_0^1 y\sinh(yw)\,dy\)，
\(b(w)=\int_0^1\int_0^1 y^2\cosh(hyw)\,dh\,dy\)，依次得
\[
 |\psi|\le\frac{\sinh s}{s}<1.52,\quad
 |wb(w)|\le\int_0^1 y\cosh(ys)\,dy<0.90,\quad
 |b(w)|\le b(s)<0.434 .
\]
各上界在 \(1.65\) 代入。由 (7)、(9) 得
\[
    N^2\le K(\tau)^2\left(1.52^2+0.90^2+0.434^2\tau^2\right)<1 .
\]
确实 \(K(\tau)\le 4\tau e^{-\tau}/(1-4\tau e^{-2\tau}-e^{-4\tau})\)，此上界及其乘 \(\tau\) 均递减，在 \(3.55\) 前者小于 \(0.413\)。

再取 \(s\ge1.65\)。有 \(1-2s\tanh s<0\)，且
\[
 K(\tau)\cosh s
 \le \frac{2(1+e^{-3.3})}{1-4(3.55)e^{-7.1}-e^{-14.2}}
                   \tau e^{s-\tau}<2.1\,\tau e^{s-\tau}.
\]
由 (7)–(9)，
\[
 N^2\le \frac{4.41e^{-2\tau(1-t)}}{f(t)^2}
            \left(2+\frac{(1-2t^2)_+}{f(t)^2}\right).              \tag{10}
\]
右端严格小于一，分三段核查。

* \(0<t\le0.62\)。用 \(f(t)^2\ge2t^2\) 得上界
  \(1.1025(2t^2+1)t^{-4}e^{-2\tau(1-t)}\)。令 \(t_0=1.65/3.55\)。到 \(t_0\) 用 \(\tau\ge1.65/t\)，上界递增，因为对数导数至少 \(3.3/t^2-4/t>0\)。从 \(t_0\) 到 \(0.62\) 用 \(\tau\ge3.55\)，上界对数凸，两端分别小于 \(0.76,0.89\)。
* \(0.62\le t\le1/\sqrt2\)。此时 \(f(t)^2\ge2.62t^2\)，括号至多 \(2.24\)。上界 \((4.41)(2.24)e^{-7.1(1-t)}/(2.62t^2)\) 递增，右端小于 \(0.95\)。
* \(1/\sqrt2\le t<1\)。令 \(y=1-t^2\le1/2\)，则 \(1/f(t)^2=y/(1-y^2)\)，\(1-t\ge y/2+y^2/8\)。又 \(-\log(1-y^2)\le1.151y^2\)，可用 \(-\log(1-z)/z\) 递增并取 \(z=1/4\)。故上界至多
  \[
       \frac{8.82}{3.55\exp(1)}
                      \exp((1.151-7.1/8)/4)<0.98 ,
  \]
  其中用了 \(y e^{-3.55y}\le1/(3.55\exp(1))\)。

这与支撑点 \(N=1\) 矛盾。以上完成大虚位移排除。

## 5　中间段的轴向界和远区

以下 \(0.9\le\tau\le3.55\)。令
\[
            T(\tau)=K(\tau)\cosh\tau
                     =\frac{2\tau}{1-2\tau/\sinh(2\tau)}.
\]
在 \(r\ge2\pi\)，由 (8)
\[
  |H|\le\frac{K(\tau)\cosh s}{\sqrt{r^2-\tau^2+2s^2}}
        \le \frac{T(\tau)}{\sqrt{4\pi^2+\tau^2}}<1 .               \tag{11}
\]
第二步因为对 \(0\le s\le\tau\) 中间量随 \(s\) 递增。确有 \(\tanh s/s\ge\tanh(3.55)/3.55>0.28\)，而 \(2/(r^2-\tau^2+2s^2)<0.08\)。最后一步在每段 \([a,b]\) 用
\[
 \frac{2b}{\sqrt{4(3.1415)^2+b^2}}\frac1{1-2a/\sinh(2a)}
\]
作上界，分段端点及上界如下。

| \(a\) | \(b\) | 严格上界 |
|---:|---:|---:|
|0.9|1.2|0.967|
|1.2|1.6|0.880|
|1.6|2|0.822|
|2|2.75|0.940|
|2.75|3.3|0.974|
|3.3|3.5|0.992|
|3.5|3.55|0.997|

这已给 (4) 的第二条，又给 \(T(\tau)<7.3\)。在 \(r\ge16,\ \rho\ge3.9\) 时，\(z^2+p^2\le r^2\)，\(D\ge r^2-3.55^2\)，所以 (7)–(8) 给
\[
   N^2\le\frac{7.3^2}{16^2-3.55^2}
       \left[1+\frac{16^2}{16^2-3.55^2}
                         \left(1+\frac1{16^2-3.55^2}\right)\right]<1 .
\]

## 6　三变量紧盒

只余 \(\rho\ge R_0=3.9,\ R_0\le r\le16\)。用变量
\[
   \beta=\sqrt{1-R_0^2/r^2},\qquad t=s/\tau,\qquad
 (\tau,\beta,t)\in [0.9,3.55]\times[0,0.97]\times[0,1].             \tag{12}
\]
上端 \(0.97\) 略放大。置
\[
  r^2=\frac{R_0^2}{1-\beta^2},\quad
  y=\frac{|e\cdot x|}{r}=t\sqrt{1-\frac{\tau^2(1-t^2)}{r^2}},
   \quad
  P=\tau
    \begin{cases}
       1,& y\le\beta,\\
       y\beta+\sqrt{(1-y^2)(1-\beta^2)},&y>\beta .
    \end{cases}                                                     \tag{13}
\]
第二式由 \(su=\tau e\cdot x\) 得到。由于 \(|z|/r\le\beta\)，将 \(e,d\) 分解到 \(\widehat x\) 及其正交平面上，用 Cauchy 并对 \(|z|/r\in[0,\beta]\) 取最大值，得 \(p\le P\)。函数 \(P/\tau\) 关于 \(y\) 不增、关于 \(\beta\) 不减。

令 \(s=\tau t,\ D=r^2-\tau^2+2s^2\)。由 (7)–(8)，**若能在 (12) 的整个紧盒证明**
\[
 \boxed{\quad
   \mathcal U=
      \left(\frac{\sinh P\,\cosh s}{\lambda}\right)^2
      \frac1D
      \left[1+\frac{P^2+r^2-R_0^2}{D}
                   \left(1+\frac{1-2s\tanh s}{D}\right)\right]<1 ,
       \quad}                                                       \tag{14}
\]
则 \(N^2\le\mathcal U\) 给出 (4) 第一条，结合 §5 即可排除中间段。这里只需要充分上界。某盒上界超过一不能当作反例。

### 区间伪码及认证凭证

可用有理端点二分，所有初始小数按精确十进有理数录入。下面每个上标 lo、hi 分别表示向外舍入的下、上端点，涉及初等函数的端点表达式也须作带误差的区间计算。写 max/min 时，若比较因精度不足而不确定，取保守端或提高精度。特别是 \(1-2s\tanh s\) 可变号。

    check(box):
        [a,b], [c,d], [e,f] = box                 # tau, beta, t
        r2lo = lower(R0^2 / (1-c^2))
        r2hi = upper(R0^2 / (1-d^2))
        slo, shi = lower(a*e), upper(b*f)
        ylo = max(0, lower(e*sqrt(1-b^2*(1-e^2)/r2lo)))
        if ylo <= d:
            Phi = b
        else:
            Phi = min(b, upper(b*(ylo*d + sqrt((1-ylo^2)*(1-d^2)))))
        lamlo = lower((sinh(2*a)/(2*a)-1)/2)
        Dlo = lower(r2lo - b^2 + 2*slo^2)
        Dhi = upper(r2hi - a^2 + 2*shi^2)
        require lamlo > 0 and Dlo > 0
        Jhi = upper(1 - 2*slo*tanh(slo))
        Chi = upper(1 + max(Jhi/Dlo, Jhi/Dhi))
        Uhi = upper((sinh(Phi)*cosh(shi)/lamlo)^2 / Dlo
                    * (1 + (Phi^2 + r2hi - R0^2)/Dlo * Chi))
        if Uhi < 1:
            return certified(box, Uhi)
        if depth_or_resource_limit_reached:
            return unresolved(box)
        left, right = bisect_longest_normalized_side(box)
        return combine_both_children(check(left), check(right))

\(\lambda\) 随 \(\tau\) 递增，\(s\tanh s\) 随 \(s\) 递增，其他单调性已在 (13) 说明。\(D_{\rm lo}\ge3.9^2-3.55^2\) 在精确端点下严格为正。若采用球算术，适合对同一端点表达式先做区间运算，再取所需的一侧端点。盒内两分支相接处可直接取 \(P_{\rm hi}=b\)。只有全部叶盒通过才构成 (14) 的证明，宜记录精度、叶盒数、最大深度、最大上界及未通过盒数。

**证明范围。** (14) 的机器部分见下节。§§1–5 是纸笔推导，有限标量中的指数、双曲函数小数界可由 \(\exp(x)\) 正项 Taylor 和及首遗漏项的等比上界核对，例如 \(0\le x\le15\) 取至第 100 项，负指数取倒数。未构造真像第一相，未涉及三实点、任意多极或一般紧源。未作全链形式核验。

## 7　区间核验与结论

[实际程序](../../experiments/certify_complex_pair.py) 以有理端点对三个归一化坐标轮流平分，每次一分为二恰好覆盖父盒。各端点表达式以 120 位 Arb 球包含，分支不使用浮点中心。若 \(y_{\rm lo}>\beta_{\rm hi}\) 不能严格认定，直接用 \(P_{\rm hi}=b\)。若 \(J_{\rm hi}\) 的正负不能认定，改用 \(1+|J_{\rm hi}|/D_{\rm lo}\) 的包围。严格小于一方可接受。任何未决盒或总认证体积不为一均会失败退出。运行命令为仓库根目录的

    python3 experiments/run_remote.py --detach python experiments/certify_complex_pair.py
    python3 experiments/run_remote.py wait 20261217T140024Z-c5a144da

[记录](../../experiments/devcloud/20261217T140024Z-c5a144da/run.log) 给出共访问 30,919 盒，15,460 个叶盒，最大深度 22，未决和待查均为零。最大叶盒上端小于 \(0.999996\)，归一体积精确为一。[退出码](../../experiments/devcloud/20261217T140024Z-c5a144da/exit-code) 为零，[程序哈希](../../experiments/devcloud/20261217T140024Z-c5a144da/source-sha256) 与本地一致，[环境](../../experiments/devcloud/20261217T140024Z-c5a144da/runtime-version) 用 python-flint 0.9.0。认证的是 (14) 的充分上界，不是实际最大值，也未验证前五节的 PDE 推导。

至此所有 \(\tau\ge0\) 均与 (1) 矛盾。非零共轭复单极对可从真像第一相中排除。保留原稿文件名以便追溯，状态以本节为准。

**仅为取得支撑下界时的短证明。** 独立复核还给出不必选根的方法。取 \(v\perp e,d\)，单位复球上的曲线 \(\omega=e\cos z+v\sin z\)。真像壁积分与 (2) 在该曲线上由实 \(z\) 延到 \(z=i t\)。故
\[
 |\gamma|(e^{\tau\cosh t}-e^{-\tau\cosh t})
       \le |g(\omega)|\le(4\pi)^{-1}\|q_I(b)\|_1 e^{h_I(v)\sinh t}.
\]
取 \(t\to+\infty\) 得 \(h_I(v)\ge\tau\)，已足够用于 §4。§3 的奇环结论更强。
