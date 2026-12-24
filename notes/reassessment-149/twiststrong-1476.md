# 第 1476 轮　精确绞绕需要指数级差室场

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [绞绕几何及记号](twist-1476.md) · [导模例外](connect-1476.md) · [公共壁荷](common-1007.md)

**纸笔候选，待独立反审。** 假设完全同 [绞绕稿第一节](twist-1476.md)，包括有限 R 已有精确旋转截面、角速度在正紧区间、各自截面在有限互离光滑盘并的光滑紧族内。两张壁之间不设任何净距、交角或接缝数界。下文 \(\omega=\omega_R,\ T=2\pi/\omega\)，用长胞，即 q 个短周期。若指定单束下相异真件精确同测，则存在仅依赖所列固定参数的 \(c>0\)，充分大的 R 上
\[
                M=\sum_i\|W_i\|_{L^2(\text{长胞})}\ge e^{cR}.       \tag{1}
\]
其中 \(W_i=1_{Q_i}U_i\) 是各侧差室中各自的真场。未排除共同导模造成这种增长。本文不取平直极限，也不用任何非阈值条件。

## 一　任意接缝下的二阶估计

记随动坐标 \(p=\mathcal R_{\omega s}y\)，差室在此为 \(S^1_T\times A_i\)。下文的平直度量是 \((s,p)\) 上 \(ds^2+dp^2\)，真实度量是 \(a^2ds^2+dp^2\)，其中 \(a=1+p_1/R\)。在 \((s,y)\) 中记 \(D=\partial_s-\omega\partial_\theta\)，\(\partial_\theta=y_1\partial_{y_2}-y_2\partial_{y_1}\)。平直坐标的 \(\partial_s\) 即 D。两套坐标中的零、一、二阶范数分别一致可比。

限制在任一侧差室 \(\Omega\)，令 w 为光滑至闭包、在整条边界为零的函数。实际应用中 w 是 \(U_i\) 在随动坐标取任一纵向 Fourier 阶后再限制到 \(\Omega\)。对每个 R 各自可将 \(U_i\) 越过本件光滑壁作光滑函数延拓，且 \(\partial\Omega\) 随动不变，故该正则性和零值均成立。没有对切口补零后取二阶导。

以下在平直坐标中用约化边界。因边界含于两张光滑紧壁的并，区域有有限周长。约化边界几乎处处的切平面与所落的某张壁一致，w 在那张壁的切向一、二阶内禀导数也为零。事实上按两张壁分配边界，在各壁取分配集的面积密度点即可，由 Taylor 展开，一、二阶中若有首个非零齐次项便违反密度一。因两张壁在平直坐标下曲率一致有界，分部得
\[
  \|D^2_{\rm flat}w\|_2^2
     \le \|\Delta_{\rm flat} w\|_2^2+
                     C\int_{\partial^*\Omega}|\nabla_{\rm flat} w|^2.   \tag{2}
\]
具体对向量场 \(\Re[(\Delta w)\nabla\bar w-(D^2 w)\nabla\bar w]\) 用 Gauss–Green，法向量收缩后仅余切向 Hessian 迹乘共轭法导。该切向迹由第二基本形式乘法导控制。长胞按周期计算，无端盖项。

迹项无需均匀局部图半径。对平直三个坐标方向 j 切线，几乎每条线在区域内是开区间并，每个区间两端 w 为零。对纵向整圆没有端点的情形不计。记 \(g=\partial_j w\)，区间 I 上 \(\int_I g=0\)，故
\[
      |g(a_I)|^2+|g(b_I)|^2\le C\|g\|_{L^2(I)}\|g'\|_{L^2(I)} .
\]
用端点值与区间平均平方的差至多 \(2\int_I|gg'|\)，平均平方再用一维 Poincaré 及 Cauchy 即得，也适用于复函数。按切线求和并用面积公式可得
\[
 \int_{\partial^*\Omega}|\nu_j||\partial_jw|^2
                    \le C\|\partial_jw\|_2\|\partial_{jj}w\|_2 .
\]
确实每条线的约化边界交点几乎处处按区间端点计，切向例外有零投影面积。也可直接在两张光滑壁上删掉投影临界值和接缝例外零测集后逐线计算。由 \(\nabla w=\nu\partial_\nu w\) 和 \(\sum_j|\nu_j|^3\ge 1/\sqrt3\)，(2) 吸收给
\[
 \|w\|_{H^2(\Omega)}+\|\nabla_{\rm flat} w\|_{L^2(\partial^*\Omega)}
 \le C\big(\|(\Delta_{\rm flat}+k^2)w\|_{2}+\|w\|_{H^1(\Omega)}\big).   \tag{3}
\]

## 二　公开荷的随动 Fourier 权可取到常数乘 R

用 \(w_n=e^{in\omega s}v_n(y)\) 表示 \(\Omega\) 内真场的随动 Fourier 分量。记 \(L_0=D^2+\Delta_y+k^2\)，则真实方程给
\[
 L_0 W_i=(1-a^{-2})D^2W_i-\frac1{Ra}
             (\cos(\omega s)\partial_{y_1}-\sin(\omega s)\partial_{y_2})W_i
                      \quad\text{于 }\Omega .
\]
因为 \(Da=0\)。右端每个微分项前的系数对 \(b=\sigma R\ge1\) 有
\[
             \sum_h b^{|h|}\|\mathrm{coef}_h\|_\infty\le C\sigma
\]
只要固定 \(\sigma>0\) 足够小。这由 \(p_1/R\) 仅有两阶、加权和至多 \(C\sigma\)，再用几何级数和乘积估计。高阶 n 有
\(\|w_n\|_{H^1}\le C(1+|n|)^{-1}\|w_n\|_{H^2}\)，在积坐标中直接由纵向导数得。故对某个固定 J，(3) 的一阶余项在 \(|n|>J\) 可吸收。低阶一阶余项由 \(\|W_i\|_{H^1(\Omega)}\le CM\) 控制，后式用真实 Dirichlet 能量恒等式。

将 (3) 乘 \(b^{\min(|n|,B)}\) 后求和。权的比至多 \(b^{|n-n'|}\)，故真实方程右边总代价至多 \(C\sigma\) 乘加权二阶范数和。取 \(\sigma\) 小吸收后令截断 B 趋无穷。固定 B 时和有限由本件真场的光滑延拓保证。于是
\[
 \sum_n b^{|n|}\big(\|w_n\|_{H^2(\Omega)}
          +\|\nabla_{\rm flat}w_n\|_{L^2(\partial^*\Omega)}\big)
                          \le C R^J M .                              \tag{4}
\]

令 \(\mathcal L V\) 为公共外场补零的荷，\(\mathcal L=\Delta+k^2\) 用真实物理坐标。以 y 平面中公开的独占壁弧集 E 和长度元 \(d\ell_y\) 表示此荷为 \(f(s,y)\,ds\,d\ell_y\)。E 可为多片可测集，长一致有界。由[共同荷第一、二节](common-1007.md)，两壁公开交集上真梯度为零，公共荷在该处也为零。确实固定 R，距交集 δ 内 V 为 O_R(δ²)，体积为 O_R(δ)，取支于此且交集邻域恒一的二阶截断测试分布，再令 δ 趋零即得。在每片独占壁上，另一侧流体包含该壁，向内一侧正是另一份差室，该弧落在其约化边界。故 f 取自对侧差室的法向通量。具体若 \(\eta\) 是截面指向公共流体的单位法向，真实法导乘面元的系数是
\[
          a\eta\cdot\nabla_y W_i
             -a^{-1}\omega(y^\perp\cdot\eta)D W_i .
\]
由真实度量的散度形式即得，i 是对侧。平直面积元与 \(ds\,d\ell_y\) 一致可比。上述乘子有一致有界的加权 Fourier 和，因此
\[
          \sum_n b^{|n|}\|f_n\|_{L^2(E)}\le C R^J M .                 \tag{5}
\]
这里 \(f=\sum_n e^{in\omega s}f_n\)。公开弧集在随动坐标下不随 s 变。无需将任意有界公共口袋内的场等同。

## 三　材料内的纵向平均，先施复方向微分

在第一件材料截面选 \(y_0\)，使离材料外部有固定正距，且 \(|J_0(k|y_0|)|\ge c_*>0\)，其中 \(J_0\) 是普通零阶 Bessel 函数。截面光滑紧性及 \(J_0(k|y|)\) 不在任何开盘恒零保证可一致选取，亦可取收敛子列在极限盘内选一点。于是任意实 s,t 和 \(y'\in E\)，
\[
                    |y_0-\mathcal R_{\omega t} y'|\ge c_*'
                  \quad\text{在 t 充分接近零时}.
\]
事实上 E 不进第一件材料，且旋转速度和横坐标有界。

对 \(p=\mathcal R_{\omega s}y_0\) 的接收点，在其物理管坐标邻域有精确恒等式
\[
 e^{ikp_2}=\int_{-\pi R}^{\pi R}\int_E
        \Phi(r) f(s+t,y')\,d\ell_{y'}dt,\qquad
                  \Phi(r)=e^{ikr}/(4\pi r).                           \tag{6}
\]
这是 V 在材料内为零的单层表示。发送点用 \(s+t,\ p'=\mathcal R_{\omega(s+t)}y'\)，
\[
       r^2=|p-p'|^2+\rho^2(1+p_1/R)(1+p'_1/R),
       \qquad \rho=2R\sin(|t|/(2R)).
\]
即便全圆不是长胞的整数倍，也可在万有覆盖上积分一整圈，因短周期与截面置换同时成立。下文对接收点 s 只在长胞平均，积分 t 上下限与 s 无关。

先在实接收坐标中固定 s 用算子
\[
     (\partial_{p_1}-i\partial_{p_2}-ik)^l,\qquad l=\lfloor\epsilon R\rfloor,
\]
再代入 \(p=\mathcal R_{\omega s}y_0\)，对 \(s\bmod T\) 平均。左侧变成
\[
                (k-ik)^l J_0(k|y_0|),                              \tag{7}
\]
模至少 \(c_*(\sqrt2 k)^l\)。右侧等于用复参数 \(p\mapsto p+u v,\ v=(1,-i)\)，对 \(e^{-iku}\Phi(r(u))\) 在零取 l 阶导。只作核的局部解析延拓，并将距离平方按双线性展开。固定 R 时接收点离发送壁有正距，微分与积分可交换。以下取固定小 \(c_0>0\)，分近段 \(|t|\le c_0R\) 与远段。

## 四　近段的角积分移线

令 \(z=e^{i\omega s}\)，则 \(\mathcal R_{-\omega s}v=z^{-1}v\)。距离平方的解析式为
\[
 r(u,z)^2=
 (y_0-\mathcal R_{\omega t}y'+z^{-1}u v)^{\otimes 2}_{\rm dot}
 +\rho^2\big(1+(p_1+u)/R\big)(1+p'_1/R).
\]
上标表示向量与自身的双线性点积。\(p_1,p'_1\) 按 z 的一阶 Laurent 多项式代入。将接收平均的单位圆积分移到 \(|z|=b=\sigma R\)，其中
\(f(s+t,y')=\sum_n e^{in\omega t}z^n f_n(y')\) 由 (5) 在全闭环带绝对收敛于 \(L^2(E)\)，外圆范数至多 \(C R^J M\)。

核移线可在 u 各阶 Taylor 系数上进行。具体在 \(1\le|z|\le b,\ |u|\le c_1 |z|\) 有
\[
    \Re r(u,z)^2\ge c(1+\rho^2),\qquad
    |\Im r(u,z)|\le C(1+\sigma\rho).
\]
因为 \(u=0\) 且去掉两项曲率因子时的距离平方
\(|y_0-\mathcal R_{\omega t}y'|^2+\rho^2\) 至少 \(c(1+\rho^2)\)。横向项扰动至多 \(C c_1\)，纵向项扰动至多 \(C\sigma\rho^2\)，先取 \(c_1>0\) 足够小、再取 \(\sigma\) 足够小即可。取正实部根。这保证所有移线所用的解析性，必要时先移至严格内圆再取极限。

在外圆，**只对未乘 \(e^{-iku}\) 的核**取半径 \(c_1 b\) 的 Cauchy 估计。于是零点 l 阶乘积导数的模至多
\[
 C e^{C_2\sigma c_0 R}
       \sum_{j=0}^l {l\choose j} k^{l-j}j!(c_1 b)^{-j}
       \le 2 C k^l e^{C_2\sigma c_0 R},
              \qquad \epsilon\le k c_1\sigma/2 .                     \tag{8}
\]
这里包括未微分核的零阶项 \(k^l\)，仅因它比 (7) 少 \(2^{l/2}\) 才有用。移线后对 y'、t 积分，代价再乘 \(C R^{J+1}M\)。常数 \(C_2\) 可先于 \(c_0,\sigma,\epsilon\) 固定。

## 五　远段的径向方向余弦及常数

这段不作角移线。对实 s，\(r_0=r(0)\gtrsim c_0R\)。因 \(v\cdot v=0\)，
\[
  r(u)^2=r_0^2+2r_0\gamma u,\qquad
  \gamma=\frac{p_1-p'_1-i(p_2-p'_2)+\rho^2(1+p'_1/R)/(2R)}{r_0}
        =\sin(|t|/(2R))+O((c_0R)^{-1}).
\]
从而 \(|\gamma-1|\le1+C/(c_0R)\)。取 \(|u|=l/k\)，若 \(\epsilon\le c_2 c_0\) 以保证根号不靠近零，则
\[
 |r(u)|\gtrsim c_0R,\quad
 |r(u)-r_0-\gamma u|\le C|u|^2/(c_0R),\quad
 |e^{ik(r(u)-u)}|\le \exp(l+C l/(c_0R)+C l^2/(c_0R)).
\]
这次对整个乘积作 Cauchy 估计，乘 \(l!(k/l)^l\)，用 Stirling 得 l 阶导数界
\[
              C(c_0)\sqrt l\,k^l e^{C_3\epsilon l/c_0}.             \tag{9}
\]
同样再乘 \(C R^{J+1}M\) 即控制这段，\(C_3\) 不依赖上述小参数。

最后固定 \(0<\eta<(\log 2)/2\)。取固定 \(0<d_0< k c_1/2\) 并令 \(\epsilon=d_0\sigma\)。先取 \(c_0\) 使 \(C_2 c_0<\eta d_0\)，再取 \(\sigma>0\) 满足 (4)(5) 和近段解析性，并使 \(\epsilon<c_2c_0,\ C_3\epsilon/c_0<\eta\)。于是 (8)(9) 总和代回 (6)(7) 给
\[
            c_*\, 2^{l/2}
               \le C R^{J+2} M e^{\eta l}.
\]
取更小的固定正指数即得 (1)。所有缩小量均在 R 之前选定。这里的内点再生及精确随动谱控制都依赖有限 R 的几何；没有把截面仅在极限旋转的情形包括进来。
