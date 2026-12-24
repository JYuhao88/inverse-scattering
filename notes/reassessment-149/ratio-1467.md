# 第 1467 轮　底压方向比的导数得到两倍共形 Hölder 指数

[开柱方向](angle-1463.md) · [特征根重数](checkfree-1465.md) · [压力核](vcheck-1465.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　局部结论

取 \(x=\theta,\ t>0\)，内端在 \(t=0\)，两实列为半密度 V，底压 \(q=(q_1,q_2)^\top=V_t(\cdot,0)\)。只用局部一阶连续性、平直底边零迹和同一方程
\[
             -\Delta V=A V,\qquad 0\le A\le C t^{-2+\delta},
                                   \qquad 0<\delta\le2.              \tag{1}
\]
若共形图 G 在该弧至边 \(C^{0,\alpha}\)，离轴，则可取 \(\delta=2\alpha\)。这是因为 \(A=|G'|^2(1+1/(4(\Re G)^2))\)，内盘 Cauchy 估计给 \(|G'|\le Ct^{\alpha-1}\)。只给底边局部 Hölder 时先作截断 Poisson 延拓，余项奇延；\(\alpha=1\) 时直接用切向弱导的 Poisson 延拓及全纯性得导数有界。开室中 V 的一阶输入见 [1463 方向稿第二节](angle-1463.md)。

在 \(q_1\) 无零的开弧记 \(r=q_2/q_1\)。以下范数界均在任一内紧子弧上，常数还依赖 \(\inf |q_1|\)、柱领、V 一阶界及 (1) 常数。**内部纸笔结论**为 r 可微，\(q_1,q_2,r'\) 三者同属下表空间。
\[
\begin{array}{c|c}
  \delta & q_1,\ q_2,\ r'\\ \hline
 0<\delta<1 & C^{0,\delta}\\
 \delta=1 & \text{Zygmund 一阶，特别有 } O(h(1+|\log h|)) \text{ 模量}\\
 1<\delta<2 & C^{1,\delta-1}\\
 \delta=2 & C^1\text{ 且一阶导为 Zygmund 一阶}
\end{array}                                                         \tag{2}
\]
这里一阶 Zygmund 指对称二差分为 \(O(h)\)。特别是 \(\alpha=1/3\) 时 \(r'\) 局部 **\(2/3\) 阶 Hölder**，\(\alpha>1/2\) 时 \(r'\) 局部 **Lipschitz**。在压力向量非零的其他区间可作实正交换基，或把结论用于局部相位导数。没有假设第二谱位、全局正权、辅助端或移位矩阵条件。第四、五节给局部方程下的尖锐性检验。

## 二　消去一点的法导，同时多取一阶

写 \(z=y+it\)，源点 \(\xi=u+iv\)，沿实轴将 V 奇延，A 偶延。零迹和一阶连续性保证无直径分布源。乘一在小盘为一、对 v 偶的源截断后作平面 Newton 势，余项在小盘调和且为奇函数。源项在直径附近被 \(C|v|^{\delta-1}\) 控制。该权对任意中心的半径 h 小盘在中心离直径 \(O(h)\) 时质量至多 \(C h^{1+\delta}\)，并有
\[
 \int_{|\xi-x|<C_0 h}\frac{|v|^{\delta-1}}{|z-\xi|}\,d\xi
                   \le C h^\delta,\qquad |z-x|\le h,\quad x\in\mathbb R.     \tag{3}
\]
若 \(\delta\le1\)，以 z 为心的任一半径 l 小盘质量至多 \(C l^{1+\delta}\)，按距离分环即得。若 \(\delta>1\)，直接用 \(C h^{\delta-1}\)。因而一阶核绝对可积且可在底边读取。

固定底点 x，取
\[
                   W_x=V_2-r(x)V_1,\qquad \nabla W_x(x,0)=0.
\]
先证明不依赖压力比正则性的统一估计
\[
      |\nabla W_x(z)|\le C |z-x|,\qquad
      |W_x(z)|\le C |t|\,|z-x|.                                    \tag{4}
\]
设已知第二项中 \(|z-x|\) 的指数为 \(\sigma\ge0\)，从 \(\sigma=0\) 开始。令 \(h=|z-x|\)，在直径 x 处扣去 Newton 势的梯度。近区用 (3)，远区一阶核差至多 \(Ch/|\xi-x|^2\)，调和项给 \(O(h)\)，得
\[
   |\nabla W_x(z)|\le
   C\left(h+h^{\delta+\sigma}
                +h\int_{2h}^{c} R^{\delta+\sigma-2}\,dR\right).
\]
沿 y 固定的竖段从零迹积分，故 \(\sigma+\delta<1\) 时可提升为 \(\sigma+\delta\)，超过一时可直接取一，等于一时可先取 \(1-\delta/2\)。有限次得 (4)。各次允许微缩固定弧领。这里未对 \(r(x)\) 求导。

局部底边 Green 表示为
\[
 q_j(x)=H_j(x)+\int_{v>0} P(x,\xi)\, A(\xi)V_j(\xi)\,d\xi,\qquad
            P(x,\xi)=\frac{v}{\pi((u-x)^2+v^2)} .                   \tag{5}
\]
后文将固定截断吸入 A。\(H_j\) 在内弧解析，由调和余项的底边导数取得。上式也由奇延 Newton 势的两侧映像相减得到。记 \(P_j=\partial_x^jP\)，\(R_x=|\xi-x|\)，有
\[
                    |P_j|\le C_j v R_x^{-2-j}.
\]
固定 x 时，\(q_2(\cdot)-r(x)q_1(\cdot)\) 在 x 可微，导数为
\[
       N(x)=H_2'(x)-r(x)H_1'(x)+\int P_1(x,\xi) A(\xi) W_x(\xi)\,d\xi .
                                                                        \tag{6}
\]
事实上，\(|P_1 A W_x|\le C v^\delta R_x^{-2}\)，在半径 h 近区积分为 \(O(h^\delta)\)。差商内，\(R_x\le 3h\) 的两份核各自乘 \(W_x\) 可提取 \(C h\) 乘 \(v\)，除 h 后代价仍 \(O(h^\delta)\)。远区用导数的可积上界。故差商极限成立，且
\[
                         r'=N/q_1 .                                 \tag{7}
\]
由于 N 一致有界，r 已局部 Lipschitz。式 (6) 不要求 \(q_1'\) 或 \(q_2'\) 单独存在。

顺便记录一个用于核的首项。对 \(W_x\) 的奇延 Newton 势，二阶核在目标 x 处绝对可积，因 (4) 多出一阶，径向代价为 \(O(\int_0^c R^{\delta-1}dR)\)。一阶核在 \(|z-x|=h\) 扣至线性项后的近区误差为 \(O(h^{1+\delta})\)，由 (3)(4)；远区余量由 \(Ch^2\int_{2h}^c R^{\delta-2}dR\) 控制，均为 \(o(h)\)。由奇性，二阶矩阵只留交叉项，其系数正是 (6)。故对所有趋近方式
\[
           W_x(y,t)=N(x)(y-x)t+o(|t|\,|z-x|).                       \tag{8}
\]
最后一步对梯度展开沿竖段积分，避免仅有半径平方余量。

## 三　边界核模量与临界指数

取 \(h=|x'-x|\) 小，近区 \(R_x\le 3h\)。在 (5) 或 (6) 的近区分别使用各点自己的 \(W_x,W_{x'}\)，两项的绝对积分均为 \(O(h^\delta)\)。切勿把近区先拆成 \(P_1 A V_j\) 分开估计。远区有
\[
 \begin{split}
  |P_j(x',\xi)-P_j(x,\xi)|&\le C h v R_x^{-3-j},\\
  |W_{x'}-W_x|&\le C h v .
 \end{split}
\]
所以两读数的差至多
\[
          C\left(h+h^\delta+h\int_{3h}^c R^{\delta-2}dR\right).     \tag{9}
\]
这给 (2) 的低阶段，包括 \(\delta=1\) 的一次差分结论。若 \(1<\delta\le2\)，还可将 (5)(6) 各微分一次，
\[
 \begin{split}
 q_j'&=H_j'+\int P_1 A V_j,\\
 N'&=H_2''-r H_1''-r'H_1'
                     +\int(P_2 A W_x-r' P_1 A V_1).
 \end{split}                                                        \tag{10}
\]
各被积项均有 \(C v^\delta R_x^{-3}\) 控制，积分到半径 h 为 \(O(h^{\delta-1})\)。严格地可先截去 \(v<\epsilon\) 再微分，近弧小半圆估计一致，余下固定远区收敛一致。因 (9) 已给 \(r'\) Lipschitz，(10) 作差的估计正是 (9) 将 \(\delta\) 换成 \(\delta-1\)。用 (7) 求导即得高阶段。

补临界二差分。用 \(\Delta_h^2 f=f(x+h)+f(x-h)-2f(x)\)。\(\delta=1\) 时 (5)(6) 的近区各自代价 \(O(h)\)，远区只差核两次的代价至多 \(Ch^2\int_{3h}^c R^{-2}dR=O(h)\)。一次核差乘一次 \(W_x\) 差有相同界。两差全落在 \(W_x\) 时，\(|\Delta_h^2r|\le C h^2(1+|\log h|)\)，由 \(r'\) 的 (9) 积分；再乘远区的 \(|P_1 A V_1|\) 积分，至多再损失一个对数，仍为 \(O(h)\)。调和项也满足。除以离零的 \(q_1\) 不改结论，因一次差分乘积 \(O(h^2(1+|\log h|)^2)\)。\(\delta=2\) 对 (10) 同理。此时含 \(P_2 A W_x\) 的项用 \(\Delta_h^2r=O(h^2)\)，含 \(r'P_1 A V_1\) 的项使用 \(\Delta_h^2r'=O(h^2(1+|\log h|))\)，后式来自 \(r''\) 已有的对数模量，且 \(P_1 A V_1\) 绝对可积。于是 \(q_j',N'\) 均有 \(O(h)\) 二差分，(7) 的导数亦然。

## 四　非整数指数一般不能再加大

本节及下一节只作**局部模型**。使用真实半密度势、正则单叶开图和两实相，不声称闭合成周期环、满足第二谱位、存在第二零壁或外部单束。令 \(z=y+it\) 在上半单位盘，以 \(0<\arg z<\pi\) 取幂，定义
\[
        G(i\bar z)=R_0+\epsilon\,\overline{z^{\alpha+i\eta}},
                   \qquad R_0>2,\quad 0<\epsilon\ll1 .
\]
G 关于 \(i\bar z=t+iy\) 全纯。取 \(2\alpha>\alpha^2+\eta^2\)，则单叶，因对数变量中相差 \(2\pi i/(\alpha+i\eta)\) 的虚部已大于 \(\pi\)。以点距是否小于较大模的一半分两情形，用大小或导数界得闭半盘上 \(C^{0,\alpha}\)。写 \(R=|z|,\ \phi=\arg z\)，精确势满足
\[
 A=c_\epsilon R^{\delta-2} e^{-2\eta\phi}(1+O(R^\alpha)),\qquad
 c_\epsilon=\epsilon^2(\alpha^2+\eta^2)(1+1/(4R_0^2))>0,
                    \quad\delta=2\alpha.                           \tag{11}
\]
偶延 A 到单位盘。取两份调和种子 \(L_1=t,\ L_2=yt\)，解
\[
                 V_j=L_j+(-\Delta_{\rm disk,D})^{-1}(A V_j).
\]
在奇对称 \(C^1\) 空间上乘 A 后的 \(L^p\) 范数至多 \(C_p\epsilon^2\) 倍原范数，因为场有 t 因子，取 \(p>2\) 且 \(p(1-\delta)<2\)。单位盘零边逆经 \(W^{2,p}\) 嵌入回 \(C^1\)，故小 \(\epsilon\) 时压缩，并有 \(\|V_j-L_j\|_{C^1}\le C\epsilon^2\)。给固定小弧 \(q_1\) 离零，且 \(N(0)=1+O(\epsilon^2)\)。后一式由 (6) 直接得，(4) 的常数对小 \(\epsilon\) 一致，截断体势在 \(C^1\) 为 \(O(\epsilon^2)\)，相减后的调和余项在内盘各阶均接近种子。因此 \(r'(0)\ne0\)，在更小弧上方向确实正则。

先取 \(\eta=0,\ \delta\notin\{1,2\}\)。分别以 \(B=V_1,W_0\)，对应 \(d=1,2\)，由一阶连续性和 (8)
\[
               B=a L_d+o(R^d),\qquad
            a=q_1(0)\ \text{或}\ N(0).
\]
设 \(p_*=d+\delta\)（与上面可积指数无关），取
\[
         D=-\frac{a c_\epsilon}{\delta(2d+\delta)} R^\delta L_d .
\]
由于 \(\Delta(R^\delta L_d)=\delta(2d+\delta)R^{\delta-2}L_d\)，故
\(-\Delta(B-D)=o(R^{p_*-2})\)。D 为奇函数，过原点一阶连续，无额外点源。由 (5) 的同一核，\(B-D\) 的底压在 h 处是次数至多 \(m=\lfloor p_*-1\rfloor\) 的多项式加 \(o(|h|^{p_*-1})\)。

细节如下。在 \(R\le2|h|\)，真核积分在 \(R<|h|/2\) 用 \(C R/h^2\)，其余用 \(C/|\xi-h|\)，得到所需小量。中心 Taylor 各项核的大小为 \(C |h|^j R^{-1-j}\)，因 \(j\le m<p_*-1\)，近区积分同阶。远区核余项至多 \(C|h|^{m+1}R^{-2-m}\)，乘以源后按半径积分为 \(o(|h|^{p_*-1})\)。这里先固定小半径控制源的小量，再处理更远的光滑部分。

除回分母压力，因两列中 \(R^\delta L_d\) 的系数不同，得到
\[
 r(h)=P_*(h)+\frac{c_\epsilon r'(0)}{\delta}
       \left(\frac1{2+\delta}-\frac1{4+\delta}\right)h|h|^\delta
                  +o(|h|^{1+\delta}),                              \tag{12}
\]
其中 \(P_*\) 次数至多 \(\lfloor 1+\delta\rfloor\)。非整数首项非零，故在 \(0<\delta<1\) 时 \(r'\) 的 Hölder 指数一般不能高于 \(\delta\)，在 \(1<\delta<2\) 时 \(r''\) 的指数一般不能高于 \(\delta-1\)。此例特别覆盖 \(\alpha=1/3\)。

## 五　两个整数临界点的对数项可以真的出现

取 \(\delta=1\) 或 2，\(\eta=1/2\)，仍满足单叶条件。仍以 B、d、a 为上节两种选择。这次直接对 \(-\Delta B\) 使用 (11) 与 \(B=a L_d+o(R^d)\)。设 \(p_*=d+\delta\)，在 \(R>2|h|\)
\[
   \frac{v}{\pi((h-u)^2+v^2)}
     =\frac1\pi\Im\frac1{h-\xi}
     =\frac1\pi\sum_{j=0}^{p_*-1}
                 \frac{h^j\sin((j+1)\phi)}{R^{j+1}}
                      +O(|h|^{p_*} R^{-p_*-1}).
\]
前 \(p_*-1\) 项有中心可积系数。第 \(p_*\) 项的主径向积分为 \(\int_{2|h|}^{c} dR/R\)，源小量部分至多 \(o(\log(1/|h|))\)。近区、前面各项的近区扣除和远区余项均为 \(O(|h|^{p_*-1})\)，估法同上节。因此 B 的底压除去次数至多 \(p_*-2\) 的多项式后，首个可能的对数项为
\[
 \frac{a c_\epsilon}{\pi}\,h^{p_*-1}\log(1/|h|)
        \int_0^\pi e^{-\phi}\sin(p_*\phi)L_d(\cos\phi,\sin\phi)\,d\phi
                          +o(|h|^{p_*-1}\log(1/|h|)).
\]
作 \(W_0\) 的底压除以 \(q_1\)，再加 \(r(0)\)，得到
\[
   r(h)=P_*(h)+\frac{c_\epsilon r'(0)}{\pi}I_\delta\,
                       h^{1+\delta}\log(1/|h|)
                   +o(|h|^{1+\delta}\log(1/|h|)),                  \tag{13}
\]
此时 \(P_*\) 次数至多 \(\delta\)。两项相减后的系数恰好是
\[
 \begin{split}
 I_\delta
   &=\int_0^\pi e^{-\phi}\sin^2\phi\,\cos((\delta+2)\phi)\,d\phi\\
   &=(1-(-1)^n e^{-\pi})\left(
       \frac1{2(1+n^2)}-\frac1{4(1+(n-2)^2)}-\frac1{4(1+(n+2)^2)}
                                  \right),\qquad n=\delta+2.
 \end{split}
\]
对 \(n=3,4\) 都不为零。故临界 \(\alpha=1/2\) 的 \(r'\) 与 \(\alpha=1\) 的 \(r''\) 在局部模型中分别可失去 Lipschitz。对 \(\alpha=1/2\) 仅把无旋转实幂角点当作检验会漏掉此项。

**应用限制。** 核估计利用的是两实列共用同一势，并在待求导底点先消去一份法导。它不保证单个实压力比表 (2) 多出一阶。局部模型的最优性也不排除在有第二零壁、指定单束或特殊特征匹配时获得更好的模量。
