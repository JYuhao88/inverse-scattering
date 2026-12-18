# 第 320 轮　差室弦长、平面波投影和二倍相位的调和延拓

[早期半体积界](../traveling-chamber-scattered-mass.md) · [第 62 轮方向能量](../audit-20261212/round-sixty-two-energy.md) · [第 159 轮差室投影](dominant-159.md) · [第 168 轮支撑差](support-168.md)

## 1　固定对上的检验

取原题任意两件 \(D,O\)，\(P(x)=e^{ikd\cdot x}\)，只解参考件 \(D\) 的一次正问题 \(U=P+s\)，\(s\) 出射。记 \(G\) 为公共外域无界分支，\(K=\mathbb R^3\setminus G\)。取 \(\operatorname{int}K\setminus\bar D\) 的任一非空连通分支 \(\Omega\)，记 \(V=|\Omega|\)。若两件同测，则 \(U|_\Omega\) 为
\[
 E=\ker(-\Delta^D_\Omega-k^2)
\]
中的非零向量，这里上标指 Dirichlet，采用 \(H^1_0(\Omega)\)。确实，只有在 \(G\) 内先由 Rellich 和唯一延拓取得等场。由连续性，在 \(\partial K\) 上有共同零迹，在 \(\partial D\) 上有本件零迹。在室内将两实相在零值附近截断即得紧支逼近。非零性由 \(D\) 的连通外域及入射条件给出。下文不在有界公共口袋等同两场。

设 \(E\ne0\)，\(Q\) 是 \(L^2(\Omega)\) 到 \(E^\perp\) 的正交投影。取任意单位向量 \(v\)，\(b=d\cdot v>0\)，写 \(z=v\cdot x\)。定义
\[
 t=\max_{0\ne f\in E}\frac{\|\partial_v f\|^2}{k^2\|f\|^2}\in(0,1).
\]
可用任意较大的上界代替 \(t\)，包括 \(1\)。有限维性和非零紧支函数不可能沿某一方向处处平移不变给出所列开区间。沿 \(v\) 过 \(x\in\Omega\) 的直线在 \(\Omega\) 内取含 \(x\) 的那一开区间，长记 \(L_v(x)\)。不跨越空隙。令
\[
 G_v(\lambda)=\int_\Omega
    \operatorname{sinc}^2\!\left(\tfrac12 k(b+\lambda)L_v(x)\right)\,dx,
 \qquad \operatorname{sinc}r=\sin(r)/r .
\]
任意 \(\lambda\ge t/b\) 下，同测要求
\[
 \boxed{\quad
 \|s\|^2\ \ge\ \|Qs\|^2=\|QP\|^2
       \ \ge\ \frac{bV+\lambda G_v(\lambda)}{b+\lambda}.
 \quad}                                                               \tag{1}
\]
所有无标明范数均在差室。最左量直接与最右量比较时是**严格大于**。取 \(v=d,\lambda=t\)，在第 159 轮纯单束的 \(V/(1+t)\) 上增加 \(tG_d(t)/(1+t)\)。严格嵌套 \(D\Subset O\) 的全夹层上，这个增加量对每个入射方向都严格正，见 §3。第 62 轮还利用了实相符号分区等别的约束，本文未同其最终常数作全序比较。

例如对已知几何，可求 \(t\)，也可用[第 62 轮 §2](../audit-20261212/round-sixty-two-energy.md)的符号区上界（需要该处的变号假设），或直接取 \(1\)。对任意 \(\tau>0\) 必有
\[
 \int_{\mathbb R^3\setminus\bar D} (|s|^2-\tau)_+\,dx
      > \left(\frac b{b+\lambda}-\tau\right)V
                   +\frac{\lambda}{b+\lambda}G_v(\lambda).           \tag{2}
\]
左侧仅需一次正问题，且被积函数有界支。取 \(v=d,\lambda=t,\tau=1/(1+t)\) 保留了恰在旧方向能量阈值以上的质量。右侧 \(G_v\) 可只积一批已知**完整**弦，体积项仍按全室算。也可沿各不交差室相加。没有使用容量或源强上界。

## 2　端点相位消去和一块额外的几何损失

先让 \(f\) 为 \(E\) 中任意复向量，记 \(s_f=f-P\)，
\[
 A_\lambda=(\partial_v+ik\lambda)f-ik\lambda P,\qquad
 \mathcal P_\lambda=\text{在每条弦上投到 }\mathbb C e^{-ik\lambda z}.
\]
该算子用各弦上的一维 Lebesgue 积分定义，弦端距离为沿线首出开集的距离，可测。Fubini 与一维正交投影给出整个 \(L^2(\Omega)\) 上的正交投影。几乎每条线上每条弦的两个端点，\(f\) 的一维迹都为零。可取 \(C_c^\infty(\Omega)\) 逼近并选子列使几乎每条线的补零限制在 \(H^1(\mathbb R)\) 中收敛，故即使只删掉一个端点也成立。

因此 \(\mathcal P_\lambda A_\lambda=-ik\lambda\mathcal P_\lambda P\)，其平方范数为 \(k^2\lambda^2 G_v(\lambda)\)。以 \(zf\) 测本征方程取虚部，再对实部分部，得 \(\int\bar f\,\partial_v f=0\)。零迹又给 \(\int\bar P\,\partial_v f=ikb\int\bar P f\)。展开平方，
\[
 \begin{aligned}
 k^{-2}\|A_\lambda\|^2
    &=k^{-2}\|\partial_v f\|^2+\lambda^2\|f-P\|^2
                          -2b\lambda\Re\int\bar P f\\
    &=k^{-2}\|\partial_v f\|^2-b\lambda\|f\|^2
                    +\lambda(b+\lambda)\|s_f\|^2-b\lambda V .
 \end{aligned}
\]
于是有精确分解
\[
 (b+\lambda)\|s_f\|^2=bV+\lambda G_v(\lambda)
 +b\|f\|^2-\frac{\|\partial_v f\|^2}{k^2\lambda}
 +\frac{\|(I-\mathcal P_\lambda)A_\lambda\|^2}{k^2\lambda}.          \tag{3}
\]
取 \(f=(I-Q)P\) 即得 (1) 中纯几何的不等式。取 \(f=U\) 得到严格性。事实上若最后余量在任一非空开盒内为零，沿弦求导给
\[
   (\partial_v+ik\lambda)^2 U=-k^2\lambda(b+\lambda)P.
\]
由解析性延至 \(D\) 的全连通外域。无穷处二阶以内的散射修正导数均为 \(O(|x|^{-1})\)，而左边的纯波系数为 \(-k^2(b+\lambda)^2\)，矛盾。最后余量可在任一内含盒中以盒自身的短弦重作投影给严格正的下界，因为放开每弦上的拟合系数只会减小误差。用短弦时只替换最后的余量，不能把前面的 \(G_v\) 换成短弦版本。

**还可不求真实场。** 对任意非零 \(\psi\in C_c^\infty(\Omega)\)，置 \(h=(\Delta+k^2)\psi\)，则 \(h\ne0\)，\(\langle A_\lambda,h\rangle=0\)，因为 \(A_\lambda\) 仍是 Helmholtz 解。因此在 (1) 右边还可加
\[
 \frac{\lambda}{b+\lambda}
       \frac{|\langle\mathcal P_\lambda P,h\rangle|^2}{\|h\|^2}.      \tag{4}
\]
这是将 (3) 最后一项用 Cauchy 下界。多个试验可改用它们的 \(h\) 的张成空间作正交投影。这个量不由弦长单独决定，弦中点相位也进入。若 \(\Omega\) 为以零为心的球、\(v=d,\lambda=1\)，则
\(\mathcal P_1P=e^{-ikz}\operatorname{sinc}(2k\sqrt{R^2-|x-zd|^2})\)。
横向径向因子光滑且非常数，不可能在整个横盘调和，故有某个试验给严格增加。这里只检验几何项，不声称球差室能由同测对产生。

## 3　支撑点附近排除弦长落入格点

取单位向量 \(e\perp v\)，记 \(h_O(e)=\sup_{x\in O}e\cdot x\)。若
\[
                   h=h_O(e)>h_D(e),                                 \tag{5}
\]
则存在一间到达支撑面的差室 \(\Omega\)，对任意 \(c>0\)，在 \(e\cdot x\) 任意接近 \(h\) 的带内都有开族完整 \(v\) 弦的长度不在 \(c\mathbb Z\)。特别是 \(G_v(\lambda)>0\) 对任意 \(\lambda>0\) 成立。

取 \(p\in\partial O\) 使 \(e\cdot p=h\)。近 \(p\) 无 \(\bar D\)，\(O\) 的局部内侧属于一间 \(\Omega\)，且 \(p\in\bar\Omega\)。取 \(h_D(e)<a<h\)。在 \(e\cdot x>a\) 内，\(\partial\Omega\) 只可能来自 \(\partial K\)，且为 \(\partial O\) 的公开光滑片。确实每一个这样的边界点附近只有一张壁，外侧局部连通且碰 \(G\)，故全在 \(G\)。填充体不越过支撑面。由 \(\partial O\) 到 \(v^\perp\) 的投影的 Sard 定理，可在靠近 \(p\) 的 \(\Omega\) 内选点 \(x_n\to p\)，每条对应直线都与 \(\partial O\) 横截。因 \(e\perp v\)，整弦都在上述带内。

这些弦各有小开族，两个端点为沿 \(v\) 的光滑图 \(z_\pm(y)\)，中间没有其他边界。后者由端点的局部单图及去掉两端小段后的紧性保证。若在某个末带未出现所求开族，连续性使每个足够靠近支撑面的图对都有局部常差 \(z_+-z_-\)。于是上下端的两外法向相反。两列端点取收敛子列，两个极限都在 \(\partial O\) 的支撑面上，两外法向都为 \(e\)，矛盾。

严格嵌套时 (5) 对所有 \(e\) 成立，可用 \(v=d\)。全夹层连通也可直接由 \(D\) 外域连通和 \(O\) 内侧薄领连通看出，每个室内点都能沿 \(D\) 外域路径接到该领。横交时只要有某个横向支撑差，取该侧及 \(v=d\) 即可。若两件有支撑差但给定入射的横向看不见，可从差的开方向集中选 \(e\not\parallel d\)，用 \(d\) 到 \(e^\perp\) 的归一化投影作 \(v\)，此时 (1) 使用实际 \(b>0\)，不改入射。

事实上不同同测对不可能处处支撑值相同。否则凸包相同，任取一个有唯一支撑点的方向（例如凸支撑函数的一个可微方向）。共同极大点属于两壁且向外沿支撑法向直达 \(G\)，两外法向相同，违反[可达共切排除](../audit-20261212/high2.md)。因此至少一侧可用上述某个 \(v\) 取得严格弦损失。倾斜之后与同一 \(v\) 的旧方向估计比较，不保证优于 \(v=d\) 的一切旧界。

### 严格嵌套时弦均值还能给出第二个严格增量

对每个 \(D\Subset O\) 和每个 \(d\)，可取任意靠近 \(d\) 的 \(v\)，使对**每个** \(\lambda>0\) 都有某个内支试验 \(\psi\) 令 (4) 严格正。若给定 \(v=d\) 已有下述切线，则无需倾斜。

先取 \(p\in\partial D\) 为某方向 \(e\) 的唯一支撑点，第二基本形式正定（约定球为正），\(v\) 为单位切向。要求从 \(p\) 沿 \(+v\) 射出的射线首次碰 \(\partial O\) 时横截。设 \(y_0\) 是 \(p\) 在 \(v^\perp\) 上的投影，令 \(y=y_0-\varepsilon e\)。\(\varepsilon>0\) 小时，在这条平行线上取从内壁上端到外壁首触的弦，端点坐标记 \(a(\varepsilon),c(\varepsilon)\)。内壁在 \(p\) 的法截线有正曲率，沿 \(v\) 的正支给
\[
 a(\varepsilon)=v\cdot p+C\sqrt\varepsilon+O(\varepsilon),\qquad
 a'(\varepsilon)=C/(2\sqrt\varepsilon)+O(1),\qquad C>0.
\]
这是把光滑二阶接触图写成局部坐标的平方再求逆。\(c\) 则光滑至零。支撑点唯一使原切线不再碰 \(\bar D\)，横截保证首触持续，二者之间的紧段稳定，故这些弦确为差室完整弦，极限长度严格正。

固定 \(z_0\) 严格介于两端极限之间。在 \(y+z_0v\) 处，\(\mathcal P_\lambda P\) 等于光滑单位模因子 \(e^{ik d\cdot y-ik\lambda z_0}\) 乘
\[
 F(a,c)=\frac1{c-a}\int_a^c e^{ik(b+\lambda)z}\,dz .
\]
因 \(b+\lambda>0\)，在极限处 \(|F|<1\)，故
\(\partial_a F=(F-e^{ik(b+\lambda)a})/(c-a)\ne0\)。
沿 \(\varepsilon\) 的导数无界。每个 \(\varepsilon>0\) 足够小时，附近两端均横截，公式在空间开邻域成立。极限点 \(y_0+z_0v\) 仍在室内，因而该投影即使按几乎处处意义也不能在室内等于光滑 Helmholtz 解。若所有 (4) 都为零，分布方程与内正则性恰会给出这样的光滑代表，矛盾。故可以在极限点任意小的内邻域中找到试验。

最后核验切线的存在。取接近 \(d^\perp\) 的支撑方向 \(e\)，同时是支撑函数可微方向和 \(\partial D\) 的 Gauss 映射正则值。两要求各去掉球面零测集。支撑点唯一，支撑性和正则性给第二基本形式正定。将 \(d\) 投到该点切平面并归一化得初选 \(v\)。在单位切丛上取 \((p,v)\) 的小开邻域 \(M\)，以后 \(e\) 随 \(p\) 取外法向。正定性及唯一支撑在此保持，后者由局部严格凸性和远处紧集的支撑差保证。映射
\[
 M\times(0,\infty)\longrightarrow\mathbb R^3,\qquad
 (p,v,r)\longmapsto p+rv
\]
是浸没。改变 \(r\) 及固定 \(p\) 转动 \(v\) 得两切向，沿 \(v\) 移动 \(p\) 并保持 \(v\) 为切向时，像的法向分量为 \(-r\,\mathrm{II}_p(v,v)\ne0\)。故 \(\partial O\) 的逆像是三维光滑流形。投回三维 \(M\) 时，若射线切 \(\partial O\)，则 \(r\) 方向在微分核中。Sard 定理允许任意小扰动避开所有此类临界值。由于 \(p\in O\) 且 \(O\) 有界，正射线必有首触。这完成存在性证明，整个过程只变探测弦的方向。

## 4　同时使用三个方向

令 \(H-P^2\in H^1_0(\Omega)\)，\(H\) 为弱调和函数。此解由 Dirichlet 能量极小化唯一给出。记
\[
 B=PU-\tfrac12 P^2,\qquad
 \mathcal H=\frac{\|\nabla H\|^2}{4k^2}.
\]
有 \(\nabla B=P(\nabla s+ikdU)\)，\(B+H/2\in H^1_0(\Omega)\)。在 (3) 取 \(v=d,\lambda=1,f=U\)，把投影两部分重新合并并用 \(\|\nabla U\|^2=k^2\|U\|^2\)，得到第 62 轮 §3 (4) 的未归一形式。再作调和正交分解得
\[
 \boxed{\quad 2\|s\|^2=V+k^{-2}\|\nabla B\|^2
              = V+\mathcal H+k^{-2}\|\nabla(B+H/2)\|^2 .\quad}     \tag{6}
\]
最后余量严格正。否则 \(\Delta B=2ik\partial_d B=0\)，与 §2 的无穷处比较矛盾。同样的非严格不等式适用于 \(f=(I-Q)P\) 替换 \(U\)，所以 \(2\|QP\|^2\ge V+\mathcal H\)。

任取正交标架 \(v_j\)，\(b_j=v_j\cdot d\)，沿每条弦用 \(H\) 的两端值等于 \(P^2\) 和 Cauchy 不等式，
\[
 \mathcal H\ \ge\
 \sum_{j=1}^3 b_j^2\int_\Omega \operatorname{sinc}^2(k b_j L_{v_j})\,dx .
\]
特别地 \(\mathcal H>G_d(1)\)。若在含 \(d\) 的标架取等，两个横导数都为零，故沿几乎每条横弦，\(H\) 等于两端共同的 \(P^2\)。这会使 \(H=P^2\) 几乎处处，与 \(k>0\) 及调和性矛盾。因此 (2) 在 \(v=d,\lambda=1\) 时还有纯几何加强版，右边可取 \((1/2-\tau)V+\mathcal H/2\)。任意有界开室均适用，不需支撑差。若仅作下界，也可用有限个显式调和函数的梯度组成空间，将 \(\nabla P^2\) 投影到它上面，所得平方范数除以 \(4k^2\) 不超过 \(\mathcal H\)。

**增量和局限。** [第 102 轮](../audit-20261212/round-102.md)从外件向内沿弦延拓，使用中段宽度和一维首值。这里取真实差室完整开弦，投影到由入射决定的振荡方向，不要求外件 Cauchy 数据延拓。[第 62 轮](../audit-20261212/round-sixty-two-energy.md)已有 (6) 第一等号的等价形式，[第 159 轮](dominant-159.md)已有完整空间的方向上界。这里新增 (3) 的几何损失、(4)、支撑处严格性及 (6) 的调和项。若已能精确求出 \(QP\)，这些下界不会比直接使用 \(\|QP\|\) 更强。它们可在不构造重根全部模态时给出可计算的增量。尚未证明任意固定物理场无法支付这些损失，也没有构造同测对。本稿为纸笔推导，未经 Lean 全形式化或外部同行评审。
