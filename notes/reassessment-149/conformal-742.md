# 第 742 轮　排除移动球心与变化平面，完成一般解析压力相位定理

[736](pressure-736.md) · [741](umbilic-741.md)

**定理。** 任意原题单件和任意实解析环境函数 \(R\)。若一个开壁片上 \(e^{-iR}\partial_\nu U\) 为实，该片必含稠密开解析子片。相位的代表不必在壁外与总场有任何关系。以下从 741 的反设继续，沿用全部记号。独立 AI 提出第二次互补检验与共形分解，此处写出计算及远区反证。

## 一　再次使用双零条件

现在 \(F=PB=-TA\) 在壁上双零。用 \(D=\alpha I+X\otimes V+V\otimes X\)，在 \(PF=-[P,T]A-T^2B\) 中替换
\[
 D:\nabla^2 A=\alpha\Delta A-V\cdot \nabla(F+bA)-2V\cdot D\nabla A .
\]
再消去 \(\Delta A\)，保留的 \(\nabla A\) 项为
\[
                   -4\Lambda\cdot\nabla A,\qquad
             \Lambda=\nabla b-2DV-bV .
\]
其余仅含 \(A\) 零阶、\(F\) 至多一阶、\(B\) 至多二阶。

**第 744 轮修订。** 原三变量系统中 \(T^2B\) 换坐标会出现 \(B_r\) 乘逆图 \(H\) 的二阶导数。它在壁上不贡献冻结符号，却在邻域中超过末行对 \(H\) 的一阶限制。引入独立未知量 \(G=TB\)，实际解满足
\[
 PA=G,\qquad PB=F,\qquad PG=TF+[P,T]B,\qquad PF=-[P,T]A-TG.
\]
分别在后两行用
\[
 D:\nabla^2 B=\alpha\Delta B+V\cdot\nabla(G-bB)-2V\cdot D\nabla B
\]
和上面的 \(A\) 公式，再把 \(\Delta B,\Delta A\) 由前两行消去。这样右侧在全邻域内至多一阶，末行的 \(\nabla A\) 系数不变。由 \(B\) 二阶全零及 \(X\) 切壁，\(G,\nabla G,\nabla^2 G\) 在壁上为零（第三导数项为 \(X\) 沿壁微分 \(B\) 的二阶导数）。

仍用 \(r=A/q\)，逆图 \(H\)。列 \(H,B,G,F\) 权 \(2,3,3,3\)，内行权 \(0,-1,-1,-1\)，边界 \(B=G=F=F_r=0\) 对应 \(h_j=3,3,3,2\)。变换后的 Laplace 项均以 \(\Delta r=(G-(k^2-p^2)A)/q\) 消去逆图二阶导数。冻结后 \(\Delta h=\Delta\beta=\Delta g=0\)，后两式利用 \(B,G\) 二阶全零，且 \(TF\) 的系数变分含 \(F_r=0\)。零迹迫 \(\beta=g=0\)。末行涉及 \(H\) 的主项由 \(-4\Lambda\cdot\nabla A\) 及 \(F_{rr}=-4q\Lambda_n\) 产生（\(G\) 一阶全零）。因此
\[
       \Delta f=-4q(\Lambda_n \partial_r h-\Lambda_T\cdot\nabla_y h),
                      \qquad f=f_r=0 .
\]
如 736 第一节，若 \(\Lambda_n\ne0\) 则互补，迫使壁解析。因此 \(\Lambda\) 切壁。若与 \(X\) 独立，则两道解析流又给解析壁。故 \(\Lambda\parallel X\)，而且按解析零集论证它在环境邻域中成立。

## 二　产品坐标

取 \(t=R\)，沿 \(X/p^2\) 的流保持横坐标 \(y\)，则欧氏度量写成
\[
       g=p^{-2}dt^2+h_t,\qquad \partial_t h_t=(2K/p)h_t .
\]
这里 \(h_t\) 表示指标为 \(t\) 的面度量。\(K\) 沿水平面常数，因为对切向有 \(\partial_i N=K\partial_i x\)，交换两次偏导立得。下标 \(\perp\) 表示向等相面投影。由
\[
 D(N,N)=p p_t,\quad V_\perp=\nabla_\perp p/p,\quad
 V_N=(p_t-K)/2,\quad b=p(2K+p_t)
\]
算得
\[
 0=\Lambda_\perp=p\nabla_\perp p_t-(p_t+K)\nabla_\perp p
   =p^2\nabla_\perp\big((p_t+K)/p\big).
\]
故 \(p_t+K=\gamma(t)p\)。取正的 \(\omega\) 使 \(\omega'/\omega=\gamma\)，令 \(ds=dt/\omega,\ \Omega=\omega/p\)。有 \(\partial_t\log\Omega=K/p\)，从而
\[
                g=\Omega^2 (ds^2+h_0(y)).
\]
此处 \(h_0=\Omega^{-2}h_t\) 与 \(s\) 无关。真实壁为柱壁，因为 \(\partial_s\) 平行于 \(X\)。

## 三　共形换元与变量分离

记 \(g_0=ds^2+h_0,\ l=\log\Omega\)，以下导数和内积指 \(g_0\)。平坦性的两个分量为
\[
 (\Omega^{-1})_{sy}=0,\qquad
 \mathrm{Scal}_0=4\Delta_0 l+2|\nabla_0 l|^2 .
\]
为核算，可将 Christoffel 差
\(C^i_{jm}=\delta^i_j l_m+\delta^i_m l_j-(g_0)_{jm}l^i\)
代入 Ricci，得
\(0=\mathrm{Ric}_0-\nabla^2_0l+dl\otimes dl-(\Delta_0 l+|\nabla_0l|^2)g_0\)。
取混合项及迹即可。由 \(\Delta_g=\Omega^{-2}(\Delta_0+\nabla_0l\cdot\nabla_0)\)，
\(Z=\Omega^{1/2}U\) 解
\[
    (\partial_{ss}+\Delta_{h_0}-\mathrm{Scal}_0/8+k^2\Omega^2) Z=0 .
\]
相同公式亦见[共形换度量公式](https://web.math.utk.edu/~afreire/teaching/m668s23/Conformal_change_formulas.pdf#page=2)。在真壁上乘积法导只比原法导多正实因子。此坐标变换实解析，保留无解析子片条件。


由 736 第二节，乘积法导为 \(a(y)\phi(s)\)，\(\phi=e^{it(s)}/\sqrt{t'(s)}\)。并有
\[
       \partial_s(k^2\Omega^2+\phi''/\phi)=0
\]
在环境中成立，因 \(\mathrm{Scal}_0\) 只依横坐标。特别 \((\Omega^2)_{sy}=0\)。又 \(u=\Omega^{-1}\) 满足 \(u_{sy}=0\)，故 \(6u^{-4}u_s u_y=0\)。由实解析性，局部仅有 \(\Omega=\Omega(s)\) 或 \(\Omega=\Omega(y)\)。

## 四　两个分支都不可能

**第一支。** \(\Omega=\Omega(s)\)。此时 \(\lambda=k^2\Omega^2+\phi''/\phi\) 为常数，\(E=(\partial_{ss}+k^2\Omega^2-\lambda)Z\) 与 \(Z\) 解相同方程，因为横向部分独立且可交换。柱壁上 \(E\) 有零 Cauchy 数据，故恒零。令 \(dr=\Omega ds\)，则法线为单位速直线（度量 \(dr^2+\Omega^2 h_0\)）。由 741，取初始等相面，若 \(K=0\) 即平面，否则 \(x-N/K\) 在面上恒定，即球面。沿直法线得到平行平面或同心球。

平面时 \(\Omega\) 恒定，得到平移方向二阶导为常数乘 \(U\)，由 736 远区反证。球面时记离中心距离为 \(\rho\)，有 \(\Omega=a\rho,\ a>0,\ \partial_s=\pm a\rho\partial_\rho\)，所以
\[
    0=\Omega^{-1/2}E=(-a^2\Delta_{S^2}+a^2/4-\lambda)U.
\]
球面算子可写成绕心三角导数的平方和，故该式在整个连通外域延拓。在远处取与 \(d\) 不平行的固定方向 \(\hat r\)，除以 \(\rho^2 e^{ikd\cdot x}\) 再令 \(\rho\to\infty\)，仅剩 \(a^2k^2(1-(d\cdot\hat r)^2)\)，矛盾。散射项及其有限阶笛卡尔导数为 \(O(1/\rho)\)，足够。

**第二支。** \(\Omega=\Omega(y)\)。此时 \(\mu=\phi''/\phi\) 常数，零 Cauchy 数据给 \((\partial_{ss}-\mu)Z=0\)。向量 \(Y=\partial_s\) 为欧氏 Killing 场，故 \(Y^2 U=\mu U\)。由 \(\partial_i Y_j+\partial_j Y_i=0\) 轮换微分得二阶导全零，故 \(Y=c+\omega_0\times x\)。又 \(Y^\flat=\Omega^2 ds\) 给 \(Y\cdot\operatorname{curl}Y=0\)，所以 \(c\cdot\omega_0=0\)。平移情形已排，余下为纯旋转。此线性系数方程同样传到整个外域，远区除以距离平方乘纯束得 \(d\parallel\omega_0\)，否则二阶主项非零。沿避开真件的远处完整大圆积分，纯束恒定且散射项一致小，故 \(\mu=0\)。周期性给 \(YU=0\) 于远区，传回到壁片。因 \(\Omega\) 不依 \(s\)，乘积法导必独立于 \(s\)，与 \(a(y)\ne0,\ t'(s)>0\) 矛盾。证毕。

本轮未把“稠密开解析子片”提升到“每点解析”。当压力相位只在不可控的光滑坐标中给出时，不满足环境解析假设。
