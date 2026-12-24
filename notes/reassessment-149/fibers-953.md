# 第 953 轮　非轴真场的复值纤维只容许原来的两份局部解

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [257 横向秩](rank-257.md) · [258 复纬圈](latitude-258.md) · [737 相同比值](rank-737.md) · [815 小值闭线](loops-815.md) · [942 有限法向阶](finite-942.md)

## 一　量词和结论

固定任意合法三维光滑声软体 \(D\)，外域 \(X=\mathbb R^3\setminus\overline D\)，任意实 \(k>0,d\in S^2\)。记真实总场为
\[
     U=p+V=a+ib,\qquad p=e^{ikd\cdot x},\qquad
     C=\nabla a\times\nabla b .
\]
其中 \(V\) 出射，\(a,b\) 为实函数。称有轴是指 \(D\) 绕某条**平行于 \(d\)** 的实直线旋转不变，直线可偏离坐标原点。

**定理。** 若无此轴，则在任一非空连通开集 \(B\subset X\) 上
\[
 \{Z\in C^2(B;\mathbb C):(\Delta+k^2)Z=0,\ C\cdot\nabla Z=0\}
                 =\operatorname{span}_{\mathbb C}\{a,b\}|_B .       \tag{1}
\]
有轴时左侧为无限维。对实解可取实张成。这里不对 \(Z\) 施加远场、边值或延拓条件。主张还包括下文 (2) 的三阶行列式在无轴时于 \(X\) 的开稠密集非零。

在 \(C\ne0\) 处，\(C\) 的曲线沿着两实相同时取定值的纤维。定理用到完整纯束及真壁。仅在一个小球取任意两列 Helmholtz 解，不会有同样的二分法。

## 二　局部解降到一个完全由真场给出的行列式

所有点积、叉积和符号均复双线性延拓。写
\[
 \mathcal C=(\nabla\bar U\times\nabla U)\cdot\nabla=2iC\cdot\nabla ,
 \qquad H=(\nabla U\cdot\nabla U,\ \nabla U\cdot\nabla\bar U,\
                                  \nabla\bar U\cdot\nabla\bar U).
\]
考察
\[
 \mathscr D=\det\begin{pmatrix}
              1&H\\
              0&\mathcal C H\\
              0&\mathcal C^2 H\\
              0&\mathcal C^3 H
             \end{pmatrix}.                                          \tag{2}
\]
若它不恒零，实解析性给开稠密非零集。在 \(B\) 内选其上一点。此处 \(C\ne0\)，可用 \(a,b\) 和一个纤维坐标作局部坐标。满足 (1) 左侧条件的解在更小开集为 \(Z=f(a,b)\)，\(f\) 实解析，因 Helmholtz 内解实解析。置 \(u=(a,b)\)，\(M_{ij}=\nabla u_i\cdot\nabla u_j\)，则
\[
        M:D^2 f+k^2(f-u\cdot\nabla f)=0 .
\]
沿 \(\mathcal C\) 微分一、二、三次，只打到 \(M\)。\(H\) 与 \(M\) 的三个独立分量相差常可逆复变换。因 (2) 非零得到 \(D^2 f=0\)，代回去常数项亦为零。于是 \(Z\) 是两列的常线性组合，唯一延拓至 \(B\)。两实相独立，因为无穷远非零实组合的平面波部分不衰减。

以下证 \(\mathscr D\equiv0\) 迫使有轴。取 \(d=e_3,\ x=(x_1,x_2,z),\ r=|x|,\ t=z/r,\ s=\sqrt{1-t^2}\)，方位角 \(\theta\)。在远区写
\[
 V=\frac{e^{ikr}}{r}\big(A(t,\theta)+r^{-1}A_1(t,\theta)+O(r^{-2})\big),
 \qquad 2ik A_1=\Delta_{S^2}A .                                    \tag{3}
\]
球 Laplace 取非正谱号。由真壁上法导 \(q\) 的出射单层表示 \(V=-S^+q\)，
\[
                 A(\omega)=-\frac1{4\pi}\int_{\partial D}
                        e^{-ik\omega\cdot y}q(y)\,dS_y .
\]
故去掉 \(e^{ikr}/r\) 后在 \(1/r=0\) 有收敛展开，固定阶微分可逐项作。也可直接将基本解中 \(|r\omega-y|/r\) 在一处取平方根展开。式 (3) 的递推由代入方程得。光学定理
\(\Im A(d)=k\|A\|_2^2/(4\pi)\) 及 Rellich 给 \(A(d)\ne0\)，否则真壁上 \(p=0\)。固定北极旁一条带 \(t_0<t<1,\ t_0>0\)，令所有实方向上 \(A\ne0\)，且可在同一小复数盘内选 \(f=\log A\)。下文的 \(f\) 专指这个对数。

## 三　最高快相及消失的一项

写 \(P=\bar p,\ B_-= \bar V\)。用 \(\exp(ik(r-z))\) 的整数次数记快相。即 \(p,P\) 先单列，\(V\) 计作 \(p\) 乘一次快相及慢幅，\(B_-\) 计作 \(P\) 乘负一次快相及慢幅。空间导数保持这种次数，慢幅的各项只含 \(1/r\) 的幂和角函数。在 \(H\) 三列分别提出的载波为 \(p^2,1,P^2\)，行列式中其积为一。这里是在完整求导后记账，不能先除掉载波再求导。

分解 \(\mathcal C=\mathcal C_++\mathcal C_0+\mathcal C_-\)，各项次数依次为 \(1,0,-1\)，向量系数依次为
\[
          \nabla P\times\nabla V,\quad
          \nabla B_-\times\nabla V,\quad
          \nabla B_-\times\nabla p .
\]
省略的 \(\nabla P\times\nabla p=0\)。在 \(\mathcal C^jH\) 的第一、二列，次数上界依次为 \(j+2,j+1\)，对应项为
\[
 \mathcal C_+^j(\nabla V\cdot\nabla V),\qquad
                  -ikP\,\mathcal C_+^j(\partial_z V).
\]
第三列未经求导的最高项为 \(-k^2P^2\)，被 \(\mathcal C_+\) 消去。对 \(j=1\)，下一项恰为
\[
 \begin{aligned}
  \mathcal C_+(2\nabla P\cdot\nabla B_-)+\mathcal C_0(-k^2P^2)
    &=-2ikP\,\mathcal C_+(\partial_z B_-)+2k^2P\,\mathcal C_+B_-\\
    &=-2ikP\,\mathcal C_+\big((\partial_z+ik)B_-\big).
 \end{aligned}                                                       \tag{4}
\]
这里 \(\mathcal C_0 P=-\mathcal C_+ B_-\)。特别是括号内取加号。对每个 \(j\ge1\) 第三列上界是 \(j-1\)，相应项为对 (4) 再作 \(\mathcal C_+^{j-1}\)。这也解释为何只在 (2) 沿第一列展开之后对后三行计最高次数。

所以 (2) 的次数至多 \(1+2+3+2+1-1=8\)。八次项恰从上述每格所列项取行列式，允许它进一步为零。若 (2) 恒零，则每个次数的慢幅逐阶全为零。确实沿固定方向 \(t<1\) 各快频互异，将最早可能的非零项除掉其径向幂，在 \([R,2R]\) 乘反相取平均，令 \(R\to\infty\)，逐次即可。慢幅收敛又使八次项本身在远区为零。

在固定 \(z\) 的柱面计算中令
\[
 Y=\partial_r-\frac t r\partial_t,\qquad
 D_*=\partial_\theta-\frac{V_\theta}{YV}Y,\qquad
 \mathcal C_+=\frac{-ikP}{r}\,(YV)D_* .
\]
最后一式来自柱半径 \(\rho=rs\) 下 \(\partial_\rho|_z=sY\)。在北极带内任意固定紧子带，\(YV/V=ik+O(r^{-1})\)，故充分远处以上有定义。\(D_*\) 消去 \(z,V,P\)。令
\[
       G=\frac{\nabla V\cdot\nabla V}{V^2},\qquad
       F=\frac{\partial_z V}{V},\qquad
       L=V(\partial_z+ik)B_- .
\]
于是八次项的三列分别可提出 \(V^2,-ikPV,-2ikP/V\)。写 \(\mathcal C_+=\lambda D_*\)，则以 \(\mathcal C_+^j\) 取代 \(D_*^j\) 在三行间只作下三角变换，对角为 \(\lambda,\lambda^2,\lambda^3\)。八次项等于
\[
          -2k^2P^2V^2\lambda^6
                \det\big[D_*^j(G,F,L)\big]_{j=1,2,3}.
\]
这一步没有将 \(\lambda\) 当常数。前因子非零，故右边的三阶行列式为零。

## 四　三个首项与纬圈 Wronskian

以下 \(\Delta_S=\Delta_{S^2}\)。由 (3) 有
\[
 \log V=ikr-\log r+f+\frac{g}{r}+O(r^{-2}),\qquad
  2ikg=\Delta_S f+\nabla_S f\cdot\nabla_S f .
\]
只使用对数的导数。特别地，\(\nabla_S f\) 的平方是双线性的，不取模。于是
\[
 \begin{aligned}
 G&=-k^2-\frac{2ik}{r}
       +\frac{1-2ikg+\nabla_S f\cdot\nabla_S f}{r^2}+O(r^{-3})
    =-k^2-\frac{2ik}{r}+\frac{1-\Delta_S f}{r^2}+O(r^{-3}),\\
 F&=ikt+\frac{-t+(1-t^2)f_t}{r}+O(r^{-2}),\\
 L&=\frac{ik(1-t)|A|^2}{r^2}+O(r^{-3}) .
 \end{aligned}                                                       \tag{5}
\]
第二式用 \(\partial_z=t\partial_r+(1-t^2)r^{-1}\partial_t\)。第三式中的 \(-ikt\) 来自入射型的 \(\bar V\)。将 \(D_*=\partial_\theta-(f_\theta/(ik)+O(r^{-1}))Y\) 代入，得到
\[
 \begin{aligned}
 D_*G &= -r^{-2}\partial_\theta[(\Delta_S+2)f]+O(r^{-3}),\\
 D_*F &= r^{-1}\partial_\theta[(1-t^2)f_t+t f]+O(r^{-2}),\\
 D_*L &= ik(1-t)r^{-2}\partial_\theta |A|^2+O(r^{-3}).
 \end{aligned}                                                       \tag{6}
\]
其中 \(YG=2ik/r^2+O(r^{-3}),\ YF=-ikt/r+O(r^{-2})\)，不能删去 \(Y\) 对主项的贡献。此后 \(Y\) 对每个 \(r^{-j}c(t,\theta)\) 都再降一阶，所以 (6) 对 \(D_*^2,D_*^3\) 只须在所列首项再作一、二次 \(\theta\) 微分。将第三节末的行列式乘 \(r^5\) 后取极限得
\[
 \operatorname{Wr}_\theta
       \big(1,\ (\Delta_S+2)f,\ (1-t^2) f_t+t f,\ |A|^2\big)=0
                       \qquad(t_0<t<1).                             \tag{7}
\]
对每个固定 \(t\)，四个函数关于实 \(\theta\) 解析，故存在依赖 \(t\) 而与 \(\theta\) 无关的非平凡复常数关系。确实若四个解析芽独立，以常行列变换使其消失阶严格递增，则 Wronskian 的首系数含这四个阶数的非零 Vandermonde 因子。

## 五　复纬圈上的零支不可能存在

在复单位球面 \(\omega\cdot\omega=1\) 用
\[
    \zeta=\omega_1+i\omega_2,\qquad w=\omega_1-i\omega_2
          =\frac{1-t^2}{\zeta},\qquad \omega_3=t .
\]
令 \(\mathcal A(t,\zeta)\) 为此坐标中的 \(A\)，在 \(\mathbb C\times\mathbb C^*\) 全纯。实纬圈为 \(\zeta=s e^{i\theta}\)。实球上的 \(|A|^2\) 有单值全纯延拓 \(A(\omega)\overline{A(\bar\omega)}\)。\(\partial_\theta=i\zeta\partial_\zeta\)，而 (7) 中的 \(\partial_t\) 始终固定 \(\theta\)。因此除裸露的 \(f\) 外，(7) 的各项在穿孔 \(\zeta\) 平面上都单值亚纯，包括先作 \(t\) 微分的项。

反设在某个实 \(t_*\in(t_0,1)\) 存在 \(\zeta_*\ne0\) 使 \(\mathcal A(t_*,\zeta_*)=0\)。该纬圈不整条为零。可在邻近实子区间取得一条全纯零支
\[
          \mathcal A(t,\zeta)=(\zeta-\gamma(t))^\ell E(t,\zeta),
               \qquad \ell\ge1,\qquad \gamma\ne0,\quad E\ne0 .       \tag{8}
\]
这里不要求 \(\zeta_*\) 为单根。具体在原零点作关于 \(\zeta\) 的 Weierstrass 预备，在 \(t\) 的亚纯芽域分解该首一多项式，去掉重复因子。避开各系数极点、首一无重复部分的判别式零点，可在任意近的实参数选一根，它有全纯分支且在原多项式中的重数局部固定。

对这段实 \(t\)，\(|A|^2\) 不可能在实圈上为常数。否则单值延拓在复纬圈也为同一正数，与 (8) 冲突。于是 (7) 的常数关系中，两个含 \(f\) 的系数不全为零。把关系从实圈沿避零路径延到 (8) 邻近，绕该零一次。若 \((\Delta_S+2)f,\ (1-t^2)f_t+t f\) 的系数分别为 \(c_1,c_2\)，对数增加 \(2\pi i\ell\)，导数不变，故
\[
              2c_1+t c_2=0,\qquad c_1\ne0 .
\]
相除后知
\[
               \left(\Delta_S-\frac{2(1-t^2)}{t}\partial_t\right)
                      \log A                                       \tag{9}
\]
在每个这样的纬圈上是 \(1,|A|^2\) 的常系数组合。特别地沿 (8) 无极点。这里既未要求这些常数在 \(t\) 上解析，也未对它们求导。

为检查两阶极点，用球面的复立体投影坐标
\[
     u=\frac{\zeta}{1+t},\qquad v=\frac{w}{1+t},\qquad
     t=\frac{1-uv}{1+uv}.
\]
在此图上
\[
       \Delta_S=(1+uv)^2\partial_u\partial_v,\qquad
       (1-t^2)\partial_t=-(u\partial_u+v\partial_v).
\]
前式由实球的等温坐标度量 \(4\,du\,dv/(1+uv)^2\) 延拓，后式由固定 \(\theta\) 时 \(u,v\) 各含因子 \(\sqrt{(1-t)/(1+t)}\) 得。记 \(g=\zeta-\gamma(t)\)，则 \(dg\ne0\)。把 \(\ell\log g+\log E\) 代入 (9)，\(g^{-2}\) 系数在零支上为
\[
                         -\ell(1+uv)^2 g_u g_v .
\]
由于 \(g\) 沿固定 \(t\) 的复纬圈是局部参数，此系数在实参数区间上必消失。由一元恒等原理，整个局部复零支上 \(g_u g_v=0\)。缩小后其中一个因子恒零，且另一个不为零，故该支为 \(u=u_0\) 或 \(v=v_0\)。两坐标都不为零，因 \(0<t<1\)。

若为 \(u=u_0\)，可将 \(g\) 的全纯单位吸收进 \(E\)。此时混合导数杀掉 \(\log(u-u_0)\)，但 (9) 的一阶部分留下
\[
                         \frac{2\ell u}{t(u-u_0)} ,
\]
有非零留数。固定 \(t\) 时仍为真极点。\(v=v_0\) 同理。故 (8) 不存在，所有 \(t_0<t<1\) 的复纬圈上 \(\mathcal A(t,\cdot)\) 均无零点。

## 六　从零自由纬圈到真实转轴

为完整起见写出 [258](latitude-258.md) 在这里的零自由特例。紧壁 Fourier 表示给统一常数 \(C_0,C_1\)，使
\[
 |\mathcal A(t,\zeta)|\le
 C_0\exp\!\left(C_1(|t|+|\zeta|+|1-t^2|/|\zeta|)\right)
                  \qquad (t\in\mathbb C,\ \zeta\ne0).              \tag{10}
\]
实 \(t\) 在北极带中时，实圈绕数为零，因 \(A\) 接近 \(A(d)\ne0\)。故零自由函数 \(\mathcal A(t,\cdot)\) 在穿孔复平面有单值全纯对数。设其 Laurent 系数为 \(b_j\)。对数实部在 \(|\zeta|=R\) 上的均值固定为 \(\Re b_0\)，上界由 (10) 给出，故绝对值的均值为 \(O_t(1+R+R^{-1})\)。第 \(j>0\) 个 Fourier 系数为
\((b_jR^j+\bar b_{-j} R^{-j})/2\)。分别令 \(R\to\infty,0\)，得到 \(|j|\ge2\) 的系数全零。因此
\[
       \zeta\,\mathcal A_\zeta/\mathcal A
                    =\alpha(t)\zeta-\beta(t)/\zeta.                 \tag{11}
\]
在 \(\zeta=1,i\) 取值解这两系数，得到复 \(t\) 平面上的亚纯函数，因为两分母均不恒零。清分母后由恒等原理 (11) 延至全部复 \(t\)。在非例外 \(t\) 固定，乘掉指数后微分为零，故
\(\mathcal A=c(t)\exp(\alpha(t)\zeta+\beta(t)/\zeta)\)，其中 \(c(t)\ne0\)。沿使相应指数实部最大的射线，在 (10) 取两个端点的增长率得
\[
             |\alpha(t)|\le C_1,\qquad
             |\beta(t)|\le C_1|1-t^2|.
\]
离散例外可去，Liouville 给 \(\alpha(t)=\alpha_0,\ \beta(t)=\beta_0(1-t^2)\)。于是有横向复向量 \(c\) 使 \(\alpha_0\zeta+\beta_0 w=-ik c\cdot\omega\)，且 \(e^{ik c\cdot\omega}A(\omega)\) 在实球上绕 \(d\) 旋转不变。该结论先在北极开带成立，再用解析性。

置 \(\mathcal R_c=(d\times(x-c))\cdot\nabla_x\)。它与 Helmholtz 算子交换且消去 \(p\)。\(\mathcal R_c V\) 出射，其远幅为
\[
          (d\times\omega)\cdot\nabla_S A
                   -ik (d\times c)\cdot\omega\,A
       = e^{-ik c\cdot\omega}(d\times\omega)\cdot
                     \nabla_S(e^{ik c\cdot\omega} A)=0 .
\]
这里无须把物理坐标平移到复空间。Rellich 及唯一延拓得 \(\mathcal R_c U=0\) 于整个外域。真壁上 \(\nabla U=q n\)，且 \(q\ne0\) 的点稠密，否则零 Cauchy 唯一性与入射不衰减冲突。故 \((d\times(x-c))\cdot n=0\) 于全壁。虚部给常向量 \(d\times\Im c\) 处处切壁，它在紧壁上只能为零，可取沿该向量的高度最大点。横向性得 \(c\) 实。实旋转场处处切于真壁，故其流保壁并保持实体。这完成无轴时 (2) 不能恒零的证明。

反过来，有轴时由外问题唯一性 \(a,b\) 均轴对称，\(C\) 在轴外沿方位方向，故所有局部轴对称 Helmholtz 解均满足 (1) 左边。以轴上一点为中心取任意阶的轴对称正则球波，即有无限多独立整解。由内点唯一延拓，限制到任意非空开集仍独立。

## 七　对固定障碍物对的含义与限制

同一行列式还给出不指定谱参数的版本。无轴时，对任一非空连通 \(B\subset X\) 及 \(Z\in C^3(B;\mathbb C)\)，
\[
 C\cdot\nabla Z=C\cdot\nabla(\Delta Z)=0
     \quad\Longleftrightarrow\quad Z\in\operatorname{span}_{\mathbb C}
                                    \{1,a,b\}|_B .
\]
确实在 (2) 非零的普通片写 \(Z=f(a,b)\)，则
\(M:D^2f=\Delta Z+k^2u\cdot\nabla f\) 在每条局部纤维上恒定。固定纤维后只有 \(M\) 需要求导，其余量都是常数，不要求 \(Z\) 有四、五阶导数。故 \(D^2 f=0\)。于是 \(\nabla(\Delta Z+k^2 Z)=0\) 在开稠密集成立，由连续性延至全域。减掉常数 \((\Delta Z+k^2Z)/k^2\) 后用 (1)。反向直接代入。特别地，不同正波数的非零局部解不能沿这些纤维恒定。

若两个真场在无界公共外域的一张体开片上有平行的 \(C\)，其中第一件无轴，则两场同入射时必全远幅相同。确实第二场的两实相在任一开片独立，且其叉积不在开片恒零，见 [257](rank-257.md)。由 (1) 第二场是第一场两实相的常复组合，比较无穷远的 \(p,\bar p\) 两项就得到同场。

对严格嵌套 \(I\Subset O\)，若内件真实场无轴，则夹层中任何额外的局部 Helmholtz 解沿该场复值纤维恒定，都必须落在原两实相张成内。尤其在假设同测时，完整室核在这一微分约束下恰剩原两列，不管原临界根多重。这里既未证明额外本征列自动满足此约束，也未证明任一固定真场必无第二张完整零壁。该定理没有解出原题。

本文为 AI 推导的纸笔稿。未做整条解析论证的 Lean 形式化，未经外部同行评审。
