# 第 161 轮　单一行波、填充外壁的能量与两侧整室压力

[第 157 轮主图](strategy-157.md) · [第 153 轮](public-153.md) · [第 65 轮的向量乘子](../audit-20261212/round-sixty-five-positive.md) · [第 159 轮压力](dominant-159.md)

这里回到原题真实纯行波。仍用 \(kx\) 为坐标、频率一，远幅按新坐标 \(e^{ir}A/r\) 计。给出一条对任意固定 N 及 X 候选的必要不等式。不要求存在共同星心，使用同一份完整复远幅和公开面上的**整室**法导空间，可有口袋。物理场配一个沿入射方向紧贴的实相位，得到一个大于填充体静电容量的严格余量。它能用静态外问题在一小块下游区域上给出下界。最后写成允许任意重数的矩阵检验。未证明矩阵检验总能排除同测。

## 1　只用一张外壁与给定行波

令 \(H\) 为一件原题光滑实体的闭包，或两件的填充并 \(\mathbb R^3\setminus G\)，外域 \(G\) 连通，外壁 \(\Gamma=\partial H\) 分片光滑 Lipschitz。后一种情形只在假想同测已给出可达横交或严格嵌套后使用，见[接触约化](../audit-20261212/high2.md)。不要求隐藏部分有这种分类。\(p=e^{id\cdot x}\)，\(U=p+s\) 在 \(G\) 为实际场，\(q=\partial_n U\) 用实体指向 \(G\) 的法向，\(s\) 出射。积分用 \(dS\) 或 \(dx\)，\(h_H(\xi)=\sup_{y\in H}\xi\cdot y\)。定义
\[
 \phi(x)=\min_{y\in H}\{d\cdot y+|x-y|\},\quad
 B_H(A)=2\int_{S^2}h_H(\omega-d)|A(\omega)|^2-8\pi\Re A(d),\quad
 N_\Gamma(q)=\int_\Gamma x\cdot n\,|q|^2 .
\]
令 \(h\) 为 \(H\) 的外部静电势，壁值一、无穷远趋零，\(4\pi\,\mathrm{cap}(H)=\int_G|\nabla h|^2\)。则
\[
 \boxed{\quad B_H(A)-N_\Gamma(q)
 =4\pi\,\mathrm{cap}(H)+\int_G|\nabla(e^{-i\phi}s+h)|^2
 >4\pi\,\mathrm{cap}(H).\quad}                                      \tag{1}
\]
棱边处不另加棱项。对填充体，\(U\) 只在 \(G\) 使用，每块光滑壁的外侧场取自相应原件，故至棱处梯度有界。这里不声称任意棱域散射解都具有有界梯度。

**证明。** \(\phi\) 为一阶 Lipschitz，等于 \(d\cdot x\) 于 \(H\)，在 \(G\) 可微处梯度模为一（取任一达到下确界的点，用接触的光滑距离函数）。在无穷远有一致展开
\(\phi(r\omega)=r-h_H(\omega-d)+O(1/r)\)。对散射场取
\[
 J=2\Re[(x\cdot\nabla\bar s+\bar s+i\phi\bar s)\nabla s]
                     +x(|s|^2-|\nabla s|^2).
\]
由乘积法则与 Helmholtz 方程，
\[
 \operatorname{div}J=|\nabla s|^2+|s|^2-2\nabla\phi\cdot\Im(\bar s\nabla s)
                  =|\nabla(e^{-i\phi}s)|^2.
\]
相位只求一阶弱导数。半径 \(r\) 外球上的法通量密度为
\(r(|\partial_r s-i s|^2-|\nabla_T s|^2)+2\Re(\bar s\partial_r s)
  +2(r-\phi)\Im(\bar s\partial_r s)\)。
积分极限为 \(2\int h_H(\omega-d)|A|^2\)。在壁上 \(s=-p,\ \nabla s=nq-idp\)，代入得
\[
                  J\cdot n=x\cdot n\,|q|^2-2\Re(\bar p q).
\]
内边界取 \(-n\)。出射表示 \(A(\omega)=-(4\pi)^{-1}\int_\Gamma e^{-i\omega\cdot x}q(x)\) 给 (1) 左端等于 \(\|\nabla(e^{-i\phi}s)\|_2^2\)。可先删去半径 \(\epsilon\) 的棱管，固定场通量有界、管壁面积趋零。等价地分片取 Lipschitz 迹。因 \(w=e^{-i\phi}s\) 有迹负一且 \(O(1/r)\)，\(w+h\) 由无穷远截断及零迹逼近属于齐次零边能量空间，故与 \(h\) 作梯度配对为零。得等式。

取开柱
\[
    T=\{x\in G:\ x-td\in\operatorname{int}H\text{ 对某 }t>0\}.
\]
它包含从任一内球沿 \(d\) 的远端直柱。由三角不等式及定义 \(\phi=d\cdot x\) 于 \(T\)。若 \(w=-h\)，则 \(s=-ph\) 在此处满足 Helmholtz 方程，故 \(\partial_d h=0\)，违反 \(h>0\) 及沿柱趋零。这证明严格号。

**显式留量。** 对任意非零实 \(\psi\in C_c^\infty(T)\)，在 \(T\) 有
\((\Delta+2i\partial_d)(w+h)=2i\partial_d h\)。分部及 Cauchy 给
\[
 \int_G|\nabla(w+h)|^2\ \ge\
 L(\psi)=\frac{4|\int_T\psi\,\partial_d h|^2}
                      {\int_T(|\nabla\psi|^2+4\psi^2)} .              \tag{2}
\]
可取某项严格正。实测试很重要，向量系数 \(-\nabla\psi+2id\psi\) 的模平方恰是分母。多个不交支撑可将这些下界相加。无需预知实测值或未知夹层解。

## 2　同一外区与两个独立的内部延拓

沿用 \(X_i,Q_i\) 记号，令 \(\Gamma_i=X_i\cap\Gamma\)，\(v_i=U_i|_{Q_i}\)，\(q_i\) 为第 \(i\) 件的真法导。若匹配，则对**同一** \(H\) 和同一相位 \(\phi\)，
\[
 \begin{aligned}
 B_H(A)-N_{\partial D_i}(q_i)
   &=\int_G|\nabla w|^2+2\|v_i\|^2_{L^2(Q_i)},\\
 N_\Gamma(q)&=N_{\partial D_i}(q_i)+2\|v_i\|_2^2 .                    \tag{3}
 \end{aligned}
\]
在 \(X_i\) 用上述乘子，\(\phi=d\cdot x\) 仍在整张 \(\partial D_i\) 成立。在 \(Q_i\) 积分的能量为 \(\int_{Q_i}|\nabla v_i-idv_i|^2\)，因为入射的调制是常数。整个 Dirichlet 空间内有梯度正交，且 \(\|\nabla v_i\|_2=\|v_i\|_2\)，见[第 159 轮 §2](dominant-159.md)。在 \(G\) 各自都取 \(w\)。这给出 (3)，包括某个 \(Q_i\) 为空的情形。两个 \(Q_i\) 中可以各有同一个口袋，(3) 没有令两份 \(v_i\) 在那里相等。压力差一式自身是熟悉的伸缩恒等式。新增条件是伸缩后还须留下 (1)–(2) 的外部余量。

对单件 \(D_i\)，若只用自身相位计算 (1)，与这里的左边相差显式的
\[
                 2\int_{S^2}(h_H-h_{\bar D_i})(\omega-d)|A|^2 .
\]
故不能在 (3) 中不加代价地把 \(h_H\) 改成 \(h_{\bar D_i}\)。式 (1) 用的是支撑函数而非预设凸性，容量和室仍按原几何。

## 3　只在完整模态上核验

对 \(Q_i\) 使用所有差室的频率一 Dirichlet 本征空间直和 \(E_i\)，复化。若有非空室不共振则先排除。余下室数由体积有限和 Faber–Krahn 有限。令 \(E=E_1\oplus E_2\)。在 \(\Gamma_i\) 光滑开片上取 \(E_i\) 的外法导，法向从 \(H\) 指向 \(G\)，合成 \(D:E\to L^2(\Gamma)\)。严格地说，先在每个开片内取光滑迹，再把 \(E\) 限制到合成后全局平方可积者。假想真元一定在内，因法导来自另一真件的场，棱为面积零。检验只需这一个有限维子空间，记作 \(E'\)。可再加入已有的完整拼接约束，不能随意丢掉某个重根模。记
\[
 \mathcal Fv(\omega)=-\frac1{4\pi}\int_\Gamma e^{-i\omega\cdot x}Dv(x),\quad
 \ell(v)=\int_\Gamma\bar p\,Dv,\quad
 B(v)=N_\Gamma(Dv)-2\int_{S^2} h_H(\omega-d)|\mathcal Fv(\omega)|^2 .
\]
入射 \(p\) 固定，所有积分都只用几何、完整室及平面波。若同测，则必有同一个 \(v\in E'\) 满足
\[
 \begin{split}
 2\Re\ell(v)-B(v) &> 4\pi\,\mathrm{cap}(H),\\
 2\Re\ell(v)-B(v) &\ge 4\pi\,\mathrm{cap}(H)+L(\psi),\\
 \Im\ell(v)+\|\mathcal Fv\|_2^2&=0 .                                 \tag{4}
 \end{split}
\]
末行来自出射流量和整壁零迹，亦即前向光学恒等式。若 \(A\) 已知可另加 \(\mathcal Fv=A\)，其为全方向的相等。有限个角矩仅可放松条件。

**一个可直接排除的矩阵条件。** 在 \(W=D E'\) 取正交基，以 \(q\in W\) 作变量，在 (4) 中相应地把 \(\mathcal F,\ell,B\) 都写成 \(q\) 的函数。任取实 \(\lambda\)，令 \(C_\lambda\) 表示 Hermitian 型 \(B+\lambda\|\mathcal F\|^2\)，令 \(b_\lambda^*q=(1+i\lambda/2)\ell(q)\)。若
\[
 C_\lambda\succeq0,\qquad b_\lambda\in\operatorname{ran}C_\lambda,\qquad
 b_\lambda^*C_\lambda^\dagger b_\lambda
                       \le4\pi\,\mathrm{cap}(H),                    \tag{5}
\]
则不同测。最后一项也可换为严格小于 \(4\pi\,\mathrm{cap}(H)+L(\psi)\)。确实，左侧正是 \(2\Re\ell-B\) 减去 \(\lambda\) 倍末行之后的无约束上确界，配方即可。若有实测值，只需在相应仿射子空间取上界。可把 \(h_H\) 换成易算的上界放宽检验，不能反过来。

**保留两侧的质量。** 若 \(D_i\) 关于所选原点星形，则 (3) 给
\[
                   B_H(A)>4\pi\,\mathrm{cap}(H)+2\|v_i\|^2 .
\]
当两侧均有同一星心，若 \(A\) 不在 \(\mathcal F E'\) 内已排除，否则
\[
        B_H(A)>4\pi\,\mathrm{cap}(H)+\|\mathcal F^\dagger A\|^2.      \tag{6}
\]
这里逆在 \(E'\) 取两室总二范数的最小值，由两侧必同时满足 (3) 再平均得到。对 N 用内件星形即可，空的一侧可略，逆项前系数取二。对各自不同星心，可分别平移原点后用单侧式，须同时改写 \(h_H\) 和法导压力的坐标。不能仅由 \(A\) 的各向强度恢复 \(\Re A(d)\)。

## 4　检验边界

* 单一行波提供了 \(\phi=d\cdot x\) 的精确壁值和下游直柱。若改为 R60 或 R105 的光滑入射，一般不存在把所有壁上散射值调制为负一的实相位。R141 单列零迹也不够。R80 两件各自的 Gram 计数不提供同一 \(q\) 和 \(\mathcal Fv\)。R133 若只保留填充体外的真空，(1) 仍可成立，室内 (3) 的能量化简却缺真空本征方程。
* 只有 (1) 而无完整迹空间或室质量时，每件真实外体自身都通过，不能据此反证。矩阵 (5) 可能无合适的 \(\lambda\)，且 (6) 的右端需要全谱信息。未证明一般正定性，也未给超过既有几何覆盖的实例。下一步须找有重根、两侧同时非空的具体案例或检验 (5) 是否必然被某一方向的放松元击穿。
* 上述推导使用[已有乘子](../audit-20261212/round-sixty-five-positive.md)的标量版本、真实场和外部静态容量。本稿的支撑函数相位、下游严格性及双侧压缩是项目内纸笔推导，未作完整 Lean 或外部评审。
