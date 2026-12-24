# 第 1141 轮　全部远幅必须由差室内的调和函数梯度传递

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [1007 共同荷](common-1007.md) · [1032 差室定向](moment-1032.md) · [1069 辐射区域](decomposition-1069.md) · [1140 角度分离](angle-1140.md)

**固定对纸笔定理。** 原题中不同的两个连通体同测，记共同远幅为 a。各自外域为 \(X_i\)，真实场为 \(U_i\)，G 是公共外域的无界分支。令
\[
 Q_i=X_i\setminus\bar G,\qquad u_i=U_i|_{Q_i},\qquad
 A_i=\partial D_i\setminus\partial G,\qquad
 E_i=(\partial D_{3-i}\cap\partial G)\setminus\partial D_i .
\]
按 [1032 (1)](moment-1032.md)，空室略去。令 \(h_i\) 为在 \(Q_i\) 调和、在 \(A_i\) 取一、在 \(E_i\) 取零的有界解，\(0\le h_i\le1\)。允许在横交棱上跳跃，不要求 \(h_i\in H^1\)。则
\[
 \boxed{\quad
 a(\omega)=\frac{ik}{2\pi}\sum_i\int_{Q_i}
           e^{-ik\omega\cdot x} u_i(x)\,\omega\cdot\nabla h_i(x)\,dx .
 \quad}                                                              \tag{1}
\]
特别是 \(4\pi\Im a(d)=k\|a\|_2^2>0\) 时，
\[
  \sum_i\int_{Q_i}\Re(e^{-ikd\cdot x}u_i)\,\partial_d h_i\,dx
                       =\tfrac12\|a\|_2^2.                            \tag{2}
\]
若以 \(E_i\) 为一端改用 \(1-h_i\)，需同时改符号。N 是一个室，两整壁作端面；X 包含所有口袋，各用自己的场，重合流体计两次。

取任意有限平面波和 \(H=\sum_j c_j e^{-ik\omega_j\cdot x}\)。记 \(M=\sum_i\int_{Q_i}|u_i|^2,\ D(H)=\sum_i\int_{Q_i}|\nabla H|^2\)，
\(\mathcal E=\sum_i\int_{Q_i}|u_i|^2|\nabla\arg u_i|^2\)，体密度在零处按零计。则对 \(D(H)>0\)
\[
 4\pi^4\frac{|\sum c_j a(\omega_j)|^2}{D(H)}
 \ \le\ \pi^2\sum_i\int_{Q_i}|u_i|^2|\nabla h_i|^2
 \ \le\ k^2 M-\mathcal E\ <\ k^2M .                                  \tag{3}
\]
同一真场必须通过**所有** H，而且中间的两项均独立于 H。可取有限矩阵的最优商或对完整族取上确界，后者仍至多 \(k^2M-\mathcal E\)。也可用连续角谱作积分。该式不要求接触角、曲率或谱重数的一致界。这里左端使用远幅的线性组合，不只用其模。

## 一　无界梯度和真正的源

由 [可达接触定理](../audit-20261212/high2.md)，不同的连通同测件没有公开相切和公开重片，公开交线由有限条光滑横截曲线组成。差室局部为光滑半空间或横截楔。也可在 [1007](common-1007.md) 逐个扣掉公开零荷点。隐藏接触处若在 \(A_i\)，附近没有 G，本侧只见本件真壁。两端以外至多漏去零面积的棱。取光滑过渡边值在棱旁收缩，解有界 Dirichlet 问题并抽局部光滑极限即得 h，普通壁片上由局部边界估计取到相应常值。唯一性可照 [631](join-631.md) 用沿棱积分的 Newton 势，其在各棱上一致发散，乘任意小正系数作双向比较。每个分支独立处理。令 \(\delta\) 是到棱距离截在一以内，无棱取一。由内估计及离棱一小比例球内的光滑边界估计，
\[
   |\nabla h_i|\le C/\delta,\qquad |u_i|\le C\delta ,
\]
后式用真实场到零壁的 Lipschitz 性。常数仅需对这一固定对有限。故 \(u_i\nabla h_i\) 无发散。也可由第二节直接取得二范数界。

沿用材料向外的真压力 \(g_i\)，补零的 \(u_i\) 满足
\[
       (\Delta+k^2)u_i=g_i\,dS|_{A_i}-g_{3-i}\,dS|_{E_i}.
\]
因此对 \(h_i u_i\) 补零，
\[
       (\Delta+k^2)(h_i u_i)=g_i\,dS|_{A_i}
                                     +2\nabla h_i\cdot\nabla u_i\,dx .
\]
挖掉半径 \(\epsilon\) 的棱管，管壁总面积 \(O(\epsilon)\)，函数值 \(O(\epsilon)\)、梯度有界，体密度 \(O(1/\delta)\) 可积，故没有遗漏棱荷。以 H 测试并将后一项分部，边界项 \(u_i H\partial_\nu h_i\) 为零，棱管上积分趋零，得
\[
                \int_{A_i} g_i H\,dS
                           =2\int_{Q_i}u_i\nabla h_i\cdot\nabla H.     \tag{4}
\]
**实体连通在此处进入。** 对每件整壁，\(\int_{\partial D_i} g_i H=-4\pi\sum c_j a(\omega_j)\)。两件的公开片合在一起恰是公共外场的整份辐射荷，产生同一个 a。故两个隐藏部分的和也恰好产生 a，见 [164](cross-164.md)。在 [1006](screen-1006.md) 若两组都含一整件共同反射体，公开重片不再由相切排除，其单独辐射贡献只在整壁相加时重复，在差室中消失。此时 (4) 仍对中心夹层成立，(1) 左边须换成中心分量的分远幅，不能换成观测总远幅。[1036](gap-1036.md) 与 [1069](decomposition-1069.md) 给出这个差别非零的具体情形。

## 二　单位调和跨度给出系数 π

在 h 非常值的分支令 \(b=\sin(\pi h)>0\)，有 \(-\Delta b=\pi^2|\nabla h|^2 b\)。因而对每个实 \(v\in H^1_0\)
\[
                   \pi^2\int v^2|\nabla h|^2\le\int|\nabla v|^2.
\]
在光滑紧支函数上两边之差是 \(\int b^2|\nabla(v/b)|^2\)，密度及 Fatou 即可。常值分支左端为零。取 \(v=|u_i|\)，用弱方程和极坐标能量分解得
\[
     \int|\nabla |u_i||^2=k^2\int |u_i|^2-
                  \int |u_i|^2|\nabla\arg u_i|^2 .
\]
总相位项严格为正。否则在任一非零小球相位常数，单件真外域实解析延拓与单束远端矛盾。将 (4) 相加，用 Cauchy 即为 (3)。N 时 h 可有有限能量，不能因为 X 的 h 能量可能无穷而丢掉上述带权不等式。

还能只测一个实相。令 \(\ell z=\Re(e^{-it}z)\)，
\[
 a_\ell(\omega)=
        (e^{-it}a(\omega)+e^{it}\overline{a(-\omega)})/2 .
\]
这是实投影压力的远幅组合，通常不等于逐点 \(\ell a(\omega)\)。令
\[
 \mathfrak D(a_\ell)=4\pi^4
     \sup_{H,\ D(H)>0}\frac{|\sum c_j a_\ell(\omega_j)|^2}{D(H)} .
\]
将 (4) 中的场和压力同时作实投影，再对 H 复线性展开，得
\[
                 \mathfrak D(a_\ell)\le k^2\sum_i\|\ell u_i\|_2^2.    \tag{5}
\]
非负实相组合可统一计算。确实在 \(G_0=\overline{\{(\nabla H|_{Q_i})_i\}}\) 的复直和二范数中，对偶泛函 \(H\mapsto2\pi^2\sum c_j a_\ell(\omega_j)\) 实线性依赖 \(\ell\)。Riesz 表示向量的两个实列给出 \(2\times 2\) 实 Gram 矩阵（内积取实部）。它被 \(k^2\) 倍的两相体 Gram 矩阵控制。取有限试验表只会降低该下界。若某投影远幅消失，(5) 本身在该列不给正下界，[1040](pocket-1040.md) 的实相论证另有用途。

## 三　任意传递截面与最慢一段

设 h 为上述每室的调和函数。对 H 令
\[
 f_H(t)=\sum_i\int_{\{h_i=t\}}
       (u_i\partial_n H-H\partial_n u_i)\,dS,\qquad
              n=\nabla h_i/|\nabla h_i| .
\]
只计正则处，对几乎每个 \(0<t<1\) 定义。则
\[
              f_H(t)=-4\pi\sum c_j a(\omega_j) .                       \tag{6}
\]
事实上将 (4) 的分部改为以 \(P(h_i)\) 乘 Wronskian 散度，其中 \(P(0)=0,P(1)=1\)，得沿梯度的通量对 \(P'(h_i)\) 的加权积分为原隐藏壁荷积分。因 \(\nabla h_i\) 可积，余面积公式可用。允许取任意光滑 \(P'\) 且积分一，故有 (6)。这也由在 \(\{h_i>t\}\) 上直接取散度得到，定向在截面须反过来。若有常值分支，整分支荷与 H 的配对为零，不影响结论。

定义三个可积密度
\[
 M(t)=\sum_i\int_{\{h_i=t\}} |u_i|^2|\nabla h_i|,\quad
 K(t)=\sum_i\int_{\{h_i=t\}}\frac{|\nabla u_i|^2}{|\nabla h_i|},\quad
 W(t)=\sum_i\int_{\{h_i=t\}}\frac{|u_i|^2}{|\nabla h_i|}.
\]
有
\[
                  M''/2=K-k^2W,\quad M(0)=M(1)=0,\qquad
        \int_0^1 M(t)\,dt\le(k^2 M-\mathcal E)/\pi^2,                 \tag{7}
\]
右端无自变量的 M 指总质量。证明首式时对 \(\chi(h_i)\) 测试 \(\Delta|u_i|^2/2\)，两端 \(|u_i|^2\) 及一阶导均为零，棱管项按第一节消失。对任意光滑 \(\chi\) 也成立，故 M 有 \(W^{2,1}\) 代表，值和一阶导在两端均零。此处 \(K,W\) 及首式要共同略去常值分支。式 (6) 强制任何薄层都要传递指定的全角数据。例如给定 \(J\Subset(0,1)\)，所有 J 层上的 Cauchy 数据须满足
\[
  4\pi\, |J|\,|\sum c_j a(\omega_j)|
  \le
  \big(\int_J M\big)^{1/2}\|\nabla H\|_{L^2(h^{-1}J)}
  +\big(\int_J K\big)^{1/2}\|H\nabla h\|_{L^2(h^{-1}J)} .             \tag{8}
\]
各二范数按分室相加平方。若棱使后一因子无穷，可用带距权的 Cauchy 估计，或直接用 (3)，不能擅自令 h 有有限能量。

**反向检查。** [1139](return-1139.md) 的自流 \(\Im(\bar u\nabla u)\) 穿过完整截面为零。(6) 计算的是与整波 H 的双线性通量，它对每个分开两端的层都有同一个强制读数。原题可同时检验两者。仅凭 (1) 不会产生矛盾，真实拼接使所有双线性恒等式自动成立。有效的排除须把 (3)、(5) 或 (8) 与同一室的独立上界比较。一般强俘获尚无足够的上界。
