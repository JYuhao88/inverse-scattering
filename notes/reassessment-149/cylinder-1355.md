# 第 1355 轮　相切频率球和有限条直线

[本轮主稿](drift-1355.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　抛物尺度引理

写 \(x=(y,z)\in\mathbb R^2\times\mathbb R\)，频率为 \((\eta,\sigma)\)，用 \(e^{ix\cdot\xi}\) 合成。取有限维实向量值有界整解 \((\Delta+1)E=0\)，
\(P=c e^{iz}+\bar c e^{-iz},\ g=-2P\cdot E\)。设
\[
 \big|\,|E|^2-g\,\big|\le C\left(\frac{|E|}{1+|x|}+
                                      \frac1{(1+|x|)^2}\right).       \tag{1}
\]
取光滑实偶截断 \(\chi\) 在零点附近为一，支在半径 \(1/4\) 的球内，令 \(g_0=\chi(D)g\)。设横面上有有限条过原点直线，对支集避开它们和原点的任意 \(\varphi\in C_c^\infty(\mathbb R^2)\) 有
\[
        \int g_0(Ry,0)\varphi(y)\,dy=O_{\varphi,N}(R^{-N})
                                    \quad(\forall N).                 \tag{2}
\]
则
\[
 A(R)=\int_{|y|\le R,\ |z|\le R^2}|E|^2=O(R^2),\qquad
 \int_{|x|\le R}|E|^2=O(R) .                                         \tag{3}
\]
特别 E 是球面二范数密度的 Herglotz 波。只在时间零的一张平面上使用 (2)。

## 二　切片

移频给 \((\Delta^2+4\partial_z^2)g=0\)，频率支在以 \(\pm e_3\) 为心的两单位球面上。将 \(g_0\) 在 \((Ry,R^2t)\) 取值，新频率满足
\[
 |\sigma|=R^2(1-\sqrt{1-|\eta|^2/R^2})\le C|\eta|^2 .                \tag{4}
\]
允许给每个缩放前乘一个实常数。若缩放后的 g 在温和分布中有界，则同样缩放的 \(g_0\) 有界，两者差弱趋零。这是因为 \(\chi(\eta/R,\sigma/R^2)\) 乘任一 Schwartz 测试后趋于原测试，有界分布族等度连续。

对同样缩放的 \(g_0\)，配任意横向 Schwartz 测试后得到的时间函数在紧区间上有所有阶的一致界。若有全时空分布极限，各个时间切片及其导数也收敛到极限的对应切片。在频域将横向变换测试乘 \(e^{it\sigma}\)，再乘
\(\chi_1(\sigma/(1+|\eta|^2))\)，其中 \(\chi_1\) 光滑紧支且在 (4) 所需闭区间的邻域为一。所有 t 导数都是 Schwartz 测试，在紧时间区间一致有界。再用 t 测试积分恢复原配对，故所得确为真实切片。

## 三　柱积分的反证

若 \(A(R)/R^2\) 无界，因 \(A(R)\le C R^4\)，可选 \(R\to\infty\) 使
\[
 A(R)/R^2\to\infty,\qquad A(sR)\le2s^5A(R)\quad(s\ge1).
\]
从比值趋于无穷的起点以后取 \(A(r)/r^5\) 达到其上确界一半的位置即可。取
\[
            \mu_R=\frac{R^4}{A(R)}|E(Ry,R^2t)|^2\,dy\,dt.
\]
单位闭柱质量一，各放大柱有统一多项式界。抽取子列在温和分布中趋于非零正测度 \(\mu\)，非零由覆盖闭柱的非负测试保证。由
\(\int_{|y|\le r,\ |z|\le r^2}(1+|x|)^{-2}dx\le C r\)
及 Cauchy 不等式，(1) 的误差在 s 倍柱上相对 \(A(R)\) 为
\(O((s^6R/A(R))^{1/2}+s R/A(R))\)。故用同系数缩放的 g 也在温和分布中趋于 \(\mu\)，可再换成 \(g_0\)。缩放后的算子为
\((\Delta_y+R^{-2}\partial_t^2)^2+4\partial_t^2\)，于是
\[
                     (\Delta_y^2+4\partial_t^2)\mu=0 .
\]

上节说明 \(\mu_t\) 对 t 光滑地取值于横向分布，且每个 t 都是正测度，由时空正性和连续性即得。由 (2)，\(\mu_0\) 支在那些直线和原点上，因为归一系数至多多项式大。在不含原点、只碰一条线的小圆盘取非负紧支光滑截断 \(\rho\)，以该线的有符号距离 b 作 \(\varphi=b^4\rho\)。函数 \(\langle\mu_t,\varphi\rangle\) 在零点取最小值零，却有
\[
 0\le\left.\partial_t^2\langle\mu_t,\varphi\rangle\right|_{0}
     =-\tfrac14\langle\mu_0,\Delta_y^2\varphi\rangle
     =-6\langle\mu_0,\rho\rangle .
\]
故原点外全部消失。再用 \(|y|^4\rho\) 及 \(\Delta_y^2|y|^4=64\) 消去原点。正性使一阶初值也为零，先用非负测试再线性分解。横向 Fourier 化后在每个紧频区解二阶时间方程得 \(\mu=0\)，矛盾。这里可直接乘以依赖 \(\eta\) 的光滑基本矩阵之逆，零频亦无奇性。

## 四　回到球

由柱界及 (1)，\(R^2g(Ry,R^2t)\) 在温和分布中有界。第二节给 \(R^2g_0(Ry,R^2t)\) 的切片界。取非负光滑紧支 \(\varphi(y),\psi(z)\)，分别在单位闭球为一，则
\[
 \left|\int g_0(x)\varphi(y/R)\psi(z/R)\,dx\right|
       \le C R^2\int|\psi(Rt)|\,dt=O(R).
\]
用 g 替换时，误差任意幂衰减，因为高支乘子在零点附近为零，改成单位尺度后测试的高频尾在全部 Schwartz 半范数下任意幂小，而 g 有界。将 (1) 右边控制成 \(\tfrac12|E|^2+C'/(1+|x|)^2\) 后吸收，即得球界。

用光滑紧支的单位质量核在频率空间半径 \(1/R\) 磨光 \(\widehat E\)。由 Plancherel 和球积分界，结果的二范数至多 \(C\sqrt R\)，支在单位球面的 \(1/R\) 管内。和光滑紧支函数配对取极限，管内的测试二范数乘 \(\sqrt R\) 趋于球面测试二范数的固定倍数。于是 \(\widehat E\) 由球面二范数密度给出。
