# 第二十三轮　特征法向也能延拓的横截图

[本轮报告](round-twenty-three.md) · [Danus 事实 1b06cbcd51268b3f](../../experiments/danus/signed-runs/round23-double/1b06cbcd51268b3f.md) · [独立审稿 a3fcf969d69db184](../../experiments/danus/signed-runs/round23-double/verification.json) · [应用到同一焦盘](round-twenty-three-disk.md)

## 1　局部命题

设复坐标为 \(A,B,s\)，原点附近的实 \(C^2\) 定义函数 \(\delta\) 在复直线 \(B=s=0\) 的一小盘上满足
\[
                 \delta=0,\qquad d\delta=\Re dB.
\]
设 \(F\) 在 \(\delta>0\) 一侧全纯并满足
\[
                4F_{AB}+F_{ss}+k^2F=0.
\]
若有经过原点的全纯图 \(A=h(B,s)\)，且图的正侧上 \(F=0\)，则 \(F\) 在原点有全纯延拓。只知道有趋于原点的零芽就够了，因为 \(\delta\) 限制到图上微分仍非零，局部正侧连通。

这个条件允许图的复法向为特征向量，也不要求场靠近 \(\delta=0\) 有任何增长界。对[最小凸载体](round-twenty-two-carrier.md)的支撑管，令 \(L=n+it\)，\(n,t\) 为实正交单位向量。在 \(Z_0=p+cL,\ \Re c>0\) 附近取
\[
 A=\bar L\cdot(Z-Z_0),\quad B=L\cdot(Z-Z_0),\quad s=(n\times t)\cdot(Z-Z_0).
\]
管的定义函数 \(\delta=n\cdot(\Re Z-p)-|\operatorname{proj}_{n^\perp}\Im Z|\) 满足所需条件。对复解析面 \(D=0\)，只需 \(\nabla D(Z_0)\cdot L\ne0\)，因为 \(\partial_A Z=L/2\)。此处复点积双线性。

## 2　双重积分中移动的下限

在固定小盒上沿 \(B,s\) 展开，有
\[
 |\delta-\Re B|\le C(|B|+|s|)^2 .
\]
固定充分小的 \(a>0\)，再取充分小的 \(\rho>0\)。对小正数 \(\varepsilon\)，切片 \(B=\varepsilon,\ |s|\le a\sqrt\varepsilon,\ |A|\le\rho\) 严格安全，缩小 \(a\) 后在 \(|B-\varepsilon|\le\varepsilon/4\) 亦然。令 \(f(A,s)=F(A,\varepsilon,s)\)。以下在大盒
\[
 |A|<\rho,\qquad |B-\varepsilon|<2\varepsilon,\qquad |s|<a\sqrt\varepsilon
\]
上工作，取 \(\varepsilon\) 使得 \(|h|\le\rho/4\)。用直线积分定义
\[
 R=f(A,s)-f(h(B,s),s),\qquad
 Tu=-\frac14\int_\varepsilon^B d\beta
       \int_{h(B,s)}^A(\partial_s^2+k^2)u(\alpha,\beta,s)\,d\alpha .
\]
在安全小盒上直接积分方程，利用图上的零值，得到 \(F=R+TF\)。内层下限固定为 \(h(B,s)\)，若换成 \(h(\beta,s)\)，积分后会多出沿移动曲线的导数。先作偏导再插入端点。大盒的各盘凸，故 \(T\) 保持全纯性。

## 3　两次阶乘补偿两阶导数

固定图在一个与 \(\varepsilon\) 无关的小双盘上的 Lipschitz 常数 \(L_0\ge1\)，用坐标差的绝对值之和度量。对正整数 \(N\) 设
\[
 \eta=a\sqrt\varepsilon/(2N)<1,\quad b=|B-\varepsilon|,\quad
 r=|A-h(B,s)|,\quad C_k=(2+k^2)/4.
\]
若 \(|u|\le M\) 于大盒，则在 \(s\) 半径减去 \(j\eta\) 后，\(0\le j\le N\) 有
\[
 |T^ju|\le M(C_k/\eta^2)^j
       \frac{b^j[r+L_0(b+j\eta)]^j}{(j!)^2}.
\]
归纳时在 \(|s'-s|\le\eta\) 用上一步。由于 \(\beta\) 在直线段上，
\[
 |\alpha-h(\beta,s')|+L_0(|\beta-\varepsilon|+(j-1)\eta)
 \le |\alpha-h(B,s)|+L_0(b+j\eta).
\]
Cauchy 导数估计和零阶项连同系数 \(1/4\) 至多付出 \(C_k/\eta^2\)。积分 \(|\beta-\varepsilon|^{j-1}\) 得 \(b^j/j\)，另一线段积分给出 \([r+L_0(b+j\eta)]^j/j\) 上界。两次积分各给一个分母。

取 \(j=N\)，用 \(N!\ge(N/e)^N\)。在 \(s\) 半径减半的盒上，上界变为
\[
 M\left[\frac{8e^2 C_k}{a^2}
   \left(\frac54\rho+L_0(2\varepsilon+a\sqrt\varepsilon/2)\right)\right]^N.
\]
先选 \(\rho\)，再选 \(\varepsilon\)，使方括号小于 \(1/2\)。因此 \(\sum_{N\ge0}T^N R\) 一致收敛到覆盖原点的全纯函数。在安全小盒上 \(F\) 有有限上界，同一估计给 \(T^N F\to0\)，故级数等于真实场。沿 \(A=s=0,\ B>0\) 回到原点附近，局部安全半侧的连通性完成相合。整个过程只需固定一个小 \(\varepsilon\)。

## 4　检验边界

若同时去掉图的横截性，就有局部反模型。在 \(\Re B>0\) 取
\[
                  F=(A-\sqrt B)e^{iks},\qquad D=A^2-B .
\]
它解方程，在正根分支上为零，零芽趋于原点。原点 \(D_A=0\)，法向为特征，且 \(F\) 无全纯延拓。该例只是一个局部全纯解，没有给出声软闭壁和物理入射。结合[上轮的非特征二重根论证](round-twenty-two-width.md)，对处处正则且沿空直线至多二次的壁，真正阻止延拓的接触必须同时满足两个退化条件。
