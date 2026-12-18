# 第 808 轮　任意重数下分开夹层低模、精确共振与上方近模

[806](balanced-806.md) · [805](response-805.md) · [264](rolling-264.md) · [718](walls-718.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

## 一　用真实夹层代替体积

沿用 806 及[英文稿](../../papers/coaxial/inward-response.tex)的实相 \(w=\Re(e^{i\theta}v)\)、数据 \(\mathcal E\)、单件载荷 \(q_\theta\)、正形式 \(b\)、出射形式 \(a\)、零于 \(I\) 的测试空间 \(V\) 和外伸代价 \(\eta_1\)。取固定光滑比较件 \(K\)，任一原题 \(I\)，两件在固定大球内留余量。\(k\) 在紧正频带。下面只要求 \(\eta_1\) 足够小，尤其 **\(I\subset K\) 时一律适用**。无需缺失体积小、\(K\) 低频、滚入球、曲率控制或对 \(I\) 的统一正向估计。

记 \(\Omega=K\setminus\bar I\)。取实际 Dirichlet 谱 \(\lambda_j,\phi_j\)，在 \(L^2(\Omega)\) 实正交归一，按重数计。用 \(b\) 投影 \(w|_\Omega=h+r\)，其中 \(h\in H^1_0(\Omega)\)，\((-\Delta+1)r=0\)。给定固定 \(\gamma>0\)，令
\[
 p=\sum_{\lambda_j< k^2+\gamma}h_j\phi_j,\qquad
 h_j=\int_\Omega h\phi_j .
\]
所有 Dirichlet 模按零延拓到整个球。则对每一个实相有
\[
 \boxed{\quad
 \|w-p\|_{H^1(B)}^2+\sum_{\lambda_j< k^2}(k^2-\lambda_j)|h_j|^2
 \le C_\gamma\left[\mathcal E+\eta_1+
              \sum_{k^2<\lambda_j< k^2+\gamma}(\lambda_j-k^2)|h_j|^2\right].
 \quad}                                                            \tag{1}
\]
上端开区间，精确共振计入 \(p\)，在两边都无罚项。系数来自 \(h\)，不能擅换成 \(w\) 的普通 \(L^2\) 系数。低模在左边的符号来自 \(w\) 对所有室内测试的**自由方程**。

## 二　证明

在 \(K\) 上取 \((-\Delta+1)\) 调和解 \(R\) 的边值为 \(|w|_{\partial K}|\)。有
\[
                |r|\le R,\qquad
 \|r\|_{L^2(\Omega)}\le C\|w\|_{L^2(\partial K)} .                   \tag{2}
\]
第二式由固定 \(K\) 的零 Dirichlet 解的 \(H^2\) 界和转置得到。第一式用 \((\pm r-R)_+\) 测试。为处理触碰或横交，取 \(h_n\in C_c^\infty(\Omega)\) 逼近 \(h\)。由 \((\pm w-R)_+\) 在 \(\partial K\) 迹为零并且 \(w=0\) 在 \(K\cap I\)，或直接由每件单独的连续性，\((\pm(w-h_n)-R)_+\) 连续到边、边界为零。这里 \(R\) 的边值为连续的非负量，固定光滑壁保证连续解。以正阈值截断再光滑化得 \(H^1_0(\Omega)\)，最后由正部映射连续性过极限。无须室域自身为 Lipschitz。

室内 \(w\) 是 \(I\) 的真实实相，因此
\[
       (\lambda_j-k^2)h_j=(1+k^2)\int_\Omega r\phi_j .
\]
于是
\[
     \|h-p\|_{H^1(\Omega)}\le C_\gamma\|r\|_2,\qquad
     \|w-p\|_{L^2(K)}\le C_\gamma\|w\|_{L^2(\partial K)}.              \tag{3}
\]
\(K\cap I\) 内二者均为零。

写 \(z=w-p,\ H=\|z\|_{H^1(B)}\)。由 \(a(w,p)=0\) 而 \(p\) 实值，得
\[
       \Re a(z,z)=\Re a(w,w)+\sum_{\lambda_j<k^2+\gamma}
                                  (\lambda_j-k^2)|h_j|^2 .
\]
在 806 §二的抵消中，\(\ell(w+\psi u_\theta)\) 只读外球迹，等于 \(\ell(z)\)。因此有更直接的
\[
 \Re a(w,w)=\tfrac12\Re(J+4\pi e^{2i\theta}F(-d,d))+\Re\ell(z)
         \le \mathcal E/2+C\sqrt{\mathcal E}H .                       \tag{4}
\]
外伸时只在 \(\psi\) 所在的紧集用 \(a\) 的实双线性部分；等式取实部。即使 \(w\) 本身很大，右边仍只出现 \(H\)。记 (1) 右端方括号为 \(L\)，低端和为 \(P_-\)。于是
\[
           H^2+P_-\le C\big(L+\|z\|_{L^2(B)}^2\big).
\]
若无法取得统一 (1)，则可令 \(\eta_1\to0,\ L/H^2\to0\) 且 \(H>0\)。取 \(z/H\) 的弱 \(H^1\)、强 \(L^2\) 极限。按 806，在 \(K\) 外用 \((1-\psi)\phi\) 测试和远环球谐逐阶消失，极限为零，此处 \(p\) 在 \(K\) 外恒零。固定 \(\partial K\) 到 \(L^2\) 的迹紧性给 \(w/H=z/H\) 的壁迹趋零。由 (3) 球内 \(L^2\) 全趋零，矛盾。此证明的内域只用提升估计，无须在变化的室域上取谱极限。

## 三　单个方向可作的几何检验

定义 \(\mathcal L_\theta(\varphi)=\int_{\partial K}q_\theta\varphi\)，以及
\[
 \mathcal D_\theta=
  \inf_{p_0=\sum_{\lambda_j\le k^2} b_j\phi_j}
   \left(\|\mathcal L_\theta-a(p_0,\cdot)\|_{V^*}^2+
                     \sum_{\lambda_j<k^2}(k^2-\lambda_j)|b_j|^2\right).
\]
可用实测试空间，所有模系数取实。它只用候选几何及固定 \(K\) 的压力，不需先解 \(I\) 的散射问题。若开窗 \((k^2,k^2+\gamma)\) 内至多一个本征值计重数，选一个实相使相应 \(h_j=0\)，由 (1)、806 的测试恒等式和 \(a\) 的有界性，
\[
                    \min_\theta\mathcal D_\theta\le C_\gamma(\mathcal E+\eta_1).   \tag{5}
\]
若上窗为空，每个相位都成立。允许任意多低根和任意重数的精确共振。若另有下隙 \(\lambda_j\le k^2-\gamma\) 对所有严格低根成立，则 (1) 也控制 \(p\) 中全部严格低模的 \(H^1\) 范数，(5) 可直接以对**精确本征迹像**的距离代替。当整个 \((k^2-\gamma,k^2+\gamma)\) 中至多一个模，直接令其实系数为零，得到
\[
             \min_\theta D(q_\theta)\le C_\gamma(\mathcal E+\eta_1).
\]
此处 \(D\) 为无减项的 805 代表范数平方。用帐篷测试即得 806 式 (1)，体积任意。与 264 处理场爆炸不同，这里允许整个场差趋零，控制的是实际差室与真压的定量关系。

**不能误判为闭合。** 精确同测且嵌套时，\(w\) 本身已是精确模。此时所有相位的 \(\mathcal D_\theta=0\) 恰回到旧的装配困难。新增为任意低谱下的稳定性和窗上、窗下的不同符号。单有共振重数、或将其约束到两列，都不排除一个真正的等号。独立 AI 提议固定域正提升，并反查了粗糙交界。主线加入带符号低模分离和任意重数罚项。
