# 第 1323 轮　单条刚体运动的实读数恢复复远场与偏轴螺旋的双向无限惯性

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [589 夹层配对](inertia-589.md) · [975 有限阶限制](degree-975.md) · [1322 共同源全位移](displace-1322.md)

本稿给出固定同测对的两项非局部必要条件。第一项只用一条指定曲线在单位元附近的实读数，就唯一确定完整复远幅。其全线解析延拓必须有严格正的均方余量。第二项给出一类单参数子群，在任意小区间上正、负惯性指标均无上界。两项都可直接用于净距正的嵌套夹层实模平面。交叉情形需要公共场修正。这里只移动配对的测试点，不要求存在任何邻近同测对。

## 一　共同源的刚体配对

取原题的一对同测真件，波数 \(k>0\)，入射 \(P=e^{ikd\cdot x}\)，\(|d|=1\)。采用 \(e^{ikr}/r\) 的远幅 \(A\) 和球面面积 \(d\omega\)。按 [1322 §一](displace-1322.md)，\(U_1,U_2\) 为各自补零的总场，\(V\) 为无界公共外域 \(G\) 上的共同总场并在其余处补零，置
\[
 W=(U_1-V)+(U_2-V),\qquad Z=V+W,\qquad H=(\Delta+k^2)Z .
\]
于是 \(H\) 是有限张真壁上有界密度的复测度，
\[
 Z=P-\Phi*H,\qquad
 \Phi(x)=\frac{e^{ik|x|}}{4\pi|x|},\qquad
 A(\omega)=-\frac1{4\pi}\int e^{-ik\omega\cdot x}\,dH(x).
\]
光学定理给出 \(4\pi\Im A(d)=k\int_{S^2}|A|^2d\omega>0\)。若远幅恒零，则由 Rellich 和外域连通性，入射波本身须在真壁上为零，不可能。

令 \(Lx=Qx+t,\ Q\in SO(3)\)，用未经面积归一化的配对
\[
 M(L)=\int Z(Lx)\,d\bar H(x),\quad
 K(L)=\frac{M(L)-\overline{M(L^{-1})}}{2i},\quad
 B(L)=\Re K(L).
\]
则
\[
\begin{split}
 K(L)={}&2\pi i\left[
 e^{ikd\cdot t}\overline{A(Q^td)}
       -e^{ik(Qd)\cdot t} A(Qd)\right]\\
 &-k\int_{S^2}e^{ik\omega\cdot t}
                  \overline{A(Q^t\omega)}A(\omega)\,d\omega .
\end{split} \tag{1}
\]
确实，入射项在 \(M(L)\) 中为 \(-4\pi e^{ikd\cdot t}\overline{A(Q^td)}\)。交换逆运动项中两重积分的变量，利用 \(|Lx-y|=|x-L^{-1}y|\)，只剩 \(\Im\Phi(X)=k(16\pi^2)^{-1}\int_{S^2}e^{ik\omega\cdot X}d\omega\)。光滑紧面有一致的小球面积上界 \(Cr^2\)，故即使相交或重合也能逐层绝对积分。式 (1) 使 \(K,B\) 在整个实刚体运动群上实解析且有界，不要求 \(M\) 实解析。

严格嵌套 \(I\Subset O\) 时，\(Z\) 就是内件的补零总场，\(W=u+iv\) 为夹层限制到两侧补零的模，\(dH=q\,dS_{\partial I}\)，\(q=a+ib=\partial_{\nu_I}W\)，用指向夹层的内件外法向。若 \(L,L^{-1}\) 均把 \(\bar I\) 送入 \(O\)，便有
\[
 B(L)=\frac12\sum_{J=L,L^{-1}}
       \int_{\partial I}\{a(x)v(Jx)-b(x)u(Jx)\}\,dS_x.              \tag{2}
\]
这里两项计重数。因净距正，单位元附近都可用。式 (2) 在两实模上交替双线性，换基只乘行列式。两实相独立，因为实线性相关可由唯一延拓传到整个内件外域，与无穷远的平面波渐近矛盾。交叉情形须在 \(M\) 中保留 \(V\)，下文不把口袋里的两个原场认同。

## 二　单条曲线的实读数

用 \(R_e(\theta)\) 表示绕单位向量 \(e\) 的正向转动。取任意单位 \(\eta\perp d\)，规定
\[
 \alpha=k\sqrt2,\quad \beta=k\sqrt3,\quad
 Q_s=R_\eta(\beta s)R_d(\alpha s),\quad L_sx=Q_sx+sd,\quad
 b(s)=B(L_s).
\]
这条曲线通常不组成子群，式 (2) 中必须用实际的 \(L_s^{-1}\)。真匹配时，由 (1) 得到的 \(b\) 是其零点附近读数在整条实线上的唯一实解析延拓。对任意 \(\lambda\in\mathbb R\) 记
\[
 {\mathfrak b}(\lambda)=\lim_{T\to\infty}\frac1T
                   \int_0^T b(s)e^{-i\lambda s}\,ds .
\]
令 \(F(a,t)=\overline{A(R_d(-a)R_\eta(-t)d)}\)，\(F_{mn}\) 为其关于 \(e^{i(ma+nt)}\) 的归一化二维 Fourier 系数。则以上极限均存在，且
\[
 \boxed{\quad {\mathfrak b}(k+m\alpha+n\beta)=\pi i F_{mn}
                      \qquad (m,n\in\mathbb Z).\quad}              \tag{3}
\]
在这些频率的相反数处取共轭，其他处全零。球面由上面的两角映射覆盖，因此 (3) 恢复全部 \(A\)。还有
\[
\boxed{\quad
 \lim_{T\to\infty}\frac1T\int_0^T |b(s)|^2\,ds
       -\sum_\lambda |{\mathfrak b}(\lambda)|^2
 =\frac{2\pi^2}{2\pi}\int_0^{2\pi}|A(R_\eta(t)d)|^2\,dt>0 .
 \quad}                                                             \tag{4}
\]

**证明。** 对 (1) 的积分项，\(\overline{A(Q^t\omega)}A(\omega)\) 在 \(Q\in SO(3)\) 上构成 \(L^1(S^2)\) 的紧族。取高度 \(d\cdot\omega\) 后的一维 Riemann–Lebesgue 引理和有限网逼近，给出 \(s\to+\infty\) 时该项一致趋零。故
\[
 b(s)=\pi i\,(X-\bar X-Y+\bar Y)+o(1),\quad
 X=e^{iks} F(\alpha s,\beta s),\qquad
 Y=e^{iks\cos(\beta s)} A(R_\eta(\beta s)d).
\]
\(F\) 光滑，故二维 Fourier 级数绝对一致收敛。因 \(1,\sqrt2,\sqrt3\) 在有理数上独立，\(X,\bar X\) 的所有标号对应的频率互异。即使频率稠密，仍可逐项取均值。

\(Y,\bar Y,Y^2,\bar Y^2\) 乘任意 \(e^{-i\lambda s}\) 后均值均为零。确实按 \(T_0=2\pi/\beta\) 分周期，写 \(s=t+jT_0\)，\(0\le t<T_0\)。固定 \(t\) 后各周期项是等比数列，公比
\[
 \exp\{iT_0(\ell k\cos(\beta t)-\lambda)\},\qquad
                 \ell\in\{1,-1,2,-2\}.
\]
公比为 1 只发生在有限个 \(t\) 上。归一化求和后用支配收敛，尾部不足一周期的贡献也趋零。这证明 (3)，并消去了均方展开中 \(X,\bar X\) 与 \(Y,\bar Y\) 的所有交叉项。前两项的均方就是式 (4) 左边所扣的平方和，后两项的均方为 \(2\pi^2\) 倍的 \(|Y|^2\) 周期平均，严格性由 \(A(d)\ne0\) 给出。

**固定实模平面的检验。** 在严格嵌套的任一候选实模平面上任取基，以 (2) 得局部 \(b_0\)。若真模为该基经行列式 \(\Delta\ne0\) 的变换，则 \(b=\Delta b_0\)。所以 \(b_0\) 必有全线有界实解析延拓。按 (3) 反演的球面函数若存在，必为 \(A_0=A/\Delta\)，此时
\[
 \Delta=\frac{4\pi\Im A_0(d)}{k\int_{S^2}|A_0|^2\,d\omega}.
\]
若 \(A_0=0\) 或分子为零，则该平面排除。此检验只提出必要条件，不保证延拓或恢复对扰动稳定。

特别地，若该局部读数有一个全线实解析延拓，且延拓为实线上任一有限复测度的 Fourier 变换，则该平面也排除。事实上对 \(f(s)=\int e^{is\lambda}d\sigma(\lambda)\)，逐项均值为 \(\sigma(\{\lambda\})\)，均方极限为 \(\sum_\lambda|\sigma(\{\lambda\})|^2\)。后式直接对 \(d\sigma(\lambda)d\bar\sigma(\lambda')\) 用支配收敛，平均核趋于对角线示性函数。它与 (4) 除以 \(\Delta^2\) 冲突。这里只说**全线实解析**的延拓。仅在短区间上等于某个有限测度的 Fourier 变换不够。

## 三　偏轴螺旋运动的谱

另一种取法组成真正的单参数子群。取单位 \(e\)，令
\[
 c=e\cdot d\in(-1,1),\quad \sigma=\sqrt{1-c^2},\quad
 v_*=(d-ce)/\sigma,\quad w_*=e\times v_* .
\]
取 \(R>0\) 使 \(\operatorname{supp}H\subset\bar B_R(0)\)，选 \(a>R,\ h=aw_*,\ \gamma>2k\)。考虑
\[
 S_sx=h+R_e(\gamma s)(x-h)+s e .
\]
记 \(\omega(z,\theta)=ze+\sqrt{1-z^2}(v_*\cos\theta+w_*\sin\theta)\)，则 \(d=\omega(c,0)\)。以 \(h\) 为新原点的远幅写为
\[
 A_h(\omega)=e^{ik(\omega-d)\cdot h}A(\omega),\qquad
 A_{h,m}(z)=\frac1{2\pi}\int_0^{2\pi}
                 A_h(\omega(z,\theta))e^{-im\theta}\,d\theta .
\]
有如下有限实符号测度 \(\mu\) 的 Fourier 表示
\[
\begin{split}
 K(S_s)=\int e^{i\lambda s}\,d\mu(\lambda)
   ={}&4\pi\sum_{m\in\mathbb Z}\Im A_{h,m}(c)\ e^{i(kc+m\gamma)s}\\
     &-2\pi k\sum_{m\in\mathbb Z}\int_{-1}^1
        |A_{h,m}(z)|^2 e^{i(kz+m\gamma)s}\,dz .
\end{split}                                                        \tag{5}
\]
事实上，在 (1) 中代入 \(t=h-Qh+se,\ Q=R_e(\gamma s)\)，第一行括号化为
\(e^{ikcs}[\overline{A_h(\omega(c,-\gamma s))}-A_h(\omega(c,\gamma s))]\)。
第二行用 \(d\omega=dz\,d\theta\) 在方位角上积分即得。由紧支撑荷的积分式，角变量在每个有限宽复条带内全纯且一致有界，界对 \(-1\le z\le1\) 一致。移积分线可知对任意 \(D>0\)，\(\sup_z|A_{h,m}(z)|\le C_D e^{-D|m|}\)。因而 (5) 绝对收敛，\(\int e^{D|\lambda|}\,d|\mu|<\infty\) 对每个 \(D>0\) 成立。连续部分非正，各带 \([m\gamma-k,m\gamma+k]\) 两两不交。

**原子有无限次符号改变。** 对 \(\zeta\in\mathbb C^*\) 记
\[
 G_h(\zeta)=\sum_{m\in\mathbb Z}\Im A_{h,m}(c)\,\zeta^m ,
\]
并同样定义 \(G_0\)。由于 \(d\cdot h=0\)，方位角上的平移因子为
\[
 e^{ik\sigma a\sin\theta}
     =\exp\left\{\frac{k\sigma a}{2}(\zeta-\zeta^{-1})\right\},
               \qquad \zeta=e^{i\theta}.
\]
其 Laurent 系数为实数。先将两绝对收敛的级数相乘，再逐系数取虚部，得到
\[
 G_h(\zeta)=\exp\left\{\frac{k\sigma a}{2}(\zeta-\zeta^{-1})\right\}
               G_0(\zeta).
\]
在正实轴 \(0<r<1\)，\(G_0(r)\) 等于 \(A\) 在复方向
\[
 ce+\sigma\left(v_*\frac{r+r^{-1}}2
              +w_*\frac{r-r^{-1}}{2i}\right)
\]
的延拓值的虚部。此处按紧支撑荷积分式延拓，故
\[
 |G_h(r)|\le\frac{\|H\|_{\rm TV}}{4\pi}
       \exp\left\{-\frac{k\sigma(a-R)}2(r^{-1}-r)\right\},
 \qquad G_h(1)=\Im A(d)>0.                                       \tag{6}
\]
若负幂项有限，则 \(G_h\) 在零点亚纯，与全阶趋零及非恒零矛盾。若有无限多负幂项且最终同号，取同号尾中任一阶高于所有异号负幂阶的非零项。沿正实轴它单独就压过所有异号负幂及有界的非负幂和，也与 (6) 矛盾。故 \(m\to-\infty\) 时 \(\Im A_{h,m}(c)\) 有无限多个正值和无限多个负值。

## 四　任意小区间内的惯性

对任何非空开区间 \(J\subset\mathbb R\) 与任意正整数 \(N\)，可在 \(J\) 中选有限多个互异 \(s_j\)，使
\[
                   \big[K(S_{s_j-s_i})\big]_{i,j}
\]
至少有 \(N\) 个正特征值和 \(N\) 个负特征值。若再要求 \(c\ne0\)，对实对称核 \([B(S_{s_j-s_i})]\) 也成立。

**证明。** 在 \(L^2(|\mu|)\) 中，\(\{e^{i\lambda s}:s\in J\}\) 的复线性张成稠密。确实，若 \(f\) 与它们正交，\(\bar f\,|\mu|\) 由 Cauchy–Schwarz 有一切指数矩，其 Fourier 变换为整函数，在区间上消失就恒零。有限测度 Fourier 唯一性给出 \(f=0\)。由 (5)，矩阵的二次型为
\[
 \int\left|\sum_j b_j e^{i\lambda s_j}\right|^2\,d\mu(\lambda).
\]
选取 \(N\) 个正原子和 \(N\) 个负原子，其各自归一化示性函数在此型下给出对角元为 \(\pm1\) 的矩阵。用上述稠密子空间同时逼近这 \(2N\) 个函数，二次型矩阵连续，惯性在该非退化矩阵附近不变。合并所有用到的 \(s_j\) 便得第一结论。

实部的测度为 \((\mu+\check\mu)/2\)，\(\check\mu\) 表示经 \(\lambda\mapsto-\lambda\) 推前。若 \(c\ne0\)，由 \(\gamma>2k\)，原子格 \(kc+\gamma\mathbb Z\) 与其相反格不交，故两种符号均保留无限多原子。照用上证，再利用实对称矩阵在实数与复数上有同一惯性即得。\(c=0\) 时两格相撞，这一步不作断言。

嵌套情形可把 \(J\) 取到足够短，令所有差运动都能用 (2)。因此，只要某个满足 \(0<|c|<1,\ a>R,\ \gamma>2k\) 的螺旋在某个足够短的区间上给出正或负指标有界的实核，该候选实模平面就排除。换基可能交换两种指标，不影响此判据。交叉情形只对第一节的完整核下结论。

与 [589](inertia-589.md) 及 [1322](displace-1322.md) 的纯平移相比，此处完整核本身已有双向无限惯性，原因是转动改变了入射方向。第二节和第三节分别使用非子群曲线和子群，故第二节的严格均方余量与第三节的有限测度表示相容。两项条件均依赖整条局部函数，未从任何预设有限阶射流推出，亦未证明对所有候选平面必有一项失败。
