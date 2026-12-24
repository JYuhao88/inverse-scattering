# 第 1470 轮　正极小二次估计复核，端点只损失一项截断对数能量

[二次稿](quadratic-1470.md) · [极限源](limit-1469.md) · [投影零阶](angle-1463.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**内部纸笔复核及加强候选。** 取二次稿的全部环境。以下沿有非零弱极限 v 的子列，记 \(a=\sqrt E\)。当 \(\sigma\to0\) 时必有
\[
                         a=O_v\big(\sigma^2(1+|\log\sigma|)\big).    \tag{1}
\]
实际上对数可换为下面的静态测度能量，若后者一致有界，则 \(a=O_v(\sigma^2)\)。无需另设真外压无零。下文只对趋零的正 \(\sigma\) 写式子；若 \(\sigma=0\) 有无穷多项，二次稿的弱收敛结论已排除非零极限。

## 一　原估计核查

未见妨碍二次稿主结论的缺口。

* \(r\) 取自然球面条件。若 \(\eta\in\mathcal V\) 且在 \(\Sigma\) 迹零，把外侧部分补零入 K，仍属 \(\mathcal V\)，可先在 \(\Sigma\) 旁截去薄带，再用沿法线 Hardy。将其靠球部分以固定截断分开，余项是 \(\phi\) 的允许变分。故 \(b(\phi,\eta)=\int_{\partial B}\eta\partial_\nu\phi\)，没有把该项直接置零。取 \(\eta=(\pm r-D)_+\) 时，先以在逐项材料附近为零的一阶函数逼近 r，再用 \(D\ge0\) 和正部连续性，确得 \(\eta\in\mathcal V\)。球上的 \(|\partial_\nu\phi|\) 同时支配两号，比较方向正确。
* 在 \(\mathfrak a\) 中用 \(w_v+\rho_v\phi\) 测试合法。对称式在精确两槽同时减 \(\epsilon_u,\epsilon_v\) 后差一个**正** \(\mathfrak a(\epsilon_u,\epsilon_v)\)。因 \(\Delta u=0\) 在零壁，\(\partial_\nu\rho_u=-(\Delta\tau)q_u/2\)，两法导积的实部为零时乘积在法向确实消失两阶。这里 u 的 \(\Delta u=0\) 只指壁上取值。
* \(\sigma\) 可以大于 a。取 \(\kappa=a+\sigma\) 后，若 \(\sigma^\gamma=O(a)\)，则 \(\kappa^{2-2\epsilon}/a\to0\) 对 \(2-2\epsilon>\gamma\) 成立。反向沿非零弱极限子列逐个 \(\gamma\) 反证，给二次稿 (1)。以下只需该结论中的 \(a=o(\sigma^{3/2})\)。

## 二　定量的二维对偶

用二次稿的 B、K、\(\Sigma,r,\phi,\tau\)。取非负光滑截断 \(\chi\) 支于固定离轴内壁领，在后文 \(\rho\) 乘子的支撑上为一。令 \(\mu\) 为下列正测度向二维子午面 \((\rho_{\rm phys},z_{\rm phys})\) 的推前，
\[
 \sigma^{-1}\left[\chi(|\nabla\phi|^2+\phi^2)\,dx+
                                           |r|\,dS_\Sigma\right],
 \qquad
 D_\sigma=1+\iint\log^+\!\frac1{|x-y|+\sigma^2}\,d\mu(x)d\mu(y).
\]
总质量至多三（取 \(\chi\le1\)），因为 \(\int_\Sigma |r|\le 2\sigma\)。因此 \(D_\sigma\le C(1+|\log\sigma|)\)。

若二维固定紧支函数 H 满足
\[
              \|H\|_{H^1}\le C,\qquad
              \|H\|_{C^{0,1/2}}\le C\sigma^{-3/4},
\]
则 \(\int |H|\,d\mu\le C'\sqrt{D_\sigma}\)。确实在尺度 \(t=\sigma^2\) 磨光测度，配对误差至多 \(C\sigma^{-3/4}\sqrt t\)。磨光测度的负一阶范数平方由 \(CD_\sigma\) 控制：二维 \((1-\Delta)^{-1}\) 的核
\[
   \int_0^\infty e^{-s}(4\pi s)^{-1}e^{-|x|^2/(4s)}\,ds
                      \le C(1+\log^+(1/|x|))
\]
按 \(|x|^2\) 和 1 将积分分段即得。用非负单位紧支光滑核两次平均后，\(|x|>4t\) 区直接比较，\(|x|\le4t\) 区用尺度 t 积对数，上界为 \(C(1+\log^+(1/(|x|+t)))\)。用 \(|H|\) 的一阶界即可。

改进二次稿 (2) 为
\[
     \|r\|_2+\|\phi\|_2\le C\sigma\sqrt{D_\sigma},\qquad
     \int\tau^2(|\nabla r|^2+|\nabla\phi|^2)\le C\sigma^2 D_\sigma.    \tag{2}
\]
沿用该稿尺度 \(\ell=\sigma\) 的固定域对偶 v*，即单位轴对称二范数输入磨光后求解。在三维的 \(H^2\) 界为常数，\(W^{2,4}\) 界至多 \(C\sigma^{-3/4}\)，由卷积及固定光滑边值问题。离轴领中按二维换元，\(\rho=v_*/\tau\) 带截断向内延拓，有
\[
        \|\rho\|_{H^1}\le C,\qquad \|\rho\|_{W^{1,4}}\le C\sigma^{-3/4}.
\]
由沿法向积分公式，积分参数代换只损失 \(\lambda^{-1/p}\)，在 \(p=2,4\) 都可积。固定内领的 \(\partial_\tau v_*\) 延拓也同样。二维嵌入允许用上段对偶。

还需控制 \(b(\phi,\rho\phi)\) 的交叉项。设 \(d=\max_{K_j}\tau_+\)，则 \(0\le\phi\le d\le C\sqrt\sigma\)。前两个不等式由最小提升截在 \([0,d]\) 上即得，粗材料可先用 \([0,d+\eta]\) 截断，近材料给定值仍在截断范围内，再令 \(\eta\downarrow0\)。最后一式是二次稿的连通截面盘估计。于是
\[
 |b(\phi,\rho\phi)|
      \le \sigma\int |\rho|d\mu+
                      \|\phi\|_\infty\|\nabla\phi\|_2\|\nabla\rho\|_2
      \le C\sigma\sqrt{D_\sigma}.
\]
移回原二范数测试给 \(\phi\) 的估计；球边固定领的齐次性给 \(\partial_\nu\phi\) 同阶。再用第一节的比较解 D，其一阶界仍为 \(C\sqrt\sigma\)。两侧 Neumann 球条件的对偶分部中，\(\Sigma\) 项由 \(\sigma\int|\partial_\tau v_*|d\mu\) 控制，球项由 \(\partial_\nu\phi\) 的新界控制。移回 g 的误差 \(C\sqrt\ell\sqrt\sigma=C\sigma\)。这给 r 的界。带权梯度估计沿用二次稿的 \((\tau-2d)_+^2\phi,\tau^2r\) 测试，近层 \(d^2\sigma=O(\sigma^2)\)，得 (2)。

于是按二次稿 (3)–(5)，对底端法导积实部为零的固定 u、P 有
\[
                     |\Re L(u,P)|\le C\sigma^2 D_\sigma.           \tag{3}
\]
一般测试仍用 \(|L|\le C\sigma\) 乘固定内领有限光滑范数。

## 三　移动面积和外压零点不再损失幂次

在本节使用已知 \(a=o(\sigma^{3/2})\)。仍写 h 为移动中圈在极限圈上的法图。声称
\[
                           \|h\|_{H^1}\le C\sigma .                 \tag{4}
\]
这里是一维角圈范数。先看二次稿的无额外中圈源的场 \(w_u\)。在围住极限中圈的固定小领，\(\|w_u\|_{C^l}\le C_l\sigma\) 对任意固定阶 l 成立。确实对小领内任意光滑轴对称体源 F，以固定 K 的对应出射场 P 配对，由 \(P-\rho_P\phi\) 测试与双线性对称性有
\[
                           \int w_u F=L(u,P).
\]
与极限稿 (11) 同一首行，右边无移动面源项。因两领正距，P 在 K 领各固定阶由 \(C_l\|F\|_1\) 控制。故在小领有上确界 \(C\sigma\)，再缩领用内估计即可。

取 \(F_*=w_u|_{\Gamma_j}\) 按法图配准，故 \(\|F_*\|_{C^5}\le C\sigma\)。由二次稿 (6) 或对 \(w-w_u\) 单独测试，\(\|(w-w_u)|_{\Gamma_j}\|_{H^1}\le Ca\)。结合二次稿 (7) 先取任意 \(\epsilon<1/4\)，得到
\[
              xh+F_*=R,\qquad \|R\|_{H^1}=o(\sigma^{3/2}).
\]
x 作为两实向量有有限个共同零且都是简单零。证明只用 [1463 第四节 (7)](angle-1463.md)，把底端改为中圈，逐个实投影在此端的全部零阶和至多二；该上界之前的交替射线论证不要求投影在此壁取两号。若两分量同时至少二阶，消去二次项的非零实投影将有至少三阶零，违背上述界。每份非零投影本身不能恒零，由 Cauchy 唯一性。

因此在一小角段内可取实分量 \(x_l\) 离零，或具有唯一简单零 \(\theta_*\)。在第一种情形令 \(h_0=-F_{*,l}/x_l\)，在第二种令
\[
           h_0=-\frac{F_{*,l}-F_{*,l}(\theta_*)}{x_l},\qquad
           h-h_0=\frac{R_l-R_l(\theta_*)}{x_l}.
\]
各片 \(h_0\) 的四阶范数 \(O(\sigma)\)，\(h-h_0\) 的二范数由 Hardy 不等式给 \(o(\sigma^{3/2})\)。用固定单位分解相加，h 的四阶范数有界，插值给误差在一阶范数为 \(o(\sigma^{9/8})\)。证得 (4)。

取二次稿的 \(F_j=(m/m_j^*)\bar J/s\)。将固定 K 的 Green 核与 J 配对时，面积因子已消，核差在源角的一阶二范数由 \(C\|h\|_{H^1}\) 控制，对核的内领空间导数同样成立。故 \(\|P_j-P_0\|_{C^3(\text{内领})}\le C\sigma\)。左侧 \(\Re\int_{\Gamma_j}w F_j\) 的线性项仍由 \(q\cdot J=0\) 消失，余项由一维 \(H^1\) 乘法和 (4) 给 \(O(\sigma^2)\)。结合 (3) 得
\[
   a\left|\Re\int_{\Gamma_j} v_j^* P_j\right|
                         \le C\sigma^2D_\sigma+Ca\sqrt\sigma .
\]
括号趋于 \(4\pi\int mW|v|^2>0\)，吸收即有 \(a\le C_v\sigma^2D_\sigma\)，证 (1)。

若 \(\mu\) 的所有弱星极限无原子，则 \(D_\sigma=o(1+|\log\sigma|)\)。确实先固定小距离 r，距离至少 r 的对数有固定上界，余下除以总对数至多常数乘 \(\sup_x\mu(B_r(x))\)，先取列上极限再缩 r 即趋零。若 \(\mu(B_r(x))\le C r^\alpha\) 有统一正幂界，逐环求和即 \(D_\sigma=O(1)\)。这些是静态测度上的充分条件，未从原同测假设推出。尤其不能把 (1) 本身写成无条件的二次界。
