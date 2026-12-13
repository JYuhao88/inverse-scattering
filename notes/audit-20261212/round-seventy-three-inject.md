# 第七十三轮　任意两体的局部唯一性与显式频率幂次

[本轮总报告](round-seventy-three.md) · [任意几何的外域余项](round-seventy-three-transfer.md) · [有序实功](round-seventy-two-tail.md) · [反例压力测试](round-seventy-three-counter.md)

## 1　定理和证书

[定量分离 e3875e8143e5c343](../../experiments/danus/signed-runs/round73-inject/e3875e8143e5c343.md) · [独立审稿](../../experiments/danus/signed-runs/round73-inject/verification.json)

\(D,X,Y\) 是三维非空有界连通光滑域，各自外域连通。\(D\) 是任取的参考体。\(X,Y\) 可以交错、相切、互不包含，也可有许多共同外域的有界分支。

对 \(s>0\)，令 \(V_X^s\) 在 \(\overline X\) 上为一，外部解 \((-\Delta+s^2)V_X^s=0\) 且衰减。上标省略表示 \(s=1\)。记
\[
 \|v\|_s^2=\int_{\mathbb R^3}(|\nabla v|^2+s^2|v|^2),\qquad
 4\pi\mu_X^s=(-\Delta+s^2)V_X^s .
\]
测度包含体内的 \(s^2 dx/(4\pi)\)。这里采用与先前各轮一致的有质量项的容量。若换成纯牛顿势，下面利用体项的步骤就会丢失。

给定参考体，计算两项实数
\[
 a_X^s=4\pi\left(\mu_D^s(\mathbb R^3)-\int V_D^s\,d\mu_X^s\right),
 \qquad b_X^s=4\pi\int(1-V_D^s)\,d\mu_X^s .
\]
它们非负，且
\[
 \begin{split}
 a_X^s+b_X^s&=\|V_X^s-V_D^s\|_s^2,\\
 a_X^s&=4\pi\int(1-V_X^s)\,d\mu_D^s\ \ge\
 A_s(X;D):=s^2\int_D(1-V_X^s),\\
 b_X^s&\ge B_s(X;D):=\|(V_X^s-V_D^s)_+\|_s^2 .
 \end{split}                                                        \tag{1}
\]
前两式由能量配对对称性和各势在自身测度上为一得到，第三式用正部测试两方程之差，去掉非正项。

**定量单侧结论。** 设 \(K\ge1\)。若对任一 \(0<k\le K,\ d\in S^2\)，两体在同一束 \(e^{ikd\cdot x}\) 下总场零 Dirichlet 迹、散射修正满足 Sommerfeld 条件且全观测方向的复远场相同，那么
\[
 \overline Y\not\subset\overline X\quad\Longrightarrow\quad
         K^5 A_1(X;D)+K^3\big(B_1(X;D)+B_1(Y;D)\big)\ge c_D>0 .        \tag{2}
\]
取两种次序可知
\[
  K^5\max(a_X,a_Y)+K^3(b_X+b_Y)<c_D\quad\Longrightarrow\quad
  \text{每个上述单束实验中，若同测则 }X=Y .                                  \tag{3}
\]
在共同紧支撑上这是关于屏蔽测度的弱开条件，因只测总质量和一个连续函数。它还容许两列边界都不在光滑法图邻域，见[稀疏实现](round-sixty-nine-realize.md)。本节的局部唯一性允许两体同时偏离中心，中心无需满足额外的方向或谱条件。

最初签收的证明令 \(D,X,Y\Subset B_L\) 且常数依赖 \(D,L\)。第 3 节去掉包围球，并在 \(D\) 凸时给出绝对常数。更重要的是，在 (3) 中不同两体的[第 41 轮](round-forty-one.md)非零共同核对所有实方向都被排除，因而若拼接空间非零就有严格正定证书。证明直接排除了低能差室，不给出 SDP 数值裕量。条件内甚至没有所需的非零局部模态，不能由此处理条件外保留的真共振。

## 2　无需光滑拼接边界的质量估计

令 \(E\) 为 \(\mathbb R^3\setminus(\overline X\cup\overline Y)\) 的无界分支。若 \(\overline Y\not\subset\overline X\)，则
\(O=\mathbb R^3\setminus(\overline X\cup\overline E)\)
包含 \(Y\) 内且在 \(\overline X\) 外的开球。匹配时，由 Rellich 和延拓，两总场在 \(E\) 相同。\(X\) 的总场在 \(O\) 的边界连续取零。在 \(\partial X\) 用自身的零迹。其余边界只能位于 \(\partial Y\)，且从 \(E\) 侧已知零迹。总场在所选开球不恒零。取非零实相，在 \(O\) 上以两符号各自截掉靠近零的小值，即得紧支撑于 \(O\) 的逼近，链式法则给 \(H^1_0(O)\) 成员资格。规范化零延拓得
\[
     f\in H^1(\mathbb R^3;\mathbb R),\quad
     \|f\|_2=1,\quad \|\nabla f\|_2=k\le K,\quad f=0\ \text{于 }X\cup E.
\]
以下证明只用这四个性质。

**中心内部。** 记 \(w_i=1-V_i,\ A=A_1(X;D),\ B=B_1(X;D)+B_1(Y;D)\)。在 \(X\) 外用 \(f^2/(w_X+\rho)\) 测试 \((-\Delta+1)w_X=1\)，先截断 \(f\) 至有界。梯度项用
\[
 2a\nabla f\cdot\nabla w_X-a^2|\nabla w_X|^2\le|\nabla f|^2,\qquad
 a=f/(w_X+\rho).
\]
让截断趋于恒等且 \(\rho\downarrow0\)，得到 \(\int_{X^c} f^2/w_X\le1+K^2\)，忽略零测壁。在 \(D\) 中按 \(w_X\le h\) 与 \(w_X>h\) 分开，后一部分体积至多 \(A/h\)。Sobolev 给
\[
                   \int_D f^2\le 2K^2h+C K^2(A/h)^{2/3}.             \tag{4}
\]

**中心外领圈。** 记 \(D_t=\{\operatorname{dist}(x,\overline D)\le t\}\)。沿固定双侧管状邻域的法线应用一维基本定理并平均，平行面上的平方迹积分至多 \(C_D\|f\|_2\|f\|_{H^1}\)。于是
\[
                   \int_{D_t\setminus D} f^2\le C_D Kt .             \tag{5}
\]

**更远的外部。** 令 \(\Omega_t=\mathbb R^3\setminus D_t\)。固定光滑 \(D\) 时，小 \(t>0\) 下 \(w_D\ge a t\) 于 \(\Omega_t\)，由 Hopf、紧性和无穷远衰减得到。第 3 节证明 \(\|v\|_6\le C_D\|\nabla v\|_2\) 于 \(\Omega_t\)，常数对小 \(t\) 一致。设
\[
 \phi=(V_X-V_D)_++(V_Y-V_D)_+,\qquad
 G=\mathbf 1_E (1-\phi/(a t))_+ .
\]
在 \(\Omega_t\) 内的 \(\partial E\) 上至少一个移动势为一，故第二因子为零。对每个固定几何它是 Lipschitz 函数，删去其他分支仍局部 Lipschitz，梯度就是限制在 \(E\) 的梯度。无需任何统一的移动壁正则性。无穷远处 \(1-G\) 平方可积，于是
\[
 \|1-G\|_6^2\le C_D B/t^2,\qquad
 \int_{\Omega_t} f^2=\int_{\Omega_t} f^2(1-G)^2\le C_D K B/t^2.        \tag{6}
\]
这里用 \(\|f\|_3^2\le C K\)。取 \(t=\delta/K,\ h=\delta/K^2\)，固定小 \(\delta>0\)，把 (4) 的第一项和 (5) 合计控制在 \(1/2\) 以下。剩余两项至少为 \(1/2\)，从而
\[
               \tfrac12\le C_D\big((K^5 A)^{2/3}+K^3B\big).
\]
这给出 (2)。初稿只在大球内使用 \(\min(1,w_i/(a t))\) 的乘积，并以 \(L<r_0<r_1<T\) 的固定环带为锚，所得 (6) 右侧多一项 \(C K B^3/t^8\)。本节用差势的正部直接控制梯度，得到较短的证明。

## 3　无共同包围球的版本

[事实 36076ae181a76751](../../experiments/danus/signed-runs/round73-uniform/36076ae181a76751.md) · [核验](../../experiments/danus/signed-runs/round73-uniform/verification.json)

对任意固定光滑 \(D\)，取固定球面包围所有小领圈。在该球内的外域上以固定外环带作锚，Sobolev 和 Poincaré 常数通过光滑领圈变形对小 \(t\) 一致。锚定环带的 \(L^2\) 范数由外部梯度控制，因为沿每条射线积分至无穷远可用 \(r^2\) 加权的 Cauchy 不等式。在外部再用径向截断和全空间 Sobolev 即得所需齐次不等式。先从在无穷远截断的函数证明，再用稠密性。所选固定球不需包围 \(X,Y\)。

若 \(D\) 凸，三项估计中的几何常数可同时绝对化。

1. 取最近点处支撑平面，在外半空间中由比较原理 \(V_D(x)\le e^{-\operatorname{dist}(x,D)}\)，故 \(0<t<1\) 时可取 \(a=1/2\)。
2. 把外领圈按距离梯度与六个有向坐标轴之一的点积至少 \(1/\sqrt3\) 分组。距离函数凸，每条平行线上的对应段长度至多 \(\sqrt3 t\)。直线上 \(f^2\) 上确界至多 \(2\int |f|\,|\partial_e f|\)。积分后得绝对常数的 (5)。
3. 取有限组正交标架，使任一单位法向都与某一组的三轴点积严格正。在 \(\Omega_t\) 按最近点的支撑法向分组。每点向对应三轴正方向的射线全在外域中。沿射线逐一估计
   \[
      |v(x)|^4\le 4\int_{\text{整条直线}\cap\Omega_t}
                           |v|^3|\partial_j v|=:g_j(x_{\widehat j}).
   \]
   将三式相乘开方，在该组积分。两次 Cauchy 不等式给
   \(\int\sqrt{g_1g_2g_3}\le\prod_j(\int g_j)^{1/2}\)，其中右侧积分在各自的二维坐标平面。各 \(\int g_j\le4\|v\|_6^3\|\nabla v\|_2\)。对固定有限组求和得到 \(\|v\|_6^6\le C\|v\|_6^{9/2}\|\nabla v\|_2^{3/2}\)。不要求统一的边界延拓常数。

把空间坐标变为 \(kx\)，波数归一为一。两项代价分别变为 \(kA_k,\ kB_k\)。所以在任意频率 \(k>0\) 下，若存在一个光滑凸参考体 \(D\) 使
\[
 k\Big(\max_{i=X,Y} A_k(i;D)+B_k(X;D)+B_k(Y;D)\Big)<c ,
\]
则匹配必推出 \(X=Y\)。常数独立于参考体的直径、曲率和长宽比。移动两体没有凸性要求。这里仍需实际的距离小量条件，尚无对任意几何自动产生这样一个中心的定理。

## 4　能量检验的两个幂次都无法单独降低

[事实 634de7295b2e6add](../../experiments/danus/signed-runs/round73-sharp/634de7295b2e6add.md) · [核验](../../experiments/danus/signed-runs/round73-sharp/verification.json)

固定 \(D=B_1\)。下面两列均严格嵌套 \(\overline X\subset Y\)，有 \(K\to\infty\) 使夹层恰有重数至少二的 \(K^2\) 特征值。只用夹层谱与上述代价，(3) 中的任一个幂次都不能单独降低。

* **内孔。** 取 \(Y=D\)，从 \(r<|x|<1\) 删去北向径向线段。以 \(u=|x|,v=x_3/|x|\)，在该环壳中取
  \[
  \left(\frac{2u-1-r}{1-r}\right)^{2j}
        +\left(\frac{v+1}{2}\right)^{2j}<1-1/j .
  \]
  这是连通光滑回转体，外域经北向细管连通。随 \(j\) 递增穷竭，势由最小能量强收敛于整环壳的势，因为遗漏一条线不影响取值一的体约束。与 \(V_D\) 的差仅在 \(B_r\)，为右端一、零迹的屏蔽解 \(w\)，其能量等于 \(\int w\le Cr^5\)，用 \((r^2-|x|^2)/6\) 比较。逐 \(r\) 取足够大而有限的 \(j\) 得 \(a_X\le Cr^5\)，其余三项为零。
* **外凸起。** 取 \(X=D\)，在北极角半径 \(4r\) 加高 \(4r\)，角半径 \(6r\) 外不动，中间光滑过渡。新添区域包含以 \((1+2r)e_3\) 为心的 \(r\) 球。竞争势 \(V_D+\chi(1-V_D)\) 用半径 \(Cr\) 的截断，修正与 \(V_D\) 能量正交，平方代价 \(O(r^3)\)。再以 \(1+r^4\) 整体放大使内含严格，仍有 \(b_Y=O(r^3)\)，其余三项为零。

两列夹层体积均 \(O(r^3)\) 且容纳一个轴上 \(r\) 球。在方位阶一取最低模态，旋转和共轭给两个实模态，缩放测试与 Sobolev 下界给 \(K\asymp1/r\)。这说明**低能函数排除法**的尺度限制。没有构造法导匹配，更没有证明真实反例能达到这两个幂次。
