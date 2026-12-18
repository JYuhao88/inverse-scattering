# 第 148 轮　双球全部加权矩的二次代价

[上轮的构造和低阶条件](round-147-model.md) · [完整球谐下的传递](round-146-model.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 1　结论及与上轮的区别

取充分大整数 \(m\equiv2\bmod4\)，整数 \(m\le K\le m^2\)，并取[上轮 §1](round-147-model.md) 的球距
\[
       M=m+K,\qquad \lambda=M/m,\qquad
                  r=\pi-1/M,\quad R=\pi+1/M .
\]
波数一，入射 \(e^{id\cdot x}\)，\(d\) 为任意实单位向量。设
\[
 W=e^{id\cdot x}-G*S,\qquad G(x)=e^{i|x|}/(4\pi |x|),\qquad
 S=\sigma_r\,dS_{\partial B_r}+\sigma_R\,dS_{\partial B_R}
\]
有光滑复密度，实部 \(\Re W\) 在整个闭外球上为零。取
\[
 H=\sqrt{4\pi(2m-3)}\,|y_{m-2}(R)|,\qquad
 U=\Im W(R\,\cdot)/H,\qquad X=r^2\Im\sigma_r(r\,\cdot)/(MH).
\]
沿用上轮的**精确低阶条件** \(\Pi_{<m}U=U_-\)，见下文 (2)。对两张球面分别要求所有次数不超过 \(K\) 的三元实多项式权下，密度实部、虚部分别与场的虚部配对为零。允许 \(U,X\) 任意高角阶及任意方位。

**结论。** 用上轮的强度 \(N=\|S\|_{\rm TV}+\||G|*|S|\|_\infty\)，有绝对一致的
\[
              N\ \ge\ \|S\|_{\rm TV}\ \gtrsim\
                   MH\lambda=mH\lambda^2.                          \tag{1}
\]
实际上内球虚荷常数阶已给此界。在 \(n=\mathfrak n(\Re S)\asymp |q_m|\) 的尺度，\(nN\gtrsim\lambda^2\)，与[上轮 (2)](round-147-model.md) 的构造相配。上轮 §9 的 \(3/2\) 次下界只用实荷对轴对称权和两张虚荷的常权。本轮使用**全体加权矩**，未对该弱条件给二次界。

关键在于局部检验。实荷的一簇零纬圈允许轻微扭曲。第一组矩迫使外迹的低频投影集中在这些曲线的 \(O(1/M)\) 邻域。在略大的角帽内，后两组矩合起来控制场和荷的局部二范数，其中角向低频的损失由上述集中性补回。常数阶必须足够大才能支持每个角帽内的代价。

§8 再用外球单独的虚部矩，给出可独立改变球距的二次下界。它也将仅第 \(m\) 阶绕轴对称时 \(M=m+K\) 的适用范围增至 \(K\le m^{7/3}\)。

## 2　精确等式、粗界和反设

在单位球面用面积配对，\(\Pi_l\) 为第 \(l\) 阶全体球谐投影，\(\Lambda\) 表示逐阶乘 \(l\)。写
\[
 E_l(\omega)=\sqrt{(2l+1)/(4\pi)}P_l(d\cdot\omega),\qquad
 q_l+i b_l^0=-i\,i^l\sqrt{4\pi(2l+1)}/h_l(R),\quad D_l^0=|h_l(R)|^{-2}.
\]
\(j_l,y_l,h_l=j_l+i y_l\) 为球函数，\(P_l\) 为 Legendre 多项式。\(q=\sum q_l E_l,\ b^0=\sum b_l^0 E_l\)。低阶条件及实荷为
\[
 U_-=\sum_{l<m}\frac{q_l}{H D_l^0}E_l,\qquad
 Q=R^2\Re\sigma_R(R\,\cdot)=q-HD^0 U,\qquad P=Q/q_m .              \tag{2}
\]
这里 \(q_m\ne0,\ \langle U,E_{m-2}\rangle=1,\ \|U_-\|_2\lesssim1\)，固定有限低阶系数为 \(O(1/H)\)。另外 \(|q_m|H\asymp1/m\)。

令 \(A,T,\tau\) 是各方位用同一系数的乘子
\[
 \begin{split}
 A_l&=\frac{R^2}{M}
       \left(\frac{j_l'(R)}{j_l(R)}-\Re\frac{h_l'(R)}{h_l(R)}\right),
 \qquad \tau_l=j_l(r)/j_l(R),\\
 T_l&= M j_l(r)^2\left(\frac{y_l(R)}{j_l(R)}-
                                      \frac{y_l(r)}{j_l(r)}\right).
 \end{split}
\]
即上轮的 \(-C,-M\delta,\tau\)。由[第 146 轮 §§2–3](round-146-model.md)，实荷仅在外球，外球面积加权虚荷除以 \(MH\) 为 \(-AU+b^0/(MH)-\tau X\)，内球虚迹除以 \(H\) 为 \(\tau U-TX\)。故对任意次数 \(\le K\) 的实球面多项式 \(p\)，
\[
 \begin{split}
    &\langle p U,P\rangle=0,\\
    &\langle pU,AU\rangle+\langle pX,TX\rangle+
          \langle pU,\tau X\rangle-\langle pX,\tau U\rangle
                          =\langle pU,b^0/(MH)\rangle .
 \end{split}                                                        \tag{3}
\]
这里只用两张虚荷配对的和。两球上可分别把同一 \(p\) 拉回，故没有半径因子失配。

写 \(X_0=\langle X,E_0\rangle,\ U_0=\langle U,E_0\rangle\)，以及
\[
            \|U\|_+^2=\sum_l(1+l/m)\|\Pi_l U\|_2^2 .
\]
由 (3) 常权时混合项消去，
\[
               \|U\|_+\lesssim\sqrt{\lambda}\,|X_0| .              \tag{4}
\]
确实 \(T_0=-2M\sin(1/M)\cos(1/M)/r^2<0\) 有界，\(T_l>0\) 对 \(l\ge1\) 成立，\(A_0>0,\ MA_l=R(2l+1)+O(1)\) 对 \(l\ge1\) 成立。固定小正阶的误差及 \(\|b^0\|_2\lesssim1\) 引起的线性项被 \(m-2\) 阶和高阶正项吸收，见[上轮 (21)](round-147-model.md)。特别地 \(|X_0|\gtrsim1/\sqrt\lambda\)。

只需证明 \(|X_0|\gtrsim\lambda\)，因内球总变差至少为 \(\sqrt{4\pi}MH|X_0|\)。反设有序列
\[
             m\longrightarrow\infty,\qquad |X_0|=o(\lambda).
                                                                     \tag{5}
\]
由 (4)，\(\lambda\to\infty,\ \|U\|_+=o(\lambda^{3/2})\)。以下固定常数均可在选定后沿此列取充分晚项。

## 3　实荷的零圈和细管

记 \(\theta=\arccos(d\cdot\omega)\)，\(\varphi\) 为方位角，\(s=\sin\theta,\ h(\omega)=(s+1/m)^{-1/2}\)，两点距离用球面弦长 \(d(x,y)\)。沿 (5) 有
\[
 \|P-E_m\|_\infty+m^{-1}\|\nabla(P-E_m)\|_\infty=o(1),\qquad
                  \|\Pi_{>2m}P\|_\infty\le m^{-m/2}.                 \tag{6}
\]
确实，低于 \(m\) 的阶恰消去。在 \(l\ge m\) 上，
\[
 HD_l^0/|q_m|\lesssim m^{-2}(C/m)^{2(l-m)},\qquad
 |q_l/q_m|\lesssim\sqrt{(l+1)/m}\,(C/m)^{l-m}.
\]
这是[上轮 §3](round-147-model.md) 的大阶式。加法定理给第 \(l\) 阶二范数升至一致范数损失 \(O(\sqrt{l+1})\)，再取梯度另损 \(O(l+1)\)，由旋转不变性及梯度平方积分即得。于是 (6) 首式左边至多
\(C m^{-1/2}+C m^{-3/2}\|U\|_+=o(1)\)，用到 \(\lambda\le m+1\)。阶乘尾给第二式。

沿用[上轮 §3](round-147-model.md) 的一维根估计，\(g=\sqrt s E_m\) 一致有界，在两端各长 \(c/m\) 的短段有 \(|E_m|\gtrsim\sqrt m\)，其余区间 \(|g'|\lesssim m\)，每个 \(|g|<c_1\) 分支内 \(|g'|\gtrsim m\)，各含一个原根 \(\theta_i\)，根距至少 \(c_2/m\)。取足够小的固定 \(c,c_1>0\)。对每个方位角将 \(g\) 换成 \(\sqrt s P\)，由 (6) 在中间区间的函数和角导数误差分别为 \(o(1),o(m)\)。因此零集 \(Z=\{P=0\}\) 仍是 \(m\) 条光滑图
\(\theta=\theta_i'(\varphi)\)，且
\[
 \sup_{i,\varphi}|\theta_i'(\varphi)-\theta_i|=o(1/m),\qquad
          |\partial_\varphi\theta_i'|\lesssim\sin\theta_i .
\]
后一式由 \(|\partial_\varphi P|\le s|\nabla P|\) 及根处横向导数下界。由这些估计，
\[
 \begin{split}
 |P(x)|&\gtrsim h(x)\min\{1,m\,d(x,Z)\},\\
 |P(x)-P(y)|&\lesssim h(x)\,m d(x,y)(1+m d(x,y))^{1/2}.             \tag{7}
 \end{split}
\]
第一式在小值区沿同一经线积分，在区外用振幅下界。第二式来自 \(|\nabla P|\lesssim m h\) 及 \(h(y)/h(x)\le (1+m d(x,y))^{1/2}\)。梯度界在中间区用 \(g,g'\)，端部用 \(|P_m'|\le m^2\)。沿短大圆弧积分仅多绝对常数。

记 \(Z_v=\{x:d(x,Z)<v\}\)。对 \(0<v\le c_3/m\)、\(v\le u\le2\)，
\[
   |Z_v\cap B(x,u)|\lesssim vu(1+mu),\qquad
              \int_{Z_v}|E_{m-2}|\,dS\lesssim mv .                \tag{8}
\]
这里 \(c_3>0\) 足够小，\(B\) 为球面弦帽。说明如下。记 \(s_i=\sin\theta_i\gtrsim1/m\)，在第 \(i\) 条图的 \(v\) 邻域有 \(s\asymp s_i\)。距图一点小于 \(v\) 的方位角差至多 \(C v/s_i\)，由图的斜率，整个邻域落在同经线宽 \(C v\) 内。球帽内该层方位角范围至多 \(C\min(1,u/s_i)\)，由水平投影的弦长即知。每层贡献至多 \(Cvu\)，根距使得帽内层数不超过 \(C(1+mu)\)。而整层面积至多 \(C v s_i\)，\(|E_{m-2}|\lesssim s_i^{-1/2}\)，求和即得第二式。

## 4　角帽上的算子估计

令 \(L=\lfloor\epsilon M\rfloor\)，\(0<\epsilon<1/100\) 为后定的小常数。记
\[
       \mathcal N(f)=\sup_{\zeta\in S^2} L\|f\|_{L^2(B(\zeta,1/L))},
               \qquad \omega_\zeta(x)=(1+L d(x,\zeta))^{-4}.
\]
则 \(\|f\|_2\lesssim\mathcal N(f)\)，且
\(\sup_\zeta\|\omega_\zeta f\|_2\asymp\mathcal N(f)/L\)。后一式只需用 \(O((1+Lu)^2)\) 个小帽盖半径 \(u\) 的帽，再作二倍求和。

取光滑截断 \(\chi=1\) 于 \([0,1]\)，在 \([2,\infty)\) 为零，\(0\le\chi\le1\)，置 \(D_h=\chi(\Lambda/h)\)（下标 \(h\ge1\) 表示频率尺度）。其核以及任意固定光滑二倍频带乘子 \(b(\Lambda/h)\) 的核满足对每个固定 \(j\)
\[
                     |K_h(x,y)|\le C_j h^2(1+h d(x,y))^{-j}.
                                                                    \tag{9}
\]
频带情形只需 \(b\) 支于 \([1/2,2]\)，常数由有限阶光滑范数控制。确实乘 \(1-x\cdot y\) 将乘子 \(b_l\) 换成
\(
 b_l-[l b_{l-1}+(l+1)b_{l+1}]/(2l+1)
\)，在 \(l\asymp h\) 为二阶差分加 \(O(1/h)\) 倍一阶差分，把 \(O(h^{-i})\) 的各阶差分界换成 \(O(h^{-i-2})\)。低阶常数段完全消去。重复有限次并用加法定理求和即得 (9)，小 \(h\) 可直接求和。

具有 (9) 的核即使取绝对值也在 \(\mathcal N\) 上一致有界。若 \(h<L\)，用 \(1/L\) 帽盖每个 \(1/h\) 尺度的二倍环，按一范数求和甚至给出点态 \(C\mathcal N(f)\)。若 \(h\ge L\)，将核乘 \(\omega_\zeta(x)/\omega_\zeta(y)\le(1+L d(x,y))^4\)，行列绝对积分仍一致有界，用 Schur 估计即可。

对每个帽心 \(\zeta\)，取球面多项式
\[
 a(x)=\left(\frac{\sin(L\theta'/2)}{L\sin(\theta'/2)}\right)^6,
                  \qquad \theta'=\arccos(x\cdot\zeta).
\]
次数 \(3(L-1)\)，帽内 \(a\gtrsim1\)，且 \(|a|+L^{-1}|\nabla a|\lesssim\omega_\zeta\)，由正弦商或等比级数直接求导。特别
\[
 |a(x)-a(y)|\lesssim \min(1,Ld(x,y))
                            [\omega_\zeta(x)+\omega_\zeta(y)] .
\]
用 (9) 吸收 \(1+h d\) 的因子，对前一权用局部界，对后一权用全局二范数界，得
\[
 \|[a,K_h]f\|_2\lesssim
                      \min(1,L/h)\,\mathcal N(f)/L .                \tag{10}
\]
这里同一字母表示核和积分算子，\([a,K]=aK-Ka\)。

令 \(S_1=(1+\Lambda/M)^{1/2}\)。若 \(b(x)\) 在 \([0,\infty)\) 光滑，且在 \(x\ge1\) 为常数加一个各阶导数满足 \(O_j(x^{-1/2-j})\) 的函数，则 \(b(\Lambda/M)\) 保持 \(\mathcal N\) 有界，且
\[
 \|[a,b(\Lambda/M)] f\|_2+\|[a,S_1] f\|_2
                \lesssim \sqrt{\epsilon}\,\mathcal N(f)/L .        \tag{11}
\]
为此减去无穷远处的常数，再以 \(\chi(x)\) 减掉余下的零点值，所减项单独用 (9)–(10)。余项按正角阶 \(l\asymp h,\ h=1,2,4,\ldots\) 光滑二倍分解。在 \(l/h\) 尺度的光滑范数，小于 \(M\) 的块为 \(O(h/M)\)，大于 \(M\) 的块为 \(O((h/M)^{-1/2})\)，求和给有界性。对 \(S_1\) 只减去一，低块相同，高块为 \(O((h/M)^{1/2})\)。乘 (10) 的因子后，两种和都至多 \(C\epsilon(1+|\log\epsilon|)\)。这里只对光滑函数使用 \(S_1\)，不主张它自身在 \(\mathcal N\) 上有界。

最后有局部二次型界
\[
 \left|\langle a^2 f,\Lambda f\rangle-
                    \langle af,\Lambda(af)\rangle\right|
                     \lesssim L\big(\mathcal N(f)/L\big)^2 .        \tag{12}
\]
事实上对球面 Poisson 算子 \(r_0^\Lambda\) 用
\((1-r_0^\Lambda)/(1-r_0)\to\Lambda\)，\(r_0\uparrow1\)。由核
\((1-r_0^2)/(4\pi|r_0 x-y|^3)\) 及对称化，左侧至多
\[
 C\iint |f(x)f(y)|\,|a(x)-a(y)|^2 d(x,y)^{-3}\,dS_x\,dS_y .
\]
用上面的差值界，按对称性只留 \(\omega_\zeta(x)^2\)。余下正核 \(\min(1,Ld)^2/d^3\) 在 \(\mathcal N\) 上的算子界至多 \(CL\)，因弦距 \(\asymp 1/h\) 的二倍环上是 (9) 型上界乘 \(C h\min(1,L/h)^2\)，对此求和即可。用两次加权二范数得 (12)。Poisson 核公式亦由 Legendre 生成函数求导给出。

## 5　实荷矩给出的集中与低频排除

置 \(B=\lfloor M/8\rfloor\)。以下取 \(m\) 充分大使 \(B\gg m\)，即 \(B/m\to\infty\)。第一组矩可用于次数 \(2B+2m\le K\)。设 \(\widetilde P=\Pi_{\le2m}P\)，对每个 \(x\) 用权
\[
                     D_B(x,y)\big(2P(x)-\widetilde P(y)\big)
\]
检验 (3)。它是 \(y\) 的实球面多项式。于是
\[
 P(x)^2 D_BU(x)=\int D_B(x,y)
       \big[(P(x)-P(y))^2+P(y)(\widetilde P(y)-P(y))\big]U(y)\,dS_y.
                                                                    \tag{13}
\]
正是括号中的平方给出可积的横向衰减。由 (6)、(7)、(9)，同时结合直接的核界，有
\[
 |D_B U(x)|\lesssim
      \left[(1+B d(x,Z))^{-2}+(m/B)^2\right]\mathcal K_B |U|(x),
 \qquad \mathcal K_B(x,y)=B^2(1+B d(x,y))^{-16}.                    \tag{14}
\]
确实差值平方乘核后可提出 \(h(x)^2(m/B)^2\)，余下的 \(O((1+B d)^3)\) 损失由 (9) 吸收。尾部误差由 \(M\le m+m^2\) 及 (6) 更小。除以 (7) 的下界，再与不作除法的估计取小即得 (14)。特别 \(d(x,Z)=0\) 时只用直接估计。

这给两个不同的结论。其一，对每个固定 \(\epsilon\)，
\[
                         \mathcal N(U)\gtrsim_\epsilon \lambda .   \tag{15}
\]
因为 \(\mathcal K_B |U|\le C_\epsilon\mathcal N(U)\) 逐点成立，由 \(B/L\) 有界及小帽覆盖即可。用 \(1=|\langle D_BU,E_{m-2}\rangle|\le\int |E_{m-2}|\,|D_B U|\) 及 (14)。由 (8) 在 \(1/B\) 及二倍管上求和，
\[
 \int |E_{m-2}|(1+B d(x,Z))^{-2}\,dS\lesssim m/B .
\]
超出 \(c_3/m\) 处用 \(\|E_{m-2}\|_1\lesssim1\) 即可。因此得到 (15)。

其二，任给固定小数 \(\eta>0\)，可先选 \(0<\sigma<1/32\)，再对一切固定 \(0<\epsilon\le\sigma/2\)，沿 (5) 最终有
\[
        \mathcal N(D_J U)\le\eta\mathcal N(U),\qquad
                                 J=\lfloor\sigma M\rfloor.           \tag{16}
\]
这里 \(\sigma\) 只依赖 \(\eta\)，不能使用 (15) 中依赖 \(\epsilon\) 的逐点估计。为证 (16)，取大常数 \(B_0\)，置 \(v=B_0/B\)。由 (14) 及 \(\mathcal K_B\) 的局部有界性，
\[
       \mathcal N(\mathbf1_{S^2\setminus Z_v}D_B U)
                       \lesssim (B_0^{-2}+(m/B)^2)\mathcal N(U).
\]
因 \(2J\le B\)，\(D_J U=D_JD_B U\)。在管内用
\[
          \mathcal N(D_J\mathbf1_{Z_v} f)
                   \lesssim \sqrt{Jv}\,\mathcal N(f)
             \qquad(v\le1/J,\quad v\le c_3/m,\quad J\ge m).         \tag{17}
\]
确实，将算子核乘 \(\omega_\zeta(x)/\omega_\zeta(y)\) 后，绝对列积分由 \(L\le J\) 和 (9) 有界，绝对行积分用 (8) 在 \(1/J\) 及二倍帽上求和得 \(O(Jv)\)。用 Schur 和加权范数等价即得 (17)。故 (16) 左侧至多
\(C(B_0^{-2}+(m/B)^2+\sqrt{JB_0/B})\mathcal N(U)\)，其中 \(C\) 与 \(\epsilon,\sigma,B_0\) 无关。先取 \(B_0\) 大，再取 \(\sigma\) 小，最后取晚项即证。

## 6　后两张加权矩的局部正性

记
\[
        V=S_1^{-1}X,\qquad \mu=\mathcal N(U)+\mathcal N(V).
\]
\(V\) 是在全部角阶上给内荷降半阶的结果。下列估计中的常数不依赖 \(\eta,\sigma,\epsilon\)。按 §4 对任意帽心取 \(p=a^2\)，其次数至多 \(6L\le K\)。

**全频率的乘子。** 定义
\[
 \begin{split}
 t(x)&=\pi^{-2}\int_0^2 e^{-2xz/\pi}\,dz,\qquad
 g(x)=(1+x)t(x),\qquad v(x)=e^{-2x/\pi},\\
 T'&=t(\Lambda/M),\qquad \tau'=v(\Lambda/M).
 \end{split}
\]
有 \(0<c\le g(x)\le C\) 对所有 \(x\ge0\) 成立。对 \(l\ge1,\ x=l/M\)，
\[
 \left|A_l-2R x\right|+(1+x)|T_l-t(x)|
                +(1+x)^{1/2}|\tau_l-v(x)|\le C/M .                 \tag{18}
\]
第一项见 §2。为核对其余两项的高阶一致性，在 \(0\le z\le2\) 上，由 \(j_l'/j_l=l/\rho+O(1)\) 得
\[
 \log\frac{j_l(r)}{j_l(r+z/M)}
                =-xz/\pi+O((1+x)z/M).
\]
指数函数取差时可保留 \(C e^{-c xz}\) 的因子。取 \(z=2\) 给出 \(\tau_l\) 的界。由 Wronskian，
\[
 T_l=\int_0^2
      \left(\frac{j_l(r)}{j_l(r+z/M)}\right)^2
                         \frac{dz}{(r+z/M)^2}.
\]
故其误差至多
\(C M^{-1}\int_0^2(1+(1+x)z)e^{-cxz}\,dz\lesssim[M(1+x)]^{-1}\)。
这里没有把[上轮 (17)](round-147-model.md) 的有限带宽近似直接用在无穷尾。零阶按 \(A_0=R^2\cot(1/M)/M,\ \tau_0=-R/r\) 和 §2 的 \(T_0\) 单独处理。

**替换的代价。** 在 (3) 第二式左边把 \(A,T,\tau\) 分别换为 \(2R\Lambda/M,T',\tau'\)。替换后左侧的绝对值至多
\[
        C L^{-2}\left[\epsilon\mu^2+(1+|X_0|)\mu\right].           \tag{19}
\]
以下说明涉及内荷时为何仍有此界。由 (11)，
\[
 \|aX-S_1(aV)\|_2\lesssim\sqrt\epsilon\,\mu/L,\qquad
 \|aU\|_2+\|aV\|_2\lesssim\mu/L .
\]
若 \(f\) 满足 \(\|S_1 f\|_2\lesssim\mu/M\)，则
\[
 |\langle a^2 X,f\rangle|
 \le \|aV\|_2\|S_1(af)\|_2+
                  \|[a,S_1]V\|_2\|af\|_2\lesssim \mu^2/(LM).
\]
确实 \(\|S_1(af)\|_2\le\|a S_1 f\|_2+\|[S_1,a]f\|_2\)，在 (11) 中用 \(\mathcal N(f)\le L\|f\|_2\) 即可。由 (18)，去掉常数阶后 \((T-T')X,(\tau-\tau')U\) 均满足这一条件，因 \(X=S_1V\)。而 \((A-2R\Lambda/M)U,(\tau-\tau')X\) 的正阶部分只需普通二范数，亦至多 \(C\mu/M\)。这些误差均可并入 (19) 第一项。

常数阶所需配对满足
\[
           |\langle a^2,X\rangle|+|\langle a^2,U\rangle|
                          \lesssim\mu/L^2 .
\]
对前者将 \(aX\) 写成 \(S_1(aV)+[a,S_1]V\)，再用
\(\|S_1 a\|_2\lesssim\|a\|_2\lesssim1/L\)，因为 \(a\) 的次数不超过 \(3L\)。零阶的替换系数一致有界，\(U_0=O(1/H)\)，且 \(\|b^0\|_\infty\lesssim1\) 由阶乘尾得出。这就证明 (19)。

**对称化。** 有
\[
 \begin{split}
 \langle a^2X,T'X\rangle
     &=\langle aV,g(\Lambda/M)(aV)\rangle
                                  +O(\sqrt\epsilon\,\mu^2/L^2),\\
 \langle a^2U,\tau'X\rangle-\langle a^2X,\tau'U\rangle
     &=O(\sqrt\epsilon\,\mu^2/L^2).
 \end{split}                                                       \tag{20}
\]
事实上 \(T'S_1,g(\Lambda/M),\tau',\tau'S_1\) 都满足 (11) 的有界符号条件，尤其 \(g(x)\) 在无穷远为常数加 \(O(1/x)\)，各导数有相应衰减。对首式先用
\[
 \langle aX,a T'S_1 V\rangle
   =\langle aV,S_1 a T'S_1 V\rangle+
                  \langle [a,S_1]V,a T'S_1 V\rangle .
\]
第二项由 (11) 和 \(\mathcal N(T'S_1 V)\lesssim\mu\) 得到所需误差。第一项先交换 \(S_1,a\)，再交换 \(a,g(\Lambda/M)\)，即得结论。混合式的第一项把 \(a\tau'S_1 V\) 改为 \(\tau'S_1(aV)\)，第二项同上先把 \(S_1\) 移给 \(a\tau'U\)，再用
\(S_1 a\tau'-S_1\tau'a=[S_1,a]\tau'+[a,S_1\tau']\)，各次只损同样误差。留下的配对恰好相消。

由 (12)、(19)、(20) 及 \(g\) 的严格正下界，得到对每个帽心的一致界
\[
 \frac1M\langle aU,\Lambda(aU)\rangle+\|aV\|_2^2
   \ \lesssim\ L^{-2}\left[\sqrt\epsilon\,\mu^2+
                                      (1+|X_0|)\mu\right].         \tag{21}
\]
这里没有要求 \(\|X\|_2\lesssim\mu\)，事实上该估计不能由定义得到。

## 7　闭合估计及范围

由 (16) 及 (10)，
\[
 \|D_J(aU)\|_2\le \|a D_J U\|_2+\|[D_J,a]U\|_2
           \lesssim (\eta+\epsilon/\sigma)\mu/L.
\]
\(D_J\) 保留全部 \(l\le J\) 的系数，故
\[
 \|aU\|_2^2\le \|D_J(aU)\|_2^2+J^{-1}\langle aU,\Lambda(aU)\rangle.
\]
对 \(U,V\) 分别利用帽内 \(a\gtrsim1\) 取上确界，代入 (21) 给
\[
 \mu^2\le C\left[(\eta+\epsilon/\sigma)^2+
                      \sqrt\epsilon/\sigma\right]\mu^2
                  + C\sigma^{-1}(1+|X_0|)\mu .                     \tag{22}
\]
先选 \(\eta\) 足够小，再按 (16) 选 \(\sigma\)，最后选 \(\epsilon>0\) 足够小，使首项系数小于一半。这些选择在 (5) 的序列上均为固定值。于是 \(\mathcal N(U)\le\mu\lesssim_\sigma1+|X_0|\)，与 (15)、(5) 矛盾，证毕。

这段证明只用 (3)。若将球距与测试阶数分开，(15) 的逐点估计损失带宽比例，不能由此直接推出同一结论。

## 8　球距独立变化时再用外球虚荷

**加强。** 改取
\[
                 m\le M\le m+K,\quad K\ge m,\qquad
                \beta=M/m,\quad \kappa=K/m .
\]
\(r,R,H\) 仍用 \(M\) 确定。保留 §1 的低阶和全部权条件。在下列任一范围，
\[
 \begin{array}{ll}
  K^4\le m^6 M &\text{允许任意方位},\\
  K^4\le m^7 M &\text{只要求 }\Pi_m U\in\mathbb R E_m
 \end{array}
\]
有
\[
       |X_0|\gtrsim \kappa^2/\beta,\qquad
               N\ge \|S\|_{\rm TV}\gtrsim mH\kappa^2 .               \tag{23}
\]
例如 \(M=m\) 的原间距，第一范围达 \(K=m^{7/4}\)，第二范围达 \(K=m^2\)。\(M=m+K\) 时第一范围含 §1，第二范围达 \(m^{7/3}\)。证明的新增步骤是只在接近实荷零圈处检验外壁虚荷的配对，同时利用透过两球的高频衰减。

### 8.1　两种尺度

反设沿某列 \(|X_0|=o(\kappa^2/\beta)\)。由 (4) 将 \(\lambda\) 换成 \(\beta\)，必有 \(\kappa\to\infty\)，且
\[
                         \|U\|_+=o(\kappa^2/\sqrt\beta).
\]
第一范围给 \(\|U\|_+=o(m^{3/2})\)，(6)–(8) 照用。第二范围给 \(\|U\|_+=o(m^2)\)，归一化实荷第 \(m\) 阶投影为 \(P_m^{\rm coeff} E_m\)，其中
\(|P_m^{\rm coeff}-1|\lesssim m^{-2}\|U\|_+=o(1)\)。将 \(P\) 全体除以此常数后重用 (6)，因高于 \(m\) 的部分中 \(HD_l^0/|q_m|\) 从 \(O(m^{-4})\) 开始，故 (6) 左侧至多
\(C m^{-1/2}+C m^{-7/2}\|U\|_+=o(1)\)。此处及以下 \(P\) 均指相应归一化后的函数。两个范围都保证 \(M,K\) 至多为 \(m\) 的固定幂。

将 §§4–7 的三个频率取为
\[
 B=\lfloor K/8\rfloor,\qquad J=\lfloor\sigma K\rfloor,\qquad
 L=\lfloor\epsilon M\rfloor,\qquad
                 0<\epsilon<\sigma/8,\quad 0<\sigma<1/32.
\]
现在 \(B/L\) 可能无界。仍有 \(2B+2m\le K,\ L\le J,\ 2J\le B,\ B/m\to\infty\)。(13)–(14) 沿用，因在那里只用实荷估计及 \(B\) 的多项式上界。**不用 (15)**，(16) 的证明只需 \(m/B\to0\) 和 \(L\le J\)，不需 \(B/L\) 有界。§6 未用 \(K\) 与 \(M\) 的可比性，只用 \(6L\le K\)。§7 的吸收估计使用 \(M/J\lesssim 1/\sigma\)，仍成立。故先选 \(\sigma\)、再选 \(\epsilon\) 充分小有
\[
                        \mu\lesssim_\sigma 1+|X_0|.                 \tag{24}
\]
后面还将要求 \(\sigma\) 及 \(\epsilon/\sigma\) 分别充分小。可以先把 (16) 的目标 \(\eta\) 减小，按其证明选足够小的 \(\sigma\)，最后减小 \(\epsilon\)。这些常数不随 \(K/M\) 变化。

### 8.2　一张覆盖零圈的多项式权

取固定 \(\nu=3/4\)，令 \(w(x)=(1+L d(x,Z))^{-\nu}\)。用 §4 中 \(a\) 的同一正弦商六次幂核，归一化到绝对行积分为一，对 \(w\) 卷积得球面多项式 \(a_Z\)，以下记作 \(a\)。它的次数至多 \(3L\)，并满足
\[
 \begin{split}
 a\asymp w,\qquad |\nabla a|\lesssim Lw,\qquad
 \frac{a(x)}{a(y)}\lesssim (1+Ld(x,y))^\nu,\qquad
                  \|a\|_2\lesssim\sqrt{m/L}.
 \end{split}                                                        \tag{25}
\]
确实核在半径 \(1/L\) 内有固定正质量，及上界
\(CL^2(1+Ld)^{-6}\)，导数界另乘因子 \(CL\)。用
\(w(x)/w(y)\le(1+Ld(x,y))^\nu\) 积分得前三式。末式用 (8) 及 \(2\nu>1\)，若 \(L<m\) 直接用有界性。另有
\[
             |a(x)-a(y)|^2
       \lesssim a(x)a(y)\min(1,Ld(x,y))^2(1+Ld(x,y))^\nu .          \tag{26}
\]
近处由梯度和局部可比，远处由两向比值即得。与 (12) 相同的 Poisson 公式给
\[
     |\langle a^2 U,\Lambda U\rangle-
             \langle aU,\Lambda(aU)\rangle|\lesssim L\|aU\|_2^2,    \tag{27}
\]
因 (26) 中乘 \(a(x)a(y)\) 的因子再乘 \(d^{-3}\)，绝对行列积分至多 \(CL\)，此处用 \(\nu<1\)。

在范数 \(\|af\|_2\) 上 (9) 的核对 \(h\ge L\) 一致有界，由 (25) 和 Schur 得到。特别，按 (16)–(17) 的同一内外分割，直接把核乘 \(a(x)/a(y)\)，有
\[
  \|aD_J U\|_2\le C\big(B_0^{-2}+(m/B)^2+\sqrt{JB_0/B}\big)\|aU\|_2 .
\]
又由 (25)、(9) 得
\(\|[D_J,a]U\|_2\lesssim (L/J)\|aU\|_2\)，因为
\(|a(x)/a(y)-1|\lesssim\min(1,Ld)(1+Ld)^\nu\)。
故可按 §8.1 的顺序使 \(\|D_J(aU)\|_2\le \|aU\|_2/2\)。于是
\[
              \langle aU,\Lambda(aU)\rangle
                                \ge (3J/4)\|aU\|_2^2 .
\]
由 (27) 和 \(L/J\lesssim\epsilon/\sigma\) 足够小，得到
\[
         \langle a^2 U, A U\rangle
            \ge c_\sigma(K/M)\|aU\|_2^2-C|U_0|\|aU\|_2.             \tag{28}
\]
为核对低阶，\(A-2R\Lambda/M\) 的正阶部分二范数界为 \(C/M\)。因 \(\inf a\gtrsim(1+L)^{-\nu}\)，这部分配对误差至多
\(C(1+L)^\nu M^{-1}\|aU\|_2^2=o(\|aU\|_2^2)\)。零阶系数有界，给最后一项。

另一方面由 \(1=|\langle D_B U,E_{m-2}\rangle|\) 及 (14)，
\[
                   \|aU\|_2\gtrsim\sqrt{B/m}\gtrsim\sqrt\kappa .   \tag{29}
\]
细节是 \(\|a\mathcal K_B |U|\|_2\lesssim\|aU\|_2\)，而置
\(D(x)=(1+B d(x,Z))^{-2}+(m/B)^2\)，有
\[
             \|D E_{m-2}/a\|_2\lesssim\sqrt{m/B}.
\]
事实上 (8) 的第二式也适用于 \(|E_{m-2}|^2\)，因第 \(i\) 层面积至多 \(Cvs_i\)，平方至多 \(C/s_i\)。故第一项平方积分用 \(L\le B\) 和 \(4-2\nu>1\) 作二倍管求和即得。对于常余项，须用 \(d(x,Z)\lesssim1/m\) 全域成立。这由原根的距离上界和 (6) 得到。原根间距及端部空隙至多 \(\pi/(m+1/2)\)，因 \(g\) 的方程系数为 \((m+1/2)^2+1/(4\sin^2\theta)\)，在任一无根开区间内与频率 \(m+1/2\) 的正弦函数在长为其半周期的区间上比较即知。也可在长度恰为该半周期的内闭段，取 \(g>0\)，两方程相乘作差积分，边界项 \((m+1/2)(g_{\rm left}+g_{\rm right})>0\) 与负的积分项矛盾。因此 \((m/B)^2/a\lesssim (m/B)^2(1+L/m)^\nu\lesssim\sqrt{m/B}\)。同一计算不带 \(E_{m-2}\) 给
\[
                           \|D\|_2\lesssim\sqrt{m/B}.               \tag{30}
\]

### 8.3　外球的单独检验

记 \(Y=\tau X=\tau S_1 V\)，用上述的 \(D_B\) 把 \(U\) 截开。需要
\[
      \|Y\|_\infty\lesssim_\epsilon\mu,\qquad
      \|(1-D_{B/8})Y\|_\infty\lesssim_\epsilon
                                    (1+B/M)^{-2}\mu .              \tag{31}
\]
为此先用 \(\tau'S_1\) 的光滑符号 \(\sqrt{1+x}\,e^{-2x/\pi}\)。§4 的二倍分解中，尺度 \(h\) 的 (9) 型核作用于 \(V\) 后逐点至多 \(C(1+h/L)\mathcal N(V)\)。这是 \(h<L\) 时的小帽覆盖及 \(h\ge L\) 时由局部二范数和核的 Cauchy 不等式。减去零点值乘 \(\chi(x)\) 后，低块光滑范数为 \(O(h/M)\)，高块以 \(h/M\) 的任意次负幂衰减。求和得第一界。若再乘 \(1-D_{B/8}\)，只留下 \(h\gtrsim B\) 的块，在过渡区按 \(l/h\) 的导数界一致。\(B\lesssim M\) 时也可用第一界和截断的绝对行积分界，得到第二式。对真乘子和近似的差，正阶系数由 (18) 证明中的对数积分估计至多
\(C M^{-1}e^{-c l/M}\)（已计入 \(S_1\)）。由加法定理及 Cauchy，对 \(l\ge h\ge1\) 的这段，其二范数升一致范数的代价至多
\[
 C\left[\sum_{l\ge h}(2l+1)M^{-2} e^{-2c l/M}\right]^{1/2}
                                    \lesssim e^{-c' h/M}.
\]
这也控制带截断的差。零阶的例外有界，并被高通消去，故 (31) 成立。

低频配对由 (14)、(30)、(31) 直接给
\[
       |\langle D_B U,a^2Y\rangle|
             \lesssim_\epsilon\|aU\|_2\,\mu\,\sqrt{m/B}.
\]
确实只需用 \(\|a\mathcal K_B|U|\|_2\lesssim\|aU\|_2\) 和 \(\|DaY\|_2\lesssim\|D\|_2\|Y\|_\infty\)。在另一部分，\(a^2D_{B/8}Y\) 的次数至多 \(6L+B/4\le B\)，这里事先取 \(\epsilon\) 足够小。于是
\[
 \begin{split}
 |\langle (1-D_B)U,a^2 Y\rangle|
  &=|\langle (1-D_B)U,a^2(1-D_{B/8})Y\rangle|\\
  &\lesssim_\epsilon \|aU\|_2\,\sqrt{m/L}\,
                                  (1+B/M)^{-2}\mu\\
  &\lesssim_\epsilon \|aU\|_2\,\sqrt{m/B}\,\mu .
 \end{split}
\]
用到 \(\|a(1-D_B)U\|_2\lesssim\|aU\|_2\) 和 (25)。这一步将透射项的影响限于 \(1/K\) 尺度。直接用 \(\|Y\|_\infty\) 去配整个 \(U\) 会损失 \(B/M\) 的平方根。

最后对外球虚部矩单独取 \(p=a^2\)，
\[
       \langle a^2 U, A U\rangle
              =\langle a^2 U,b^0/(MH)-Y\rangle .
\]
代入 (28)–(31) 及 \(U_0=O(1/H)\)，除以 \(\|aU\|_2\) 得
\[
       (K/M)\sqrt{K/m}
                  \lesssim_{\epsilon,\sigma} H^{-1}
                                      +\sqrt{m/K}\,\mu .
\]
由 (24) 且 \(H\) 快于任意固定幂增长，必有
\(1+|X_0|\gtrsim (K/M)(K/m)=\kappa^2/\beta\)。右侧趋无穷，矛盾，故 (23) 成立。

### 8.4　另给实荷下界

若 \(\Pi_m U\in\mathbb R E_m\)，并已知 \(n\ge c_*|q_m|\)（固定 \(c_*>0\)），则 (23) 还可放宽到 \(K^4\le m^{10} M\)，常数可依赖 \(c_*\)。此时 §8.1 的反设给 \(\|U\|_+=o(m^{7/2})\)。在重新归一之前，\(\Pi_{>m}P\) 及其梯度除以 \(m\) 的一致范数之和仍是 \(o(1)\)，由 §8.1 的高阶估计即知。因为实荷只在外球，且 \(R\) 属于固定正紧区间，
\[
       c_*\le n/|q_m|\le C|P_m^{\rm coeff}|+o(1).
\]
这里对 \(E_m\) 用一致三范数界（由 \(\sqrt{\sin\theta}|E_m|\lesssim1\)），对余项用一致范数界，均由 Hölder 控制绝对牛顿势。故第 \(m\) 阶系数即使不再趋于一，绝对值仍有正下界。除以该系数后 (6)–(8) 照旧，后文未用其他关于 \(\|U\|_+\) 的上界。这将 \(M=m+K\) 时的次数范围增至 \(m^{10/3}\)，\(M=m\) 时增至 \(m^{11/4}\)。

## 9　边界

上界构造仍只取 \(M=m+K\)。§8 没有给其他固定间距同样代价的可达性，也未证明某个间距选择最优。若 \(K\) 超出所列范围，反设下实荷的零圈可能不再是小扰动，(6) 的一阶控制没有保证。各结论均固定了低阶外迹及球内实部，且只涉及两张同心球面源。原题真实声软边界要求逐点零迹，上轮实现等量级的模型两壁虚迹均非零。本稿没有构造原题反例，也没有借此排除任意光滑双壁同测。
