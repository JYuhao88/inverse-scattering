# 第 1385 轮　有折叠的真双环也有共形宽度上限

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1384 有号条件](c-1384.md) · [环管上界](tube-1385.md) · [1073 平面相应问题](complex-1073.md) · [992 细管](thin-992.md)

## 一　覆盖范围

固定波数一、轴向真束 \(e^{iz}\)，实子午点写 \(u=\rho+iz\)。设 F 在 \(1<|\zeta|<Q=e^{2\ell}\) 单值全纯，物理半环 \(1\le|\zeta|\le\sqrt Q\) 光滑至边、正则单叶、在右半平面，内外两圈正向包围 Jordan 盘 \(I\Subset O\)。要求
\[
               F(\zeta)\notin \bar I\cup(-\overline{I^*})
                               \quad(\sqrt Q<|\zeta|<Q) .           \tag{1}
\]
星号表示复共轭。允许辅助半环任意折叠和越轴，无须在 Q 圈取值，无须内圈向内解析。将 I、O 旋转成原题的实心环体。记 \(b=\operatorname{cap}_{\log}\bar I\) 为平面对数容量，即从单位盘外到内件外的标准共形映射的首项系数。

**定理。** 若两件同测，则有绝对常数 C 使
\[
               Q\le C(1+b)^6 .                                     \tag{2}
\]
在任意波数 k 下把 b 换成 \(kb\)。对数模数充分大时，内件截面必须有 \(b\ge c e^{\ell/3}\)，物理夹层在实验频率以下的轴对称 Dirichlet 本征值数至少 \(c b^2 e^{2\ell}\)。这排除低谱号宽环，以及任意固定截面尺度下模数无界的构造。结论独立于压力方向、重数、绕数及内件几何紧性。

## 二　不必控制辅助图的导数

取外部共形映射
\[
       \Psi(w)=c_0+b\left(w+\sum_{n\ge1}d_nw^{-n}\right),\quad |w|>1 .
\]
按单叶函数面积定理 \(\sum n|d_n|^2\le1\)，直接对半径 \(s>1\) 的像写有向面积再令 \(s\downarrow1\) 即得。故 \(|w|\ge2\) 时括号中余项至多 \(2/|w|\)，\(\bar I\subset\{|u-c_0|\le3b\}\)，后者由半径 2 圈包住内件。\(c_0\) 是内壁点的圆平均，故 \(\Re c_0>0\)，沿轴平移取 \(c_0=R>0\)。平移只改变入射的常相位。

令 \(h=\Psi^{-1}\circ F\)。它在 \(1<|\zeta|<Q\) 全纯，模大于一，绕零一周，内缘模为一。特别
\[
        \fint\log|h(se^{i\theta})|\,d\theta=\log s,\qquad
        h(\zeta)=e^{i\beta}\zeta\exp g(\zeta) .                       \tag{3}
\]
取 g 的 Laurent 常数项为零。内缘实部零给 \(g_{-n}=-\bar g_n\)。由于 \(\log|h|\) 正，在半径 \(s\) 上的各阶 Fourier 系数模至多 \(\log s\)。令 \(s\uparrow Q\)，得
\[
    |g_n|\le\frac{2\log Q}{Q^n-Q^{-n}}\quad(n>0),\qquad
    |g(\zeta)|\le C(\log Q)|\zeta|/Q\quad(1\le|\zeta|\le Q/2) .        \tag{4}
\]
以下只讨论 Q 充分大。故实外壁距 R 为 \(b\sqrt Q(1+o(1))\)，且绕 R 一周，夹层包含中心在 R、半径 \(b\sqrt Q/3\) 到 \(2b\sqrt Q/3\) 的子午圆环。

还要一个对任意折叠有效的覆盖事实。若 \(2<S\le Q\) 且 h 在 \(1<|\zeta|<S\) 遗漏值 \(w_0,\ |w_0|>1\)，则
\[
                             |w_0|\ge c S .                          \tag{5}
\]
否则取一列 \(|w_0|/S\to0\)，则 \(S\to\infty\)。在 \(0<|z|<1\) 的紧子环上，\(h(Sz)/w_0\) 最终定义且遗漏 \(0,1,\infty\)。Montel 定理和对角取列给亚纯极限或恒无穷。若不恒无穷，可选一条不经过极点的圆，圆上有统一上界，与 (3) 中对数平均趋于正无穷矛盾。若恒无穷，固定圆上模最终大于 2，绕 1 的次数等于绕零次数一。但内圈绕 1 的次数为零，中间没有取值 1，矛盾。

选 \(\alpha\in I\)，镜点 \(-\bar\alpha\) 的 h 坐标由 (1) 和物理正半径而遗漏。用 (5) 和 \(\Psi\) 展开，得
\[
                       R\ge c b Q .                                 \tag{6}
\]
有一个还需要的**整段**控制。对任意 \(\epsilon>0\) 可固定小 \(\eta>0\)，使 Q 充分大时
\[
              |F(\zeta)-R|\le\epsilon R
                   \quad(\sqrt Q\le|\zeta|\le\eta Q).                \tag{7}
\]
确实 \(H(z)=h(Qz)/w_0\) 以镜点坐标作分母，在穿孔单位盘上局部正规。由 (3)(5)，任何极限不可能恒无穷，也不可能有孤立极点，因为 \(1/H\) 无零，用 Hurwitz 即得。因此固定半径 1/2 的圆上有绝对上界。与内圈模 \(1/|w_0|\le C/Q\) 合用，对 \(H(z)/z\) 取最大模，得 \(|H(z)|\le C|z|\) 在 \(1/Q\le|z|\le1/2\) 上成立。

用 \(|w_0|\le C R/b\) 得 (7)。固定上述 \(\epsilon\) 充分小，再取 \(\eta\) 充分小。由 (4)，
\[
 |h(\zeta)|\ge Q^{1/3}\quad(\sqrt Q\le|\zeta|\le\eta Q),\qquad
 |h(\zeta)|/|\zeta|=1+o(1)\quad(1<|\zeta|\le\sqrt Q).                 \tag{8}
\]
给定任意大固定常数 K 可以使 \(1/\eta\ge K\)。将 (5) 用到 \(S=\eta Q\)，取充分小固定 \(\delta>0\)，则有某个 \(\zeta_1\) 满足
\[
       F(\zeta_1)=R+\delta b Q,\qquad \sqrt Q<|\zeta_1|<\eta Q .       \tag{9}
\]
确实该点在内盘外，\(\Psi^{-1}\) 的像模为 \(\delta Q+O(1)\)，过小而不可能遗漏。物理半环由 (4) 及最大模排除。这里没有要求辅助延拓在任意大的同心圆上接近一次函数。

## 三　选体源及真零支

若同测，内件场在实外圈为零。夹层中本征函数非零，由 z 向平行板 Dirichlet 下界及实外壁尺度，有 \(b\sqrt Q\ge c\)。由 (6)，R 趋于无穷。又由 [992 细管定理](thin-992.md) 有 \(b\ge b_*>0\)，否则内件外域不可能有零点。

令 \(a=\max(1,4b)\le C_* b\)，则 \(R\ge20a\) 最终成立。按 [环管上界 §二](tube-1385.md) 截断内件散射场，在 \(r\ge3a\) 它是自由体势，轴对称源 f 支于 \(2a\le r'\le3a\)，此处用**未除以 E** 的量，故
\[
               \int |f(\rho',z')|\,d\rho' dz'\le \exp(C a^7).         \tag{10}
\]
取上节的 K 远大于 \(C_*\)，符号 \(\eta,\delta\) 随之固定。

自 \(|\zeta|=\sqrt Q\) 沿半径到 \(\zeta_1\)，考察
\[
 u=F(\zeta),\quad v=\overline{F(Q/\bar\zeta)},\quad
 \rho=(u+v)/2,\quad z=(u-v)/(2i).
\]
在起始圆 \(v=\bar u\)。全程 (7)(8) 给
\[
  20a\le |u-R|,\ |v-R|,\qquad |u-R|\le\epsilon R,\quad
                          |v-R|\le C b\sqrt Q=o(R).
\]
射线末端 u 是 (9) 的实值。对任一子午源 \(\alpha=\rho'+iz'\)，令
\[
          D=(u-\alpha)(v-\bar\alpha),\qquad B^2=4\rho\rho' .
\]
取 B 为正实起始支，有 \(|B|\asymp R,\ |\arg B|<1/10\)，且 \(0<|D/B^2|<1/100\)。取 \(\lambda=\sqrt D/B\) 从正实支连续走。其连续辐角满足
\[
                     |\arg\lambda|\le C(1+\log Q).                   \tag{11}
\]
事实上 \(u-\alpha\) 与 \(b h(\zeta)\) 的比在以 1 为心半径 \(1/2\) 的圆内，另一投影同理。两项的线性角因子互消，g 部分由 (4) 控制，B 的辐角有界。

## 四　直接估计同支三维环核

对 \(\varphi\) 积分并取 \(t=\sin(\varphi/2)\)，三维体势的子午核（已含柱体积的 \(\rho'\)）为
\[
      \frac{\rho'}{\pi B}\int_0^1
       \frac{\exp(iB\sqrt{t^2+\lambda^2})}{\sqrt{t^2+\lambda^2}}
                                  \frac{dt}{\sqrt{1-t^2}}.            \tag{12}
\]
为使路径严格可核查，从 0 沿 \(\arg\lambda\) 的射线走到模 \(2|\lambda|\)，再保持此模将连续角转回 0，最后沿实轴到 1。第一段取 \(\sqrt{t^2+\lambda^2}=\lambda\sqrt{1+(t/\lambda)^2}\)，其后取 \(t\sqrt{1+(\lambda/t)^2}\)，两支在接点相合。小圆内 \(\sqrt{1-t^2}\) 从 1 取支。此路避开 \(\pm i\lambda\)，即使反复绕圈也无歧义。起始时正是原积分线。对每个源点和每个径向参数的足够小邻域可冻结此时的线和支，移动后的线与其在避碰域同伦，端点 1 的固定可积根式无碍。紧支源和紧参数段给有限盒及局部一致控制，故可积分后沿射线全纯延拓。于是外壁上的复零恒等式延至 (9)。

现只估计末端。此时
\[
    |\sqrt D|\le C b Q^{3/4},\qquad |\Im B|\le C b\sqrt Q ,
\]
后一式因 u 实，且 \(|\Im v|\le C b\sqrt Q\)。在射线和小圆弧上，(12) 的积分模由 \(C(1+\log Q)\exp(C|\sqrt D|)\) 控制，长度和分母中的 \(|\lambda|\) 相消。

在实轴尾段上 \(\sqrt{t^2+\lambda^2}=t+O(|\lambda|^2/t)\)，故指数模至多 \(\exp(C b Q^{3/4})\)。从 \(1/2\) 到 1 可直接积分。在 \([2|\lambda|,1/2]\) 不可损失 \(\log R\)。以相位导数分部后振幅正好化成
\[
                        \frac1{iB t\sqrt{1-t^2}} .
\]
两端及导数绝对积分均由 \(C/(|B||\lambda|)\le C\) 控制，用到 \(|D|^{1/2}\ge1\)。因此 (12) 一致有界于
\[
                     C(1+\log Q)\exp(C b Q^{3/4}).
\]
相比之下，轴向入射在同一点的模为
\[
            |\exp((u-v)/2)|\ge\exp(\delta bQ/2-C b\sqrt Q).
\]
由零恒等式和 (10)，
\[
              \delta bQ/2 \le C a^7+C b Q^{3/4}
                                         +C\log(2+\log Q).
\]
取 Q 充分大并用 \(b\ge b_*\)，吸收后得 \(bQ\le C a^7\)，即 (2)。

第二节的真子午圆环可放入 \(c b^2 Q\) 个互不相交的边长 6 的开正方形。将各自第一 Dirichlet 函数除以 \(\sqrt\rho\) 后旋转，轴对称能量商变成子午上的 \(-\Delta-1/(4\rho^2)\) 能量商，均严格小于一。极小极大原理给谱号结论。

**未决。** 这里没有从任意同测对推出 (1)。即使满足 (1)，有限模数及截面尺度随模数一起增长的情形也仍须查验。证法用精确轴向行波，不能把一般 Herglotz 入射直接代入末端增长式。
