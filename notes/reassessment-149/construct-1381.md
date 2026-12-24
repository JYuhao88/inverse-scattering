# 第 1381 轮　任意强度内核共振对大环完整入射的限制

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [990](meridian-proposal.md) · [1006](screen-1006.md) · [1068](audit-meridian-1068.md) · [1367](join-1367.md)

**新排除，纸笔待复核。** 若把远屏的任务完全交给被中心环管包住的真实内核，允许它具有任意强的隐藏共振，能否在外围有限环带上合成 [990](meridian-proposal.md) 的二维一阶涡旋场，再叠加任意未知的二维出射修正？下证所有充分大的**有限**大半径都存在一致正误差下界。内核可不轴对称，可随大半径任意退化。对内核产生的场、目标出射修正、整体复缩放均不设上界。更一般地，任何这类二维全场逼近的正则入射部分只能在一个至多三维的修正空间模掉后接近真束的方位均值，估计同时控制有半径余量的无限指数权尾。

## 一　陈述

旋转、缩放后设波数一，采用柱坐标，写
\[
 X=(R+x)e_\rho(\varphi)+z e_3,\quad Y=(x,z),\quad x+iz=re^{i\theta}.
\]
固定 \(0<a<b\)，取 \(R>b\)。全部材料严格包含在 \(r<a\) 的实心环管里。外部真实总场 \(U_R\) 对应单位实方向 \(d\) 的纯束。只用环管外 \(U_R=e^{id\cdot X}+U_R^s\)，其中 \(U_R^s\) 齐次且出射。取任意 \(\beta\in\mathbb C\)，记
\[
 \mathcal A=\{a<r<b\},\qquad
 w=\beta\sqrt{1+x/R}\fint_0^{2\pi}U_R(X)\,d\varphi,\qquad
 p_R=\beta\sqrt{1+x/R}\,J_0\big(\sqrt{1-d_3^2}(R+x)\big)e^{i d_3 z}.
\]
其中 \(p_R\) 是入射的相应均值，轴向时退成 \(\beta\sqrt{1+x/R}\,e^{\pm iz}\)。

给定 \(\mathcal A\) 上任何二维解 \(P V=0,\ P=\Delta_Y+1\)，任意固定整数 \(N\ge0\)，设
\[
 \epsilon=\|w-V\|_{H^{-N}(\mathcal A)},\qquad H^{-N}=(H^N_0)^* .
\]
误差无穷时结论平凡。\(V\) 可随 \(R\) 变化。尤其可取
\[
 V=v+s,\qquad Pv=0\ \text{于 }B_b,\qquad Ps=0\ \text{于 }\{r>a\},
 \quad s\text{ 在二维无穷远出射}.
\]
无须 \(v,s\) 各自具有一致界。定义
\[
 \mathcal W=\operatorname{span}_{\mathbb C}
 \{e^{ix},\ z e^{ix},\ (-x+iz^2)e^{ix}\}.
\]
这是二维平面波 \(e^{i(x\cos t+z\sin t)}\) 在 \(t=0\) 处的零至二阶导数张成的空间。

**全尾结论。** 对上述 \(V=v+s\)，固定 \(0<r_0<b\)，\(0\le\alpha<\log(b/r_0)\)，任给有限 \(m\ge0\)，所有充分大的 \(R\) 都存在 \(h_R\in\mathcal W\)，使得 \(F=v-p_R-h_R\) 满足
\[
 \max_{|\gamma|\le 5}|\partial^\gamma F(0)|
 +\sum_{n\in\mathbb Z}(1+|n|)^m e^{\alpha|n|}
       |\widehat{F(r_0,\cdot)}_n|\ \le\ C\epsilon .                         \tag{1}
\]
常数及半径门槛只依赖固定参数，五阶可换成任何固定阶。对于一般 \(PV=0\) 也成立，只须以第二节的 \(\mathcal T V\) 代替 \(v\)。这里的指数权允许用较外侧的自由观测带恢复内圈正则入射的完整角尾。没有声称能在没有半径余量的外端取得同一估计。

**排除。** 令 \(U_*=J_1(r)e^{i\theta}\)。对所有充分大的 \(R\) 及所有复数 \(A,\beta\)，所有方向和所有二维出射修正，同时有
\[
 \|w-AU_*-s\|_{H^{-N}(\mathcal A)}\ \ge\ c |A|.
                                                                    \tag{2}
\]
轴向 \(d=\pm e_3\) 时右端可加强为 \(c(|A|+|\beta|)\)。可把 \(U_*\) 换成在中心的三至五阶 \(z\) 导数与它足够接近的任一正则二维 Helmholtz 解。若在完整三维环带用带归一化方位测度的 \(L^2_\varphi H^{-N}_Y\) 比较 \(\beta\sqrt{1+x/R}\,U_R\) 与方位均值为相应目标的场，同一下界由均值不等式成立。

## 二　从外环带抽出正则入射

取 \(a<r_-<r_+<b\)，光滑径向 \(\chi=1\) 于 \(r\le r_-\)，\(\chi=0\) 于 \(r\ge r_+\)。令
\[
 D=(x-x')^2+(z-z')^2,\qquad
 G_\infty(Y,Y')=\frac i4 H_0^{(1)}(\sqrt D),\qquad
 K[G]=(\Delta'\chi)G+2\nabla'\chi\cdot\nabla'G .
\]
在 \(r<r_-\) 置
\[
 \mathcal T V(Y)=\int_{\mathcal A} K[G_\infty]\,(Y,Y')V(Y')\,dY'.
\]
由 \(PG_\infty=-\delta\)，对 \(\chi v\) 应用基本解表示，分部积分得 \(\mathcal T v=v\)。对 \((1-\chi)s\) 同样应用出射表示得 \(\mathcal T s=0\)。

旋转均值把三维出射部分变为环管外轴对称出射解，乘 \(\sqrt{1+x/R}\) 后得到
\[
 \left(P+\frac1{4(R+x)^2}\right)w=0\quad\text{于 }\mathcal A.
                                                                    \tag{3}
\]
同一截断先在三维对平均后的入射和散射部分分别作 \(\chi\) 与 \(1-\chi\) 延拓，再用三维出射基本解 \(e^{it}/(4\pi t)\)，得到精确公式
\[
 \mathcal T_R w:=\int_{\mathcal A}K[G_R]w\,dY'=p_R\quad (r<r_-),
\]
\[
 G_R=\sqrt{(R+x)(R+x')}\int_0^{2\pi}
 \frac{e^{i\sqrt{D+M^2\sin^2(\phi/2)}}}{4\pi\sqrt{D+M^2\sin^2(\phi/2)}}\,d\phi,
 \qquad M=2\sqrt{(R+x)(R+x')}.
                                                                    \tag{4}
\]
这里可直接核对换元。源点体积元含 \(R+x'\)，两端半密度给出根号因子。将 \(2\partial_{x'}\chi\) 作用于带根号的核时的附加项恰是三维径向 Laplace 算子中 \((R+x')^{-1}\partial_{x'}\chi\) 的贡献。散射部分由截断延成全空间光滑出射函数，无须穿越材料。

## 三　核中全部大于 \(R^{-2}\) 的项

令接收点取实内盘上的紧集或其可沿 \(\Re D>0\) 从实盘到达的有界复紧集，源点取 \(\operatorname{supp}\nabla\chi\) 及充分小复邻域，保持 \(\Re D\ge\delta>0\)。用连续于实几何的根号。下式余项对这些紧集一致，并可取任意固定阶源点和接收点导数，在略大紧集上证明零阶后用 Cauchy 估计即可。
\[
 \begin{split}
 G_R={}&G_\infty+
 \frac{e^{i(2R-\pi/4)}}{4\sqrt{\pi R}} e^{i(x+x')}
 \left[1+\frac{-x-x'+i(z-z')^2-5i/4}{4R}\right]
 +O(R^{-2}).
 \end{split}                                                        \tag{5}
\]
特别地，显式修正作为接收点函数落在 \(\mathcal W\) 中。

为保证余项可用于无界共振场，详证精度。记
\[
 f_D(v)=\frac{e^{i\sqrt{D+v^2}}}{\sqrt{D+v^2}},\qquad L=2R,\quad B=M/L=1+O(L^{-1}).
\]
由 (4) 用 \(u=\sin(\phi/2)\) 得
\[
 G_R=\frac1{2\pi}\int_0^1 M f_D(Mu)(1-u^2)^{-1/2}\,du,\qquad
 G_\infty=\frac1{2\pi}\int_0^\infty f_D(v)\,dv .
\]
后式是三维出射基本解沿直线积分的二维基本解公式，也由 \(v=\sqrt D\sinh t\) 和零阶 Hankel 积分式先对实正 \(D\) 再解析延拓得到。下述实变量积分的估计保证在这里所用复邻域的延拓。

取光滑 \(\eta(u)\) 在 \(u\le1/2\) 为零，在 \(u\ge3/4\) 为一，写 \(a_0(u)=(1-\eta(u))(1-u^2)^{-1/2}\)，以零延拓到 \(u\ge1\)。远离端点的一项，略去 \(1/(2\pi)\)，等于
\[
 I(B)=\int_0^L a_0(v/L) B f_D(Bv)\,dv .
\]
在 \(B=1\) 时与 \(\int_0^\infty f_D\) 之差为 \(O(L^{-2})\)。在 \([0,1]\) 用 \(a_0(v/L)-1=O(v^2/L^2)\)。在 \([1,\infty)\) 提出 \(e^{iv}\)，剩余振幅中 \(e^{-iv}f_D(v)\) 的 \(j\) 阶导数为 \(O(v^{-1-j})\)，而 \(a_0(v/L)-1\) 的 \(j\) 阶导数为 \(O(L^{-2}v^{2-j})\)，\(0\le j\le3\)。分部积分三次，端项均为 \(O(L^{-2})\)，三阶振幅导数为 \(O(L^{-2}v^{-2})\)。又沿 \(1\) 至 \(B\) 的线段
\[
 I'(B)=-L^{-1}\int_0^L a_0'(v/L)v f_D(Bv)\,dv .
\]
这是用 \(\partial_B(B f_D(Bv))=\partial_v(v f_D(Bv))\) 得到的。该积分含外因子后为 \(O(L^{-1})\)。在 \([1,L]\) 提出一致有界的 \(e^{iBv}\)，因 \(v f_D(Bv)e^{-iBv}\) 及其一阶导数分别为 \(O(1),O(v^{-1})\)，且 \(a_0'(v/L)=O(v/L)\)，一次分部积分即得。以上符号估计均直接由 \(\sqrt{D+(Bv)^2}=Bv+O(v^{-1})\) 在大 \(v\) 的收敛展开及有界段正实部得到。因此 \(I(B)-I(1)=O(L^{-2})\)。这里没有把复 \(M\) 的积分端点强行移到实轴。

端点项令 \(t=1-u\)，提取 \(e^{iM}/(2\pi)\) 后为
\[
 \int_0^{1/2}e^{-iMt}t^{-1/2}
 \frac{\eta(1-t)}{\sqrt{2-t}(1-t)}
 \left(1+\frac{iD}{2M(1-t)}+O_{C^2}(L^{-2})\right)dt .
\]
把 \(e^{-i(M-L)t}\) 并入光滑振幅 \(b(t)\)，其各固定阶导数有界。对 \(e^{-iLt}\) 用头两项积分式
\[
 \sqrt\pi (iL)^{-1/2} b(0)
 +\frac{\sqrt\pi}{2}(iL)^{-3/2} b'(0)+O(L^{-2}).
\]
确切地说，扣去 \(e^{-t}(b(0)+(b'(0)+b(0))t)\) 后，余项乘 \(t^{-1/2}\) 在零点为 \(O(t^{3/2})\)，二阶导数一致可积，分部积分两次即可。扣去项用 Gamma 积分直接计算。因光滑几何因子的零点对数导数是 \(5/4\)，恢复 \(M\) 后端点贡献为
\[
 \frac{e^{i(M-\pi/4)}}{2\sqrt{2\pi}}M^{-1/2}
 \left(1+\frac{iD/2-5i/8}{M}\right)+O(R^{-2}).
\]
最后 \(M=2R+x+x'-(x-x')^2/(4R)+O(R^{-2})\)，相位二次项消去 \(iD/(4R)\) 的 \(x\) 部分，得到 (5)。

## 四　无界场不放大余项

把 (5) 代入 \(K\) 得
\[
 p_R=\mathcal T w+L_R w+R^{-2}\int_{\mathcal A}E_R(Y,Y')w(Y')\,dY',
 \qquad L_R w\in\mathcal W .
\]
核 \(E_R\) 支持在同一紧源带，在接收复紧集上一致有界且有一致 \(N+2\) 阶源导界。此处不能仅以核小推出积分小。由 (3) 和 \(PV=0\)，作为 \(\mathcal A\) 上的分布有
\[
 R^{-2} w=-4(1+x/R)^2 P(w-V).
\]
所以余项**精确**等于
\[
 -4\left\langle w-V,\ P'\big((1+x'/R)^2 E_R(Y,\cdot)\big)\right\rangle ,
\]
配对按双线性记。测试函数紧支于 \(\mathcal A\)，其 \(H^N\) 范数一致有界，从而整个余项为 \(O(\epsilon)\)。同样 \(\mathcal T(w-V)=O(\epsilon)\)。取 \(h_R=-L_Rw\) 即有 \(\mathcal T V-p_R-h_R=O(\epsilon)\)，不要求 \(L_Rw\) 有界。公式先在实内盘成立，再沿允许的复路径成立。

任取 \(\alpha<\sigma<\log(b/r_0)\)，选择 \(r_->\max(a,r_0 e^\sigma)\)，再选 \(r_+\)。接收点可取中心的小复球及 \(r_0(\cos\theta,\sin\theta)\)，\(|\Im\theta|\le\sigma\)，因为实源点有
\[
 \Re D\ \ge\ (r'-r_0 e^\sigma)(r'-r_0 e^{-\sigma})>0 .
\]
这两族紧集均可略加大。Cauchy 估计及角 Fourier 积分平移给出 (1)。\(v\) 的复值可用 \(\mathcal T V\) 延拓，无须另假设其解析范数。

## 五　从完整入射估计排除一阶涡旋

在 \(x=0\) 直线上，\(h_R\) 是次数至多二的 \(z\) 多项式，\(p_R\) 是 \(C_R e^{i\lambda z}\)，\(\lambda=d_3\in[-1,1]\)。因此
\[
 \partial_z^4-i\lambda\partial_z^3,\qquad
 \partial_z^5+\lambda^2\partial_z^3
\]
都消去两者。\(U_*(0,z)=iJ_1(z)\) 在原点的三、四、五阶导数是 \((-3i/8,0,5i/16)\)。上述两读数在 \(U_*\) 上无公共实零 \(\lambda\)，第一项只可能在 \(\lambda=0\) 时为零，彼时第二项为 \(5i/16\)。紧性给出一致正下界，且对这些导数的小扰动保留。由 (1) 得 (2)。轴向时 \(C_R=\beta\)，用四阶导数再得 \(|\beta|\le C\epsilon\)。

## 六　覆盖及缺口

* 与 [1367](join-1367.md) 的光滑慢变截面极限不同，这里只测方位均值，用外部真解的截断公式和方位均值方程，不用截面紧性、内核谱隙、法导数界或场量上界。
* 若要在整圈外带复现 [990](meridian-proposal.md) 的二维一阶涡旋入射加任意二维出射响应，哪怕未知响应随半径无界，单纯把控制器藏入中心环管也失败。[1006](screen-1006.md) 的远屏在自由环管以外，故三维截断以后散射部分不再全球齐次出射，未与此冲突。混合入射的方位平均亦不具这里的纯束形式。
* 该结论要求在固定宽的自由环带上逼近二维齐次**全场**。它没有从出现第二零壁推导这种逼近。尤其仅指定两壁零迹、压力绕数，或容许目标出射修正直接为有曲率势的三维真解，均不能直接使用 (2)。尚未排除远离该二维基点的纯束双壁，也没有构造原题反例。

## 七　原题光学定理消去轴向入射的全部三维例外

对于真实声软内件和轴向入射 \(d=e_3\)（反向由 \(z\) 反射得到），还可去掉 (1) 的有限维修正。令 \(\|\cdot\|_*\) 表示 (1) 左侧的范数式。任意固定 \(0<\eta<1/4\) 有
\[
 \|v-\beta e^{iz}\|_*
 \ \le\ C_\eta\big(\epsilon+ R^{-1/2+2\eta}|\beta|\big).
                                                                    \tag{6}
\]
这包括非轴对称的任意退化内件。此处用到纯束被动散射，不能直接把外部解换成任意出射源。前面各节独立于本节。

### 7.1　光学定理和带截断的远幅

下文 \(B_0=|\beta|+\epsilon\)。定义
\[
 a(\xi,\zeta)=\int w K[e^{-i(\xi x'+\zeta z')}]\,dY',\quad
 a_R(\xi,\zeta)=\int w K[\sqrt{1+x'/R}\,e^{-i(\xi x'+\zeta z')}]\,dY'.
\]
积分支撑均在 \(\mathcal A\) 的固定紧子带。由第四节分布恒等式，任一固定阶的导数在实频率紧集上一致为 \(O(R^2\epsilon)\)，并且按任意固定阶
\[
 a_R=a+\frac{i}{2R}\partial_\xi a+O(B_0).
                                                                    \tag{7}
\]
记 \(\beta U_R^s\) 的三维复远幅方位均值为 \(F(\theta)\)，此节的 \(\theta\) 表示从 \(+e_3\) 量起的**观察极角**，\(q=\sin\theta,\ p=\cos\theta\)。对截断场 \((1-\chi)\beta\fint U_R-\beta e^{iz}\) 使用全空间出射表示，其源项为负的截断换位子，按第二节分部积分得
\[
 F(\theta)=-\frac{R}{4\pi}\int_0^{2\pi}
             e^{-i R q\cos\phi}\,a_R(q\cos\phi,p)\,d\phi,\qquad
 F(0)=-\frac R2 a_R(0,1).
\]
原三维远幅按 \(e^{i|X|}/|X|\) 归一。方位均值不改变正前向值，且不增 \(L^2\) 范数。轴向纯束的光学定理 \(\int_{S^2}|\beta U_R^\infty|^2=4\pi\Im(\bar\beta F(0))\) 因而给
\[
 G(\theta)=-2\sqrt{2\pi q/R}\,F(\theta),\qquad
 \|G\|_{L^2(0,\pi)}^2\le C|\beta||a_R(0,1)|.
                                                                    \tag{8}
\]

### 7.2　远幅的两支及半密度抵消

令 \(a_\pm(\theta)=a(\pm q,p)\)。当 \(Rq\ge1\) 时
\[
 \begin{split}
 G(\theta)={}&e^{i(Rq-\pi/4)}
       \left(1-\frac{i}{8Rq}\right)a_-(\theta)
 +e^{-i(Rq-\pi/4)}
       \left(1+\frac{i}{8Rq}\right)a_+(\theta)
 +O(B_0 q^{-2}).
 \end{split}                                                        \tag{9}
\]
验证时，令 \(s=\cos\phi\)，两端各有 \(2(1-s^2)^{-1/2}\) 的权。于 \(s=-1\) 取 \(t=1+s\)。提出主因子后，零阶及一阶贡献为
\[
 a_R(-q,p)-\frac i{8Rq}a_R(-q,p)
                 -\frac i{2R}(\partial_\xi a_R)(-q,p).
\]
于 \(s=1\) 取 \(t=1-s\)，相位相反，\(1/(Rq)\) 项反号，\(\partial_\xi a_R\) 项仍为 \(-i/(2R)\) 倍。代 (7) 后两端的横向导数项都消去。余项界可用第三节同一 Gamma 积分法，这次对光滑振幅扣掉 \(e^{-t}\) 乘二次多项式使零至二阶相合。余项乘 \(t^{-1/2}\) 有可积的三阶导数，界为 \(O(R^2 B_0)\)，三次分部积分并加回二次项后，归一到 \(G\) 的误差至多 \(C R^2 B_0 (Rq)^{-2}\)。远离端点的光滑部分直接三次分部积分。由 (7) 替换时产生的额外误差也在此界内。

### 7.3　两短区间解耦，含正前向与赤道

令 \(\delta=R^{-\eta}\)。在 \(\theta_c=0,\pi/2\) 各取 \(\theta=\theta_c+\delta t,\ 1\le t\le2\)。选择固定整数 \(J\ge2\) 满足 \((J+1)\eta\ge2\)。每支 \(a_\pm\) 以多项式
\[
 P_\pm(t)=\sum_{j=0}^{J}\frac{\delta^j}{j!}a_\pm^{(j)}(\theta_c)t^j
\]
替换的误差为 \(O_\eta(B_0)\)，由 \(R^2 B_0\delta^{J+1}\le B_0\)。两区间都有 \(q\gtrsim\delta\)，相位 \(\Psi=2R\sin(\theta_c+\delta t)\) 满足
\[
 |\Psi'|\gtrsim R\delta^2,\qquad |\Psi''|\le C R\delta^2 .
\]
故对两多项式的交叉项一次分部积分，在固定有限维多项式空间上用各范数等价得
\[
 \left|\int_1^2 e^{i\Psi}P_-\overline{P_+}\,dt\right|
 \le C_\eta(R\delta^2)^{-1}\|P_-\|_2\|P_+\|_2 .
\]
式 (9) 的 \(1\pm i/(8Rq)\) 是乘法算子范数趋零的恒等扰动。合成两支的 \(L^2(dt)\) 范数遂一致控制两多项式全部系数，特别是
\[
 \sum_{\pm}\sum_{j=0}^2\delta^j |a_\pm^{(j)}(\theta_c)|
 \le C_\eta\big(\delta^{-1/2}\|G\|_2+B_0\delta^{-2}\big).
                                                                    \tag{10}
\]
这一步只在两个短区间上分离两个驻点贡献，对目标出射场无任何有限模假设。

令 \(T=|a_R(0,1)|\)。由 (7)，
\(T\le |a_+(0)|+(2R)^{-1}|a_+'(0)|+C B_0\)，因为正前向时 \(\partial_\xi a(0,1)\) 就是沿单位圆的切导。代 (10)、(8)，得
\[
 T\le C_\eta\big(\delta^{-1/2}\sqrt{B_0 T}+B_0\delta^{-2}\big)
 \quad\Longrightarrow\quad T\le C_\eta B_0\delta^{-2}.
\]
再代回 (10) 得在赤道各支的零、一、二阶导数分别为 \(O_\eta(B_0\delta^{-2-j})\)，\(j=0,1,2\)。

### 7.4　返回场只取单位圆上的切向导数

由 (5)，第四节的 \(L_Rw\) 为
\[
 \frac{e^{i(2R-\pi/4)}}{4\sqrt{\pi R}}e^{ix}
 \left[
 a_-+\frac{1}{4R}
 \left\{(-x+iz^2-5i/4)a_- -2z a_-' -i a_-''\right\}\right]_{\theta=\pi/2}.
\]
确实，源多项式的 \(-x'\) 与 \(iz'^2\) 两项合成
\(-i(\partial_\xi a+\partial_\zeta^2 a)(-1,0)=-i a_-''(\pi/2)\)，线性 \(z'\) 项用 \(a_-'(\pi/2)=-\partial_\zeta a(-1,0)\)。这里若只分别控制两个偏导数，会留下无法排除的大项。于是
\[
 \|L_Rw\|_*\le C_\eta B_0 R^{-1/2}\delta^{-2}
            (1+R^{-1}\delta^{-2}).
\]
对已固定的复接收紧集这一估计也逐点一致。再用第四节及 \(p_R-\beta e^{iz}=O(|\beta|/R)\)，即得 (6)。

所以，若真实轴向纯束全场方位均值在固定自由带上逼近任意可能无界的二维齐次场，且取 \(\beta=1\)，后者的正则入射必须在所有上述有半径余量的指数角权下收敛到 \(e^{iz}\)。要从这个结论排除所有真实双壁，还须从几何与真实零迹本身推出相应的二维逼近及与纯束不相容的正则入射，当前没有这一步。
