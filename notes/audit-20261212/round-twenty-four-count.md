# 第二十四轮　从一个盘缘点数全部光滑候选

[本轮报告](round-twenty-four.md) · [盘缘分支](round-twenty-four-rim.md) · [原有有限性与球谱计数](../single-wave-finite-fiber.md)

沿用盘缘稿的记号。只要求固定的参考体 \(O=\{D<0\}\) 属于该四次族，允许 \(q_1=q_2<q_3\)，不对其他候选施加轴、次数、相对位置、尺寸、曲率或重数限制。每一实验只使用一个 \(k>0,\ d\in S^2\)，同一实入射方向的全部观测方向复远场。

**定理。** 所有实现该数据的非空有界连通光滑声软域，外域连通，连同 \(O\) 在内共 \(N(k,d)\) 件。令 \(p\) 为任一盘缘点，\(n\) 为平面内向外单位法向，取
\[
 x(t)=p+\left(\frac{t}{1-t}\right)^2 n,\quad 0<t<1,\qquad
 U(t)=F(x(t)),\quad P(t)=e^{ikd\cdot x(t)},\quad H(t)=1-|U(t)-P(t)|^2.
\]
则
\[
 \boxed{N(k,d)\le\sum_{U(t)=0}\operatorname{ord}_t U
     \le\sum_{H(t)=0}\operatorname{ord}_t H\le C_O(1+k).}
\]
两个和只取开区间内的实零点。若能在其中一条射线上证明只有参考壁处一个简单的总场零点，就在该实验下得到对任意光滑比较体的唯一性。尚未证明每次实验都存在此种射线。还不能用有限精度抽样断言没有遗漏零点。

## 1　固定复邻域上的频率增长

[Danus 事实 bf3ab66644517b6c](../../experiments/danus/signed-runs/round24-uniform/bf3ab66644517b6c.md) · [核验 c976b0f18fc6c032](../../experiments/danus/signed-runs/round24-uniform/verification.json)

下称受控，指在固定的复邻域有 \(C\exp(Ck)\) 上界，允许收小邻域，常数不依赖 \(k,d\)。先在物理外域和穿过参考壁的固定领内建立控制。令 \(u^s\) 为散射修正，\(f=-P\) 为壁值，\(q=\partial_\nu u^s\)，\(M=x\cdot\nabla+1-ik|x|\)。Morawetz 乘子给出
\[
 \operatorname{div}\left[2\Re(\overline{Mu^s}\nabla u^s)
        +(k^2|u^s|^2-|\nabla u^s|^2)x\right]
     =|\nabla u^s-ikx u^s/|x||^2.
\]
无穷远通量消失，故按体外法向的壁通量非正。密度为
\[
 (x\cdot\nu)(|q|^2+k^2|f|^2-|\nabla_T f|^2)
       +2\Re[(x_T\cdot\nabla_T\bar f+(1+ik|x|)\bar f)q].
\]
由 \(x\cdot\nu\ge c>0,\ |\nabla_T f|\le k\) 得 \(\|q\|_2\le C(1+k)\)，总场法导亦同。将总场在体内零延拓，外域场就是入射减去总场法导的出射单层势。于是远离壁的固定小复邻域受控，靠壁实侧的局部 \(L^2\) 范数也受控，因 \(|x-y|^{-2}\) 在三维局部可积。

在四维提升为 \(e^{kb}F(x)\) 后调和，解析壁柱上迹为零。内部截断能量估计给出小盒 \(H^1\) 范数。这里需要**统一**解析半径。考虑固定外侧盒内边界片零迹的调和 \(H^1\) 闭子空间。任一固定边界点的每个有限阶 Taylor 系数由边界正则性连续。由解析 Dirichlet 边界正则性，所有系数绝对值至多为 \(j^{1+\text{阶数}}\) 的闭集随整数 \(j\) 取并覆盖该空间。Baire 与线性给出系数的一致指数界乘以 \(H^1\) 范数。缩小并有限覆盖即得固定领。

延拓中保留控制有三个要点。

1. 若在包含 \(K\) 的凸集外受控，则它的支撑管内部紧集也受控。用稍大光滑凸面的层势表示，由正的管间隙选定积分面，距离根的支路固定。
2. [横截积分](round-twenty-three-double.md)与[折叠积分](round-twenty-four-rim.md)中另加一维提升变量，以该变量二阶导数代替 \(k^2\)。每步像弧长变量一样损失解析半径，Cauchy 常数只增一个固定量，收敛半径与频率脱钩。正高度可达根只取决于几何，两个图支中选用的子列和起始切片可对全部实验固定。
3. 三圆传播用有限串固定圆盘和平移，Taylor 系数的前置常数仍至多为 \(C\exp(Ck)\)。虚切圆逐点延拓后有限覆盖，球面均值在固定紧集上的核及导数也只付出同阶指数因子。

对于从壁到盘的**整个**区域，还需排除逐实验可延拓而半径趋零。令 \(\lambda>q_3\)，
\[
 r_j(\lambda)=q_j+\frac{q_j^2+4a}{\lambda-q_j},\quad
 R=\operatorname{diag}(r_j),\quad
 O_\lambda=\{x^{\mathsf T}Rx+a|x|^4<1\}.
\]
\(\lambda\) 从无穷降到 \(q_3\) 时，闭体从参考体收缩到焦盘。大参数时控制已在 \(\bar O_\lambda\) 外成立。若可行参数下确界 \(\lambda_0>q_3\)，外域取并得 \(\bar O_{\lambda_0}\) 外受控。在其壁上任一点 \(p\) 设 \(u=p\cdot p,\ v=(R+2au)p\)，\(\delta,G,A_0\) 仍按盘缘稿对原壁计算。直接有
\[
 (\lambda_0-Q)v=(\lambda_0-2au)G+4a(1+au^2)p,\quad p\cdot v=1+au^2,\quad
 G\cdot v=(\lambda_0-2au)\delta .
\]
故 \(A_0v=\lambda_0v\)。对 \(\mu>q_3\) 置 \(z=\mu+2au,\ m=p^{\mathsf T}(Q-\mu)^{-1}p,\ P_0=p^{\mathsf T}Qp\)。二次秩一更新得
\[
 \begin{aligned}
 \delta\frac{\det(A_0-\mu)}{\det(Q-\mu)}
 &=(1+4am)(\delta+P_0+(2z-\mu)u+z^2m)-4a(u+zm)^2\\
 &=1-au^2+\mu u+(\mu^2+4a)m\\
 &=1-au^2-\sum_j r_j(\mu)p_j^2.
 \end{aligned}
\]
右侧正导数，在 \(\lambda_0\) 为零，故 \(\lambda_0\) 是简单最大特征值。取 \(n=v/|v|\) 与任意实单位切向 \(t\)，原壁沿 \(L=n+it\) 的判别式为 \(4\delta(\lambda_0-t\cdot A_0t)>0\)。用上面的三条规则，可在每个壁点受控延拓，紧性允许再降低参数，矛盾。因此整个 \(K\) 外都有局部控制。

最后到盘缘，只有正负竖直方向要用受控折叠积分，其余方向用横截积分。对已经减去奇项的余项才作圆周有限覆盖，未假设接近例外方向时仍有统一的正判别式下界。射线 \(x=p+v^2 n\) 上 \(w=b=v^2/2,\ s=0\)，两根都是 \(v/\sqrt2\)。故 \(v=0\) 以及任何固定正实紧段都具有共同的全纯邻域和指数界。

## 2　末次触壁、重数和无穷远

[Danus 事实 3f0bc3d1bde4dc10](../../experiments/danus/signed-runs/round24-count/3f0bc3d1bde4dc10.md) · [核验 1117dc006b87fb0c](../../experiments/danus/signed-runs/round24-count/verification.json)

若某比较体的闭包不碰开射线，Rellich 与沿射线从远区延拓迫使比较场在整条射线上与 \(F\) 同芽。即使 \(p\) 在比较壁上，光滑正则性也使任何固定阶导数沿射线有界，与盘缘定理矛盾。因此每件体有末次相交，局部外侧从自由射线尾段可达，整张局部壁都落在 \(F=0\) 上。这里未要求比较体外域去盘后连通。

若多件体的末次触点相同，同一射线尾段保证两两公共可达。由可达相切排除事实 bc4270826eed634a，不同壁的切平面两两不同。对任意有限子族选同一个横截坐标，依次按各壁图定义函数光滑相除。已除掉的因子在下一张壁的稠密开集上非零，故商仍在下一张壁为零。限制回射线时，每个因子至少贡献一阶，即便射线与某一壁相切也成立。又 \(H=2\Re(U\bar P)-|U|^2\)，故替换成 \(H\) 不损失零阶。

在 \(t<1\) 的紧段，第一节给出 \(H\) 的全纯延拓，用散射项乘以其 Schwarz 反射代替模平方。近 \(t=1\) 令 \(R=(t/(1-t))^2,\ u=1/R\)。源 \(y\) 到观察点的距离为
\[
 R\sqrt{1+2u\,n\cdot(p-y)+u^2|p-y|^2}.
\]
减去 \(R\) 后是关于 \(u\) 在零点正则的函数。单层势去掉 \(e^{ikR}\) 后是 \(u\) 乘以受控的全纯函数。该相位在实轴上模为一，故 \(H\) 在 \(1\) 也有受控延拓且 \(H(1)=1\)。拼合得到 \([0,1]\) 的固定复邻域。取内含该段的固定单连通小域，以单位圆盘共形映到它，圆心送到 \(1\)。区间的原像位于 \(|z|\le r<R_0<1\)。Jensen 给出总重数至多
\((\log C+Ck)/\log(R_0/r)\)，证毕。

## 3　核验范围

[RayJensen.lean](../../InverseScattering/RayJensen.lean)证明了实解析零阶不降、给定每个复零点能容纳的标签数上界后用 Jensen 控制标签总数、同焦系数的严格单调性。[三项公理检查](../../experiments/devcloud/20261212T173116Z-b91393d1/lean-target-axioms.log)和[全库日志](../../experiments/devcloud/20261212T173219Z-f46a0a21/run.log)已存档。微分发散、射线必命中、光滑除法与共形参数的构造仍是纸笔部分。Lean 未证明上述散射定理。
