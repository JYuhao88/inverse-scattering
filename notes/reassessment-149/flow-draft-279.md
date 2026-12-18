# 第 279 轮待审稿　非代数整壁上的法向流与复方向

[整壁切性](wall-275.md) · [角向首线](rank-273.md) · [复平移轴](jets-259.md) · [低秩模型](model-274.md)

**状态。** 以下为待逐项反查的纸笔推导。重点检查 §2 同路延拓、§3 复无穷圆锥曲线和 §6 锥叶实首阶。无 Lean 解析核验或外审。

## 1　候选结论及壁上的交换式

取第 275 轮的真实单件与完整壁分支 \(\Gamma\)，假设它不含于任何真代数曲面。用
\[
 H=e^{-ikd\cdot x}U=1+G,\qquad G=e^{-ikd\cdot x}S,\qquad
 \psi=\partial_\nu H|_\Gamma .
\]
设领圈上的代数复直线场有局部非零解析代表 \(A=a\cdot\nabla\)，外侧 \(AH=0\)，且 \(\Re a,\Im a\) 在整壁处处独立。远幅下文记成 \(F\)，与第 275 轮的局部法导函数区分。由该轮，壁解析、\(\psi\ne0\)，这两实方向所张的平面分布可积。令 \(n\) 为它的实单位法向，取 \(n|_\Gamma=\nu\)，\(N=n\cdot\nabla\)。对任意切叶场 \(X\) 置
\[
 b_X=X\cdot\nabla_n n,\quad b=b_A,\quad T=[N,A]+bN,\quad
 C=\operatorname{div} n+2ik\,d\cdot n .
\]
这里 \(X\) 与其向量系数按上下文区分。\(T\) 切叶。局部叶参数 \(\tau\) 取正向，\(m=|\nabla\tau|,\ D=N/m\)，则 \(b_X=X\log m,\ [D,A]=T/m\)。

**候选命题。** \(T\) 不能在整壁上处处与 \(A\) 共线。即沿 \(D\) 的法向流不能处处在一阶保持这条复线。因换代表 \(A\mapsto f A\) 只使 \(T\mapsto fT+(Nf)A\)，这一条件与局部选取无关。特别地，在其余稠密开片上，第 275 轮的全纯一形式 \(\omega=d_\Gamma\log(\psi/m)\) 为代数一形式在壁上的限制。后者的代数性并不单独排除非平凡周期。

确实 \(A\psi=b\psi,\ N^2 H=-C\psi\) 在壁上成立。展开 \(AN^2H=[A,N]NH+N[A,N]H\) 得
\[
 -(AC+bC)\psi=-2T\psi-2bC\psi+(Nb+b_T)\psi .
\]
故
\[
 \omega(A)=0,\qquad 2\omega(T)=E,\qquad
 E=AC-bC+Nb-b_T
   =m A\left(\frac{\Delta\tau+2ik\,d\cdot\nabla\tau}{|\nabla\tau|^2}\right). \tag{1}
\]
末式用 \(Nb-b_T=A(N\log m)-b N\log m\)。若 \(A,T\) 独立，前两式即确定所称代数限制。反设处处共线，则在壁上
\[
          n\cdot\operatorname{curl} n=0,\qquad
          [N,A]\in\operatorname{span}(N,A),\qquad E=0 .             \tag{2}
\]
把中式写成行列式。这里各恒等式都是代数芽，任何不恒零的芽取最小多项式常数项，清分母即给壁上开片的非零多项式方程。由整壁实解析延拓及非代数性矛盾。故 (2) 在领圈作为芽成立。其形式允许乘 \(A\) 以非零函数、翻转 \(n\) 的符号。

## 2　同时送到远区，恢复实法向

先排除真轴情形。若有平行 \(d\) 的真轴，则一个实旋转场也零化 \(G\)。[第 273 轮 §2](rank-273.md)的每边至多一条代数零化线适用于有轴情形，在一般点即迫 \([a]\) 为实线，违反假设。下文均在无真轴情形。

在壁外侧同一普通芽，同时取 \(a\) 及其在实片的共轭 \(a^\#\)、\(n\) 的有限代数扩域。后二者分别满足 \(a^\#\cdot\nabla\bar G=0\)、\(n\cdot n=1\) 及 \(n\perp a,a^\#\)。取原始元，在分母、判别式及所需非零子式的范数的零集外继续。起终点可取一般实点。沿连通真外域至远区的实路径，物理 \(G,\bar G\) 分别有相容的局部复化，只用有限个重叠小球。在这些球内对路径略作复扰动，避开上述真复超曲面，每个重叠处都能选普通点。各球内去掉超曲面仍路径连通，例如以复线段绕开孤立交点。两物理芽末端仍是实外域给出的场。沿同一路延拓的是代数恒等式，途中不要求共轭关系或 \(n\) 实值。

在终端，\([a^\#]\) 与此处 \([\bar a]\) 都零化真实的 \(\bar G\)，由唯一性相同。两条线仍独立为芽，一般实点上 \(n\) 只能是实叉积方向的两个实单位向量之一。缩小为一般远锥，选定实支。在一般角片，代数系数按 \(1/r\) 有收敛 Puiseux 展开，见第 273 轮 §3。**归一化的线坐标只有整数幂。** 固定一非零分量作比，绕 \(1/r=0\) 一次，若得到不同线，便有第二条代数线零化同一 \(G\)。确实 \(r e^{-ik(r-d\cdot x)}G\) 在该点解析，由固定包围球层势远区展开可见，去掉的指数也是单值的。故单值性成立。由实叉积首个非零项再归一得 \(n=n_0(\theta)+O(1/r)\)，同样只有整数幂。这里即使两线首项合并也要先取叉积的首个**非零**项。

置 \(r=|x|,\ \theta=x/r,\ t=d\cdot\theta,\ h=1-t,\ \Phi=rh,\ \rho=\log\Phi\)。在 \((\rho,\theta)\) 标架，角导保持 \(\rho\) 固定。归一并缩小角片得
\[
   A=p+O(\Phi^{-1}),\qquad p=V\ \text{只作球面角导},\quad
   G=e^{ik\Phi}\Phi^{-1}\left(hF+O(\Phi^{-1})\right).                \tag{3}
\]
事实上 \(AG=0\) 先迫首项消去 \(\rho\)，再给 \(VF/F\) 代数。按第 273 轮 §§2–3，\(F,F_t,F_z\) 在有理角域上恰秩二，唯一的一阶关系可取有理，故 \(V\) 可取非零有理球面场且 \(VF/F\) 有理。这里 \(z=\theta_1+i\theta_2\)，取 \(d=e_3\)。以下首项计算均可逐项求导，角导和 \(\partial_\rho\) 不增误差阶。记 \(N_0=n_0\cdot\nabla\)。把 (2) 的前两式取首项得
\[
    n_0\cdot\operatorname{curl} n_0=0,\quad p\perp n_0,\quad
    [N_0,p]\in\operatorname{span}(N_0,p).                            \tag{4}
\]
例如可先用 \(rN\) 代 \(N\) 算第二个张成条件，此时所有标架系数有界。无须先解出首线或假定它在球面正则。

## 3　有理角线必须沿复无穷圆锥曲线相切

取立体投影 \(\eta=x_\perp/\Phi\)，则
\[
 \theta_\perp=\frac{2\eta}{1+\eta\cdot\eta},\qquad
 t=\frac{\eta\cdot\eta-1}{1+\eta\cdot\eta},\qquad h=\frac{2}{1+\eta\cdot\eta}.
\]
在复射影平面取齐次坐标 \([\eta_0:\eta_1:\eta_2]\)，记
\(\mathcal C=\{\eta_0^2+\eta_1^2+\eta_2^2=0\}\)。远幅 \(F\) 的拉回在 \(\mathbb P^2\setminus\mathcal C\) 全纯，包括一般无穷直线点。清分母、去公共因子后理解 \(V\) 的方向。

若 \(V\) 一般横穿 \(\mathcal C\)，除有限点外可用局部流盒 \((u,v)\)，使 \(\mathcal C=\{u=0\}, V\parallel\partial_u\)。\(V\log F\) 有理，故
\(\partial_u\log F\) 在此亚纯，缩小后可能的极只有 \(u=0\)。这是因为原有理式、向量系数在一般点的其他零极因子均可避开。对 \(u\) 作 Laurent 积分。留数在一般固定 \(v\) 为整数，由单值性或绕数得出，因而局部恒定。故
\[
                  F=u^j\exp B(u,v)\,f(v),
\]
其中 \(B\) 亚纯，\(f\) 全纯，可取非零 \(u\) 截面确定。于是 \(d\log F\) 延为去掉有限点的射影平面上的亚纯形式。所有有理坐标分量必有理。对此可直接取仿射图，两组平行线的无穷点避开例外点。一般直线上分量是射影直线的亚纯函数，故有理。取一小正则双圆盘，对第一坐标 \(x\) 的次数有统一上界，因为 \(1,\ldots,x^m,f_0,\ldots,x^mf_0\) 相关的条件是关于另一坐标的一族全纯行列式为零，这里 \(f_0\) 表示待证分量，行可取任意 \(x\) 点值。若无一个 \(m\) 恒成立，可数个离散集不能盖满一般切片。限制时局部商的分母若含整条直线作因子，沿线先约去公共幂，整线为极的可能由正则双圆盘排除。选有限个一般 \(x\) 点取最大行秩，其行对第二坐标也有理，故可在第二坐标有理域内取非零核向量，给二元有理表示。

由此 \(F\) 两对数导数有理，违反第 273 轮 §2。故 \(V\) 必一般相切于 \(\mathcal C\)。特别地，若 \(V\) 的**方向**在 \(\eta\mapsto s\eta\) 下不变，因一般复径线与仿射圆锥曲线相交于普通点，便有 \(V\eta\cdot\eta=0\) 恒成立。这就是纯方位线 \(\partial_\phi\)。纯子午线则不可能。

## 4　首法向平行 \(\nabla\Phi\) 或具有非零径向分量

先设 \(n_0\parallel\nabla\Phi\)。在 \((\rho,\eta)\) 中
\[
 \Phi\,\frac{\nabla\Phi}{|\nabla\Phi|^2}\cdot\nabla
               =\partial_\rho-\tfrac12\eta\cdot\partial_\eta .
\]
由 (4) 与 \(p\rho=0\)，左边对 \(p\) 的交换子须平行 \(p\)。故角线方向沿径线不变，§3 迫方位线。该分支的最后排除见 §5。

以下设 \(n_0\not\parallel\nabla\Phi\)。则 \(p\) 落在两个独立实平面的交线上，归一后可取实，\(A=p+O(\Phi^{-1})\) 仍成立。将 (1) 中 \(E=0\) 取最高阶，因 \(\operatorname{div}n,Nb,b_T=O(r^{-1})\)，得
\[
            p(d\cdot n_0)=b_p^0(d\cdot n_0),\qquad
            b_p^0=p\cdot\nabla_{n_0}n_0 .                            \tag{5}
\]
此处 \(p\) 作为空间向量是一次齐次的。对首平面的任一正向局部叶参数 \(\tau\)，置
\(m_0=|\nabla\tau|,\ D_0=N_0/m_0\)。由 (4)、(5)，
\[
   [D_0,p]\parallel p,\qquad p(D_0(d\cdot x))=0,\qquad
   p(D_0\Phi)=0,\qquad p(D_0 r)=0.                                  \tag{6}
\]
第一式用交换子消去 \(\tau\)，第三式用 \(p\Phi=0\)。

若 \(n_0\cdot\theta\ne0\)，可取 \(\tau=r f(\theta)>0\)，视需要翻转法向。确实 \(\alpha=n_0\cdot dx/(x\cdot n_0)\) 在伸缩下不变，收缩 Euler 场得一，故 \(d\alpha\) 收缩该场为零。再收缩 \(\alpha\wedge d\alpha=0\) 得 \(d\alpha=0\)，积分为 \(d\log\tau\)。令 \(u=\Phi/\tau=h/f\)。\(u\) 非恒且 \(pu=0\)，故一般点由 (6) 有
\[
   D_0\Phi=B(u),\qquad D_0 r=R(u)=f/m_0^2>0 .
\]
写 \(s=\operatorname{arctanh}t\)。直接用
\(B/R=h-(1-t^2)\partial_t\log f,\ m_0^2=f^2+|\nabla_{S^2} f|^2\) 得
\[
   \partial_s\log u=B/R-2=:j(u),\qquad
   \frac{u}{R}=2+2j+\frac{j^2+(\partial_\phi\log u)^2}{1+t}.          \tag{7}
\]
若 \(j=0\) 恒成立，第二式随 \(s\) 变化迫 \(u\) 恒定。否则在 \(j\ne0\) 片取 \(\log u=L(s+\alpha_1(\phi))\)。于是
\[
   (1+\alpha_1'{}^2)(1+e^{-2v}e^{2\alpha_1}),\qquad v=s+\alpha_1,
\]
只依 \(v\)。比较两项系数得 \(\alpha_1\) 常。故 \(u\) 只依 \(t\)，\(V\) 也是方位线。

## 5　方位线的虚部输运

在 §4 两种情形均可规范 \(p=\partial_\phi\)。此时
\[
     F(\theta)=e^{-ik a_\perp\cdot\theta}
                   P_t(\zeta),\qquad \zeta=e^{i\phi},               \tag{8}
\]
\(a_\perp\) 为复横向量，\(P_t\) 为有限 Laurent 和，见[第 273 轮 §6](rank-273.md)。真实行波的 \(F(d)\ne0\)，由光学定理及非零散射得出。

当 \(n_0\parallel\nabla\Phi\)，由 \(\Im A\) 切叶，\(\Im A=O(1/\Phi)\) 的首次系数亦切 \(\Phi\) 等值面。对 \(AG/G=0\) 取实部首项，得到 \(\partial_\phi\log|F|=0\)。这里对数相位 \(ik\Phi\) 只由 \(\Im A\) 贡献实部。

当 \(n_0\not\parallel\nabla\Phi,\ n_0\cdot\theta\ne0\)，用 §4 的 \((\sigma=\log\tau,u,\phi)\)，首法流
\[
    \tau D_0=\partial_\sigma+(B(u)-u)\partial_u,\qquad
    \Im A=e^{-\sigma}c(u,\phi)\partial_u+O(e^{-2\sigma}) .
\]
第二式用 \(A\) 的 \(\partial_\phi\) 系数规范为一及 \(\Im A\) 首系数消去 \(\tau\)。由 \(AG/G=0\) 的实部，\(k c=\partial_\phi\log|F|\)。由 (2)，以实场 \(\tau N/m_0\) 代 \(N\)，其与 \(A\) 的交换子仍属于二者张成。零次交换子为零，故首虚阶须在 \(\tau D_0,\partial_\phi\) 张成内。实场的下一阶修正对这一虚阶无贡献。因此
\[
                        (B-u)c_u=B' c .                            \tag{9}
\]
若 \(B=u\) 则 \(c=0\)，否则 \(c=C_1(u)L_1(\phi)\) 局部分离。

于是两种情形下 \(\partial_\phi\log|F|\) 或恒零，或可分离。在一般固定 \(t\)，将其乘 \(d\phi=d\zeta/(i\zeta)\)。作为 \(\mathbb C^*\) 上的有理一形式，它除指数贡献外等于 \(\tfrac12 d\log(P_t(\zeta)\overline{P_t(1/\bar\zeta)})\)。若有极点，其留数为正半整数，可分离性迫分离因子中依 \(t\) 的一项局部恒定。于是 \(\partial_\phi\log|F|\) 与 \(t\) 无关。实解析交叉相乘后可沿 \(-1<t<1\) 延拓此等式。令 \(t\to1\)，由 \(F(d)\ne0\) 得它恒零，与极点矛盾。故无此极点，\(P_t\) 在 \(\mathbb C^*\) 无零，只能单阶。一般 \(t\) 的阶固定，连续到北极且 \(F(d)\ne0\) 迫零阶。由[第 259 轮 §3](jets-259.md)，复平移的零阶给真轴，矛盾。

## 6　锥形首叶面

只余 \(n_0\cdot\theta=0\)，\(n_0\not\parallel\nabla\Phi\)。仍取实首线 \(p\)。\(n_0\) 沿球面，故局部可取仅依 \(\theta\) 的叶参数 \(\tau\)。若 \(n_0\cdot d=0\) 在开片恒成立，则角线切于 \(\tau\) 等值线，必为子午线，违反 §3。故可在 \(n_0\cdot d\ne0\) 片计算。

由 (6) 及 \(D_0r=0\)，\(D_0\log h=(D_0\Phi)/\Phi\) 为非零的零次齐次函数，且被 \(p\) 消去，故只依 \(\tau\)。将 \(\tau\) 重新参数化为 \(w\)，使
\[
   D_0=\frac{\nabla w}{|\nabla w|^2}\cdot\nabla,\qquad
   D_0\log h=1,\qquad v=\log h-w .
\]
具体取 \(dw/d\tau\) 等于旧的 \(D_0\log h\)，必要时翻转 \(n\)。\(w,v\) 是正交球面参数，若 \(dv\equiv0\) 则 \(V\) 方位。此处还须处理这一例外。若 \(dv\equiv0\)，可取 \(w=\log h,\ v_0=\phi\)。在 \((\rho,w,v_0)\) 中仍有下文 (10)，而 \(K\) 只依 \(w\)，故由 (11) 得 \(c=0\)。如 §5，\(\Im A\) 的首阶不改变 \(\Phi\)，得 \(\partial_\phi\log|F|=0\)，矛盾。以下只在 \(dv\ne0\) 的一般片用 \(v\)。

在 \((\rho,w,v)\) 中取 \(A\) 的 \(\partial_v\) 分量恒一，因 \(p\Phi=pw=0\) 可行。于是
\[
     D_0=\partial_w+\partial_\rho,\quad p=\partial_v,\qquad
     \Im A=e^{-\rho}c(w,v)\partial_\rho+O(e^{-2\rho}) .              \tag{10}
\]
这里 \(c\) 允许为零，且 \(m_0=|\nabla w|\) 的量级是 \(r^{-1}\)。将 (2) 的交换子条件写成 \([N/m_0,A]\in\operatorname{span}(N/m_0,A)\)，零次交换子为零。如 §5 取虚首阶得 \((\partial_w c-c)\partial_\rho\in\operatorname{span}(D_0,p)\)，故 \(\partial_w c=c\)。

再由 (1) 及 \(E=0\) 取实首阶得
\[
    \partial_v K+2k c=0,\qquad
    K=\frac{\Delta_{S^2}w}{|\nabla_{S^2}w|^2}.                      \tag{11}
\]
逐项核对如下。将 \(E\) 按 \(C\) 的实部和漂移项拆开。没有 \(2ik\) 的部分是 \(O(r^{-1})\)，故其实首项只用 \(n_0,p\)。按 (1) 末式以 \(w\) 为首叶参数，这一项为 \(m_0 pK\)。漂移部分的实部为
\(-2k((\Im A)(d\cdot n)-b_{\Im A}d\cdot n)\)。
它的首项也只用 \(n_0\)，因 \(\Im A\) 已有 \(e^{-\rho}\) 因子。\(c\partial_\rho\) 切于 \(w\)，故这一项为
\(-2k m_0 e^{-\rho} c\,\partial_\rho(D_0(d\cdot x))=2k m_0 c\)，
其中 \(D_0(d\cdot x)=D_0(r-\Phi)=-\Phi\)。除以 \(m_0\) 即 (11)。这一步只对首法向使用 \(w\)，不要求精确叶参数具有任何无穷远展开。

### 6.1　在复圆锥曲线上检验 \(c\)

\(dv\) 是 \(d\log h\) 到 \(V\) 方向的正交投影，\(dw=d\log h-dv\)。在 §3 的 \(\eta\) 图上投影只用平面双线性度量，因球面度量与它共形。两形式均有理，实片的闭性延拓为有理恒等式。记 \(u=1/h=(1+\eta\cdot\eta)/2\)。由 §3，取 \(\mathcal C\) 一般仿射点处的正则非零代表 \(V\) 使 \(Vu=O(u)\)，此处 \(V\cdot V\ne0\)，因为法向 \(\eta\cdot\eta=-1\) 不为零。于是
\[
        dv=-\frac{Vu}{u}\frac{V^\flat}{V\cdot V}
\]
正则，可在小片上积分为单值全纯函数。其对曲线的限制不能恒零。否则 \(v\) 在曲线上局部常数，且 \(V^\perp v=0\)，而垂直线 \(V^\perp\) 一般横穿曲线，故 \(v\) 在邻域恒定，违反 \(dv\not\equiv0\)。

由此在一般点取正则坐标 \((u,v)\)，有 \(dw=-du/u-dv\)。\(K\) 是有理函数，因为二维共形因子在比值中抵消。平面梯度平方的分母首项为 \((\eta\cdot\eta)/u^2\)，分子极阶至多二，故 \(K\) 在此正则。固定 \(w\) 的 \(\partial_v\) 是 \(\partial_v|_u-u\partial_u|_v\)，故 \(c=-\partial_v K/(2k)\) 也正则。严格地说，先在实片由 (11) 将 \(c\) 表成有理函数，\(\partial_w c=c\) 便是有理恒等式，只延拓这些量。固定 \(v\) 的 \(\partial_w=-u\partial_u\)，故 \(-u\partial_u c=c\)。正则性迫 \(c=0\)。

### 6.2　两个非恒正交参数不能分离 \(\log h\)

回到实片，(11) 给 \(K=K(w)\)。因此可取 \(\xi=\xi(w)\) 调和且 \(\xi'\ne0\)，只需解 \(\xi''+K\xi'=0\)。局部调和共轭 \(\eta_1\) 仅依 \(v\)，因 \(w,v\) 正交。于是球面度量为 \(L^2(d\xi^2+d\eta_1^2)\)，并有 \(J=\log h=f(\xi)+g(\eta_1)\)，两导非零。用
\[
    \Delta_{S^2}J=-1,\qquad |\nabla_{S^2}J|^2=2e^{-J}-1
\]
得 \(L^2=a+b,\ a=-f'',\ b=-g''\)，及
\[
                 f'^2+g'^2=(a+b)(2e^{-f-g}-1).
\]
混合求导得 \(a-a'/f'=M,\ b-b'/g'=-M\)，\(M\) 为常数。故 \(a=A_1e^f+M,\ b=B_1e^g-M\)，再积分得
\[
     f'^2=-2A_1 e^f-2Mf+C_1,\qquad
     g'^2=-2B_1 e^g+2Mg+C_2 .
\]
代回得 \(-A_1e^f-2B_1e^{-f}-2Mf\) 恒定。由 \(f\) 非恒得 \(A_1=B_1=M=0\)，违反 \(L^2>0\)。这结束所有首线分支的候选排除。

## 7　结论边界

这里从完整真实零壁出发。仅有角向秩二、切向代数线或任意精度的近似零迹都没有给出 (2) 的全部假设。若上述反查通过，仍需处理 \(T\) 与 \(A\) 一般独立且 (1) 给出的代数形式有非平凡周期的分支，以及第 275 轮未覆盖的实秩退化、代数壁和分歧。并未证明原始一般同测必产生代数方向场。
