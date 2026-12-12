# 第二十九轮 · 双壁场的移心模估计与有向涡线环流

[Danus 事实 72528a6f554821c4](../../experiments/danus/signed-runs/round29-defect/72528a6f554821c4.md) · [独立核验 3b9aaa8512b74b4a](../../experiments/danus/signed-runs/round29-defect/verification.json)。第一至第五节获自然语言数学审稿接受。此记录不代表连续分析和偏微分方程证明已经过 Lean 内核验证。

**研究问题。** 一束实平面波是否能在同一对严格嵌套的声软壁上给出零迹，尤其当夹层实特征空间维数 \(m=2\)、稳定核维数 \(r=1\) 时？这里从两份真实场的公共零迹出发。得到的是可检验的必要条件，不能由它单独排除该分支。

[有界室相位绕数](../chamber-phase-winding.md)已给出定性的非零绕数。因而把场除以任一平面波，在固定非零绕数曲线上作小平移，拓扑上也能推出像包含某个穿孔圆盘。本篇给出**显式半径和盘内所有正则值的有向涡线环流下界**。证明用模的拉普拉斯估计，同时检验了哪些步骤只靠内域方程就成立。

## 1　物理量和结论

固定 \(k>0,\ d\in S^2\)。\(D\) 是有界、连通、光滑的声软障碍物，外域连通。令
\[
 U=e^{ikd\cdot x}+s,\qquad
 s(r\omega)=\frac{e^{ikr}}r A(\omega)+O(r^{-2}).
\]
在物理外域内取任一非空有界开集 \(\Omega\)，使 \(U\) 连续至其边界且在那里为零。严格嵌套同测 \(D\Subset O\) 时，由 Rellich 和唯一延拓可取整个 \(\Omega=O\setminus\bar D\)。任意两不同同测体，交换次序后可令第二体突出于 \(\bar D\)。取两个闭体外的无界分量 \(G\)，在 \(\mathbb R^3\setminus(\bar D\cup\bar G)\) 取包含突出内点的分量即可。其边界上或有自身零迹，或由 \(G\) 内相等从第二壁得到零迹。下文直到第五节都不要求 \(\Omega\) 的边界光滑。

把 \(J_U=\Im(\bar U\nabla U)\) 从 \(\Omega\) 向外补零。令
\[
 E=\int_\Omega \frac{|J_U|^2}{|U|^2}\,dx,\qquad
 M=\int_\Omega |U|^2\,dx .
\]
零点处被积式取零。对每个单位向量 \(\omega\)，定义
\[
 P=e^{ik\omega\cdot x},\quad B=k\omega,\quad
 F=U/P\;\text{于 }\Omega,\qquad F=0\;\text{于 }\Omega^c,
 \qquad T=k\int_\Omega|\partial_\omega F|\,dx.
\]
这里改变 \(\omega\) 仅改变分析探针，所有量都来自同一次真实入射 \(d\)。

有 \(E,M,T>0\)，\(T\le k^2\sqrt{2|\Omega|M}\)。对每个非零复数 \(c\)，若
\[
               |c|<\frac{E}{16T}, \tag{1}
\]
则必有 \(x\in\Omega\) 满足 \(U(x)=cP(x)\)。可用共同半径 \(E/(16k^2\sqrt{2|\Omega|M})\) 同时覆盖所有探针。特别地，取 \(\omega=d\)，则真实散射修正 \(s/e^{ikd\cdot x}\) 的值域包含以 \(-1\) 为心、以 (1) 为半径的开穿孔圆盘，且
\[
             \sup_\Omega |s|\ge 1+\frac{E}{16T}.
\]
严格嵌套且两壁光滑连通时，在 \(\Im(\bar c A(\omega))=0\) 的直径方向，(1) 的半径还可加倍。

更精确地，取 \(\operatorname{curl} A_U=J_U\) 的连续向量势，记 \(A_P=B\times x/2\)。非零正则值 \(c\) 的逆像 \(\Gamma_c\) 由有限条闭曲线组成，取 \(\nabla\Re F\times\nabla\Im F\) 定向。没有被取到的值也算正则值，曲线和为空。核心估计为
\[
 \left|2\pi\oint_{\Gamma_c}(A_U-|c|^2 A_P)\cdot dx-E\right|
                      \le16T|c| . \tag{2}
\]
因此当正则值 \(c\to0,\ c\ne0\) 时，总长度不可能趋零。若总长度保持有界，则 \(2\pi\oint_{\Gamma_c}A_U\cdot dx\to E\)。由 Sard 定理，非零正则值在复平面有满测度。

## 2　移心后的相位能量

下文未注明的积分均在 \(\Omega\)。物理正则性给出 \(U,F\) 在 \(\Omega\) 内梯度有界。对每一实分量的正负部作小高度截断即可紧支逼近，故 \(U,F\in H^1_0(\Omega)\)，补零后连续且属于 \(W^{1,\infty}(\mathbb R^3)\)。两个实相在每个开球上线性独立，否则由原外域唯一延拓与沿入射方向的远处振荡矛盾。若 \(E=0\)，任一无零小球上的相位恒定，与此独立性矛盾。由 \(|J_U|\le|U||\nabla U|\) 知 \(E\) 有限。

以紧支光滑函数乘 \(\bar U\) 测试方程并取虚部，得到补零的 \(\operatorname{div}J_U=0\)。以截断坐标函数再测得 \(\int J_U=0\)。因此
\[
 \Delta F=f=-2iB\cdot\nabla F,\quad \int f=0,\qquad
 \int|\nabla U|^2=k^2M,\qquad
 \int|\nabla F|^2=2k^2 M .
\]
于是 \(T\) 的上界由 Cauchy–Schwarz 给出。若 \(T=0\)，\(F\) 调和并有零迹，矛盾。

记 \(r_c=|F-c|\)，令
\[
 D(c)=\int\left(|\nabla F|^2-|\nabla r_c|^2+
                       B\cdot\Im(\bar F\nabla F)\right).
\]
由 \(\Im(\bar F\nabla F)=J_U-B|U|^2\) 与极坐标分解，
\[
 D(0)=k^2M-\int|\nabla |U||^2=E.
\]
接下来要用的是对任意 \(c,c'\) 的全局界
\[
                  |D(c)-D(c')|\le8T|c-c'| . \tag{3}
\]

对固定 \(\varepsilon>0\) 令 \(r=\sqrt{|F-c|^2+\varepsilon^2}\)。链式法则给
\[
 \Delta r=\frac{\Re(\overline{F-c}f)}r+
       \frac{|\nabla F|^2}r-
       \frac{|\Re(\overline{F-c}\nabla F)|^2}{r^3}
       \ge-|f|.
\]
对 \(F\) 的任意光滑实函数 \(\psi(F)\)，有
\[
             \int\nabla\psi\cdot\nabla r=-\int\psi\,\Delta r .
\]
关键是此处无需假定每块边界的法向通量单独为零。将 \(\psi(F)(F-c)/r\) 减去其在 \(F=0\) 的常值，取共轭测试 \(F\) 的弱方程并取实部。测试函数属于 \(H^1_0\)，扣掉的常值与 \(\int f=0\) 相乘。特别地，取 \(\psi=1\) 给 \(\int\Delta r=0\)，结合上式得
\[
                       \int|\Delta r|\le 2\int|f|=4T .
\]
将两个移心的正则化模之差与其和配对，差的绝对值至多 \(|c-c'|\)，故梯度平方积分之差至多 \(8T|c-c'|\)。梯度由 \(|\nabla F|\) 控制，且零水平集上可用 Sobolev 局部性，令 \(\varepsilon\downarrow0\) 即得 (3)。

## 3　交叉项只付一次同阶代价

取 \(c\ne0\) 为正则值，允许未被取到。因 \(F=0\) 于边界，\(\Gamma_c\Subset\Omega\)。正则值定理给出有限条光滑闭曲线。写 \(r=|F-c|\)，在其补集定义
\[
 \alpha=\frac{\Im(\overline{F-c}\nabla F)}{r^2},\qquad
 b=\Re\left(\bar c\frac{F-c}r\right).
\]
在 \(\Omega\) 外 \(\alpha=0\)。用横向实坐标 \((\Re(F-c),\Im(F-c))\) 可知 \(1/r\) 局部可积，故 \(\alpha\) 是紧支可积向量场。局部写 \(F-c=re^{i\theta}\) 有 \(\alpha=\nabla\theta\)，尚未设任何全局提升。

展开 \(J_{U-cP}=\Im(\overline{F-c}\nabla F)+Br^2\)，利用 \(\int\nabla F=0\)，得到
\[
                  D(c)=\int J_{U-cP}\cdot\alpha .
\]
再减去 \(J_U-|c|^2 B\)，差向量为
\[
          -\Im(\bar c\nabla F)-2 B\Re(\bar c(F-c)).
\]
由 \(\Delta r=r|\alpha|^2+2r B\cdot\alpha\)，其与 \(\alpha\) 的内积恰为 \(\nabla b\cdot\nabla r-b\Delta r\)。积分后等于 \(-2\int b\,\Delta r\)。严格处理零曲线时，用第二节的 \(r_\varepsilon\) 和 \(b_\varepsilon=\Re(\bar c(F-c))/r_\varepsilon\) 先分部积分。\(|\nabla b_\varepsilon|\le C/r\)，\(|\nabla r_\varepsilon|\) 有界，\(|\Delta r_\varepsilon|\le |f|+C/r\)，可支配收敛。因此
\[
 \left|D(c)-\int(J_U-|c|^2B)\cdot\alpha\right|\le8T|c| .\tag{4}
\]

## 4　环流、长度与穿孔圆盘

在分布意义下 \(\operatorname{curl}\alpha\) 是 \(2\pi\) 倍的 \(\Gamma_c\) 有向积分流。在曲线外，补零的 \(F-c\) 有局部 Lipschitz 相位，弱梯度正是 \(\alpha\)，故不规则边界处没有额外项。曲线附近在横向坐标 \(x=\Re(F-c),y=\Im(F-c)\) 下对应一形式为 \((x\,dy-y\,dx)/(x^2+y^2)\)，其分布外微分为 \(2\pi\) 倍的定向横向点质量。挖去半径 \(\varepsilon\) 的小盘后取极限即可由正向圆周积分检查符号。

取
\[
 A_U=\operatorname{curl}\left(\frac1{4\pi|\cdot|}*J_U\right).
\]
补零的 \(J_U\) 连续紧支、无散，牛顿核导数局部可积，故 \(A_U\) 连续且 \(\operatorname{curl}A_U=J_U\)。又 \(\operatorname{curl}A_P=B\)。在 \(\alpha\) 支撑外截断向量势，必要时作光滑卷积，因势及其旋度在所用紧集上一致收敛，可分部积分得
\[
 \int (J_U-|c|^2B)\cdot\alpha
       =2\pi\oint_{\Gamma_c}(A_U-|c|^2A_P)\cdot dx .
\]
代回 (3)、(4) 即证 (2)。若该值没有取到，左式必为零，立即推出 (1)。若正则值满足 (1)，则
\[
 \operatorname{length}(\Gamma_c)\ \ge\
 \frac{E-16T|c|}{2\pi(\|A_U\|_{L^\infty(\bar\Omega)}
                +|c|^2\|A_P\|_{L^\infty(\bar\Omega)})}.
\]
取 \(\omega=d\) 有 \(F=1+s/e^{ikd\cdot x}\)，在穿孔盘中取负实数趋于边缘即得到第一节的过冲下界。

## 5　真实远场给一条更长的直径

设严格嵌套、两壁光滑连通、同测，取整个夹层。若 \(c\ne0\) 未被 \(F\) 取到，则连续的 \(F-c\) 在全空间无零，故有连续实相位提升 \(\theta\)。其在夹层内光滑，且在每张壁上为常数。两个常数可以相差 \(2\pi\) 的整数倍，不能直接合并。

由 \(\operatorname{div}J_{U-cP}=0\)，\(D(c)=\int J_{U-cP}\cdot\nabla\theta\) 等于两张壁的相位常数各乘该壁总通量之和。以各自实体的外法向 \(\nu\) 计算，在任一壁上都有
\[
 \int J_{U-cP}\cdot\nu\,dS
   =-\Im\left(\bar c\int e^{-ik\omega\cdot x}\partial_\nu U\,dS\right)
   =4\pi\Im(\bar c A(\omega)).
\]
第一步用 \(U=0\) 与 \(\int B\cdot\nu=0\)。第二步用补零时 \((\Delta+k^2)U=(\partial_\nu U)dS\)，出射修正为负法向密度的单层势。外壁处由公共外域场相同及内体场跨外壁光滑，法向迹也相同。夹层的内壁方向要反过来，但当两端通量都为零时不影响结论。所以若 \(\Im(\bar c A(\omega))=0\) 则 \(D(c)=0\)，由 (3) 即得双倍半径。若 \(A(\omega)=0\)，这个改进适用于该探针的全部相位。

## 6　反证能力的边界

- 已有内体场及候选室的相位能量、尺度估计时，只要证明某个允许的 \(c\) 未取到，或其有向曲线环流与 (2) 不合，就可排除该候选。固定真实内体，若场在整个物理外域都满足 \(|s|\le1\)，则没有包含突出片的比较体。仅此定性情形也能从旧的非零绕数推出。
- 前四节实际上对任意具有两独立实相的有界零迹 Helmholtz 场都成立，故不能把它们当成排除所有双重特征值的额外矛盾。[旧的同心球 Herglotz 例子](../chamber-phase-winding.md)有两个共同零壁，球谐度一的复角因子产生绕数，必满足环流结论。它的入射不是本题给定的单束实平面波，不能充当本题反例。第五节则调用了真实同测的两张壁和同一份远场。
- 即使限制 \(m=2,r=1\)，本证明也未给出对所有实际内体统一的、与能量无关的过冲门槛。尚需从真实单束的出射修正得到与这些量化要求冲突的上界。没有把任意指定的 \(c\) 当成另一次实验，也没有假定比较体凸、轴对称或处于低频。
