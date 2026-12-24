# 第 1321 轮　三维球面计算使混合集所需维数超过 \(2.54\)

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1316 球面重排](sector-1316.md) · [1318 极限](density-1318.md) · [1320 局部化](endpoint-1320.md) · [1321 角矩分布](dimension-1321.md)

## 一　结论和所需的替换

采用 [同轮角矩稿](dimension-1321.md) 的全部假设与符号，特别是在无口袋临界极限使用四份两两互斥的非负次解。置
\[
       j_*=\frac{601}{250},\qquad
       \beta_*=\sqrt{\left(\frac{3j_*}{\pi}\right)^2-\frac{23}{200}}
                    -\frac32,\qquad
                           0.77<\beta_*<0.78 .
\]
则该稿式 (1) 中的指数可替换为
\[
          \boxed{\qquad \mathcal H^{\,1+2\beta_*}(Z)>0,\qquad
                       1+2\beta_*>2.54 .\qquad}                     \tag{1}
\]
同稿第一节对给定 Hausdorff 极限候选 K 的排除条件也可用新指数。结论仍需要相位能量比趋零及差室二范数有界。没有断言任意同测反设都能产生这样的列。

关键是直接在三维作球面积分。径向正解把 Helmholtz 方程变成带径向系数的散度型方程，角商仍是 \(S^2\) 上的普通球面角商。在小尺度，径向权对增长率的损失对数可积。还须核对球心改变后的截断，因为变换使用的正解随球心改变。

## 二　四份球面函数

对 \(S^2\) 上非负非零 \(F\in H^1\)，令
\[
 \lambda(F)=\frac{\int_{S^2}|\nabla_S F|^2}{\int_{S^2} F^2},
 \quad\alpha(F)=\sqrt{\lambda(F)+1/4}-1/2,\quad
 t=\frac{|\{F>0\}|}{4\pi}=\frac{1-\cos\theta}{2}.
\]
与 [1316 §二](sector-1316.md) 同样，球面重排给 \(\lambda(F)\) 不小于半角 \(\theta\) 的球帽首根。所用反射将较大值放在含北极的半球上，保持二范数与能量，最大化北极坐标的一阶矩后得到同分布的径向非增函数。该论证与球面维数无关。下面只在 \(\theta\le 9/5<\pi\) 计算帽首根下界。

对帽内光滑紧支的径向函数 \(v(s)\)，s 为极角，置 \(w(s)=\sqrt{\sin s/s}\,v(s)\)。直接展开并分部，
\[
 \int_0^\theta v'^2\sin s\,ds
   =\int_0^\theta\left[w'^2-
       \frac{1+\csc^2s-s^{-2}}{4}w^2\right]s\,ds,\qquad
 \int_0^\theta v^2\sin s\,ds=\int_0^\theta w^2s\,ds .
\]
确实 \(v'=\sqrt{s/\sin s}\,[w'+(1/s-\cot s)w/2]\)，交叉项分部在零端的系数 \((1-s\cot s)/2\) 趋零。由帽内零迹逼近及绕极轴平均，该估计适用于重排后的函数。

平面半径 \(\theta\) 的圆盘给
\[
                 \int_0^\theta w'^2s\,ds
             \ge (j_*/\theta)^2\int_0^\theta w^2s\,ds .
\]
为避免用数表，取 \(\lambda_0=(j_*/\theta)^2,\ y=\lambda_0s^2/4\) 及
\(P(y)=\sum_{m=0}^5(-y)^m/(m!)^2\)。在 \(0\le y\le361201/250000\) 上，
\(P'(y)\le -1+y/2+y^3/144<0\)，且由有理代入
\(P(361201/250000)>1/2500\)。
对平面径向 Laplace 算子有
\[
          (\Delta+\lambda_0)P(\lambda_0s^2/4)
                              =-\lambda_0 y^5/(5!)^2\le0 .
\]
故以正函数 P 作基态变换即得所需不等式。

函数 \(\csc^2s-s^{-2}\) 在 \((0,\pi)\) 递增。到 \(\pi/2\) 前只需
\(\sin^3s\ge s^3\cos s\)，取对数求导后用
\(s(1+2\cos^2s)-3\sin s\cos s\ge0\)，其导数为 \(4\sin s(\sin s-s\cos s)\ge0\)。过 \(\pi/2\) 后可直接求导。于是
\[
 \alpha(F)\ge
 h_c(t):=\sqrt{j_*^2/\theta^2-c}-1/2,\qquad
 \begin{cases}
 c=23/200 & (0<\theta\le6/5),\\
 c=1/5    & (0<\theta\le9/5).
 \end{cases}                                                        \tag{2}
\]
这里用 \((\csc^2(6/5)-(5/6)^2)/4<23/200\)，
\((\csc^2(9/5)-(5/9)^2)/4<1/5\)。

给出全区间的一条仿射下界。记 \(c_1=23/200,\ c_2=1/5\)，取 \(h_{c_1}\) 在 \(t=1/4\) 的切线 \(\ell(t)\)。因
\[
      h_c'(t)=-\frac{2j_*^2}{\theta^2\sin\theta\sqrt{j_*^2-c\theta^2}},
\]
两条曲线在各自所用区间均凸。确实分母的对数导数
\(2/\theta+\cot\theta-c\theta/(j_*^2-c\theta^2)\)
对 \(\theta\le9/5\) 有下界
\(10/9-0.23/0.97-0.36/(j_*^2-0.648)>0\)。
到 \(6/5\) 前可直接用切线。写 \(t_1=(1-\cos(6/5))/2\)，有
\[
 \begin{split}
   1.77<h_{c_1}(1/4)<1.78,\qquad &\ell'<-5.1,\qquad
                            t_1>0.3185,\\
   \ell(t_1)<1.431<1.45<h_{c_2}(t_1),\qquad & h_{c_2}'(t_1)>-4 .
 \end{split}
\]
故在 \(6/5\le\theta\le9/5\) 内第二条曲线仍高于切线。此后 \(t>0.6\)，\(\ell(t)<1.78-5.1(0.6-0.25)<0\)。上列数值不等式仅需
\(3.14<\pi<3.142,\ \sqrt3/2<0.867\) 以及
\[
  \sin(6/5)>0.932,\qquad \cos(6/5)<0.363,\qquad
  \sin(9/5)>0.97,\qquad -0.23<\cos(9/5)<-0.2 .
\]
三角界用正弦七阶下截及余弦六阶下截、八阶上截即可。由此 \(\alpha(F)\ge\ell(t)\) 对所有 t 成立。对四份两两不交的正集，四个 t 之和至多一。因切线递减，
\[
                  \boxed{\ \sum_{l=1}^4\alpha(F_l)
                              \ge4(1+\beta_*) .\ }                  \tag{3}
\]

## 三　直接在三维积分

在固定有界窗内取 \(w\ge0\)，属于 \(H^1_{\rm loc}\cap L^\infty_{\rm loc}\)，满足 \(Lw=(\Delta+k^2)w\ge0\)。以 x 为中心，\(\rho=|y-x|\)。在 \(k\rho<1\) 置
\[
  \phi_x(y)=\frac{\sin(k\rho)}{k\rho},\quad
  a_x=\phi_x^2,\quad K_x=k\cot(k\rho),\quad W_x=w/\phi_x .
\]
有
\[
 \operatorname{div}(a_x\nabla W_x)=\phi_x Lw\ge0,\qquad
              a_x K_x'=-\rho^{-2},\qquad
              c(r)=r a_x(r)K_x(r)=\frac{\sin(2kr)}{2kr}.
\]
取固定小上尺度 b 使 \(2kb\le1\)。省略 x，下文三维能量记为
\[
     E_w(r,x)=\int_{B_r(x)}K a|\nabla W|^2,\qquad
                    J_w(r,x)=r^{-2}E_w(r,x),\qquad 0<r\le b .
\]
在此尺度 \(a,\phi\) 与一可比，K 与 \(\rho^{-1}\) 可比。用紧支截断乘 W 作测试有
\(\tfrac12\operatorname{div}(a\nabla W^2)\ge a|\nabla W|^2\)，正测度项用有界准连续代表配对。对 \(K_\epsilon=\min(K,K(\epsilon))\) 有 \(\operatorname{div}(a\nabla K_\epsilon)\le0\)。乘上在 \(B_r\) 为一、支于 \(B_{2r}\) 的常规非负截断，分部两次得到
\[
               J_w(r,x)\le C r^{-5}\int_{B_{2r}(x)}w^2 .             \tag{4}
\]
确实截断导数只在外环，\(\operatorname{div}(a\nabla(\chi K_\epsilon))\) 的正部在该环至多 \(Cr^{-3}\)；内球的非正测度可丢掉。先在 \(\epsilon<r\) 固定时分部再令 \(\epsilon\downarrow0\)，单调收敛即得有限性。分部使用的 \(H^1\) 函数均可通过紧支逼近测试，涉及 \(\partial B_\epsilon\) 的测度按迹配对。

写 \(W_r=W(x+r\,\cdot)\)，范数取单位球面。对几乎处处的 r，
\[
 \begin{split}
  E_w(r,x)&\le c(r)\|W_r\|_2\|r\partial_r W_r\|_2+\tfrac12\|W_r\|_2^2,\\
  r E'_w(r,x)&=c(r)(\|r\partial_r W_r\|_2^2+\|\nabla_S W_r\|_2^2).
 \end{split}                                                        \tag{5}
\]
第一式用上段 \(K_\epsilon\) 对 \(B_r\) 分部，外球通量是
\(\int_{\partial B_r}(KaW\partial_rW-\tfrac12 a K'W^2)\)。
可先用径向线性截断趋于球指标，对几乎处处半径取极限，再去掉内核截断。第二式由径向积分得到。

在 J 为正时，(5) 给出球迹二范数非零，且
\[
        r(\log J_w)'\ \ge\ 2c(r)\alpha(W_r)-2 .
\]
确实 \(0<c(r)\le1\)，对 \(p=\|r\partial_rW_r\|_2/\|W_r\|_2\) 有
\(p^2+\alpha(\alpha+1)\ge2\alpha(p+1/2)\)。
对四份两两互斥的 w，由 (3) 得乘积的对数导数乘 r 至少为
\(8\beta_*-8(1+\beta_*)(1-c(r))\)。
因 \(0\le1-c(r)\le 2k^2r^2/3\)，误差在 \(dr/r\) 下可积。所以当 \(r\le R\le b\) 时，
\[
       \prod_{l=1}^4J_l(r,x)\le C(r/R)^{8\beta_*}
                                         \prod_{l=1}^4J_l(R,x).        \tag{6}
\]
正能量一经出现即在更大半径保持为正，故零能量情形自动包括。此证明允许球心不是任何给定一份的零点。

## 四　从改进的增长率到角矩分布

固定 \(i\sim j\)，即两个压力方向不共实直线。按 [1320 §一](endpoint-1320.md) 选实投影将它们分到不同符号，取室侧 \(-u\) 及公共侧 V 的正负投影 \(f_i,f_j,g_i,g_j\)，这次都不乘第四坐标的指数。四份函数两两互斥，分别非负、局部有界并在局部 \(H^1\)。由 [1318 §§二、七](density-1318.md) 的正源配对，i 对应的两份满足 \(Lw\ge c_{ij}\mu_i\)，j 对应的两份同理。这里 \(c_{ij}>0\) 可取两个压力方向在所选投影下的模的最小值。把全部公开邻室按真实场在空间相加时用到了无口袋条件。

对 \(w=f_i,g_i\)，取任意中心 z 的径向变换 \(W_z\)。只要 \(B_{2l}(x)\subset B_b(z)\)，截断测试
\(\operatorname{div}(a_z\nabla W_z)\ge c\mu_i\)
即有
\[
       \mu_i(B_l(x))
            \le C l^{1/2}\|\nabla W_z\|_{L^2(B_{2l}(x))}.             \tag{7}
\]
取 \(z=x\)，由 \(K_x\gtrsim l^{-1}\) 得
\(\mu_i(B_l(x))\le C l^2\sqrt{J_w(2l,x)}\)。
令 \(P_i(r,x)=(J_{f_i}J_{g_i})(r,x)^{1/4}\)，j 侧同样定义。取 (6) 上尺度为 b 并用 (4)，得到
\[
       P_i(R,x) P_j(R,x)\le C R^{2\beta_*},\qquad
                \mu_i(B_r(x))\mu_j(B_r(x))\le C r^{4+2\beta_*}
                                                                    \tag{8}
\]
对 \(R\le b,\ 2r\le b\) 成立。常数允许依赖方向及固定极限的局部场界，半径和中心在支撑附近时一致。

还需带体积分数的版本。记
\(\theta(x,r)=|B_r(x)\cap\{V=0\}|/|B_r|\)。
若 \(r\le R,\ |x-z|\le16R,\ 64R\le b\)，则对每个 \(p>0\)
\[
    \mu_i(B_{r/16}(x))\le C_p\theta(x,r)^p R^2 P_i(64R,z).           \tag{9}
\]
证明时对 \(w=f_i\) 用 z 为变换中心，\(W_z\) 的正集在 \(B_r(x)\) 内的体积分数不超过 \(\theta\)。若 \(\theta\le1/2\)，用 N 次等距缩球和零集 Poincaré 得
\[
       \int_{B_{r/2}(x)} W_z^2
         \le C_N\theta^N\int_{B_r(x)}W_z^2
         \le C_N\theta^N r^2\int_{B_r(x)}|\nabla W_z|^2 .
\]
每一步内球上界可直接由 \(e^{kt}w\) 的四维次调和均值及 \(W_z\) 与 w 可比得到，再对正集积分。Caccioppoli 不等式使 \(B_{r/4}(x)\) 的梯度平方积分至多为右端除 \(r^2\) 再乘常数。又
\[
        \int_{B_r(x)}|\nabla W_z|^2
                      \le C R^3 J_w(64R,z).
\]
代进 (7)，室侧所得界为 \(C_N\theta^{N/2}R^2\sqrt{J_{f_i}(64R,z)}\)，公共侧直接用无体积增益的界。两式取几何平均，选 \(N\ge4p\) 即证 (9)。当 \(\theta>1/2\) 时直接用不含增益的估计。无需把变换中心 x 的梯度与中心 z 的梯度作逐点比较。

现取 \(r\le R,\ 64R\le b\)。按 \(\theta\) 取二进层，在 \(B_r(z)\) 的每层用常数个以层内点为心的 \(r/16\) 球覆盖。由 (9) 取 \(p>q\)，\(q=7,14\)，得
\[
 \begin{split}
     A_{i,q}&=\int_{B_r(z)}\theta(x,r)^{-q}\,d\mu_i(x)
                       \le C R^2 P_i(64R,z),\\
     A_{i,q}\,\mu_j(B_{5R}(z))&\le C R^{4+2\beta_*}.
 \end{split}                                                       \tag{10}
\]
体积分数零的层为 \(\mu_i\) 零集，因 [1318 式 (4)、(5)](density-1318.md) 在几乎处处给出正上零集密度。第二式对 j 的两份函数分别用 (7)，在 \(B_{10R}(z)\) 上的梯度平方积分各由 \(C R^3 J_w(64R,z)\) 控制，取几何平均再用 (8)。第一式另有 \(A_{i,q}\le C R^2\) 的独立界，直接用 [1320 式 (4)](endpoint-1320.md) 的四维体积分数估计和原来的四维二相上界，在上述二进层重复求和即可。三维和四维的 J 并未混作同一量。

至此 (8)、(10) 给出了 [同轮角矩稿式 (3)、(6)](dimension-1321.md) 所需的两个改进。凡该稿用到 [1319](flat-1319.md) 的异向任意阶衰减，仍原样使用，其证明不依赖本稿的新指数。角矩稿 §§二至五 的对称化、六阶插值和覆盖可逐式使用。尺度内的二进格估计只需 \(2\beta_*-1>0\)，尺度外的余项求和只需 \(1+2\beta_*<5\)，两者均满足。所得非零分布 T 在半径 r 的归一测试上的界为 \(Cr^{1+2\beta_*}\)，正密度点的局部 \(C_zr^5\) 界不变。由该稿的不同半径覆盖得 (1)。

**边界。** 球面帽下界利用了同心球的四相分离，没有得到相邻球间积累的额外损失。即使补上三维指数，尚缺混合零密度集的相反维数上界。本稿未排除一般临界列，更未判定原题。

**内部复核。** 已复算圆盘基态的五阶截断、两段切线、径向权导数、(7) 的半径幂和 (9) 的换中心估计。未用三维二相单调性。
