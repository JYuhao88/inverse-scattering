# 第五十四轮　单侧可达、共振谱窗与支撑面附近的体积下界

## 1　几何与结论

设 \(D,O\) 为三维非空光滑有界连通声软域，各自外域连通，二者不同。对某个 \(k>0\)、实单位方向 \(d\)，假设二者在同一束 \(e^{ikd\cdot x}\) 下的完整复远场相同。总场满足外域 Helmholtz 方程和零 Dirichlet 迹，散射修正满足 Sommerfeld 辐射条件。以下把长度乘 \(k\) 变成波数一的坐标，体积相应乘 \(k^3\)。记 \(G\) 为无界公共外域分支，\(K=\mathbb R^3\setminus\overline G\)，总场 \(U,V\) 各自在自己的障碍物内零延拓。

固定 \(R,\varepsilon,\delta>0\)，两体都在 \(B_R\)。对 \(E=D,O\)，设
\[
  g_E(y)=\sup_{\gamma:y\to\infty}\inf_{z\in\gamma}
                      \operatorname{dist}(z,\overline E),\qquad
  P_\varepsilon(E)=\{y\notin\overline E:g_E(y)<\varepsilon\}.
\]
路径取连续路径。路径前接线段可知 \(g_E\) 是 1-Lipschitz 函数。径向射线说明 \(P_\varepsilon(E)\subset B_{R+\varepsilon}\)。这一区域同时包含边界薄层和净空不足以通向无穷远的腔。记 \(\mathcal L_E\) 为 \(P_\varepsilon(E)\) 上以 \(H^1_0\) 定义的 Dirichlet 拉普拉斯算子 \(-\Delta\)。

假设两个算子的直和在开区间
\[
                       J=(1-\delta,1+\delta)
\]
内按重数至多有一个本征值。由此可重标两体，使 \(D\) 的谱窗为空。与[第二特征值条件](../../experiments/danus/signed-runs/round54-pocket/0372f5b5a2c60368.md)相比，允许 \(J\) 下方出现任意多个模态。

* **单侧可达。** 给定 \(r,\eta>0\)，若 \(x\in\overline K\) 且 \(B_{r/3}(x)\) 内某点 \(y\) 满足 \(g_D(y)\ge\eta\)，则
  \[
      |K\cap B_r(x)|\ge c(R,r,\varepsilon,\delta,\eta)>0.
  \]
  路径仅需避开空窗一方。两窗都空时任选符合可达条件的一方。
* **支撑面。** 若 \(x\in\overline K\) 距离其任一支撑平面至多 \(r/8\)，则沿外法向走 \(r/4\) 即可同时对两体取得净空 \(r/8\)。进一步，对于 \(0<r\le1\)，可取
  \[
                  |K\cap B_r(x)|\ge \exp(-C/r^3),
                  \qquad C=C(R,\varepsilon,\delta).                      \tag{1}
  \]
  常数不依赖于所选真实入射方向和两体的光滑性常数。这里只量化了 \(r\) 的依赖，未给出 \(C\) 的数值。

## 2　由实际散射场得到谱窗矛盾

取 \(S>100(R+\varepsilon+\eta+10)\)，在支撑面定量论证中可直接取 \(\eta=1\)。任一实相分量 \(f\) 或复总场都满足
\[
   \|\nabla(\psi f)\|_2^2=\|\psi f\|_2^2+\|f\nabla\psi\|_2^2
\]
对所有实紧支 Lipschitz 截断成立。先考虑某一变动体 \(E\) 的这样一列场，允许各自乘常数。设其 \(B_S\) 范数为一、在 \(B_{S+2}\) 上一致有界，并且在 \(|z|>R\) 局部 \(L^2\) 趋零。则可用仅依赖 \(E,\varepsilon\) 的光滑截断构造
\[
  \chi_E f\in\operatorname{Dom}(\mathcal L_E),\quad
  \|\chi_E f\|_2\longrightarrow1,\quad
  \|(\mathcal L_E-1)(\chi_E f)\|_2\longrightarrow0.                       \tag{2}
\]

事实上，先抽取闭体的 Hausdorff 极限和场在 \(B_S\) 上的强 \(L^2\) 极限，紧性由截断能量式保证。极限场在极限闭体的无界外部连通分支内为零，使用了从 \(|z|>R\) 的唯一延拓。若 \(g_E\ge\varepsilon/8\) 的变动点列趋向某点，则其极限也在这一分支。取一个充分晚的成员，用净空至少 \(\varepsilon/16\) 的路径，再用 Hausdorff 距离转移并接短线段即可。于是 \(f\) 在 \(B_S\cap\{g_E\ge\varepsilon/8\}\) 的质量趋零。再用恒等式，得到在 \(B_{S-1}\cap\{g_E\ge\varepsilon/4\}\) 梯度也趋零。

取 \(g_E\) 的分段线性截断，至 \(5\varepsilon/16\) 恒为一，自 \(7\varepsilon/16\) 起为零，中间线性过渡。在全空间用支于 \(B_{\varepsilon/32}\) 的光滑概率核卷积。所得 \(\chi_E\) 的一、二阶导只支于
\(\varepsilon/4\le g_E\le\varepsilon/2\)，且一致有界。用原外域的 Dirichlet 光滑测试函数逼近后乘此截断即得 \(\chi_E f\in H^1_0(P_\varepsilon(E))\)。在开集 \(P_\varepsilon(E)\) 内，
\[
      (\Delta+1)(\chi_E f)=2\nabla\chi_E\cdot\nabla f+f\Delta\chi_E
                         \longrightarrow0\quad\text{于 }L^2.
\]
这也给出算子域归属。若 \(\chi_E f\) 垂直于窗内模态，左侧范数至少是 \(\delta\|\chi_E f\|_2\)，与 (2) 矛盾。位于窗端点的本征值不破坏这一界。

由此得到两个**同时可用**的能量界。

1. \(U\) 在 \(B_S\) 有统一 \(L^2\) 界。否则除以发散范数，入射系数趋于零。在半径 \(R+1\) 的固定球面用内点估计控制散射修正的 Cauchy 数据，出射 Green 表示给出 \(B_{S+2}\) 上的界和极限的出射性。原总场的虚通量为零，传到极限后由 Rellich 和唯一延拓知其在 \(|z|>R\) 为零。这同 (2) 和空窗矛盾。
2. 对每一对障碍物，取任一单位复数 \(a\)，使 \(\chi_O\operatorname{Re}(aV)\) 与 \(O\) 的窗内模态正交。至多一个实线性约束，故存在这样的 \(a\)。所有满足该约束的 \(v=\operatorname{Re}(aV)\) 在 \(B_S\) 也一致有界。否则按自身发散范数归一化。因 \(|z|>R\) 有 \(V=U\)，归一化实场在这里趋零，且在 \(B_{S+2}\) 有界。再次与 (2) 矛盾，未要求实相场本身出射。

因此 \(u=\operatorname{Re}(aU)\) 和 \(v\) 在 \(B_{S-1}\) 一致 \(H^1\) 有界。无须让 \(a\) 另行实现 \(u\) 或 \(v\) 的某个最大或最小值。

## 3　单侧通路如何保证同一实相非零

反设存在 \(|K\cap B_r(x)|\to0\) 的序列。取上述相位，连同 \(x,y,d\)、两闭体及场抽子列。由净空 \(\eta\)，极限点 \(y_*\in B_{2r/5}(x_*)\) 属于极限 \(D\) 的无界外部连通分支。在此分支中极限的 \(u\) 不可能在开集恒零，否则延拓到无穷与非零平面波的实相及衰减散射修正矛盾。从而 \(B_{2r/5}(x)\) 上 \(u\) 的范数有正下界，\(B_{4r/5}(x)\) 上有上界。相位可以随序列变动，因为单位圆紧，任一极限相位都满足该非零性。

在 \(r/5\) 尺度用[局部隐场下界](../../experiments/danus/signed-runs/round54-local/bd5c8e955c901fbb.md)，两场同一相在 \(K\cap B_r(x)\) 上的 \(L^2\) 范数之和必有正下界。两场在此的 \(L^6\) 范数却一致有界，与体积趋零矛盾。

## 4　定量的支撑面版本

取第 2 节的同一对实相。用 \(x\) 在支撑面上的垂足作局部原点，外法向为 \(e_3\)。开上半空间完全无障碍。在 \(e_3\) 处，存在某个空间偏导数满足
\[
         |\partial^\beta u(e_3)|\ge c>0,\qquad |\beta|\le p,
\]
其中包括零阶，且可统一选取 \(c,p\)。否则令越来越高阶的全部导数同时趋零。局部原点在原坐标 \(B_{R+1}\) 内，坐标架、相位和方向可抽收敛子列。由第 2 节的界，上半空间内可抽得光滑局部极限，其在 \(e_3\) 的整套 Taylor 系数全零，故在整个开上半空间恒零。与远处的非零入射实相矛盾。这一紧性在所有相位上同时成立，选取 \(\beta\) 可以依赖于相位。

考虑 \(h(z)=\partial^\beta u(ze_3)\)。它在切圆盘 \(|z-1|<1\) 内全纯，且对固定整数 \(M\) 有 \(|h(z)|\le C(\operatorname{Re} z)^{-M}\)。具体取在半径 8 内为一、9 外为零的光滑截断 \(\psi\)，令 \(T=(\Delta+1)(\psi u)\)。实点处可用
\[
       \psi u=-\Psi*T,\qquad \Psi(y)=\frac{\cos|y|}{4\pi|y|}.
\]
这是紧支分布卷积恒等式，不需对实相附加辐射条件。源支于下半空间及远环带。对复点的核令
\(Q=(z-y_3)^2+y_1^2+y_2^2\)。若 \(y_3\le0\)，则 \(Q\) 避开非正实轴，且由因式分解有 \(|Q|\ge(\operatorname{Re}z)^2\)。远环带的实部有固定正下界。

在任一盘内点 \(z_0\) 附近，用在源支撑附近为一、支于 \(|y|<11\) 与 \(\{y_3<\operatorname{Re}z_0/4\}\cup\{|y|>7\}\) 之交的测试截断。取主根，截断及核所需导数只损失 \((\operatorname{Re}z_0)^{-1}\) 的固定幂。配对 \(T\) 至多需要测试函数的 \(H^2\) 范数乘 \(\|\psi u\|_2\)。局部配对在交叠处一致，给出所需的全纯延拓与幂界。于是
\[
            F(z)=z^{2M}h(z),\qquad |F(z)|\le C_0,\quad |F(1)|\ge c,
\]
因为盘上 \(|z|^2\le 2\operatorname{Re}z\)。

令 \(s=r/16\)，\(m=\|u\|_{L^2(B_{2r/5}(x))}\)。在小圆 \(|z-s|=s/64\) 上有 \(|F(z)|\le C s^{-M'}m\)。用以 \(se_3\) 为心、半径 \(s/4\) 内为一、\(s/2\) 外为零的截断重复上式即可。小球位于上半空间且落在 \(B_{2r/5}(x)\) 内。新源只支于该环带，核的测试截断可支于半径 \(s/8\) 至 \(3s/4\) 间，\(\operatorname{Re}Q\ge c's^2\)。所有导数代价只损失固定幂。

切圆盘的 Green 函数为
\[
        G_s(z)=\log\left|\frac{1-(z-1)(s-1)}{z-s}\right|.
\]
其外圆边值为零，小圆值至多 \(\log129\)，且 \(G_s(1)=-\log(1-s)\ge s\)。取 \(A=\min(C_0,Cs^{-M'}m)\)。在挖去小闭圆盘的区域内，对
\[
        \log(|F|/C_0)+G_s\log(C_0/A)/\log129
\]
应用次调和最大原理。边界上极限上界非正，在切点零处亦然。代入 \(z=1\) 得 \(A\ge C_0\exp(-C/s)\)，吸收多项式后 \(m\ge\exp(-C/r)\)。

最后在 \(r/5\) 尺度应用[定量局部隐场下界](../../experiments/danus/signed-runs/round54-quant/5025961ead58459e.md)，其参数 \(N=2+r/5+\log(\|u\|_{B_{4r/5}(x)}/m)\le C/r\)。故
\[
        e^{-C/r^3}\le \|1_K u\|_{B_r(x)}+\|1_K v\|_{B_r(x)}
                      \le C |K\cap B_r(x)|^{1/3}.
\]
调整常数即得 (1)。

## 5　验证范围

* [单侧可达与谱窗](../../experiments/danus/signed-runs/round54-access/db6118f035249638.md) 的[核验 f4eb22707d590a53](../../experiments/danus/signed-runs/round54-access/receipt.json) 已通过。首次本地审稿结论为正确，网关 HTTP 500 未入图，[失败记录](../../experiments/danus/signed-runs/round54-access/gateway-error/receipt.json) 已保留，原文重试成功。
* [支撑面定量版](../../experiments/danus/signed-runs/round54-access-rate/dcc3cd6cc6fe03f3.md) 的[核验 7a2d04e4d72ba530](../../experiments/danus/signed-runs/round54-access-rate/receipt.json) 首次通过。

两个结果均为 Danus 独立 AI 审稿，未用 Lean 验证。下界针对整个 \(K\) 的局部体积，其中包括两体的内部以及可能被遮蔽的公共外域分支。它没有给出某一个障碍物、某一个夹层室或两体对称差的体积下界。窗口内至少两个模态的几何仍不由此排除。
