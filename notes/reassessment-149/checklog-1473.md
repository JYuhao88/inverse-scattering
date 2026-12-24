# 第 1473 轮　连通真壁对数模的最优性　用单束真行波照射一列解析尖端

[对数模](logwall-1473.md) · [压力端点](endpoint-1473.md) · [梯度积分](relax-1473.md) · [低频 DtN](helm-1472.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**独立纸笔复核及最优性候选。** 对数模稿的 \(1/\sqrt{\log(1/r)}\) 在原题真实单束、连通光滑件、固定非零波数下恰好可达。反例是对更好统一连续模的反例，未给同测异对。以下还给出 \(3/2\le p<2\) 的整段最优对数幂，及 \(p=2\) 时最优的根号对数指数常数。

## 一　上界复核及推广

固定包围球、直径正下界、波数正紧带及整壁 \(P_p=\int_{\partial D}|q|^p\) 的统一上界，入射为模一平面波。令 \(t=\log(1/r)\) 充分大，\(M(r)\) 记任意固定观察球中距离不超过 r 的两点间补零总场差的上确界。则
\[
 \begin{array}{rll}
 3/2\le p<2:& M(r)\le C t^{-\beta},&
               \displaystyle \beta=\frac{p-1}{2(2-p)},\\[3pt]
 p=2:& M(r)\le C t^A \exp(-\sqrt{t/2}) &
                       \text{对某个固定 }A.
 \end{array}                                                         \tag{1}
\]
常数允许依赖上述固定界及 p。后文的真件列在某组固定界下，第一行有反向常数倍，第二行可达 \(c_\gamma t^{-\gamma}\exp(-\sqrt{t/2})\)，任给 \(\gamma>0\)。未定第二行的最佳多项式因子。

先核对对数模稿。纬圈均值一阶导的积分核在北极附近的平方除以概率权为 \(2/\theta+O(\theta)\)，故角梯度项系数二正确。补零后场模平方与一阶导均在壁上为零，径向平均 \(m=\overline{|U|^2}\) 的方程没有壁测度。对 \(s=C_0+2\log E+t,\ \delta=e^{-s}s^{-12}\)，误差矩中 \(s^{-19}\) 来自 \((s^{1-24/5})^5\)，指数因子 \(e^{-2s_0/5} E^{4/5}\) 有界。对偶 \(w=s+A\log s\) 满足
\[
        (w m'-(w+w')m)'=w(m''-m')-(w'+w'')m ,
\]
故从左端积分得下界，再用 \(m'\le C e^{-2t}\) 得 m 的上界，符号及方向成立。这也保留该稿对可变 E 的依赖。

以下其余 p 固定，只需定预算。记 \(H=\|U\|_{L^2(B_{R+3})}\)，由模的正测度截断 \(\int |q|\le C H\)；分开 \(|q|\le1\) 和大值，用端点稿有 \(H\le C(1+(P_p+H)^{2/3})\)，故 H 有界。由[梯度稿第二节](relax-1473.md)取 \(s=p-1\)，有局部统一 \(W^{1,p+1}\) 界；在 \(1/2\le s\le1\) 均只需 \(\Delta g^s\ge-Cg^s\)，由 \(2-s\le3/2\) 直接成立。照对数模稿以固定尺度归一，每个实相 u 有 \(|u|\le1\)。

若 \(p<2\)，写 \(B(t)=\overline{|\nabla_\omega u|^{p+1}}\)，则
\(\int_0^\infty e^{-(2-p)t}B(t)dt\le C\)。球面一点零的 Morrey 指数是 \((p-1)/(p+1)\)。置 \(s=t+C_0,\ \lambda=2\beta,\ \delta=e^{-s/\lambda}s^{-N}\)，用同样角估计并除以角能量系数得
\[
 m''-m'\ge\left(\frac{\lambda}{s}-\frac{C\log s}{s^2}\right)m
   -C\left(e^{-2t}
         +s^{-2N(p-1)/(p+1)}
           (e^{-(2-p)t} B(t))^{2/(p+1)}\right)
\]
（这里 m 为该实相的均方）。取 N 足够大，误差乘 \(s^\lambda\) 可积。令 \(w=s^\lambda\exp(C_1\log s/s)\)，其对数导数为 \(\lambda/s+C_1(1-\log s)/s^2\)。先取 \(C_1\) 大，再取 \(C_0\) 大，故 \(w'+w''\) 至多为 m 系数乘 w。沿用同一对偶积分得 \(m\le C s^{-\lambda}\)。

## 二　平方压力时的额外权

以下 \(p=2\)。把梯度稿第二节的第二次分部中 \(u^2\) 换成 \(\Psi(|u|)\)，其中
\[
     \ell(y)=1+\log(1/y),\qquad \Psi(y)=y/\ell(y),\qquad 0<y\le1 .
\]
\(\Psi(0)=\Psi'(0)=0,\ \Psi''(y)\ge1/(y\ell(y)^2)\)。以 \(g=(1+|\nabla u|^2)^{1/2}\)，该稿第一次分部给 \(\int\chi |u|(\Delta g)_+\le C\)，故对 \(\Psi\) 也成立。先在零附近平滑截去 \(\Psi''\) 再从零积分两次，则函数及导数仍分别由 y 和二控制。第二次分部的低阶项只需 \(\int(g+g|\nabla u|)\le C\)，逐级放开截断得
\[
         \int_{\{u\ne0\}}\chi\frac{|\nabla u|^3}{|u|\ell(|u|)^2}\le C .
\]
因此 \(Q(|u|)\) 有统一局部 \(W^{1,3}\) 界，\(Q(y)=\int_0^y(s\ell(s)^2)^{-1/3}ds\)，用截短导数后弱极限即可。又 \(Q(y)\ge c y^{2/3}\ell(y)^{-2/3}\)，只需积后半段。

令 \(B(t)=\overline{|\nabla_\omega Q(|u|)|^3}\)，球坐标给 \(\int_0^\infty B(t)dt\le C\)。写 \(s=t+C_0,\ v=\sqrt{2s},\ \delta=e^{-v}\)。在角距 \(\delta\) 的纬圈上，\(Q(|u|)\le C\delta^{1/3}B^{1/3}\)。按 \(|u|\le e^{-v}\) 与否，得
\[
       |u|^2\le C(e^{-2v}+s e^{-v} B).
\]
将对数模稿 (3) 的 Young 参数取 v，角梯度系数至多 \(2v+C\)。于是
\[
       m''-m'\ge(1/v-C/s)m-C(e^{-2t}+e^{-2v}+s e^{-v} B).
\]
取 \(w=e^v s^{-A_0}\)，则 \(w'/w=1/v-A_0/s,\ w''/w=1/(2s)+O_{A_0}(s^{-3/2})\)。取 \(A_0>C+2\)，再放大 \(C_0\)，误差乘 w 可积，故 \(m\le C s^{A_0}e^{-v}\)。

两种情形均由四维次平均得同阶的平方上界。为不损失第二行的指数常数，两点距不超过 r 且其中一点离材料不到 \(re^{\sqrt t}\) 时，用半径 \(2re^{\sqrt t}\) 的近壁估计，因 \(\sqrt{t-\sqrt t-O(1)}\ge\sqrt t-C\)。其余用内梯度界得 \(O(e^{-\sqrt t})\)。取实虚两列即得 (1)。

## 三　解析壁的线势构造

取任一固定单位轴 e，记 \(z=x\cdot e,\ \rho=|x-ze|\)。取充分小 \(b>0\)，写 \(T_s=\log(1/s)\)。定义正密度
\[
 \lambda(s)=
 \begin{cases}
  C_* T_s^{-1-\beta},&p<2,\\
  C_* T_s^{-1/2-\gamma}\exp(-\sqrt{T_s/2}),&p=2 ,
 \end{cases}
 \qquad 0<s\le b,\qquad
 \int_0^b \lambda(s)\frac{ds}{s}=1 ,
\]
\(\gamma>0\) 固定，最后的等式选定 \(C_*>0\)。b 足够小时
\(0<s\lambda'(s)\le\lambda(s)/2\)。令
\[
 V(x)=\int_0^b\frac{\lambda(s)}{|x-se|}\,ds,\qquad
 D_\eta=\{V>\eta\},\qquad H_\eta=1-V/\eta,\qquad 1/2\le\eta<1 .
\]
这里线势只用来**定义壁和静态比较函数**，最终外域完全是真空。\(V(0)=1\)，正轴线段 \(0<z\le b\) 上为无穷，Fatou 给下半连续。该闭线段在材料内部，外部 V 调和并实解析。离轴 \(V_\rho<0\)，负轴上 \(V_z>0\)，\(z>b\) 的轴上 \(V_z<0\)。故水平壁是正则解析旋转球面，各垂轴截面为圆盘，材料及外域连通，直径至少 b。取 b 小后全在 \(B_{1/4}\)，因 \(\int\lambda\le b\)。在外域 \(0\le H_\eta\le1\)，真壁取零。

写 \(J(s)=\int_0^s\lambda(l)dl/l\)。负轴上有
\[
        1-V(-re)=J(r)+O(\lambda(r)).
 \tag{2}
\]
确实 \(s<r\) 的势至多 \(\lambda(r)\)，尾部替换分母的误差至多 \(r\int_r^b\lambda(s)s^{-2}ds\le2\lambda(r)\)，用对数导数界。显式地
\[
 \frac{J(r)}{2\lambda(r)}
   =
 \begin{cases}
    T_r/(2\beta),& p<2,\\
    \sqrt{2T_r}+O(1),&p=2 .
 \end{cases}                                                        \tag{3}
\]
第二行令 \(q=\sqrt{\log(1/s)}\) 后积 \(2C_*q^{-2\gamma}e^{-q/\sqrt2}\)，一次分部即可。故 \(J(r)\asymp T_r^{-\beta}\) 或 \(T_r^{-\gamma}e^{-\sqrt{T_r/2}}\)。

## 四　真正的壁压预算所需的几何估计

先证
\[
 \sup_{\eta}\int_{\partial D_\eta}|\nabla H_\eta|^p\,dS<\infty,\qquad
 \inf_{\eta,\ x\in B_1\setminus D_\eta}|\nabla H_\eta(x)|>0 .          \tag{4}
\]
远离原点，在 \(\{V\le1\}\cap\bar B_1\) 上由紧性避开其余线段，无临界点，有限张隐函数图控制各水平面的面积。

当 \(0<z\ll b,\ 0<\rho<z/2\) 时一致有
\[
 V=1-J(z)+2\lambda(z)\log(z/\rho)+O(\lambda(z)),\qquad
       c\lambda(z)/\rho\le -V_\rho\le|\nabla V|\le C\lambda(z)/\rho.
 \tag{5}
\]
将积分拆在 \(z/2,2z\)。首段势 \(O(\lambda(z))\)，尾段改核为 \(1/s\) 的误差同 (2)。中段减去 \(\lambda(z)\) 后，密度差至多 \(C\lambda(z)|s-z|/z\)，所余常密度积分给对数项。梯度上界只需积 \(\lambda(s)/|x-se|^2\)，下界对 \(-V_\rho\) 只积 \(z\le s\le z+\rho\)。这也给梯度离零。

在该区的壁上由 \(V=\eta\le1\) 得
\[
 \rho\ge c z\exp[-J(z)/(2\lambda(z))]\ \ge\
 \begin{cases}
    c' z^{1+1/(2\beta)},&p<2,\\
    c' z e^{-\sqrt{2T_z}},&p=2.
 \end{cases}
\]
按 z 表示时面积元为 \(2\pi\rho |\nabla V|/|V_\rho|\,dz\)。故该区 (4) 的压力积分至多常数乘 \(\int \lambda(z)^p\rho^{1-p}dz\)。当 \(p<2\) 时 \((1+1/(2\beta))(p-1)=1\)，故只须积 \(z^{-1}T_z^{-p(1+\beta)}\)；当 \(p=2\) 时两个根号指数恰相消，只须积 \(z^{-1}T_z^{-1-2\gamma}\)。均可积。特别 \(p=3/2\) 时 \(\rho\ge c z^2\)，所积为 \(z^{-1}T_z^{-9/4}\)。

余下尖端区域 \(z\le0\) 或 \(\rho\ge z/2\)，令 \(r=|x|\ll b\)，有 \(|x-se|\asymp r+s\)。因此
\[
     |\nabla V|\asymp \lambda(r)/r,\qquad
                   -V_\rho\ge c\rho\,\lambda(r)/r^2.
\]
下界在 \(r\le s\le2r\) 取径向横导，负轴附近另取正的 z 导；上界同 (2)。面积元至多 \(Cr\,dz\)，压力积分由 \(\int r^{1-p}\lambda(r)^p dz\) 控制。\(p<2\) 时用 \(r\ge|z|\) 即可，\(p=2\) 时 \(\lambda(r)^2/r\) 随 r 非增，故用 \(\int_0^b\lambda(s)^2ds/s<\infty\)。梯度下界亦成立，证毕。

## 五　固定一束真的行波，不用零频场代替

先在本尺度取小而固定的正波数 \(\kappa\)，任意固定入射方向 d，记总场为 \(U_{\eta,\kappa}\)。主张在 \(B_1\setminus\bar D_\eta\) 有
\[
                  |U_{\eta,\kappa}-H_\eta|\le C\kappa H_\eta         \tag{6}
\]
且 C 不依赖 \(\eta\)。只在第一步用固定外球截断，第二步直接作点态比较。

在 \(B_2\) 上内件补零，取球面出射 DtN \(\Lambda_\kappa\)。零频型
\(\int|\nabla v|^2-\langle\Lambda_0 v,\bar v\rangle\)
一致控制一阶范数，因为 \(-\Lambda_0\) 的各次特征值为 \((l+1)/2\)，体内二范数由梯度与外球面二范数控制，这个不等式直接用于补零函数。由[平帽稿第一节](helm-1472.md)的球谐公式 \(\|\Lambda_\kappa-\Lambda_0\|_{H^{1/2}\to H^{-1/2}}\le C\kappa\)。外球右端
\((\partial_n-\Lambda_\kappa)e^{i\kappa d\cdot x}\)
与零频右端之差亦为 \(O(\kappa)\)。零频解就是 \(H_\eta\)，因其与一之差在无穷远衰减。故零频解能量一致有界且差场 Z 的一阶范数 \(O(\kappa)\)。在 \(\partial B_1\) 附近由
\((-\Delta-\kappa^2)Z=\kappa^2 H_\eta\)
的内估计得 \(|Z|\le C\kappa\)。

现在 \(H_\eta\) 在 \(\partial B_1\) 一致离零，且在 \(B_1\) 的流体中
\[
 (-\Delta-\kappa^2)[H_\eta(2-H_\eta)]
       =2|\nabla H_\eta|^2-\kappa^2 H_\eta(2-H_\eta)\ge c>0
\]
由 (4)，\(\kappa\) 取充分小。将 Z 任一实投影与 \(C\kappa H_\eta(2-H_\eta)\) 比较，用包含球的正首根余量即可，得到 (6)。逐件沿真壁法线取商，得
\[
      |\partial_\nu U_{\eta,\kappa}|
                  \le(1+C\kappa)|\nabla H_\eta|.
\]
同一固定小 \(\kappa>0\) 也保证 \(|U_{\eta,\kappa}|\ge H_\eta/2\)。故 (4) 已给真实单束的壁压预算。

最后任给 \(r\downarrow0\)，令 \(\eta_r=1-J(r)/2\)。由 (2)(3)，\(-re\) 在流体中，\(H_{\eta_r}(-re)\ge cJ(r)\)，而 0 在材料内。两点相距 r，也可改用两点间的壁点与 \(-re\)。所以
\[
        |U_{\eta_r,\kappa}(-re)-U_{\eta_r,\kappa}(0)|\ge c'J(r).
\]
将**整列**实体和读数位置按固定倍数 \(\kappa/k\) 伸缩即为指定 \(k>0\)，同一真实入射 d，压力积分只多固定因子 \((\kappa/k)^{2-p}\)，对数内只加固定常数。这给 (1) 所称的下界。尤其 \(p=3/2\) 不存在对全部此类真件成立的 \(o((\log(1/r))^{-1/2})\) 统一连续模。每件自身仍是光滑解析壁，达到该量级用的是变化列。
