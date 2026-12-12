# 第四轮横交 · 两个实相位消除未知首阶后的第五阶检验

[可达交角](../exposed-crossing-angle.md) · [正交交线三阶方程](../orthogonal-edge-flux-phase.md) · [既有周期条件](../twisting-rim-period.md) · [每室谱限制](round-two-crossing.md)

**结论。** 对有一条闭合、可达、正交的交线，且两壁适配法框沿线处处旋转的任意光滑候选，除了原有的三阶周期条件，匹配还要求两个新的标量恒等式。第一个与频率、入射方向以及场在交线上的消失阶全无关。固定四阶和更低的壁面几何后，它精确规定两个第五阶系数之差的加权积分。第二个关于 \(k^2\) 仿射，斜率非零时至多允许一个正频率。检验不依赖夹室重数、对称性或两壁的解析性。

本结论仅覆盖所述正交分支。末节另给扭率零点处的局部版本。一般横交角、全部非转动交线和严格嵌套均未由此解决。

## 1. 可从几何直接计算的两个标量

设 \(D_1,D_2\subset\mathbb R^3\) 是两个非空有界连通光滑声软域，各自外域连通。沿一条光滑嵌入闭曲线 \(\gamma(s)\) 两壁正交，\(s\) 为周期 \(L\) 的弧长。要求沿曲线的局部公共外域楔形区域在公共外域的无界分支中。取 \(e_1=\nu_2,\ e_2=\nu_1\) 为两壁向外单位法线，定义
\[
 \kappa_j=\gamma''\cdot e_j,\qquad \tau=e_1'\cdot e_2 .
\]
第 1–5 节假设 \(\tau\) 处处非零。它是这个适配法框的旋转率，即壁面的测地扭率，不能与空间曲线的 Frenet 扭率混同。

作随 \(s\) 变化的复平面坐标
\[
 X=\gamma(s)+\Re F\,e_1+\Im F\,e_2,\qquad
 F(s,\zeta)=\zeta+c_2\zeta^2+c_3\zeta^3+c_4\zeta^4,\quad \Re c_3=0.
\]
在 \(\zeta=r e^{i\theta}\) 中令两条暴露射线的角度具有形式
\[
 \theta_1=\beta r^2+d_1 r^4+O(r^5),\qquad
 \theta_2=\pi/2+\beta r^2+d_2 r^4+O(r^5).                       \tag{1}
\]
这是坐标选择，没有增加壁面约束。依次加入 \(c_{j+1}\zeta^{j+1}\)，在初始角 \(\theta_0\) 的射线上使物理极角的 \(r^j\) 项增加 \(\Im(c_{j+1}e^{ij\theta_0})\)，半径改变仅从 \(r^{j+1}\) 开始。故新的壁面角系数作相反变化。对 \(j=1,3\) 可逆地消去两射线相应项，对 \(j=2\) 仅用虚部等化两角系数。因而各系数光滑且周期。若原坐标的角偏移分别为 \(a_1r+b_1r^2+\cdots,\ a_2r+b_2r^2+\cdots\)，则 \(c_2=a_2+i a_1,\ \beta=(b_1+b_2)/2,\ \Im c_3=(4a_1a_2+b_1-b_2)/2\)。角度四阶对应横截面壁的位置五阶。

按如下次序提取几何系数。方括号指 \(\zeta,\bar\zeta\) 泰勒多项式的相应项系数。
\[
\begin{aligned}
 q&=1-\kappa_1\Re F-\kappa_2\Im F,\qquad J=|F_\zeta|^2,\\
 b&=(-i\tau F-\partial_s F)/F_\zeta
       =-i\tau\zeta+u\zeta^2+v\zeta^3+O(\zeta^4),\\
 D&=\partial_s+b\partial_\zeta+\bar b\partial_{\bar\zeta},
 \qquad M=J/q^2,\\
 N&=J\left(k^2+\frac{|\kappa|^2}{4q^2}
                +q^{-1/2}D(q^{-1}D(q^{-1/2}))\right),\\
 A&=[\zeta]M,\qquad B=[\zeta^2]M,\qquad C=[\zeta^2]N,\\
 l&=-\tau'/(2\tau),\qquad a=-2\beta/\tau,\qquad Z=a-i\tau,\qquad R=Au+v.
\end{aligned}
\]
这里 \(u,v\) 是几何系数，使用 Wirtinger 导数。若固定 \(k>0,\ d\in S^2\) 下，对同一束 \(e^{ikd\cdot X}\) 的实际全复远场相等，则首先要求 \(\oint a\,ds=0\)。令
\[
 W=\tau^{-1}\exp\!\left(-2\int_0^s a(t)\,dt\right),\qquad
 U_*=B(3Z^2-\bar Z^2)+6RZ+3u^2,\qquad
 V_*=B(l-i\tau)(-l+2a-3i\tau)+3R(l-i\tau)+C .
\]
此时 \(W\) 周期，且
\[
 \boxed{\quad {\cal I}:=\oint W\left(d_2-d_1+\frac{\Im U_*}{6}\right)\,ds=0,\qquad
 {\cal J}:=\oint W\Im V_*\,ds=0 .\quad}                        \tag{2}
\]
任一失败即排除匹配。\(C\) 中 \(k^2\) 的系数恰为 \([\zeta^2]J=3c_3\)，故 \(\oint W\Im c_3\,ds\ne0\) 时第二式至多允许一个 \(k>0\)。两式即使同时满足，仍未得到充分性。

## 2. 为什么必须使用两个实相位

按 `50cd3dbf01d6f453` 中的边界有限阶论证，任意非零实相位组合在壁上都有非零有限阶 Taylor 首项。具体而言，若 \(U_{\rm phys}\) 是实际总场，则 \(\alpha\Re U_{\rm phys}+\eta\Im U_{\rm phys}\) 对 \((\alpha,\eta)\ne(0,0)\) 都非平凡，由入射远端振荡与散射衰减知之。在多一维中乘 \(e^{kt}\) 作调和提升后，光滑 Dirichlet 壁上的有限阶展开排除空间 Taylor 展开全平。Rellich 和唯一延拓使两场在无界公共外域相同。沿可达楔形区域趋近交线，两个场在各自光滑壁一侧的全部导数一致。因而同一组形式导数满足两壁的 Dirichlet 条件与 Helmholtz 方程。这里不需要穿过曲壁的解析延拓。

在原横向坐标 \(y_1+i y_2=F\) 中，管状坐标的弧长切向为 \(q\gamma'+\tau(-y_2 e_1+y_1e_2)\)。按体积因子 \(q\) 及逆度量，Laplacian 为
\[
 q^{-1}\left(\operatorname{div}_y(q\nabla_y)+D_0(q^{-1}D_0)\right),
 \qquad D_0=\partial_s-\tau\partial_{\arg y}.
\]
将一个实相位乘 \(\sqrt q\) 后记为 \(U\)。法截面部分变成 \(\Delta_y+|\kappa|^2/(4q^2)\)。从 \(y\) 换到 \(\zeta\)，\(D_0\) 变成 \(D\)，对平直体积的散度为 \(\operatorname{div}D=-D\log J\)。乘以 \(J\) 后得到精确方程
\[
 \Delta_\zeta U+\mathscr L U=0,\qquad
 \mathscr L U=(D+\operatorname{div}D)(M DU)+NU .                 \tag{3}
\]
例如纵向部分 \(Jq^{-1/2}D(q^{-1}D(q^{-1/2}U))\) 中带有 \(U\) 的导数的两项是 \(J q^{-2}D^2U+J D(q^{-2})DU\)。这一步保留了随 \(s\) 变化的共形图产生的项。记 \(\mathscr L_j\) 为提升横向次数 \(j\) 的部分，\(j\ge0\)。保持次数的部分为
\[
 \mathscr L_0=(\partial_s-\tau\partial_\theta)^2+k^2+|\kappa|^2/4 .
\]

取沿整条交线第一个不恒为零的横向次数 \(n\)，对应齐次项 \(U_n\)。若所有横向系数恒零，它们的弧长导数也全零，与有限阶矛盾。最初项是平面调和多项式，且在两射线上为零，故 \(n\ge2\) 为偶数，
\[
 U_n=r^n f(s)\sin(n\theta).
\]
(1) 无线性角偏移，\(U_{n+1}\) 仍调和且在两射线上为零，由奇数阶得 \(U_{n+1}=0\)。再由 \(\Delta U_{n+2}=-\mathscr L_0U_n\) 写
\[
 r^{-n-2}U_{n+2}=P\sin(n\theta)+Q\cos(n\theta)
                   +T\sin((n+2)\theta)+H\cos((n+2)\theta).
\]
径向反演给 \(Q=n(2\tau f'+\tau'f)/(4(n+1))\)。Dirichlet 条件给
\(Q+H=Q-H=-n\beta f\)，即 \(H=0\)，
\[
                   f'=(l+(n+1)a)f .
\]
非零解处处非零，周期性要求 \(\oint a\,ds=0\)。调整实常数倍后可取
\[
 f_n=|\tau|^{-1/2}\exp\!\left((n+1)\int_0^s a(t)\,dt\right).
\]
这重现了 `cb3ea26eea9e08c7` 的三阶相容条件。

**关键。** 每个 \(n\) 的首幅度解空间至多一维。若两相位的首次数不同，已得两个不同的偶数。若相同，可取常系数实线性组合消去整圈首项。组合仍为非平凡实相位，必有更高的有限首阶。故至少有两个不同的偶数都必须通过下一步检验。这不是说两相位的逐点零阶必然处处不同。

## 3. 第五阶共振及消去首阶

对任一上述次数 \(n\)，取角度泛函
\[
 {\cal B}(g)=(-1)^{n/2}g(\pi/2)-g(0) .
\]
在 \(n+4\) 次的 Laplacian 反演中，它消去两种自由调和项。由于 \(U_{n+1}=0\)，本次方程的源为 \(-\mathscr L_0 U_{n+2}-\mathscr L_2 U_n\)。前一步 \(U_{n+3}\) 在边界的偏移也要到 \(n+5\) 次才出现。逐项算边界差如下。

- \(U_n\) 给 \(n f_n(d_2-d_1)\)，其二阶角导数在两射线上为零。
- \(P,Q\) 对应的频率 \(n\) 在两壁二次偏移相同，且方程给出的频率 \(n\) 径向原函数在 \({\cal B}\) 下消失。
- \(T\) 贡献位移和余弦原函数之和
\[
  -2(n+2)\beta T-\frac{n+2}{2(n+3)}(2\tau T'+\tau'T)
   =-\frac{n+2}{n+3}\tau f_{n+2}(T/f_{n+2})'.
\]
整式除以 \(n\tau f_{n+2}\) 后闭路积分，此项为零，而 \(f_n/(\tau f_{n+2})=W\)。

计算最后的 \(\mathscr L_2 U_n\) 时先将算子作用于 \(f_n\zeta^n\)，最后取虚部。在除以 \(f_n\zeta^n\) 后，二次项中 \(\zeta^2,\bar\zeta^2\) 的系数分别记为 \(H_+,H_-\)。混合项只给频率 \(n\)。两个有关余弦系数是 \(f_n\Im H_\pm\)，角频率 \(n+2,n-2\)，包括 \(n=2\) 时的常数项。径向除数分别为 \(4(n+3),12(n+1)\)，而 \({\cal B}\) 在这两种余弦上都给 \(-2\)。连同源的负号，必要条件为
\[
 0=\oint W\left[d_2-d_1+
       \frac{\Im\{3(n+1)H_++(n+3)H_-\}}{6n(n+1)(n+3)}\right]ds . \tag{4}
\]

### 逐项验证次数消去

令 \(p=l+a\)，\(h=p+nZ\)。在 \(MD(f_n\zeta^n)/(f_n\zeta^n)\) 中，\(1,\zeta,\zeta^2,\bar\zeta,\bar\zeta^2\) 的系数依次为
\[
 h,\quad h_1=Ah+nu,\quad h_2=Bh+nR,\quad
 h_{-1}=\bar A h,\quad h_{-2}=\bar B h.
\]
\(\operatorname{div}D\) 至二次项为 \(2u\zeta+3v\zeta^2\) 加上共轭。用乘积公式，
\[
\begin{aligned}
 H_+ &=h_2'+(h-2i\tau)h_2+(n+3)u h_1+(n+3)v h+C,\\
 H_- &=h_{-2}'+(h+2i\tau)h_{-2}+3\bar u h_{-1}+3\bar v h+\bar C .
\end{aligned}
\]
因 \(b\) 全纯且没有常数项，混合项不影响所取两项。比如 \(u h_1\) 的系数为 \(n+1\) 加上散度给的 2。这里不能把两式直接视为共轭，因为被微分的是 \(\zeta^n\)。

在 \(W\) 加权积分中，分部积分将 \(h_{\pm2}'\) 换为 \(-(2l-2a)h_{\pm2}\)。设 \(t=-l+3a-2i\tau\)，则 \(H_+\) 与 \(\overline{H_-}\) 在积分中分别可换为
\[
\begin{aligned}
 I_+(n)&=B(p+nZ)(t+nZ)
   +R[n(t+nZ)+(n+3)(p+nZ)]+n(n+3)u^2+C,\\
 I_-(n)&=B(p+n\bar Z)(t+n\bar Z)+3R(p+n\bar Z)+C .
\end{aligned}
\]
式 (4) 的虚部分子于是用
\[
 \mathcal P(n)=3(n+1)I_+(n)-(n+3)I_-(n)
\]
的虚部替代。展开时用 \(p+t=3Z+\bar Z\)。该三次多项式常数项为零，三次项系数为 \(U_*\)，二次项系数恰为 \(4U_*\)。再在 \(-1\) 处求值，即得
\[
 \mathcal P(n)=n\big[(n+1)(n+3)U_*+2 I_-(-1)\big],\qquad I_-(-1)=V_*.
\]
故 (4) 精确化为
\[
                   {\cal I}+\frac{{\cal J}}{3(n+1)(n+3)}=0 .
\]
两个不同的正偶数要求两个等式，消去 \(n\) 得 (2)。只用单个实解一般得不到这个结论。

## 4. 排除的几何与一个可实现样例

固定四阶及以下的横截面壁面位置数据。若将 \(d_2-d_1\) 增加 \(\epsilon\chi(s)\)，其中 \(\oint W\chi\,ds\ne0\)，则所有 \(\epsilon\) 中至多一个通过第一式。因 \(\tau\) 连续且无零点，\(W\) 同号，任何非负非零光滑局部扰动均可用。这个说法用于扰动后仍满足可达性等几何前提的候选。条件 (2) 没有把其他可见交线的相容性略去，每条适用的线都必须通过。

具体地，令 \(\gamma\) 是水平单位圆，\(N_0\) 是径向外法线，\(e\) 是竖直单位向量，取
\[
 e_1=\cos s\,N_0+\sin s\,e,\qquad
 e_2=-\sin s\,N_0+\cos s\,e.
\]
则 \(\tau=1,\ \kappa=(-\cos s,\sin s)\)。取适配坐标 \(y_1,y_2\)，令壁在原点附近的图为 \(y_2=0,\ y_1=-t_0 y_2^5\)，其中 \(t_0\ne0\)。原 \(F=\zeta\) 已满足 (1)，\(\beta=d_1=0,\ d_2=t_0\)。所有偶 \(n\) 都通过三阶周期条件。现有 \(Z=-i,\ W=1,\ u=v=0,\ B=3(\kappa_1-i\kappa_2)^2/4\)，后者平均为零，故
\[
                           {\cal I}=2\pi t_0\ne0 .
\]
没有任意 \(k>0,d\in S^2\) 的单波匹配。

这些曲面片能放在真实障碍物上。取小半径 \(\delta\) 的两个截面圆盘，中心分别为 \((0,-\delta),(-\delta,0)\)。在通过原点的两小段用光滑截止将局部图替换为上式，保留圆盘嵌入及向外法线方向。在无自交圆管内按上述周期法框扫掠两圆盘的内部，得到光滑有界实心环面，外域连通。原点起的正对角射线在截面上避开两个盘，因小改动近原点为二阶或更小，仍可从楔形区域沿该射线进入外环，再通向无穷远。故所取交线确实可达。这个排除样例仅展示新条件不为空，定理的适用范围不要求圆形交线或环面。

## 5. 审核范围


第 1–4 节（含几何样例）经 Danus 独立 AI 审稿接受，见[事实 `47d447076321bc4c`](../../experiments/danus/signed-runs/round4-crossing/47d447076321bc4c.md) 与[验证 `8ed8066ab7c5c4a7`](../../experiments/danus/signed-runs/round4-crossing/receipt.json)，直接前驱 `50cd3dbf01d6f453`、`cb3ea26eea9e08c7`。以下局部留数推论未包含在本次提案中。没有作 Lean 内核验证，也未用数值样例来代替证明。

## 6. 有限阶扭率零点的局部留数版本

现只要求一条可达正交开弧，并在 \(s=0\) 处 \(\tau\) 有有限消失阶 \(\ell\ge1\)。沿用 (1) 和几何系数的定义，将系数视为在 \(s=0\) 的形式 Taylor 级数，并在 Laurent 域 \(\mathbb R((s))\) 中相除。\(\operatorname{Res}\) 表示 \(s^{-1}\) 的系数。

第一步仍由全 Taylor 首项非平凡得到每个非零实相位的**形式**横向最低次数 \(n\)。这次仅要求它的首幅度 \(f\) 在 \(\mathbb R[[s]]\) 中非零，不要求 \(f(0)\ne0\)。由 (3) 的三阶相容条件，
\[
 \frac{f'}{f}=l+(n+1)a,\qquad
 \operatorname{ord}_0 f=-\ell/2+(n+1)\operatorname{Res} a .
\]
若 \(a=-2\beta/\tau\) 有高于一阶的极点，立刻排除。否则令 \(r_*=2\operatorname{Res}a\)，上述消失阶必须为非负整数。两个同 \(n\) 的幅度之商在 Laurent 域中导数为零，故仍可消去首项，得到两个不同偶数 \(n\)。这里不需要从实际弧上挑出阶数不变的区间。

**再假设 \(r_*\) 为整数。** 这在任何可行解下意味着 \(r_*>0\) 且与 \(\ell\) 同奇偶。令
\[
 \mathcal A=s^{r_*}
     \exp\!\left(2\int_0^s\left[a(t)-\frac{r_*}{2t}\right]dt\right),
 \qquad W=\frac1{\tau\mathcal A}.
\]
方括号内为正规形式级数，因而 \(\mathcal A,W\) 均为非零 Laurent 级数，\(\mathcal A'/\mathcal A=2a\)。取 \(f_{n+2}:=f\mathcal A\)，则它满足下一阶的齐次幅度方程，且 \(f/(\tau f_{n+2})=W\) 与 \(n\) 无关。第 3 节中 \(T/f_{n+2}\) 现在是 Laurent 级数，其导数必无留数。由 \(\operatorname{Res}(gh)'=0\) 能把所有分部积分原样替换为留数计算，且 \(W'/W=2l-2a\)。多项式消阶遂给局部必要条件
\[
 \boxed{
 \operatorname{Res}\left[W(d_2-d_1+\Im U_*/6)\right]=0,\qquad
 \operatorname{Res}[W\Im V_*]=0 .
 }
\]
因 \(W\) 的极点阶数为 \(\ell+r_*\)，第一式对 \(d_2-d_1\) 在 \(s=0\) 的 \((\ell+r_*-1)\) 阶导数有非零系数。例如简单扭率零点且 \(r_*=1\) 时，原消失阶约束容许所有正偶 \(n\)，新式还规定第五阶角位置差的沿边一阶导数。此论证不把一般分数幂的导数误当成整数 Laurent 导数。若 \(r_*\) 非整数，未从这里得到上述留数约束。

**对原问题的作用。** 在全局或局部版本可用时，单个几何失配即可排除候选，且无须计算相邻夹室的谱。若这两项都没有排除，不能反推物理场可实现，更不能从两壁角相同或有限阶条件成立推出等远场。
