# 第 132 轮　填平隐藏流体的面积损失与严格 \(8/5\) 门槛

[本轮主稿 §§2–4](round-132.md) · [Luo–Wei 的外包壳估计](https://arxiv.org/pdf/2612.11337) · [Topping 的平均宽度估计](https://arxiv.org/pdf/2610.34367)

## 1　量词

本稿只在主稿 (10) 之后使用，先取总绝对平均曲率有界的几何收敛子列。沿用
\[
 \bar I_j\to K,\quad 1_{I_j}\to 1_K\text{ 于 }L^1,\quad
 \sigma_j=\mathcal H^2|_{\Sigma_j}\rightharpoonup \sigma,\quad
 \Sigma_j=\partial I_j,\quad T=K\sqcup P .
\]
第一项为 Hausdorff 收敛。\(P\) 是 \(\mathbb R^3\setminus K\) 的有界开分量之并。由主稿 §§2–3，\(T,P,K\) 都有有限周长，且
\[
                    |D1_T|+|D1_P|\le \sigma .                         \tag{1}
\]
令 \(H=(\kappa_1+\kappa_2)/2\)，\(m_j=(4\pi)^{-1}\int_{\Sigma_j}|H|\)，
\(a_j=|\Sigma_j|/(4\pi)\)，\(q=r(P)=(3|P|/(4\pi))^{1/3}>0\)。将再取子列的极限记为 \(m,a\)。本稿证明
\[
                             \boxed{m>\tfrac85 q}.                    \tag{2}
\]
因此主稿中有 \(p\) 个实相奇异值趋于无穷时，可取
\(\liminf m_j>(8/5)p^{1/3}\pi/k\)。只需对实现下极限的有界子列使用 (2)。相同替换适用于主稿中由隐藏体积下界得到的门槛。以下只讨论几何，不改变其 PDE 前提。

## 2　外包壳至少省掉 \(P\) 的全部周长

令 \(S_j\) 为 \(I_j\) 的严格外最小化包壳的边界，即 [Luo–Wei 命题 2.1](https://arxiv.org/pdf/2612.11337) 所用的 strictly outward-minimizing hull 的边界。此节只需 \(|S_j|\) 不超过任一包含 \(I_j\) 的有界有限周长集的周长。断言
\[
                 \liminf_j (|\Sigma_j|-|S_j|)\ge\operatorname{Per}(P).
                                                                         \tag{3}
\]
直接把 \(P\) 并入 \(I_j\) 会漏掉尚未贴紧的屏。下面把 \(P\) 的约化壁先移到外侧，再对平移取平均。

### 2.1　交并与两个方向的吹起

对有界有限周长集 \(U\)，记 \(U^{(1)}\) 为密度一点集。用周长的次模性
\[
 \begin{split}
 |\Sigma_j|-|S_j|&\ge
            \operatorname{Per}(I_j\cap U)-\operatorname{Per}(U)\\
   &\ge \sigma_j(U^{(1)})+
          \int_{\partial^* U}1_{I_j}\,d\mathcal H^2
                         -\operatorname{Per}(U).                       \tag{4}
 \end{split}
\]
第一步用 \(I_j\cup U\) 作外包竞争者。次模性可把两示性函数分别光滑卷积，对最大、最小用梯度模和恒等，再用总变差下半连续。即使要求竞争者包含原闭体的邻域，也可先用 \(I_j\) 的光滑小外平行体并 \(U\)，在次模性估计右边用外平行体周长收敛及交集周长下半连续。第二步的第一份在 \(\Sigma_j\cap U^{(1)}\)，此处交集的吹起与 \(I_j\) 同为半空间。第二份在 \(\partial^* U\cap I_j\)，这里 \(I_j\) 取开集，两份不交。用有限周长集本质边界与约化边界的面积几乎处处一致即得，参见 [Maggi 第 15–16 章的定理概述](https://web.ma.utexas.edu/users/maggi/Maggi_extract.pdf#page=17)。

写
\[
           A=\partial^*P\setminus\partial^*T,\qquad
           B=\partial^*P\cap\partial^*T ,
\]
以下在两集上记面积为 \(|\cdot|_2\)。在 \(\partial^*P\) 的面积几乎每点 \(x\)，\(P\) 吹起为
\(\{z:z\cdot n(x)<0\}\)，\(n\) 为测度论外法向。在 \(A\) 的面积几乎每点，\(T\) 密度为一。确实除零测集外，非约化边界点只能是密度一或零，而 \(P\subset T\)。故 \(K=T\setminus P\) 在 \(A\) 上吹起为相反半空间。这里的吹起只要求局部 \(L^1\) 收敛。在 \(B\) 上不需要 \(K\) 有正密度，所用的是 (1) 给的两份面积。

### 2.2　先平均再取极限

任给 \(\epsilon>0\)，取紧支光滑向量场 \(v\)，使在 \(\partial^*P\) 上除去面积小于 \(\epsilon\) 的集合后，有 \(|v(x)-n(x)|<1/4\)。这是有限 Radon 测度下的光滑逼近。令
\[
       F_t(x)=x+t v(x),\qquad U_{t,\xi}=F_t(P)+t\xi,\qquad
           \xi\text{ 在 } B_{1/4}(0)\text{ 内均匀分布}.
\]
固定 \(v\) 后 \(t>0\) 足够小时 \(F_t\) 是全局光滑微分同胚，切面积 Jacobian \(J_t=1+O_v(t)\) 一致，故 \(\operatorname{Per}(U_{t,\xi})\to\operatorname{Per}(P)\)。微分同胚下的约化边界面积公式也可由半空间吹起和可数整流集面积公式直接得到。

在 (4) 中取期望，先固定 \(t\)，再令 \(j\to\infty\)。

* 第一项趋于 \(\int b_t\,d\sigma\)，其中
  \(b_t(x)=\mathbb E\,1_{F_t(P)+t\xi}(x)\)。确实密度一代表与任一体积代表在平移平均后相同，卷积给出连续函数。若 \(x\) 是上述好点，\(b_t(x)\to1\)。在以 \(x\) 为中心、尺度 \(t\) 的坐标中，\(F_t^{-1}(x-t\xi)\) 对应 \(-v(x)-\xi+o(1)\)，在内半空间中距切平面有固定正距。该变量对 \(\xi\) 的换元密度一致有界，故由 \(P\) 的半空间吹起得到结论。由 (1) 及 Fatou，
\[
              \liminf_{t\downarrow0}\int b_t\,d\sigma
                       \ge |A|_2+2|B|_2-2\epsilon .                   \tag{5}
\]
* 第二项趋于
\[
                \int_{\partial^*P}J_t(x)\,
                  \mathbb E\,1_K(F_t(x)+t\xi)\,d\mathcal H^2(x).
\]
  在固定 \(t\) 下，平移平均后把 \(1_{I_j}\) 换成 \(1_K\) 的误差一致不超过
  \(C t^{-3}\|1_{I_j}-1_K\|_1\)。在 \(A\) 的好点，\(v(x)+\xi\) 落在相反的外半空间中，故由 \(K\) 的半空间吹起，期望趋于一。此项下极限至少为 \(|A|_2-\epsilon\)。

因 \(|A|_2+|B|_2=\operatorname{Per}(P)\)，两项相加再减去一次周长，令 \(\epsilon\downarrow0\) 即证 (3)。这一步没有把 \(\Sigma_j\) 限制在某个固定壁片上取迹极限，也没有假设零厚度屏能直接由同侧贴入。


## 3　由非接触部分的平均曲率支付损失

记 \(C_j=\operatorname{conv}\bar I_j\)，最小外接球半径 \(R_j\)，支撑函数在单位球面上的平均值 \(w_j\)，即投影宽度平均的一半。置
\[
 b_j=|S_j|/(4\pi),\quad
 u_j=(4\pi)^{-1}\int_{S_j} H_{S_j},\quad d_j=m_j-u_j .
\]
用 [Luo–Wei 命题 2.1 的证明，特别是 (2.6)–(2.7)](https://arxiv.org/pdf/2612.11337)，
\[
           0\le w_j\le u_j\le m_j,\qquad
                       a_j-b_j\le R_j d_j .                          \tag{6}
\]
说明常数来源。外包壳是连通的 \(C^{1,1}\) 壁，非接触部分平均曲率为零，接触部分几乎处处与原壁的平均曲率相同且非负。故 \(4\pi d_j\) 是原壁非接触部分的绝对平均曲率积分。两壁用相同外接球中心作位置向量第一变分，接触部分相消即得面积差界。外包壳各向宽度不小于 \(C_j\) 的宽度，由 [Topping 定理 1.4](https://arxiv.org/pdf/2610.34367) 得 \(u_j\ge w_j\)。这里仅用预印本中的外包壳不等式，后面不需极限壁具有经典平均曲率。

令 \(C=\operatorname{conv}K\)，其最小外接半径、平均支撑分别记为 \(R,w\)，是 \(R_j,w_j\) 的极限。\(T\subset C\)，因 \(C\) 外点有避开 \(K\) 至无穷远的射线。故 \(|C|\ge|P|>0\)。取收敛子列 \(u_j\to u,\ b_j\to b\)，由 (3)、(6) 及等周不等式得
\[
                  m\ge u+\frac{q^2}{R},\qquad u\ge w .               \tag{7}
\]


## 4　外接半径与平均支撑的定量限制

对体积至少为 \(4\pi q^3/3\) 的三维紧凸体 \(C\)，有
\[
             w^2-q^2 \ \ge\ \frac{2(R-w)^3}{3R}.                     \tag{8}
\]
以下积分平均 \(\langle\cdot\rangle\) 取球面概率面积。把外接球心移到零，记 \(h(\omega)=\max_{x\in C}x\cdot\omega\)，正交分解
\[
                h=w+b'\cdot\omega+v,\qquad
                        \langle v\rangle=\langle\omega v\rangle=0 .
\]
先有
\[
 q^2\le
       \langle h^2-\tfrac12|\nabla_{S^2}h|^2\rangle
                      \le w^2-2\langle v^2\rangle .                   \tag{9}
\]
对光滑正曲率体，左边来自等周不等式。实际面积除 \(4\pi\) 为
\(\langle\det(\nabla^2 h+h\mathrm{Id})\rangle\)，用支撑点参数
\(h\omega+\nabla h\) 微分即可。展开行列式，分部积分及球面
\(\int((\Delta h)^2-|\nabla^2 h|^2)=\int|\nabla h|^2\)
得中项。一般支撑函数 Lipschitz，在旋转群上以光滑非负单位近似卷积、再加趋零的正数。这仍是支撑函数，因一次齐次延拓凸，且角 Hessian 加函数乘单位阵正定。支撑函数一致及强 \(H^1\) 收敛，由 Hausdorff 收敛得凸体体积收敛，即得第一步。第二步用零、一阶剔除后球谐特征值至少六。

取外接球接触点 \(x_i\) 和正数 \(\lambda_i\)，使
\(\sum_i\lambda_i=1,\ \sum_i\lambda_i x_i=0\)。若零不在接触点凸包，沿严格分离方向稍移球心即能减小半径，矛盾。特别 \(R/2\le w\le R\)。上界显然，核对下界时固定 \(\omega\)，令 \(z_i=x_i\cdot\omega\)，取 \(a=\max z_i,\ b=-\min z_i\)。由零均值，对 \((a-z_i)(z_i+b)\ge0\) 取权平均得 \(\sum\lambda_i z_i^2\le ab\)。故
\[
  h(\omega)+h(-\omega)\ \ge\ a+b
       \ \ge\ 2\sqrt{\sum\lambda_i z_i^2}
       \ \ge\ 2\sum\lambda_i |z_i|.
\]
球面积分给 \(2w\ge R\)。

可设 \(w<R\)。置 \(t=w/R\)，\(f_i=(x_i\cdot\omega-w)_+\)，
\(F=\sum_i\lambda_i f_i\)。单点二阶矩和一阶矩分别为
\[
       B=\langle f_i^2\rangle=(R-w)^3/(6R),\qquad
       A=\langle f_i\rangle=(R-w)^2/(4R).
\]
因 \(h\ge x_i\cdot\omega\)，有
\[
                 \langle v(F-A)\rangle=\langle(h-w)F\rangle\ge B .
\]
这里每个 \(\langle\omega f_i\rangle\) 都是同一个系数乘 \(x_i\)，故一次项完全消去。对每个固定方向，\(f_i>0\) 的指标总权不超过 \(R/(R+w)\)，因为加权投影均值为零，其余投影至少为 \(-R\)。加权 Cauchy 不等式给
\[
 \langle(F-A)^2\rangle\le \frac{B}{1+t}-A^2
       = B\left(\frac1{1+t}-\frac38(1-t)\right)\le B/2 .
\]
最后一步在 \(1/2\le t\le1\) 恒成立。再用 Cauchy 即得 \(\langle v^2\rangle\ge2B\)。代入 (9) 就是 (8)。


## 5　合并并检验常数

长度同除 \(q\)，暂记 \(q=1\)。若 \(m\le 8/5\)，(7) 和 (9) 给
\[
           1\le u<8/5,\qquad R\ge(8/5-u)^{-1}>u .
\]
由 (8) 和 \(u\ge w\)，再用 \((R-u)^3/R\) 对 \(R>u\) 严格递增，得到
\[
                3(8/5-u)^2(u^2-1)
                         \ \ge\ 2(1-u(8/5-u))^3 .
\]
令 \(z=u-1\in[0,3/5)\)。反过来，右减左为以下精确多项式
\[
  0.128-1.776z+7.464z^2-0.352z^3+0.36z^4+2.4z^5+2z^6 .
\]
在所用区间它至少为 \(0.128-1.776z+7z^2>0\)，因判别式为负。矛盾，恢复量纲即得严格 (2)。

**范围。** 未证明 \(8/5\) 最优。面积损失只控制最外的隐藏流体并集的测度论周长。若在其中再有零厚度内屏，其两侧同属 \(P\)，不能在 (3) 自动另加一次面积。这里未对没有绝对平均曲率界时的壁极限作结论。本稿为书面推导。[独立 Lean 文件](../../experiments/devcloud/20261215T225311Z-5faddddc/HullPolynomial.lean)与[公理记录](../../experiments/devcloud/20261215T225513Z-38fb7e18/run.log)已核验最后的六次多项式严格不等式，未核验几何与极限。

