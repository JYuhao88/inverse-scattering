# 第 150 轮　真球的复壳增长率与半径

[战略重审](README.md) · [候选 10](candidates.md) · [复壳归一化](../complex-observation-pressure.md) · [球的双阶乘估计](../outer-sphere-continuation.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论

固定任意 \(k>0\)、单个单位入射方向 \(d\)，用声软球 \(B_r(c)\) 对入射 \(e^{ikd\cdot x}\) 的**实际总场外法导数** \(q\)。对任一对实正交单位向量 \(a,v\)，记
\[
 L_{r,c}(s)=\int_{\partial B_r(c)}q(x)
       e^{s a\cdot x-i\sqrt{s^2+k^2}\,v\cdot x}\,dS_x,\qquad
 \eta=d\cdot v+i d\cdot a .
\]
下文 \(\log0=-\infty\)。令 \(A_r(z)\) 为中心在零的球远场，变量 \(z=d\cdot\omega\) 是方向余弦。唯一需要另列的情形为 \(\eta=0\) 且 \(A_r(0)=0\)，此时 \(L_{r,c}\equiv0\)。其余情形有
\[
 \boxed{\displaystyle\limsup_{s\to\infty}\frac{\log|L_{r,c}(s)|}{s}=a\cdot c.}
 \tag{1}
\]

**候选 10 的强言为假。** 同心球取 \(kr_1=1/8,\ kr_2=1/4\)，所有 \(a,v\) 的 (1) 均相同。还可取夹层在 \(k^2\) 共振、重数任意大的严格嵌套同心球对。它们的远场确实不同，故这些例子只反驳候选判别法。取 \(v=d\) 和任意 \(a\perp d\)，§5 给出
\[
 \lim_{s\to\infty}\frac{\log|L_{r,c}(s)|-s a\cdot c}{\sqrt s}
     =r\sqrt{2k}.
 \tag{2}
\]
这里改变的是复观察参数，始终只有一个固定入射。[已有球估计](../common-support-height-directions.md)控制 \(\log(1+|A|)\)。§3 处理去掉加一后的负对数，§4 给出共振例。本文为纸笔推导，未作形式化验证。

## 2　复壳上界与小球的非零性

设 \(b=kr\)，\(\xi=\sqrt{s^2+k^2}\,v+i s a\)，\(z=d\cdot\xi/k\)。用 \(e^{ik|x|}/|x|\) 的远场归一化，有
\[
 L_{r,c}(s)=-4\pi e^{ikd\cdot c-i\xi\cdot c} A_r(z),\qquad
 A_r(z)=\frac{i}{k}\sum_{\ell\ge0}(2\ell+1)
                 \frac{j_\ell(b)}{h_\ell^{(1)}(b)}P_\ell(z).
 \tag{3}
\]
实方向由[球谐分离](../spherical-two-channel.md)与平移得到。为直接延拓，令
\[
 t=\frac{s+\sqrt{s^2+k^2}}{k},\quad
 \xi(t)=\frac{k}{2}\big[(t+t^{-1})v+i(t-t^{-1})a\big],\quad
 z(t)=\tfrac12(\eta t+\bar\eta/t).
 \tag{4}
\]
在 \(|t|=1\) 时 \(\xi(t)/k\) 为实单位向量。两边用 \(\xi(t)\) 表示后在 \(t\ne0\) 全纯，故由一元恒等定理得到 (3)。这里级数的整性来自[双阶乘界](../outer-sphere-continuation.md)
\[
 \frac{2\ell+1}{k}\left|\frac{j_\ell(b)}{h_\ell^{(1)}(b)}\right|
 \le r e^{b^2/6}\frac{b^{2\ell}}{[(2\ell-1)!!]^2}
 \le r e^{b^2/6}\frac{b^{2\ell}}{(\ell!)^2},\qquad
 |P_\ell(z)|\le(1+2|z|)^\ell .
\]
所以 \(|A_r(z)|\le r e^{b^2/6}\exp(2b\sqrt{1+2|z|})\)。特别地
\(F(t)=-4\pi A_r(z(t))\) 在 \(\mathbb C^\times\) 上全纯，且
\(\log |F(t)|\le C_{k,r}\sqrt{|t|}\) 对所有 \(|t|\ge1\) 和所有方向成立。

当 \(0<b\le1/4\)、\(|z|\le1\)，零阶项为 \(-r e^{-ib}\sin b/b\)，模至少 \(r(1-b^2/6)\)。余项总模至多
\(r e^{b^2/6}3b^2/(1-3b^2)<r/4\)。故 \(|A_r(z)|\ge r/2\)，尤其 \(A_r(0)\ne0\)。§1 的两个小球零阶系数模分别为 \(\sin(1/8)/k,\sin(1/4)/k\)，确实不同。

任意 \(b>0\) 时 \(A_r\) 都不恒零。否则球谐正交性给出 \(j_0(b)=j_1(b)=0\)，与 \(j_0(b)=\sin b/b,\ j_1(b)=\sin b/b^2-\cos b/b\) 冲突。因此 \(\eta\ne0\) 时由开映射定理 \(F\not\equiv0\)。当 \(\eta=0\) 时 \(F=-4\pi A_r(0)\)，直接得到 §1 的例外及非零常数情形。

## 3　每个倍长区间的负对数估计

设 \(F\not\equiv0\)。我们证明
\[
 \frac1R\int_R^{2R}\big|\log|F(t)|\big|\,dt=O(\sqrt R),\qquad R\ge2 .
 \tag{5}
\]
下述常数在 \(0<b\le1/4\) 时可对固定 \(k,r\) 的所有方向统一。若 \(F\) 为常数则显然，余下设 \(\eta\ne0\)。

令 \(m(\rho)\) 为 \(\log|F|\) 在圆 \(|t|=\rho\) 的角平均。它关于 \(\log\rho\) 凸。事实上先换成次调和函数 \(\tfrac12\log(|F|^2+\epsilon^2)\)，其平均关于 \(\log\rho\) 的二阶导为 \(\rho^2\) 乘以拉普拉斯量的角平均，随后令 \(\epsilon\downarrow0\)。非恒零全纯函数在每个圆上只有有限个零点，对数可积。由 \(F(\bar\eta/(\eta t))=F(t)\) 得 \(m(\rho)=m(1/\rho)\)，故 \(m(\rho)\ge m(1)>-\infty\)。小球有 \(m(1)\ge\log(2\pi r)\)。

在上半单位圆盘定义 \(u(z)=\log|F(R(3/2+z))|\)，取 \(M=C\sqrt R\ge1\)，它同时控制闭半圆盘上的 \(u\) 和整圆 \(|t|=3R/2\) 上的 \(\log|F|\)。取连续截断 \(0\le\chi\le1\)，在 \([-1/2,1/2]\) 为一，支撑于 \([-3/4,3/4]\)。对 \(n>0\) 置
\[
 H_n(z)=\int_{-1}^1 K(z,x)\chi(x)\min\{n,M-u(x)\}\,dx,
 \qquad
 K(z,x)=\frac{\Im z}{\pi}\left(\frac1{|z-x|^2}-\frac1{|1-xz|^2}\right).
\]
此核是 \(\pi^{-1}(-1/(z-x)-z/(1-xz))\) 的虚部。由
\(|1-xz|^2-|z-x|^2=(1-x^2)(1-|z|^2)\) 知其在内部为正，在半圆弧上为零。直径处第一项是上半平面 Poisson 逼近核，第二项在截断支撑上趋于零。因此 \(H_n\) 调和且连续至边界，直径值为积分中的截断数据，端点值为零。应用次调和最大值原理得 \(u+H_n\le M\)，零点处取截断值 \(n\) 不影响论证。

取 \(z_\theta=\tfrac32(e^{i\theta}-1)\)，\(1/6\le\theta\le1/3\)。此弧紧含在开半圆盘中，所以 \(K(z_\theta,x)\ge\kappa>0\) 对 \(|x|\le1/2\) 一致成立。沿该弧积分，再用整圆上 \(M-\log|F|\ge0\)，得到
\[
 \frac{\kappa}{6}\int_{-1/2}^{1/2}\min\{n,M-u(x)\}\,dx
 \le 2\pi\big(M-m(3R/2)\big).
\]
令 \(n\uparrow\infty\)，利用 \(|u|\le M+(M-u)\) 即得 (5)。

由于 \(s=k(t-t^{-1})/2,\ ds/dt=k(1+t^{-2})/2,\ t(2S)\le2t(S)\)，(5) 给出
\[
 \frac1S\int_S^{2S}\big|\log |L_{r,c}(s)|-s a\cdot c\big|\,ds=O(\sqrt S).
 \tag{6}
\]
每个充分大的区间内至少有一点使被积量为 \(O(\sqrt S)\)。结合 §2 的逐点上界，便得 (1)。该论证允许射线上有零点，未把上极限替换成逐点极限。

## 4　夹层可有任意高的本征重数

先证坏半径集合 \(E=\{b>0:A_{b/k}(0)=0\}\) 离散。定义
\[
 J_\ell(b)=\frac{(2\ell+1)!!}{b^\ell}j_\ell(b),\qquad
 H_\ell^*(b)=\frac{b^{\ell+1}}{-i(2\ell-1)!!}h_\ell^{(1)}(b),\qquad
 T_\ell(b)=J_\ell(b)/H_\ell^*(b).
\]
由球 Bessel 级数，
\(|J_\ell(b)-1|\le\exp(|b|^2/[2(2\ell+3)])-1\)。由[球 Hankel 有限和](../outer-sphere-continuation.md)，
\[
 H_\ell^*(b)= e^{ib}\sum_{j=0}^{\ell}
   \frac{(-ib)^j}{j!}\prod_{q=0}^{j-1}\frac{2(\ell-q)}{2\ell-q}
   \ \longrightarrow\ 1 .
\]
有限积在零与一之间，逐个固定 \(j\) 趋一，故收敛在复紧集上一致。每个正实 \(b\) 附近，高阶分母一致离零，有限个低阶分母由实轴 Hankel 下界亦可缩小邻域避开零点。因此 (3) 改写为
\[
 A_r(z)=-r\sum_{\ell\ge0} T_\ell(b)
                  \frac{b^{2\ell}}{[(2\ell-1)!!]^2}P_\ell(z)
 \tag{7}
\]
后，对上述复邻域局部一致收敛。于是 \(b\mapsto A_{b/k}(0)\) 实解析，由 §2 的小球界不恒零，\(E\) 离散且可数。

指定任意整数 \(\ell\ge1\)。对 \(p>0\)，令
\[
 u''+(1-\ell(\ell+1)/x^2)u=0,\qquad u(p;p)=0,\quad u'(p;p)=1,
\]
其中撇号对 \(x\) 求导。取 \(B(p)>p\) 为首个后继零点。它存在，因为 \(u'+iu\) 从不为零，连续辐角的导数
\((u'^2+(1-\ell(\ell+1)/x^2)u^2)/(u'^2+u^2)\) 在充分大处至少为 \(1/2\)。所有零点简单，因而 \(B\) 局部光滑。具体地，两端零点附近用隐函数定理，中间紧段的正性在参数小变动下保持。记 \(w=\partial_p u\)，则 \(w(p;p)=-1\)，Wronskian \(u w'-u'w=1\)。在后继零点求导即得
\[
 B'(p)=1/u'(B(p);p)^2>0 .
\]
故可取 \(p\in(0,1/4)\) 避开可数集 \(E\cup B^{-1}(E)\)。令 \(kr_1=p,\ kr_2=B(p)\)。同心夹层中
\(u(k\rho;p)Y_{\ell m}(\omega)/\rho\) 是 \(2\ell+1\) 个独立的 Dirichlet 本征函数，\(\rho=|x-c|\)，\(\omega=(x-c)/\rho\)。两球所有方向均满足 (1)。[零阶与一阶相位公式](../spherical-two-channel.md)表明两阶同时匹配要求 \(B(p)-p\) 和 \(B(p)-p-\arctan B(p)+\arctan p\) 都在 \(\pi\mathbb Z\)，二者之差严格介于 \(0\) 与 \(\pi/2\)，故无远场相等。

## 5　下一尺度的实轴校准

固定任意 \(b>0\)。为控制 (7) 的主项，令
\[
 Q_\ell(z)=\frac{\ell!}{(2\ell-1)!!} P_\ell(z),\qquad
 Q_0=1,\quad Q_1=z,\qquad
 Q_{\ell+1}=zQ_\ell-\frac{\ell^2}{(2\ell+1)(2\ell-1)}Q_{\ell-1}.
\]
这是 Legendre 三项递推，最后的系数不超过 \(1/3\)。故对复 \(z\) 归纳有 \(|Q_\ell(z)|\le(1+|z|)^\ell\)。由 \(\ell!(2\ell-1)!!=(2\ell)!/2^\ell\)，(7) 给出
\[
 |A_r(z)|\le r\sup_\ell|T_\ell(b)|\cosh\big(b\sqrt{2(1+|z|)}\big).
 \tag{8}
\]

在实轴 \(z\ge1\)，原递推直接给 \(P_{\ell+1}(z)\ge P_\ell(z)\ge1\)。令 \(D_\ell(z)=Q_\ell(z)/z^\ell\)，则 \(D_0=D_1=1\) 且
\[
 D_\ell-D_{\ell+1}=\frac{\ell^2}{(2\ell+1)(2\ell-1)z^2}D_{\ell-1}.
\]
于是 \(0<D_\ell\le1,\ 1-D_\ell\le\ell/(3z^2)\)。写 \(w=b\sqrt{2z}\)，有
\[
 -\frac{A_r(z)}{r}=\sum_{\ell\ge0}T_\ell(b)D_\ell(z)\frac{w^{2\ell}}{(2\ell)!}
                 \ \sim\ \cosh w\qquad(z\to+\infty).
\]
事实上 §4 给 \(T_\ell(b)\to1\)，故将其换成一产生 \(o(\cosh w)\) 的绝对误差，先截去固定有限阶再控制尾部即可。随后将 \(D_\ell\) 换成一的误差不超过 \(w\sinh w/(6z^2)\)。这里渐近等价给出复数之比趋一，包括符号。

若 \(a\perp d,\ \mu=d\cdot v>0\)，则 \(z=\mu\sqrt{s^2+k^2}/k\)，所以
\[
 L_{r,c}(s)\sim
  2\pi r \exp\!\left(ikd\cdot c-i\xi\cdot c+r\sqrt{2k\mu s}\right).
\]
取 \(v=d\) 得 (2)。又因 \(a,v\) 正交，\(|z|\le\sqrt{s^2+k^2}/k\)，故 (8) 与该实轴渐近还给出
\[
 \lim_{s\to\infty}\frac1{\sqrt s}
  \log\max_{\substack{a,v\in S^2\\a\cdot v=0}}
       \left(e^{-s a\cdot c}|L_{r,c}(s)|\right)=r\sqrt{2k}.
\]
这里的最大值允许方向随 \(s\) 改变。上界对所有方向一致，下界仅取固定 \(v=d\)。没有推出任一非实方向都达到此系数，也没有给出一般光滑实体间的下一尺度分离定理。
