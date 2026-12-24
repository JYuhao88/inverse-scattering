# 第 1172 轮补证　只在下游一根固定半径柱内比较相位

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1172 §四至五](branches-1172.md) · [局部分类](axis-738.md)

**独立纸笔证明。** 对任何一件原题真件，将波数缩到一并令 \(d=e_z\)。存在由正前向远幅的二阶数据决定的有限横向圆盘 B，使得在充分远下游 \(b\in B,\ z>z_0\)，任何仅在这根开柱上定义的复 Helmholtz 解 Z，只要
\[
                         \Im(U Z)=0
\]
就必有 \(Z=C\bar U\)，其中 C 为实常数。无需 Z 的无穷远增长条件。因而也可以只要求等式在柱中一个开子集上成立。若 Z 在更大连通流体中有定义，结论延拓至该域。此处取共轭是为配合 1172 的双线性约定，改为 \(\Im(\bar U Z)=0\) 时相应为 \(Z=C U\)。

这个结论可由 [737](rank-737.md)–[738](axis-738.md) 的局部分类和绕轴单值性在足够大圆柱内得到。以下不使用该分类，给出如何由正前方系数选一张足够的盘，并独立核验全远区特殊情形。

## 一　确定圆盘

沿用 1172 §五，取 \(t=1/z,\ F=e^{-iz}U,\ \log F=L+i\psi\)。远幅按 \(e^{ir}/r\) 定义，写
\[
 a=A(d),\quad \beta=\Im a>0,\qquad c=\Re \nabla_{S^2} A(d)
\]
并将 c 识别为横向实向量。下标表示 Taylor 系数而非未除阶乘的导数。准确到需要的次数有
\[
  L_2=-\tfrac{\beta}2 |b|^2+c\cdot b+\text{常数},\qquad
  \psi_3=-\tfrac{\beta}8 |b|^4+\tfrac12(c\cdot b)|b|^2+P_{\le2}(b).
\]

核对二次项。出射校正为
\[
   F-1=\frac{e^{i(r-z)}}{r}
              \left(A(\omega)+A_1(\omega)/r+A_2(\omega)/r^2+\cdots\right),
      \qquad \omega=(b,z)/r .
\]
方向的球面正规坐标是 \(tb+O(t^3)\)。三次横向项来自 \(i|b|^2/2\) 乘 \(\nabla A\cdot b\)。在 \(t^3\) 的二次横向项中，除 \(\nabla^2 A[b,b]/2\) 外，\(1/r\) 的修正、\(A_1\) 乘相位、对数展开中的乘积都只增加 \(|b|^2\) 的常数倍。这里 Hessian 为球面协变 Hessian，所有展开仅须任意固定有限阶，余项按固定球面表示逐阶对 b 微分。

移心 \(x=b-c/\beta\)，则
\[
 \nabla L_2=-\beta x,\qquad
 \psi_3=-\tfrac\beta8 |x|^4+\tfrac12 x^TQx+\lambda\cdot x+\lambda_0,
 \qquad
 Q=\Im\nabla^2_{S^2} A(d)+cc^T/\beta\pmod{\mathbb R\,{\rm Id}} .
\]
确实三次项抵消，移心带来的额外二次项除纯迹外是 \((c\cdot x)^2/(2\beta)\)。置
\[
      \alpha=(Q_{11}-Q_{22}+2iQ_{12})/\beta .
\]
取 B 为以 \(c/\beta\) 为中心、半径严格大于 \(\sqrt{|\alpha|}\) 的任一圆盘，两条根的横向坐标均在其内。若两根重合只要求正半径。

## 二　只在柱内做运输

在柱的充分远端 \(U\ne0\)，\(h=Z/\bar U\) 为实，按 1172 §五满足
\[
 \partial_t h=(V_0+tV_1+O(t^2))\cdot\nabla h,\qquad
 V_0=(\Re a)x+\text{常向量},\quad V_1=\nabla\psi_3 .
\]
右侧系数在 t 到零时光滑。任选 B 内同心稍小的闭盘，其内部仍含两根。再取足够小的正 \(t_0\)，速度在一张略大盘上一致有界，故从所选闭盘和 \(0\le t\le t_0\) 的每一点沿特征走到 \(t_0\) 时都不出 B。由该截面上的光滑值及流的光滑依赖得 h 光滑延到零。没有对柱端原解的大小作任何假设。


写 \(h=H+t H_1+t^2 H_2+O(t^3)\)，按上述运输和实方程
\[
 \Delta H=0,\quad H_1=V_0\cdot\nabla H,\quad
 2H_2=V_0\cdot\nabla H_1+V_1\cdot\nabla H,\qquad
           \Delta H_2-2\beta x\cdot\nabla H=0 .
\]
此处 \(\Delta,\nabla\) 只对横坐标。因 \(V_0\) 为平移加标量伸缩，前两次作用均保持调和。令 \(D=x\cdot\nabla\)，用
\(\Delta(|x|^2DH)=4(D^2+D)H\)，消去 \(H_2\) 得
\[
             -\beta(D^2+3D)H+Q:\nabla^2 H=0 .                       \tag{1}
\]

在小盘内写 \(H=\Re f(\zeta)\)，\(\zeta=x_1+i x_2\)，f 全纯。由 (1)，
\[
    (\zeta^2-\alpha)f''+4\zeta f'=i C,\qquad
    (\zeta^2-\alpha)^2 f'=i C(\zeta^3/3-\alpha\zeta)+C'
\]
其中 C 为实常数，第二式由第一式乘 \(\zeta^2-\alpha\) 积分。左边在盘内两根处按重数至少给四个零，右边至多三次，故右边恒零。重根时同样成立。因此 H 恒定。由运输在再略缩的一根柱的末端得到 h 恒定，唯一延拓即得结论。

**范围。** 这是对两份解已经在某开集上同相的检验。真实嵌套候选只有零壁和外端法导匹配，还不能把这两项推成所需的开集同相，也不能将没有延伸到该柱的内室模直接代入。

