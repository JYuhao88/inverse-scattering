# 第 110 轮　相对负半圈的壁源与横向权

[第 109 轮半圈体积乘积](round-109-half.md) · [第 109 轮室与参考场](round-109.md) · [薄层反查](round-109-slab.md)

固定内侧参考体 \(D\)，\(X_D=\mathbb R^3\setminus\bar D\)，\(P=e^{ikd\cdot x}\)，\(U_D=P+s_D\) 为原题物理场。写
\[
 a+ib=\bar P U_D,\qquad b_d=d\cdot\nabla b,\qquad
 E_D=\{x\in X_D:a(x)<0\},\qquad
 g_D=\Re(\bar P\,\partial_{\nu_D}U_D)=\partial_{\nu_D}a .
\]
\(\nu_D\) 指向流体。\(E_D\) 恰是相对散射实部低于 \(-1\) 的开集。记 \(\pi_d\) 是到 \(d^\perp\) 的正交投影，\(\psi=\psi(\pi_d x)\) 为光滑实权。在以下积分涉及的闭集上要求
\(\psi\ge0,\ -\Delta\psi\ge0\)，只需在这些集合上满足。所有式子保留物理长度。

## 1　严格嵌套的双壁读数

假设 \(D\Subset O\) 严格同测，令 \(\Omega=O\setminus\bar D,\ E=E_D\cap\Omega\)。\(U_D\) 在 \(\partial O\) 零迹，且其向外法导等于 \(U_O\) 的真壁法导，故可同样定义 \(g_O\)。记
\[
 W^\pm_J(\psi)=\int_{\partial J}\psi (g_J)_\pm\,dS,
 \qquad r_+=\max(r,0),\quad r_-=\max(-r,0).
\]
有同一个有限非负内域测度 \(\gamma\) 满足
\[
\begin{split}
 2k\int_E\psi\, b_d
 &= W^+_D(\psi)+W^-_O(\psi)
        +\int_\Omega a_+(-\Delta\psi)+\int_\Omega\psi\,d\gamma\\
 &= W^-_D(\psi)+W^+_O(\psi)
        +\int_\Omega a_-(-\Delta\psi)+\int_\Omega\psi\,d\gamma .
\end{split}                                                       \tag{1}
\]
因此仅用常数权，就有
\[
 4k\int_E b_d
   \ \ge\ \int_{\partial D}|g_D|\,dS+\int_{\partial O}|g_O|\,dS .
                                                                  \tag{2}
\]
保留两个单侧等式还有 \(2k\int_E b_d\ge\max(W^+_D(1),W^-_D(1))\)。此检验不需要 \(\Omega\) 的体积或谱重数。允许任意横向调和权，但在要丢掉正项时必须保留权的非负性。

**证明。** 室内有 \(\Delta a=2k b_d,\ \Delta b=-2k\,d\cdot\nabla a\)。凸截断给
\[
 \gamma=\Delta a_+-2k1_{\{a>0\}}b_d
       =\Delta a_-+2k1_E b_d\ \ge0 .
\]
两种表达式相同，因为 \(a\) 实解析且在连通的物理外域远处趋于一，故室中零集为零体积。此处的测度只在开室内定义。

将 \(a_\pm\) 从室内补零，拉普拉斯还有壁项
\((\mp\partial_{\nu_\Omega}a)_+dS\)。为验证并控制 \(\gamma\) 的总量，可在上式的内域分布中把测试函数乘以 \(\eta_\varepsilon=\min(1,\operatorname{dist}(x,\partial\Omega)/\varepsilon)\)。严谨地先把距离减去一个正小量后取正部，再作局部光滑逼近，最后把小量降至零。分部时 \(\int_\Omega\psi\nabla a_\pm\cdot\nabla\eta_\varepsilon\) 沿内法线趋于上述壁项。在法导非零处用一阶展开，法导为零处因零迹整个梯度也为零，统一有界给支配收敛。先以一测试并用单调收敛得 \(\gamma\) 有限，再换一般权。内壁的室外法向是 \(-\nu_D\)，外壁为 \(\nu_O\)。最后由 \(b\) 零迹和 \(d\cdot\nabla\psi=0\)，有 \(\int_\Omega\psi b_d=0\)。故正部和负部的两个式子在左边都只剩下 \(E\) 上的同一积分。证毕。

## 2　只用参考场，且保留纵向导数的符号

令
\[
 K_D=\{x\in\overline{X_D}:a(x)\le0\}.
\]
它由出射衰减有界，包含真壁和任何同测外壁。其横向投影的闭凸包包含整个可能夹层的投影，因为每条横向线性函数在有界开集闭包上的最大值落在边界。以下在该闭凸包要求权和负拉普拉斯非负。

对任意有限组两两不交的有界开室 \(\Omega_j\subset X_D\)，只要 \(U_D\) 在每个室的全部边界连续取零，记 \(E_j=E_D\cap\Omega_j\)，就有
\[
 4k\int_{E_D}\psi b_d
 \ \ge\ 4k\sum_j\int_{E_j}\psi b_d
 \ \ge\ \sum_j\int_{\Omega_j}|a|(-\Delta\psi).
                                                                   \tag{3}
\]
若某室为严格同测夹层，该室的右端还可加
\(\int_{\partial D}\psi|g_D|+\int_{\partial O}\psi|g_O|\)。
这一步允许用**完整 \(E_D\) 上的有符号积分**替代未知 \(E\) 上的积分，不能只凭集合包含就作此替换。

事实上对一般室，取 \(a_+\)、\(a_-\) 的光滑凸截断，在绝对值小于 \(\epsilon\) 时为零，导数模至多一。补零后取极限得
\[
 2k\int_{E_j}\psi b_d\ge\int_{\Omega_j}a_\pm(-\Delta\psi).
\]
正部仍用 \(b\in H^1_0(\Omega_j)\) 的延零分部，归属由零值截平。对 \(X_D\setminus\bigcup_j\overline{\Omega_j}\) 只用负部，截断紧支于该开集，因 \(a\to1\) 且各边界 \(a=0\)。故剩余的 \(E_D\) 上 \(\int\psi b_d\ge0\)，得到 (3)。测试时可在所有积分支撑以外截断权。严格夹层的拉普拉斯壁项另由 (1) 保留。

## 3　即使实壁法导全零也有正下界

写
\[
 v_k=\frac{4\pi^4}{3k^3},\qquad
 T_D=\sup_{0<\tau<1}\left(2v_k\tau-
                        \int_{X_D}(\tau-|a|)_+\,dx\right)>0 .
\]
每个室内有两独立实相，因任何非平凡固定实相都不能在物理外域的一片开集恒零。可取一条变号实相，其两个符号部给 Faber–Krahn 下界 \(|\Omega_j|\ge2v_k\)，见第 109 轮。于是 \(\int_{\Omega_j}|a|\ge T_D\)。又 \(|a|\to1\)，零集为零体积，所以扣项在 \(\tau\downarrow0\) 时为 \(o(\tau)\)。这是一个正的单体读数。

任取 \(y_0\in d^\perp\)，置
\[
 R=\max_{x\in K_D}|\pi_d x-y_0|,\qquad
 \psi_R(x)=\frac{R^2-|\pi_d x-y_0|^2}{4},\qquad
 B_D=\sup_{E_D}(b_d)_+ .
\]
空集的上确界在此取零。因 \(-\Delta\psi_R=1\)，若有 \(N\) 个这样的室，则
\[
                  4k\int_{E_D}\psi_R b_d\ \ge\ N T_D .            \tag{4}
\]
若有严格同测夹层，则只用 \(D\) 的检验为
\[
 \boxed{\quad
 4k\int_{E_D}\psi_R b_d\ \ge\
 T_D+\int_{\partial D}\psi_R |g_D|\,dS,\qquad
 2k\int_{E_D} b_d\ \ge\ \max(W^+_D(1),W^-_D(1)).
 \quad}                                                          \tag{5}
\]
进而未知夹层的负部体积满足
\[
 \boxed{\qquad
 |E|>\frac{T_D+\int_{\partial D}\psi_R |g_D|\,dS}{kR^2 B_D}.
 \qquad}                                                         \tag{6}
\]
这里先对 \(E\) 自身用 (1)，再用 \(\psi_R<R^2/4\) 几乎处处。正下界迫使 \(B_D>0\)，若它为零则无室。同理对任意单室，去掉分子中的壁项后 (6) 仍成立。还可用 \(E_D\) 上 \(4k\psi_R(b_d)_+\) 的递减重排替代常数上界 \(kR^2 B_D\)，积分至候选体积必须至少达到 (6) 的分子。

对固定 \(D\)、任意固定正紧频段和全部实入射方向，去掉壁项的体积下界可取共同正数。取 \(y_0=0\)，由第 109 轮的外场一致界，\(R,B_D\) 有共同有限上界。所有 \(\{|a|\le 1/2\}\) 在同一固定球内，且当 \(\tau\downarrow0\) 时 \(|\{|a|\le\tau\}|\) 一致趋零。否则取收敛实验子列，在固定球的流体部分由逐点收敛和极限 \(a\) 的零集零体积，支配收敛给出矛盾。因此取同一小 \(\tau\) 和频段内最小 \(v_k\) 即可一致下界 \(T_D\)。

这给出与室体积无关的正下界，所需的横向尺度、导数和扣项均由参考体的同一束场确定。\(R\) 只量横向范围，可以平移 \(y_0\) 分别检验。若极大值来自远处且与室无关的负部，检验会变弱。没有得到对所有实体统一的绝对常数，也未证明所有真实实验都违反 (5)。薄层反查没有给出 \(\bar P U_D\to1\) 的整外域出射匹配，不能用它取得这里的紧集和正扣项。以上为纸笔推导，未经外部同行评审或 Lean 核验。
