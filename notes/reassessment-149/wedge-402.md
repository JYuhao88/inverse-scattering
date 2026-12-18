# 第 402 轮　允许任意公共口袋的同一纯波负指标差

[第 401 轮负指标与盒证书](inertia-401.md) · [公共区、面源和符号](glue-183.md) · [可达接触分类](../audit-20261212/high2.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　适用几何及定理

取固定互不包含的不同原题体 \(D_1,D_2\)，仍取同一 \(k,d\)。记 \(X_i=\mathbb R^3\setminus\bar D_i\)，\(G\) 为 \(X_1\cap X_2\) 无界分量，
\[
 H=\mathbb R^3\setminus G,\quad \Gamma=\partial G,\quad
 W_i=X_i\cap H^\circ,\quad \Sigma_i=X_i\cap\Gamma .
\]
要求 \(\Gamma\cap\partial D_1\cap\partial D_2\) 非空且在此全部横截。原题若互不包含且同测，此条件由[已审查分类](../audit-20261212/high2.md)给出。**没有对隐藏的接触加横截条件。**

把第 401 轮的 \(W\) 换成 \(W_1\sqcup W_2\) 的抽象不交并。重叠口袋算两份。每侧可有多个分量，\(Q\)、质量、块型、负指标均在相应直和上取。用 \(D_1\cap D_2\) 内任意一个小平面盘作源点盘，记
\[
 g_{zj}(x)=(\partial_{z_j}-ikd_j)
                \frac{e^{ik|x-z|}}{4\pi|x-z|}.
\]
第一类 \(h_i\) 各侧独立任取光滑零迹函数，支撑避开可达交边，允许非零法导。第二类必须**两侧同步**，对同一 \(z,j\)，在每一侧取
\[
       h_i|_{\Sigma_i}=g_{zj},\qquad
       h_i|_{\partial W_i\setminus\overline{\Sigma_i}}=0,\qquad
                       h_i,\ Lh_i\in L^2(W_i).                      \tag{1}
\]
用 §3 的显式提升。迹只在开面上取，棱处不要求单值。\(Lh_i\) 在各自开域中取，不把延零后的分布微分当作体积函数。\(R\) 为上述 \(r=(Lh_1,Lh_2)\) 的有限复线性张成。

对任意第 401 轮的正权 \(b\)，有同一结论
\[
 \boxed{\quad
   \operatorname{ind}^-(Q-\|\cdot\|_b^2)-
   \operatorname{ind}^-\left[Q(u)-2\Re\int u\bar r+
                                           \int |r|^2/b\right]
       =\mathbf1_{\{A_1(\cdot,d)=A_2(\cdot,d)\}} .
       \quad}                                                       \tag{2}
\]
各积分含两份。仍是一维缺额，即使有很多室、临界根或无限多个口袋。由同一盒估计和各侧分别取盒，任意真正不同测的固定对都有有限严格排除证书。第 401 轮的正有理常数权可避开两侧谱的并。下面给具体几何和分析细节。

## 2　两侧差室的图范数

可达横交点附近取两张真壁的有号距离。局部公共外楔连通且在 \(G\)，交线局部皆可达，故可达边缘是有限条光滑闭曲线。在交线附近 \(W_i\) 是一个独占楔，开角在 \((0,\pi)\) 的紧子区间内。离开这些交线，\(\partial W_i\) 在 \(\Gamma\) 上只可能有另一件的公开面，在 \(\bar G\) 外只见本件真壁。特别隐藏的两壁相切不会在这里产生双图边界。紧性及局部单室图给有限个有界 Lipschitz 分量。\(G\) 和 \(H^\circ\) 也有 Lipschitz 边界，后者可有反入角，不在后者使用下述二阶正则性。

\(H^\circ\) 连通。横交保证两实体有内部交，因此两开实体的并连通。每个口袋沿某个 \(X_i\) 内走向无穷的路径，首次出袋必碰另一壁在 \(X_i\) 内的开片。该片小外半盒为口袋，小内半盒为另一实体，整个小盒属于 \(H^\circ\)，将口袋接入实体。剩下的内部点若在真壁上也可由小球接入开实体。因此一个源点盘就够。

写 \(\Omega=W_i\)。需用到 Dirichlet 算子域
\[
 \{u\in H^1_0(\Omega):\Delta u\in L^2(\Omega)\}
                      \subset H^2(\Omega) .                        \tag{3}
\]
为排除对光滑程度的隐含假设，给出证明。沿交边用两个内负外正的定义函数 \(f_1,f_2\)，将最大值换成
\((f_1+f_2+\chi_\epsilon(f_1-f_2))/2\)，其中 \(\chi_\epsilon\) 是绝对值与支于 \((-\epsilon,\epsilon)\) 的偶非负光滑概率核的卷积。零面给光滑内圆整，离边精确不变，梯度一致离零，因两法向横截。圆整面外法向的主曲率有一致**下界**，约定球面为正。确实 Hessian 是有界 Hessian 的凸组合加非负张量，限制到切平面后除以梯度模即可。用一致图册、外法向局部平分方向和分割统一，取固定光滑向量场 \(X\) 使各圆整壁上 \(X\cdot\nu\ge c>0\)。

在圆整域解 \((1-\Delta)u_\epsilon=f\) 取零壁迹。由能量界及 \(X|\nabla u_\epsilon|^2\) 的散度积分，
\[
    \int_{\partial\Omega_\epsilon}|\nabla u_\epsilon|^2
       \le \eta\|D^2u_\epsilon\|^2+C_\eta\|\nabla u_\epsilon\|^2 .
\]
光滑零迹函数有
\[
 \int_{\Omega_\epsilon}(|\Delta u|^2-|D^2u|^2)
      =\int_{\partial\Omega_\epsilon}(\operatorname{div}\nu)
                                                  |\partial_\nu u|^2 .
\]
这是对 \((\Delta u)\nabla\bar u-D^2u\,\nabla\bar u\) 取实散度，并用边界上 \(\Delta u=\partial_{\nu\nu}u+(\operatorname{div}\nu)\partial_\nu u\)，法向按距离延拓。先取光滑数据，再由逼近推广。由曲率下界取小 \(\eta\) 吸收得一致二阶界。补零只在 \(H^1_0\) 做。每个内紧集最终都包含于圆整域，故弱极限解原问题，二阶界在内紧集穷竭后仍保持。取 \(f=(1-\Delta)u\) 即得 (3)。

**去棱稠密性。** 在沿边弧长 \(s\)、法平面极坐标 \(r,\varphi\) 内，对几乎每条角弧，笛卡尔向量 \(F=\nabla u\) 在两端分别属于两个法线张成的直线。由 \(H^2\) 迹和零切向导数得到。两线一致横截，因而
\[
 \int |F|^2d\varphi\le C\int|\partial_\varphi F|^2d\varphi
                   \le Cr^2\int |D^2u|^2d\varphi .
\]
第一步由两端差控制两端模，再沿弧积分。对 \(u\) 本身作一次零端点 Poincaré，得到近棱
\[
             \int_\Omega \big(|\nabla u|^2/r^2+|u|^2/r^4\big)<\infty
\]
（积分只取管内）。故径向截去 \(r<\epsilon\)，在 \(2\epsilon\) 外不动，误差在 \(H^2\) 趋零。再在光滑半盒中展平、零迹奇延拓并对称磨光，得到第一类函数在 (3) 的域中以 \(H^2\) 乃至图范数稠密。特别法导在各面 \(L^2\) 收敛。


## 3　不连续壁值的显式提升

在局部棱管取沿弧长 \(s\) 的平行法标架，物理极角 \(\varphi\)。度量为
\[
             H_s^2 ds^2+dr^2+r^2d\varphi^2,\qquad
             H_s=1-r\kappa(s,\varphi),
\]
这里 \(H_s\) 只是尺度记号，\(\kappa\) 是曲率向量在径向的投影。平行标架的法平面内转速为零，故无混合项。两面为 \(\varphi=a_0(s,r),a_1(s,r)\)，取相容的角支。写 \(\omega(s)=a_1(s,0)-a_0(s,0)\in(0,\pi)\)。角图光滑至零由各壁定义函数除以 \(r\) 后的角隐函数定理得到。

以物理角线性插值两端的实际壁值成 \(h_0(s,r,\varphi)\)。此函数在管的角坐标中光滑至零，且 \(\partial_{\varphi\varphi}h_0=0\)。用
\[
 \Delta=\frac1{H_s}\partial_s\frac1{H_s}\partial_s+
 \frac1{rH_s}\partial_r(rH_s\partial_r)+
 \frac1{r^2H_s}\partial_\varphi(H_s\partial_\varphi)
\]
可知 \(\Delta h_0=r^{-1}a(s,\theta)+O(1)\)，其中
\[
 \theta=\omega(s)\frac{\varphi-a_0(s,r)}{a_1(s,r)-a_0(s,r)},\quad
 a(s,\theta)=
   [\partial_r h_0-\partial_\varphi\kappa\,\partial_\varphi h_0]
                          (s,0,a_0(s,0)+\theta).
\]
径向导数固定**物理角**。加 \(rB(s,\theta)\)，其中
\[
      B_{\theta\theta}+B=-a,\qquad B(s,0)=B(s,\omega(s))=0 .
\]
因 \(\sin\omega\) 一致离零，解光滑（由正弦卷积及端值校正直接求解）。\(\partial_\varphi\theta=1+O(r)\)，其余固定物理角的径向导数有界。故修正项的 Laplace 为 \(r^{-1}(B+B_{\theta\theta})+O(1)\)，消掉全部不可平方积项。

沿棱的局部分割靠棱只依赖 \(s\)，不会引入新的角奇项。管外用光滑面值提升，径向截断在固定正半径过渡，得到 (1)，甚至 \(Lh_i\) 在室内有界。一般 \(h_i\notin H^1\)，不能把它当作有限能量的边界延拓。先对 §2 的避棱光滑零迹函数作 Green 公式，再用图范数及法导迹收敛，得任一 Dirichlet 临界模 \(e_i\) 满足
\[
                   \int_{W_i}(Lh_i)\bar e_i
                =\int_{\Sigma_i} g_{zj}\,\overline{\partial_{n_i}e_i},
                                                                    \tag{4}
\]
其中 \(n_i\) 为室外法向，在公开面从 \(H\) 指向 \(G\)。取极限时边界迹仅按开面 \(L^2\) 使用。没有在棱上补入线源。

## 4　同一密度驱动两侧，口袋内部各自取值

在两侧直和的通常 \(L^2\) 中取 \(K=R^\perp\)。第一类测试与 §2 说明 \(e\in K\) 的各 \(e_i\) 是相应 Dirichlet 临界模。令 \(q=\overline{\partial_{n_i}e_i}\) 在 \(\Sigma_i\) 上定义。这两个开面互不交，合起来只缺有限条可达交边，故 \(q\in L^2(\Gamma)\)。由 (4) 两侧相加，
\[
        (\nabla_z-ikd) S_{k,\Gamma}q=0
                      \quad\text{于同一个平面开盘}.
\]
同[第 401 轮 §2](inertia-401.md)，\(S_{k,\Gamma}q=Cp\) 在连通 \(H^\circ\) 全域成立。必须相加后再取这个结论。

令 \(V=Cp-S_{k,\Gamma}q\) 于全空间。它在 \(H^\circ\) 为零，且 \(LV=-q\,dS_\Gamma\)。由 Lipschitz 迹界面源属于局部 \(H^{-1}\)，局部椭圆正则性给 \(V\in H^1_{\rm loc}\)，不用棱上的点态跳跃。在 \(X_i\) 中，
\[
                   V+\widetilde{\bar e_i}
\]
是无源解。确实室模补零后的 \(L\) 源在 \(X_i\) 内恰为 \(+q\,dS_{\Sigma_i}\)，与上式抵消，法向由 (4) 确定。\(V\) 的本件壁迹为零，因为它在实体内部为零且局部 \(H^1\)，补零项也有零壁迹。因此这两份解都是入射 \(Cp\) 加出射修正。\(C=0\) 时两者均零，故 \(e=0\)。于是 \(\dim_\mathbb C K\le1\)。\(C\ne0\) 时除以 \(C\)，两个真实场在 \(G\) 一致，即得到原题同测。它们在同一个有界口袋取的是各自的 \(\bar e_i/C\)，不必相等。

反之同测时在 \(G\) 取两场的共同值，向 \(H\) 补零成 \(V\)，并取 \(e_i=\overline{U_i}|_{W_i}\)。两类壁上总场均为零，故各为 Dirichlet 临界模。公开面法导给 \(LV=-q\,dS_\Gamma\)，也可由[183 §1](glue-183.md)或沿可达棱挖管取极限得到。扣掉入射后自由空间出射唯一性给 \(V=p-S_{k,\Gamma}q\)。于是 (4) 消失于合并测试，且 \(e\ne0\)。这证明 \(\dim K\) 恰是同测指示，余下直接用[401 §§3–4](inertia-401.md)得到 (2) 和有限证书。

**范围。** 只在可达公共棱要求横截，不能将反入的 \(H^\circ\) 误作光滑或凸域。与严格嵌套合并后，原题余下的不同固定对都适用同一个负指标差。已有可达相切和相离分支按旧分类处理。以上各技术环节经内部独立反查，未作 Lean 或外部同行评审。尚不知如何证明所有不同对必取满负指标。若只在某个有限试验库中差一，不得视为严格反例。

