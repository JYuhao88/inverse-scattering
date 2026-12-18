# 第 112 轮　不要求凸性的上游支撑界

[第 6 轮复轴延拓](round-six-tube.md) · [第 110 轮变几何球谐界](round-110-uniform.md) · [第 111 轮抛物面电流](round-111-parabolic.md) · [固定参考体的远区估计](round-fifty-coupling.md)

本稿保留径向误差与支撑点一阶条件的实变量证明。同轮稍后得到的[斜轴共同复根定理](round-112-tilt.md)已把上游和下游两个方向都改进到 \(O(N)\)，交接以该稿为准。

## 1　结论和比较

按 \(k=1\) 缩放，平移球心到原点，\(I\subset B_L,\ L\ge1\)，内体总场 \(U=e^{id\cdot x}+s\)。记
\[
 Q=(4\pi)^{-1}\int_{\partial I}|\partial_{\nu_I}U|,\quad
 N=L+\log(2+Q),\quad r=|x|,\quad z=d\cdot x,\quad \rho=|x-zd| .
\]
对任意有界非空 \(\Omega\subset X_I\) 开，若 \(U\) 在其整个边界连续为零，则对每个 \(x\in\bar\Omega\)
\[
 \boxed{\qquad \rho\le17N,\qquad -C N^{4/3}\le z\le C N^2 .\qquad}   \tag{1}
\]
\(C\) 是绝对常数。横向控制来自[第 6 轮](round-six-tube.md)。右侧来自[第 110 轮 §3](round-110-uniform.md)。这里增加的是**上游**即负 \(z\) 方向的限制。它不要求室壁光滑、外体凸、沿射线接触次数有限、给定室体积或正的内壁源份额。它也控制任意同测实体及公共外域包围的隐藏部分，因为这些点或在参考体闭包、或在差室闭包中。夹层即使伸出任意细的管也不能越过这个范围。

固定参考体时，再用[第 50 轮 §2 引用的固定体法导指数界](round-fifty-coupling.md)，则 \(N\le C_I k\) 对原波数 \(k\ge1\) 成立。回到实际长度得到
\[
       \rho_{\rm phys}\le C_I,\qquad
        -C_I k^{1/3}\le z_{\rm phys}\le C_I k .
\]
第 50 轮对凸比较体另有更强的前向和后向结论。

**横向输入。** 在第 6 轮的式 (1) 取 \(K=\bar I,\ D\le2L,\ M=Q,\ a=16N\)。指数至少为 \(16^3 N/(8\sqrt2\cdot18^2)>N\)，故满足严格条件。在该文 §4 的最后一步，若投影室碰到离 \(\pi K\) 超过 \(a\) 的开集的无界分支，则有开片的平行直线穿过室。取这类直线上闭室的最后一点，那里直接有真实场零迹，给出该文共同复根投影不可能有的内点。特别地 \(\rho>L+a\) 的点不可能。这一步把原先关于比较体的表述用于任意室，不假设真实场零集本身在实轴上形成解析图。

只用第 111 轮的抛物面外体积或用横向最远点的一阶条件，只能给较弱的横向信息。结合上述旧输入后，本轮不再把这两种估计当作新的横向尺寸界。

## 2　径向误差比切向多一阶

写 \(\omega=x/r,\ E=\nabla s-i\omega s\)。在 \(r\ge C_0N\) 上有逐点界
\[
       |E|\le C N^3/r^2,\qquad
       |\omega\cdot E|\le C(N^2/r^2+N^4/r^3).                       \tag{2}
\]
沿用[抛物面稿 §1](round-111-parabolic.md) 的球谐展开。为说明第二式，令 \(\lambda=l(l+1)\)，\(w_l\) 为单位出射的径向函数乘 \(r\)，于是
\(w_l''+(1-\lambda/r^2)w_l=0\)。在 \(r\ge 2(l+1)\) 置
\[
       a=(1-\lambda/r^2)^{1/2},\quad b=w_l'-ia w_l,\qquad
                              b'+ia b=-i a' w_l.
\]
能量界给 \(|w_l|\le C\)。用模一积分因子积到无穷，出射归一给 \(b(\infty)=0\)，\(a'\ge0\)，故
\[
       |b|\le C(1-a),\qquad |w_l'-i w_l|\le C\lambda/r^2 .
\]
该式不需要按 \(l\) 一致的远场余项，因为先逐阶积分再取界。

记 \(A_l\) 为远场的 \(l\) 次球谐投影。取绝对常数足够大的 \(n_0=\lceil C_1 N\rceil\)，增大 \(C_0\) 保证 \(n_0<r/4\)。至 \(n_0\) 的次数由 \(\|A\|_2\le C N\) 和球谐加法公式给
\[
  \sum_{l\le n_0}|A_l(\omega)|\le C N^2,\qquad
  \sum_{l\le n_0}|\nabla_{S^2}A_l(\omega)|\le C N^3 .
\]
第二式用正交归一球谐的梯度平方和为 \(\lambda(2l+1)/(4\pi)\)，由转动不变及积分即得。对 \(n_0<l\le r/4\)，远场第 \(l\) 阶范数至多 \(C(l+1)Q e^{CL}2^{-l}\)，乘固定次数多项式仍可求和。故低于 \(r/4\) 的部分由上面的径向界和 \(1/r\) 的导数给出 (2)。对 \(l>r/4\) 直接用[第 110 轮 (4)](round-110-uniform.md) 对 \(re^{-ir}s\) 及其一次径向导数的指数尾，角向逐阶求导只产生多项式，仍可吸收。由此得到 (2)。

## 3　倾斜支撑平面

先说明支撑点的切向导数。若实线性函数 \(f\) 在 \(\bar\Omega\) 的极大点 \(x_*\in X_I\) 有 \(\nabla f\ne0\)，则
\[
               U(x_*)=0,\qquad
               \partial_v U(x_*)=0\quad(v\cdot\nabla f=0).            \tag{3}
\]
第一式因最大点不能在室内。若第二式失败，选取实相 \(g=\Re(e^{-i\alpha}U)\) 使 \(\partial_v g\ne0\)。其零集在小邻域是光滑超曲面，两侧各连通。两侧都没有室边界，且至少一侧包含室内点，故该侧全属于室，零曲面局部在 \(\bar\Omega\) 内。于是 \(f\) 限制到此曲面在 \(x_*\) 取局部最大，\(\nabla f\) 应平行 \(\nabla g\)，与 \(\partial_v g\ne0\) 矛盾。

令 \(R=\max_{\bar\Omega}(-z)\)。只须考虑 \(R\ge C_5 N\) 且 \(C_5\) 很大。取 \(e\perp d\) 为实单位向量，选正负使它在一个最上游点的内积非负。取
\[
          \varepsilon=68N/R,\qquad f=e\cdot x-\varepsilon z .
\]
在其最大点 \(x_*\)，由 \(\rho\le17N\) 有
\[
    f(x_*)\ge68N,\quad -z_*\ge3R/4,\qquad 3R/4\le r_*\le2R .
\]
因此 \(x_*\in X_I\)。切向量 \(v=d+\varepsilon e\) 在该点几乎沿径向的反方向。由 (3) 和 \(s=-e^{iz}\)，
\[
      |v\cdot(d-\omega)|=|v\cdot E| .
\]
左端有绝对正下界，因为 \(\omega\cdot d<0,\ \varepsilon\le1/2\)。另一方面 \(|v-(v\cdot\omega)\omega|\le \rho/r+\varepsilon\le C N/R\)。由 (2)
\[
             1/2\le C\left(N^2/R^2+N^4/R^3\right).
\]
增大 \(C_5\) 吸收第一项即得 (1)。这里必须用径向误差的额外一阶，否则只有 \(R\le C N^{3/2}\)。整个论证未用比较壁第二基本形式。

