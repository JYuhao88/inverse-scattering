# 第 1401 轮　内切球平均的 Bernstein 估计复核

结论成立。设 \(D\subset\mathbb R^3\) 非空有界、边界光滑，\(k>0\) 固定，
\[
 h(x)=\int_{S^2} e^{ikx\cdot d}g(d)\,dS(d),\qquad
 \Pi_{\le N}g=g .
\]
则对每固定整数 \(s\ge0\)
\[
 \|h\|_{H^{s+1}(D)}\le C_{s,D,k}(1+N)\|h\|_{H^s(D)}.              \tag{1}
\]
给出只需一次平移和单阶球谐估计的证明。

## 一　从任一内球控制角密度

设 \(B_r(z)\subset D\) 为固定内球，取 \(r\) 足够小，使 \(kr\le1\)，并满足后面的几何要求。球谐已标准正交化。记 \(g_c(d)=e^{ikc\cdot d}g(d)\)。用平面波展开，
\[
 h(c+\rho\omega)=4\pi\sum_{\ell\ge0} i^\ell j_\ell(k\rho)
                         (\Pi_\ell g_c)(\omega).
\]
对 \(0\le x\le1\)，由球 Bessel 级数
\[
 c_0\frac{x^\ell}{(2\ell+1)!!}\le j_\ell(x)\le
 C_0\frac{x^\ell}{(2\ell+1)!!},\qquad
 |x j_\ell'(x)|\le C_0(\ell+1)j_\ell(x).
\]
事实上首项后各项比绝对值为 \(x^2/[2(j+1)(2\ell+2j+3)]\)，从 \(j=0\) 起不超过 \(1/6\)，导数多乘 \(\ell+2j\)。

取固定整数 \(m\) 使相位 \(e^{ikz\cdot d}\) 的 \(m\) 次 Taylor 多项式误差在球面小于 \(1/2\)。乘 \(g\) 后次数至多 \(N+m\)，故
\(\|\Pi_{\le N+m}g_z\|_2\ge\|g\|_2/2\)。在 \(r/2<\rho<r\) 积分得
\[
 \|g\|_2\le \exp(N\log(1+N)+C(N+1))\|h\|_{L^2(D)} .               \tag{2}
\]
这样保留 \(N\log N\) 前面的系数一。若只投至 \(2N\) 仍够下面 \(4N\) 截断，但不直接给 (2) 中的系数一。

## 二　单个球面

对任意 \(c\)，\(\|g_c\|_2=\|g\|_2\)。球面 \(S_r(c)\) 上梯度的径向和切向部分正交，切向二次型乘子为 \(\ell(\ell+1)/r^2\)。由上节估计对 \(\ell\le4(N+1)\) 直接得梯度范数不超过对应函数范数的 \(C(1+N)\) 倍。余项逐阶使用
\((1+\ell)j_\ell(kr)\le \exp(-\ell\log(1+\ell)+C(\ell+1))\)
及 (2)，得到一致的
\[
 \|\nabla h\|_{L^2(S_r(c))}
 \le C(1+N)\|h\|_{L^2(S_r(c))}
      +C e^{-N\log(1+N)}\|h\|_{L^2(D)}.                            \tag{3}
\]
由增大常数处理有限小 \(N\)。只需建立一阶估计。

## 三　球面平均出体积

取 \(c(y)=y-r\nu(y),\ y\in\partial D\)，\(\nu\) 向外，\(r\) 小到所有开球都在 \(D\) 内且满足统一管坐标条件。对非负连续 \(\varphi\)，
\[
 \int_{\partial D}\!\int_{S_r(c(y))}\varphi(x)dS_x\,dS_y
        =\int_D w(x)\varphi(x)\,dx,
\]
其中 \(0\le w\le C\)，且 \(0<\operatorname{dist}(x,\partial D)<r/2\) 时 \(w\ge c_1>0\)。以下核查交密度的退化点。

这些球面都在距边界至多 \(2r\) 的闭领。取 \(x=y_0-t\nu(y_0)\)，\(0<t<2r\)。解 \(|x-c(y)|=r\) 必有 \(|y-y_0|\le4r\)，故同处以 \(y_0\) 为中心、切平面图坐标为 \(v\) 的统一图中。令
\(F(v)=|x-c(y(v))|^2-r^2\)，
则 \(F(0)=-t(2r-t),\ \nabla F(0)=0\)。在 \(|v|\le 6r\) 内 Hessian 为 \(2I+O(r)\)，由一阶导近标准等距、二阶导一致有界和 \(|x-c(y)|=O(r)\) 得出。因而每条射线上有且仅有一根 \(\rho(\theta)>0\)，\(\rho\asymp\sqrt{t(2r-t)}\)，且 \(\partial_\rho F\asymp\rho\)。面积比记为 \(J(v)\)。余面积公式或按极坐标换元给
\[
 w(x)=2r\int_{S^1}
 \frac{\rho(\theta) J(\rho(\theta)\theta)}
      {\partial_\rho F(\rho(\theta)\theta)}\,d\theta\asymp r .
\]
公式可先对支在 \(0<t<2r\) 的函数作，两个端面各球上只占零面积。确切地，若 \(t=0,2r\)，上述 Hessian 论证迫 \(y=y_0\)，故对每个球各仅一个点。常数可依赖这个固定 \(r\)。按内平行面的面积积分也只改变有界正因子。

## 四　收尾

平方 (3)，按 \(y\) 积分，得到宽 \(r/2\) 内领梯度二范数至多为 \(C(1+N)\|h\|_{L^2(D)}\)。更深处用固定截断的 Caccioppoli 不等式。已证 \(s=0\)，对 \(\partial^\beta h\) 重用此式即可，因其 Herglotz 密度为 \((ikd)^\beta g\)，次数至多 \(N+|\beta|\)。特别 \(s=1\) 就是所需结果。无须给任何角密度逆做空间平移后的范数均匀控制，亦未使用 \(D\) 星形。
