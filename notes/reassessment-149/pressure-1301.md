# 第 1301 轮　纯束的有向压力、复远幅与逐抛物面能量

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [458 径向乘子](scalar-458.md) · [647 抛物坐标](parabola-647.md) · [1007 公开壁](common-1007.md) · [1300 双源](flux-1300.md)

## 一　等式只含一次照射

设 X 是单件的流体，或相异同测对的无界公共流体 G。记 \(K=X^c,\ \Gamma=\partial X\)，法向 \(\nu\) 指入 X，\(U=P+V,\ P=e^{ikd\cdot x}\)，\(q=\partial_\nu U\)。\(V\) 出射，远幅为 \(e^{ikr}/r\) 的系数 A。公共壁只取公开片的单件真压力。由 [1069](front-1069.md) 的可达横交结论，去掉有限条光滑接缝即可分片积分，原场及一阶导数有界，挖去缝管的通量趋零。X 外补零**总场**。无需凸性、可见性或壁距。

写 \(z=d\cdot x,\ y=x-zd,\ r=|x|,\ \omega=x/r,\ f=\bar P U\)。定义
\[
 \begin{split}
 B(\omega)&=2k^2(1-d\cdot\omega)|A(\omega)|^2,\\
 D(A)&=2k\int_{S^2}d\cdot\Im(\bar A\nabla_S A)\,d\omega-8\pi\Re A(d),\\
 \mathcal E_X(h)&=D(A)-\int_\Gamma (x+h d)\cdot\nu\, |q|^2\,dS
                         -\int_{S^2} b(\omega)B(\omega)\,d\omega .
 \end{split}                                                           \tag{1}
\]
取实局部 Lipschitz 函数 h，\(|\nabla h|\le1\)，连续至壁，球外 \(h(r\omega)=r+b(\omega)+o(1)\) 一致，b 连续。也允许按 X 的内在距离取 Lipschitz 函数。则
\[
 \boxed{\quad
 \mathcal E_X(h)=\int_X \big[(1-\partial_d h)|\nabla f|^2+
       2\Re(\partial_d\bar f\ \nabla h\cdot\nabla f)\big]\,dx>0.\quad}                  \tag{2}
\]
若 \(h=r\)，还有**二维切片精确式**
\[
 \boxed{\quad
 \mathcal E_X(r)=\int_0^\infty dt\int_{\mathbb R^2}
      |\nabla_y [f(y,Z(y,t))]|^2\,dy,\qquad Z(y,t)=(|y|^2-t^2)/(2t).\quad}              \tag{3}
\]
这里 \(\nabla_y\) 对复合函数求导，\(f=0\) 于整个 K。同测时三份外域的 \(D,B\) 是同一对读数。

## 二　散度和常数项

令
\[
 \rho=|\nabla f|^2,\qquad
 j=\rho d-2\Re(\partial_d\bar f\,\nabla f),\qquad
 C=2\Im(\partial_d\bar f\,\nabla f).
\]
由 \(\Delta f+2ik\partial_d f=0\) 直接得到
\[
 \operatorname{div}j=0,\qquad |j|^2+|C|^2=\rho^2,\qquad
 j|_\Gamma=(d-2(d\cdot\nu)\nu)|q|^2 .                               \tag{4}
\]
故 (2) 的密度 \(\rho-j\cdot\nabla h\ge0\)。利用 \(\nabla f=\bar P(\nabla V-ikdV)\) 得 \(r^2j=B(\omega)\omega+O(1/r)\)。由无散性对每个足够大 R 均有
\[
      \int_{\partial B_R}j\cdot\omega\,dS=\int B=-\int_\Gamma (d\cdot\nu)|q|^2 .
\]
设 \(J=\Im(\bar V\nabla V),\
 T=2\Re(\nabla\bar V\otimes\nabla V)+(k^2|V|^2-|\nabla V|^2)1_3\)。则
\[
      \rho=\operatorname{div}(Tx+\nabla |V|^2-2kzJ).
\]
确有 \(\operatorname{div}T=0,\operatorname{div}J=0\)，用迹和模平方方程即得。壁上 \(V=-P,\ \nabla V=q\nu-ikdP\) 给
\[
 T\nu=|q|^2\nu+2k(J\cdot\nu)d,\qquad \partial_\nu|V|^2=-2\Re(\bar P q).
\]
按 \((\Delta+k^2)U=q\,dS_\Gamma\) 的零延拓及出射性，
\(\int_\Gamma \bar P q=-4\pi A(d)\)。这一步与上述切向导数同时用到**完整复相位**。

球外用可微展开
\[
 V=e^{ikr}\left(A/r+A_1/r^2+O(r^{-3})\right),\qquad
                   2ik A_1=\Delta_S A .
\]
第二式由 \(r e^{-ikr}V\) 的径向方程比较 \(r^{-2}\) 系数得到。大球上的 \(\partial_r|V|^2\) 积分趋零，\(T_{rr}=2k^2|V|^2+O(r^{-4})\)，\(J_r=k|V|^2+O(r^{-4})\)。故总外通量减去 \(R\int B\) 后的极限为
\[
  4k^2\int (1-d\cdot\omega)\Re(\bar A A_1)
        = 2k\int d\cdot\Im(\bar A\nabla_S A).
\]
合并内外得到
\[
     \int_{X\cap B_R}\rho-R\int B
              \longrightarrow D(A)-\int_\Gamma x\cdot\nu\,|q|^2 .
\]
再减 \(\operatorname{div}(h j)\) 的积分就得到 (2)。先在有限球运算，再用非负性，不分开积分两份无穷量。

严格余量可统一取 \(\int_X(\rho-|j|)>0\)。若 C 恒零，则在 \(\partial_d f\ne0\) 处 f 的实 Jacobian 秩至多一。这样的开集存在，否则球外平行射线上 f 恒一，与声软边界矛盾。解析性使所有二阶子式恒零。但在 \(t=r-z\) 趋正无穷、避开 d 的角片上
\[
 f=1+e^{ikt}[(1-d\cdot\omega)A(\omega)/t+O(t^{-2})].
\]
括号内按 \(1/t,\omega\) 光滑。非负函数 \((1-d\cdot\omega)|A|\) 有正值且在 d 为零，故某一正值点的一阶角导非零。沿该方向，f 的 t 导与此角导给实 Jacobian 非零的 \(t^{-2}\) 首项，矛盾。参见 [1145](tensor-1145.md)。

## 三　切片及尾部

在 \(a=1-\partial_z h>0\) 处配方给
\[
 \rho-j\cdot\nabla h
  =a\left|\nabla_y f+\frac{\nabla_y h}{a}\,\partial_z f\right|^2
                  +\frac{1-|\nabla h|^2}{a}|\partial_z f|^2 .
\]
对 \(h=r\) 以 \(t=h-z\) 换元，固定 y 的雅可比绝对值为 a，\(\nabla_y Z=\nabla_y h/a\)。除轴线可逐点换元，补零场局部 Lipschitz，故得 (3)。在 \(a=0\) 的一般权上直接保留原式 \(2|\partial_z f|^2\)。

对 \(h=r\)，还有不含壁荷的尾部复核
\[
 \lim_{R\to\infty}R\int_{r>R}(\rho-j\cdot\omega)\,dx
              =\int_{S^2}(1-d\cdot\omega)(|\nabla_S A|^2+|A|^2)\,d\omega .
\]
该二次型的矩阵为 \(Q=(1-d\cdot\omega)1_3+d\otimes\omega+\omega\otimes d\)，消去 \(\omega-d\)。因此只需把 \(\nabla(e^{-ikr}V)=r^{-2}(\nabla_S A-\omega A)+O(r^{-3})\) 代入。首项的交叉项积分是 \(-\int d\cdot\nabla_S |A|^2=-2\int(d\cdot\omega)|A|^2\)，即得结果。

## 四　方向、壁面与公共分支

具体地，在 \(\Gamma\) 给任意欧氏 1-Lipschitz 的 H。令
\[
 h(x)=\inf_{p\in\Gamma}(H(p)+|x-p|),\quad
 b(\omega)=\min_{p\in\Gamma}(H(p)-\omega\cdot p).
\]
则 (1) 严格为正，一致余量允许对 H 取最优。特别地按壁上 \((-d\cdot\nu)_+|q|^2\) 为源，按 \((d\cdot\nu)_+|q|^2\) 和 \(B\,d\omega\) 为两种目标，壁间取距离代价，壁到角度取 \(-\omega\cdot p\) 代价。则
\(\sup_H[\int_\Gamma H(d\cdot\nu)|q|^2+\int b B]\)
等于分配给这两个目标的最小输运代价。用紧空间连续代价的输运对偶即可。任意可行对偶势在壁目标侧可用源势的相反数加距离的下包络提高。该包络 H 为 1-Lipschitz 且在源壁上不大于源势的相反数，故可同时将源势提高到 \(-H\)，角势提高到 b。若只保留正质量的支撑，先从源支撑定义全壁包络。此解释不用于 (2) 的证明。

对任意原题同测对，用一份全空间 h，按补零区分解直接得
\[
 \mathcal E_{X_i}(h)=\mathcal E_G(h)+
         \int_{Q_i}(\rho_i-j_i\cdot\nabla h),\qquad Q_i=X_i\setminus\bar G .
\]
非空差室给严格增量，因同一实解析秩检验在任意小开集都适用。两份口袋场分开，未在口袋调用同测。相减后留在室内的式子本身适用于任意零迹模。新信息在于同时用完整的公共外域余项及指定纯束在无穷远的读数。尚未推出任一相异对都必有矛盾。
