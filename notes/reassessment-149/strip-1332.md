# 第 1332 轮　逆锥内的双壁和平坦性，平直条带的反模型与沿交线的解析半径

[等号接点](cone-1329.md) · [闭合区能量](closing-1331.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　只用开逆锥内的两张零面不够

取 \(T,k,\lambda>0\)，令 \(s=T-t\)，在开逆锥 \(0<s<T,\ x^2+y^2<s^2\) 上设
\[
 r=(s^2-x^2)^{1/2},\qquad \eta=\operatorname{arctanh}(x/s),
 \qquad s=r\cosh\eta,\quad x=r\sinh\eta .
\]
锥内恰有 \(|y|<r\) 和 \(r\cosh\eta<T\)。取 \(a=\pi/\lambda\)，两壁为 \(\eta=0,a\)，即 \(x=0,\ x=s\tanh a\)。它们都是类时平面，若用一次式 \(x,x-s\tanh a\) 取法向，则两法向的 Gram 行列式为 \(-\tanh^2 a<0\)。交线方向为 y。

**局部反模型。** 存在全空间光滑复波解
\[
                 V_{tt}-V_{xx}-V_{yy}=k^2V                         \tag{1}
\]
在开逆锥内实解析且不恒零，在两壁的锥内部分为零，在锥顶全阶平坦。对每个固定的有限 \(\eta\) 且 \(\sin(\lambda\eta)\ne0\)，在每个 \(0<r\le T/\cosh\eta\) 上，从 \(-r<y<r\) 得到的一元函数在 \(y=-r,+r\) **两端均无解析延拓**。特别地，失败范围包括整个 \(0<\eta<a\)，没有避开两壁的内条带可供一致延拓。

这一反模型只检验用 (1)、锥内零迹、解析性及闭锥光滑平坦性作推断的步骤。下文还证明两点。中心 y 导数若有一致阶乘界，直条带上即得零解。若场来自真实障碍物，则两张上述平面还会在初始圆周上强迫真实场全阶消失，故反模型没有给出原题反例。

## 二　具有正确质量项的解

设 \(\alpha=i\lambda,\ \beta=\alpha+1/2\)，取
\[
 f(u)=\begin{cases}e^{-1/u},&u>0,\\0,&u\le0.\end{cases}
\]
对 \(b=\alpha+j,\ j=0,1,\ldots\)，定义
\[
 M_b(r,y)=c_b\int_{-1}^1(1-v^2)^{b-1/2} f(y+rv)\,dv,\qquad
 c_b=\frac{\Gamma(b+1)}{\sqrt\pi\,\Gamma(b+1/2)} .
\]
正实数上的复幂取实对数。令 \((z)_j=z(z+1)\cdots(z+j-1)\)，\((z)_0=1\)。取
\[
 H(r,y)=\sum_{j\ge0}\frac{(k^2r^2/4)^j}{j!(\alpha+1)_j}M_{\alpha+j}(r,y),
 \qquad V=r^\alpha\sin(\lambda\eta)H(r,y).                         \tag{2}
\]
合并为一个积分即
\[
 H=c_\alpha\int_{-1}^1(1-v^2)^{\beta-1}
       \Psi\!\left(\tfrac{k^2r^2}{4}(1-v^2)\right)f(y+rv)\,dv,
 \qquad
 \Psi(z)=\sum_{j\ge0}\frac{z^j}{j!(\beta)_j}.                       \tag{3}
\]
因为 \(\Psi\) 整且权的绝对值为 \((1-v^2)^{-1/2}\)，在实变量的每个紧集，包括 \(r=0\)，级数和积分均可逐阶微分。

记 \(L_b=\partial_{rr}+(2b+1)r^{-1}\partial_r-\partial_{yy}\)。对 \((1-v^2)^{b+1/2}\) 求导并分部积分给出 \(L_bM_b=0\)。当 \(j\ge1\) 时，对 \(v(1-v^2)^{b-1/2}\) 分部积分又给
\[
 M_{b-1}=M_b+\frac{r}{2b}\partial_rM_b .
\]
两次边界项均为零。故
\[
 L_\alpha(r^{2j}M_{\alpha+j})
 =4j(j+\alpha)r^{2j-2}M_{\alpha+j-1}\qquad(j\ge1).
\]
代回 (2) 即 \(L_\alpha H=k^2 H\)。而
\(\partial_{tt}-\partial_{xx}=\partial_{rr}+r^{-1}\partial_r-r^{-2}\partial_{\eta\eta}\)，
\(\alpha^2=-\lambda^2\)，从而 (1) 成立，且两壁有零迹。

由 (3) 及 f 的平坦性，对每个 \(j,m,N\) 都有
\[
 \sup_{|y|\le 2r}|\partial_r^j\partial_y^m H(r,y)|=O_{j,m,N}(r^N)
 \quad(r\downarrow0).
\]
在 \(0<s\le 2T,\ |x|<s\) 中有 \(s\pm x\ge r^2/(4T)\)。因此 r 和
\[
 r^\alpha\sin(\lambda\eta)
       =\frac{(s+x)^{i\lambda}-(s-x)^{i\lambda}}{2i}
\]
的任一固定阶环境导数都至多按 \(r^{-1}\) 的固定幂增长。用光滑截断 \(\chi(y/r)\) 乘 (2)，取 \(\chi=1\) 于 \([-1,1]\)，支撑含于 \((-2,2)\)，再在 \(s\le |x|\) 补零。所得函数在闭锥邻域光滑，且在 \(s=|x|,\ y=0\) 上全阶平坦，包括锥顶。截断仅为构造光滑初值。在 \(t=0\) 取这个函数及其时间导数作 Cauchy 数据，它们光滑紧支撑。解全空间常系数波方程 (1)，由有限传播在开逆锥内与 (2) 一致，进而在闭锥上每阶导数相同。有限传播可直接用 [1329 第二节](cone-1329.md) 的局部能量。

## 三　两条特征边上的延拓失败

设 \(-r<y<r,\ r>0\)。在 (3) 中置 \(w=y+rv\)，得到
\[
 H=c_\alpha r^{-2\alpha}\int_0^{y+r}e^{-1/w}
            P(w)^{\beta-1}\Psi(k^2 P(w)/4)\,dw,\qquad
 P(w)=(w-y+r)(y+r-w).                                             \tag{4}
\]
再置 \(w=(y+r)z,\ 0<z<1\)。在每个这样的实点附近让 \(r,y\) 作小复变动，\(\Re(1/(y+r))\) 有正下界，\(w-y+r\) 一致远离零，另一因子为 \((y+r)(1-z)\)。故可按正实支全纯延拓积分，端点有可积控制。这证明锥内实解析。

先令 \(y=-r+h,\ h\downarrow0\)，固定 r。除去 \(c_\alpha r^{-2\alpha}\)，(4) 变为
\[
 \int_0^h e^{-1/w} (h-w)^{\beta-1}(2r-h+w)^{\beta-1}
        \Psi\!\left(\tfrac{k^2}4(h-w)(2r-h+w)\right)\,dw .
\]
置 \(w=h-h^2 z\) 后，除以 \(e^{-1/h}h^{2\beta}\)，指数因子变为 \(e^{-z/(1-hz)}\)，其余由常数乘 \(z^{-1/2}\) 控制。补零至 \(z>1/h\)，用受控收敛得原积分为
\[
 e^{-1/h}h^{2\beta}\big((2r)^{\beta-1}\Gamma(\beta)+o(1)\big).     \tag{5}
\]
主系数非零，故解不恒零。此处在 \(y\le-r\) 的 (3) 恒为零，从内侧趋于 \(-r\) 时全阶平坦，不能解析穿过。

另一端不能由平坦性直接判断。置 \(y=r+h\)，起先 \(h<0\)。除去同一个常数，(4) 为
\[
 \int_0^{2r+h} e^{-1/w}(w-h)^{\beta-1}(2r+h-w)^{\beta-1}
         \Psi\!\left(\tfrac{k^2}4(w-h)(2r+h-w)\right)\,dw .        \tag{6}
\]
从 \(w=r\) 切开，后段用 \(w=r+(r+h)z\) 在 \(h=0\) 邻域全纯。前段用 \(w-h\) 的主对数延拓到沿正实半轴切开的 h 小盘。固定充分小的 \(h>0\)，由上下半盘取竖直边值，因 \(|w-h\pm i\epsilon|^{-1/2}\le |w-h|^{-1/2}\) 且辐角有界，可逐点取极限再积分。上边值减下边值为
\[
 -2i\sin\big(\pi(\beta-1)\big)\int_0^h e^{-1/w}
     (h-w)^{\beta-1}(2r+h-w)^{\beta-1}
     \Psi\!\left(-\tfrac{k^2}4(h-w)(2r+h-w)\right)\,dw .
\]
此积分的渐近仍为 (5)，正弦因子也非零。若从 \(h<0\) 有一个过零全纯芽，由恒等定理该芽与两侧延拓相同，边值差应为零。矛盾。

所以每个 \(\sin(\lambda\eta)\ne0\) 的固定角上，两端都不能解析穿过，在 \(y=0\) 的 Taylor 半径至多为 r。在 \(\sin(\lambda\eta)=0\) 的角上，V 本身作为 y 函数为零，\(\partial_\eta V\) 则有同样的两端障碍，仍无环境解析延拓。其余两根极端母线 \(x=\pm s,\ y=0\) 上全阶平坦，锥内非零同样排除环境解析延拓。特别在初始圆周上，开条带所夹的**两段弧**均逐点缺少解析延拓。这与要求接点避开这些弧、由此取得额外延拓的设想相容。本例没有检验从真实接点分布导出一致解析估计的步骤。

## 四　平直双壁下沿交线的一致阶乘界足够

设 V 满足 (1)，在开逆锥内实解析，光滑到顶且在顶点全阶平坦。只在充分小 r 要求 \(\eta=0,a\) 有零迹。设某 \(L,C>0,\ 0\le\delta<2\) 使
\[
 |\partial_y^j V(r,\eta,0)|\le C r^{-\delta}L^j j!
 \qquad (j\ge0,\ 0<r<r_0,\ 0\le\eta\le a),                        \tag{7}
\]
其中 \(r_0\cosh a<T\)。例如在 y 中央有固定全纯半径及 \(O(r^{-\delta})\) 模界即够。则 V 在锥内恒为零。

确实，置
\[
 g_m(r,y)=\int_0^a V(r,\eta,y)\sin(m\lambda\eta)\,d\eta,\qquad m\ge1.
\]
由零迹和分部积分，
\[
 \big((r\partial_r)^2+(m\lambda)^2\big) g_m
                  =r^2(\partial_{yy}+k^2)g_m .
\]
在 \(y=0\)，\(g_m\) 任一 y 导数及其 \(r\partial_r\) 导数在 \(r=0\) 平坦。用 \(\log r\) 为自变量，从 \(-\infty\) 积分得
\[
 \partial_y^j g_m(r,0)=\int_0^r
       \frac{\tau\sin(m\lambda\log(r/\tau))}{m\lambda}
       \partial_y^j(\partial_{yy}+k^2)g_m(\tau,0)\,d\tau .         \tag{8}
\]
只在中心上迭代此式，未假定固定非零 y 时可令 r 降至零。核的绝对值至多 \(\tau\log(r/\tau)\)，对应正积分算子把 \(r^\gamma\) 变成 \(r^{\gamma+2}/(\gamma+2)^2\)，\(\gamma>-2\)。利用二项式、(7)，迭代 n 次给
\[
 |\partial_y^j g_m(r,0)|
 \le CaL^j(j+2n)!(L^2+k^2)^n
                  \frac{r^{2n-\delta}}{\prod_{\ell=1}^n(2\ell-\delta)^2}.
\]
固定 j，右端相邻项之比趋于 \(r^2(L^2+k^2)\)，故充分小 r 时极限为零。由正弦系完备性及连续性，每个 \(\partial_y^j V(r,\eta,0)\) 都为零。锥内解析性给出结论。此处 \(\eta\) 区间固定，分部积分和 (8) 都没有移动边界项，尚未由此证明曲壁版本。

## 五　真实场对两张平面的额外限制

再设开逆锥内实解析的 V 是 [1329](cone-1329.md) 的真实分支，\(\operatorname{dist}(0,K)=T\)。事实上只要上述两张平面各在开逆锥内有非空相对开零片，就可排除，不需要 (7)。

每个固定 \(\eta=b\) 的平面与锥内交集连通。故对 \(b=0,a\)，平面上的零迹成立于全部交集。反射 \(\eta\mapsto2b-\eta\) 保持 \(r,y\) 和 (1)。在该平面附近，V 与反射后取负的 V 有相同的值和一阶导数，因平面非特征，方程递推给相同的全射流，遂局部相等。这个恒等式延及
\[
       |y|<r,\qquad 0<r<T/\max\{\cosh\eta,\cosh(2b-\eta)\}
\]
的整个连通域。两次反射反复使用，得到所有 \(\eta=na,\ n\in\mathbb Z\) 的平面零迹。具体地，每一步对新角先取足够小 r 使原角及其反射角都在开逆锥内，再沿新平面作解析延拓。无需无穷次反射共用同一个 r。

固定 \(0<s<T\) 和 \(j\ge0\)，函数 \(x\mapsto\partial_y^j V(s,x,0)\) 在 \(x=s\tanh(na)\) 全为零。由于真实分支在闭锥有光滑波解延拓，这些零点从内侧趋向 \(\pm s\)，迫使每阶 x 导数在那里为零，否则首个非零 Taylor 项会阻止零点趋近。沿 \(s\mapsto(s,\pm s,0)\) 微分，由所有 x 导数均已为零，归纳得到每个 s 导数也为零。连续至 \(s=T\)，即初始截面上的两点 \((x,y)=(\pm T,0)\) 处有全零射流。

由初始数据 \(U,iU_z\) 和 Helmholtz 方程，真实物理场 U 在这两处的全部射流都为零。两点由初始开圆盘从外域可达，若为外域点即与内点解析性矛盾，若为真实壁点则与 [1329 第五节所用边界有限阶](../single-wave-finite-fiber.md) 矛盾。故第二节的局部波解不可能具有所需的真实初值。对相交的曲壁，平面反射步骤未必可用，单点取等的一般问题仍需额外论证。
