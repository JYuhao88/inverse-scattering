# 第 871 轮　每个相角区间上的慢相位下界和两壁真实法导

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [395 差室](pocket-395.md) · [848 有向流](phase-848.md) · [205 总场相位](flux-205.md) · [207 反相峰](slices-207.md) · [461 散射部分](slow-461.md)

## 一　固定对检验

假定原题不同件同测。取一侧的真实总场 \(U\)，外域 \(X\)，无界公共外域 \(G\)。在 N 取内件外的整个夹层，在 X 取 \(X\setminus\bar G\) 的任一连通分量，记为 \(C\)。\(U|_{\partial C}=0\)，理由见 [870](strategy-870.md)。只使用这一侧的 \(U\)。对另一侧可以另做一次。也可只取一件真场的任意有界非零分支。所有体积分仅在 \(C\) 内，密度在 \(U=0\) 处按零计。

记
\[
 \rho=|U|,\quad e^{i\theta}=U/\rho,\quad
 \xi=\Im(\nabla U/U),\quad B=k^2-|\xi|^2,\qquad S=\{\rho>0,\ B>0\}\cap C .
\]
慢区 \(S\) 用总场，461 的远处散射部分不是本定义。任取实单位 \(\omega\)，令 \(\psi=\theta-k\omega\cdot x\) 按圆值计算。入射始终是指定的 \(d\)，无需第二次实验。下文的直线相角按 \(\pi\) 取模。取一球 \(B_R(x_*)\) 包住 \(\bar C\)，\(P_\omega\) 为到 \(\omega^\perp\) 的投影，置
\[
 a=R^2-|P_\omega(x-x_*)|^2,\quad
 g_t=\Im(e^{-i(t+k\omega\cdot x)}U),\qquad
 m=\min_{\omega,t}\int_C |g_t|\,dx>0 .
\]
严格号见下。对每个 Borel 角集 \(I\subset\mathbb R/\pi\mathbb Z\)，有
\[
\boxed{\displaystyle
 \int_{S\cap\{\psi\bmod\pi\in I\}} \rho B\,dx
 \ \ge\ R^{-2}\int_I\!
  \left(2\int_C|g_t|\,dx+
    \tfrac12\int_\Gamma a\,
           |\Im(e^{-i(t+k\omega\cdot x)}q)|\,dS\right)dt
 \ \ge\ \frac{2m}{R^2}|I| .}                                      \tag{1}
\]
这里 \(\Gamma\) 可取任何互不重复的光滑零壁侧，\(q\) 为该侧实际法导，绝对值下不用定法向。N 可取内外两张真壁，在外壁由无界外场及连续性读出。X 可取与本室相邻的本件壁开片及 \(X\cap\partial G\) 上的另一壁开片，排除交棱。即使不知压力也可置空。内部共同零面不会带来负误差。

因此任何一侧若存在一个辅助方向和一个慢区缺失的开角段，即排除这一个固定同测对。无重数、体积、拓扑或曲率前提。甚至可以对任何包含候选室的区域检查缺角，不必先识别室。若不缺角但左端在一系列正长度角集上的平均趋零也可排除。只需上界左端，\(m\) 可用任一已知内球作积分下界。[848](phase-848.md) 控制 \(\rho^2\xi\cdot(\xi-kd)\) 的有向推前，没有将积分限制在 \(S\) 上。

## 二　零集的侧压

更一般地，取无奇点的实相位 \(\varphi\) 和光滑非负权 \(a\)，在 \(\bar C\) 的邻域满足
\[
            |\nabla\varphi|=k,\qquad
            2\nabla a\cdot\nabla\varphi+a\Delta\varphi=0.
\]
现在 \(\psi=\theta-\varphi\)。在 \(\rho>0\) 处有
\(\Delta\rho=-B\rho,\ \operatorname{div}(\rho^2\xi)=0\)。对任意光滑 \(2\pi\) 周期函数 \(f\)，直接展开得
\[
 \begin{split}
 F&=\rho f(\psi),\qquad
 L=a\nabla F-F\nabla a+2a\rho f'(\psi)\nabla\varphi ,\\
 \operatorname{div}L&=-a\rho B(f+f'')(\psi)-F\Delta a .
 \end{split}                                                       \tag{2}
\]
计算中用到 \(|\xi-\nabla\varphi|^2+2\nabla\varphi\cdot(\xi-\nabla\varphi)=-B\)。未选全局实相位。

取 \(\chi_\epsilon(\rho)\) 随 \(\rho\) 单调由零升至一，过渡带 \((\epsilon,2\epsilon)\)，\(\rho\chi_\epsilon'\) 一致有界。乘 (2) 后无边界项。先用 \(a=f=1\)，有
\[
 \int_C\chi_\epsilon\rho |\xi|^2+
 \int_C\chi_\epsilon'|\nabla\rho|^2
                 =k^2\int_C\chi_\epsilon\rho.
\]
故 \(\rho|\xi|^2\) 可积。把第二项的非负测度沿 \((x,\theta)\) 推到 \(\bar C\times S^1\)，取一个共同弱极限 \(\sigma\)。它与辅助相位及权的选择无关，以下不要求先证子列唯一。对一般 \(f,a\)，含 \(\chi_\epsilon'\) 的主项为 \(a\chi_\epsilon'|\nabla\rho|^2 f(\psi)\)。其余各项由常数乘
\[
 \left(\int_C\chi_\epsilon'|\nabla\rho|^2\right)^{1/2}
 \left(\int_{\epsilon<\rho<2\epsilon}
                        \rho(1+|\xi|^2)\right)^{1/2}=o(1)
\]
控制。因而
\[
 \int_C a\rho B(f+f'')(\psi)
 =\int a(x) f(\alpha-\varphi(x))\,d\sigma(x,\alpha)
                  +\int_C (-\Delta a)\rho f(\psi).                   \tag{3}
\]
这里 \(\alpha\) 为极限角变量。每个光滑零壁流体侧取向内距离 \(r\)，在向内法导 \(q_{\rm in}\ne0\) 的紧子片上，
\(\rho=r|q_{\rm in}|+O(r^2)\)，\(\theta\to\arg q_{\rm in}\)，且 \(\partial_r\rho\to|q_{\rm in}|\)。以 \(\rho\) 作变量，\(\int\chi_\epsilon'(\rho)d\rho=1\)，得该侧对 \(\sigma\) 的贡献恰为 \(|q_{\rm in}|dS\) 配 \(\arg q_{\rm in}\)。用紧子片穷尽，双侧则分别计入。其他可能贡献只需保留非负性。此证明不把临界零点作为可分部的光滑曲面。

## 三　直线相角的密度和严格性

取 \(f(s)=|\sin(s-t)|\) 的周期平滑卷积，\(f+f''\) 趋于两份质量为二的点测度，位于 \(t,t+\pi\)。先对 \(t\) 乘连续测试积分，再取极限。得到按 \(\pi\) 推前的**有符号**测度 \(\psi_*(a\rho B\,dx)\) 有连续密度
\[
   D_a(t)=\tfrac12\int a|\sin(\alpha-\varphi-t)|\,d\sigma+
           \tfrac12\int_C(-\Delta a)\rho|\sin(\psi-t)|\,dx .        \tag{4}
\]
取第一节的权，则 \(-\Delta a=4\)。舍去快区的非正部分、用 \(a\le R^2\) 及已确认的压力部分得到 (1)。若 \(m=0\)，由紧性及连续性，有某个 \(t,\omega\) 使 \(e^{-i(t+k\omega\cdot x)}U=v\) 在 \(C\) 全为实数。虚部方程给 \(\partial_\omega v=0\)，每个内部点沿 \(\omega\) 所在的开线段有有限零端值，故 \(v=0\)。违反开集唯一延拓和真实入射。此处利用的是整个室上的固定正量，没对一串不同几何取统一下界。取一般横向权时只需 \(\partial_\omega a=0\)，可令 \(-\Delta a\) 近似横截面上的正点质量。若用二维对数核，应先对截面变量光滑化，不能把奇点项漏掉。

慢区中 \(|\nabla\psi|=|\xi-k\omega|>0\)，且 \(B\le2k|\nabla\psi|\)。由余面积，几乎每个 \(t\) 有
\[
 \int_{S,\ \psi=t\bmod\pi}
           \rho\,\frac{B}{|\xi-k\omega|}\,d\mathcal H^2
                  \ \ge\ 2m/R^2 .
\]
故在该切片上 \(\int\rho\,d\mathcal H^2\ge m/(kR^2)\)。实际还可用 (1) 的逐角右端。仅由推前不能声称单个临界角有严格慢点。

## 四　任一指定相角的端点结论

固定 \(t\)。若 \(\rho>0,\ g_t=0\) 上存在 \(\nabla\psi=0\) 的点，该点已有 \(|\xi|=k\)。否则这些点都是正则的。写 \(h_t=\Re(e^{-i(t+k\omega\cdot x)}U)\)，则 \(\operatorname{div}(\nabla g_t+2k\omega h_t)=0\)。在 \(\rho>0\) 上把这条式子乘 \(\operatorname{sgn}(g_t)\)，准确地说对
\[
     a\nabla |g_t|-|g_t|\nabla a+
                       2ka\omega h_t\operatorname{sgn}(g_t)
\]
取分布散度。除 \(-|g_t|\Delta a\) 外只余 \(g_t=0\) 上的
\[
 2a\left(|\nabla g_t|+2k h_t\,\omega\cdot\nabla g_t/|\nabla g_t|\right)
                =-2a\rho B/|\nabla\psi|
\]
乘面测度。假如该面上没有严格慢点，散度至少为 \(4|g_t|\)。乘 \(\chi_\epsilon(\rho)\) 后积分，右端下限严格正，而直接分部结果为
\(-\int a\chi_\epsilon'|\nabla\rho|^2|\sin(\psi-t)|+o(1)\le o(1)\)，用第二节同一估计，矛盾。这样即使面为空也排除。故每个角总有一个非零点满足 \(|\xi|\le k\)，无临界点时有严格慢点。

临界退化在局部确实可能。取 \(0<\ell<k,\ \mu=\sqrt{k^2-\ell^2}\)，
\(U=\cos(\ell x)(\cos(\mu z)+ik\sin(\mu z)/\mu)\)，辅助方向 \(e_z\)。在原点附近 \(\psi=-k\ell^2 z^3/3+O(z^5)\)，\(\psi=0\) 的局部面上恰为临界等号。它只是局部 Helmholtz 解。

### 还能排掉除至多可数个参数对以外的临界退化

在 \(\{\rho>0\}\cap C\) 内，令
\[
 Z_{\omega,t}=\{g_t=0,\ \xi=k\omega\}.
\]
若 \(\mathcal H^2(Z_{\omega,t})=0\)，上段矛盾仍成立。确实所用向量场局部有界。在任一非负紧支测试的支撑附近，以有限个小球盖住该闭子集，半径平方和任意小，取在小球上为零、各二倍球外为一的截断。乘积截断的梯度一次积分由半径平方和控制。假设没有严格慢点，则在删掉该集后散度至少为 \(4|g_t|\)，令平方和趋零保留同一分布不等式，再如上用 \(\chi_\epsilon\)。

所有这样的临界集两两不交，因为 \(\xi\) 决定 \(\omega\)，而 \(g_t=0\) 在非零处唯一决定 \(t\bmod\pi\)。它们均在 \(\{|\xi|^2=k^2\}\) 内。后者是二维 Hausdorff 测度 \(\sigma\)-有限的集合。事实上在每一个非零分支上，实解析函数 \(|\xi|^2-k^2\) 不恒为零，否则 \(\rho\) 是有界分支上零边正调和函数。在零点按消失阶选择一个恰有非零梯度的低一阶偏导的零面覆盖该阶层，用可数坐标片即可。故只有至多可数个 \((\omega,t)\) 可能没有严格慢点。这里的 \(\omega\) 是分析同一场时所用的辅助方向，完全没有删去任何真实入射方向。若只用真实 \(d\)，(1) 对整个角圆仍然成立。

## 五　反向验收

(1) 使用给定 \(k,d\) 的真场，能按室检验 N 和 X，包括无口袋及两份口袋场。单独的相位绕数允许在任意快的地方经过所需角，(1) 不允许只在快区经过。另一方面，数学推导也适用于一般有界室上的复 Dirichlet 模，故独立于真实总场的抽象壳模即便通过本检验也没有提供新物理匹配。尚未证明真实候选必有慢区缺角或压力超出左端预算。下一步要用真场构造区分这些条件，再研究从球面相位与整室实相得到的正算子上界。纸笔证明，有独立 AI 复算了截断与临界点问题，无 PDE 形式化。
