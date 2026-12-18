# 第 168 轮　从总增长定位到背向壁片和法向分布

[分片指数下界](support-168.md) · [第 161 轮式 (1)、(3)](hull-161.md) · [第 32 轮](../audit-20261212/round-thirty-two-drift.md)

以下全部使用物理坐标。固定 N 或公开横交 X，仍令 \(T_i\) 为各件的隐藏壁，\(T\) 为它们并的闭包。用两壁计重记号
\[
 E=\sum_i\int_{T_i}|q_i|^2,\qquad M=\sum_i\int_{T_i}|q_i|,
 \qquad S=\sum_i|T_i|,\qquad
 m=2\sqrt2\,\pi g_0\exp\!\left(\frac{k g_0^3}{8\sqrt2(g_0+D)^2}\right).
\]
此 \(M\) 不含 \(1/(4\pi)\)。若同测，则 \(M\ge m,\ E\ge M^2/S\)。把 \( |q_i|^2 dS/E\) 看成两片不交并上的概率测度 \(\nu\)，法向 \(n=n_i\)。不先假设存在高频同测列。

## 1　不能只靠同向法导压力

有
\[
             \left|\int n\,d\nu\right|\le 4kS/m.                      \tag{1}
\]
故对任意单位向量 \(a\) 和 \(0<\beta\le1\)，
\[
        \nu\{a\cdot n<\beta\}\ge\frac{\beta-4kS/m}{1+\beta}.
\]
这是平方模的分布，与复法导本身的相位平均不同。

在波数一的归一坐标上，对同一实体将[第 161 轮 (1)](hull-161.md)原点平移 \(c\)。相位减常数，散射修正也只因入射归一化乘常相位。能量不变，共同远幅的模和前向值不变，支撑函数减 \(c\cdot(\omega-d)\)，压力减 \(c\cdot\int n|q|^2\)。故该整壁向量积分为 \(2\int(\omega-d)|A|^2\)。对两原件相加减填充体一次，公开面抵消，向量等式仍给同一右侧。用隐藏层光学式 \( \|A\|^2=-\Im\sum\int_{T_i}\bar p q_i\)，得向量积分的模不超过四倍归一坐标总变差。回物理坐标，面二范数不变，总变差变为 \(kM\)，故得 (1)。

## 2　任何中心都要有足够的背向压力

对每个非空 \(Q_i\)，取真实物理坐标中的光滑向量场 \(Y_i\)，使 \(Y_i\cdot n_{Q_i}\ge1\) 在每个光滑边界片上。这样的场存在。隐藏区域中只有自身壁，公开交线处两个面的相应外法向不相反，取同一个严格正向量，局部缩放再单位分解。定义
\[
 C=\max_i 2(\|\operatorname{sym}DY_i\|_\infty+\|\operatorname{div}Y_i\|_\infty)
\]
（矩阵用算子范数）。可取任意更大有限常数。对任意中心 \(c\)、\(H\subseteq\bar B_b(c)\)，令 \(w=(y-c)\cdot n\)，则
\[
    \boxed{\quad \int w\,d\nu <
         -2/C+\frac{2\sqrt{1+4k^2 b^2}\, S}{m} .\quad}                \tag{2}
\]
因而令 \(\lambda=2/C-2\sqrt{1+4k^2b^2}\,S/m\)，对 \(0<\sigma<\min(\lambda,b)\) 有
\[
        \sum_i\int_{T_i\cap\{w<-\sigma\}}|q_i|^2
              > \frac{\lambda-\sigma}{b-\sigma}\frac{m^2}{S}.          \tag{3}
\]

**证明。** 在 \(Q_i\) 对真实零迹模 \(v_i\) 积分
\[
 Z_i=2\Re[(Y_i\cdot\nabla\bar v_i)\nabla v_i]
                         +Y_i(k^2|v_i|^2-|\nabla v_i|^2).
\]
边界通量为 \(Y_i\cdot n_{Q_i}|\partial_{n_{Q_i}}v_i|^2\)，包括公开部分时只增大所需上界。散度为导数二次型 \(2\Re(DY_i\nabla v_i\cdot\nabla\bar v_i)\) 加
\((\operatorname{div}Y_i)(k^2|v_i|^2-|\nabla v_i|^2)\)。用零迹模能量恒等式，
\(E\le C k^2\sum_i\|v_i\|_2^2\)。每级实际场在自己外域光滑到壁，故可在交线删管取极限。

在物理坐标中，以同一 \(c\) 求压力，[第 161 轮 (3)](hull-161.md)的两式相加给
\[
       N_T+2k^2\sum_i\|v_i\|_2^2=N_\Gamma,\qquad N_T=E\int w\,d\nu .
\]
再由该文 (1) 给
\(N_\Gamma<2\sqrt{1+4k^2b^2}\,M\)。
确实在波数一坐标下用隐藏层前向读数 \(\ell\)，有 \(B_H\le 2\Re\ell-4kb\Im\ell\)，\(|\ell|\le kM\)，而压力缩放为 \(kN_\Gamma\)。合并并除以 \(E\) 得 (2)。把 \(w\) 按 \(-\sigma\) 分区、用 \(w\ge-b\)，即得 (3)。

**应用边界。** 对任意固定几何，\(C,b\) 按物理长度固定。若存在趋于无穷的匹配波数列，则对每个固定中心和每个 \(0<\sigma<\min(2/C,b)\)，该背向区都要承受指数级面二范数。若对某个中心在该区能另证次指数上界，高频即排除。式 (1) 与 (2) 必须由同一个概率分布同时满足。它们不排除所有非星形陷获几何。对单频若 \(\lambda\le0\)，不能从 (3) 强行断言存在背向片。当壁处处非负支撑时，大波数矛盾与[老乘子](../audit-20261212/round-thirty-two-drift.md)兼容。
