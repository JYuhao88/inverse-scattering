# 第 1403 轮　首次质量交叉处的真实复压力定相

[最外层](construct-1403.md) · [零迹 Kato](common-1007.md) · [局部势](bridge-1256.md)

## 一　结论

写 \(P=\Delta+k^2\)，\(U_j\) 为真声软场，实体 \(K_j\) 内补零，\(\mu_j=P U_j\)，\(M_j=|\mu_j|\)。取固定小球 \(B_{r_0}(0)\)，假设

* \(U_j\) 在该球中二范数有界，\(0\in K_j\)，全部局部材料满足 \(Y_3\le A|Y'|^2\)。
* 外帽 \(Y_3>A|Y'|^2\) 内 \(U_j\) 在各紧集按分布趋于 W，W 在帽内趋近原点时趋于 \(w\ne0\)。令 \(\zeta=w/|w|\)。沿正法射线有 \(\Re(\bar\zeta W(t e_3))=|w|+O(t^\alpha)\)，某个 \(\alpha>0\)。

这里原点是**逐件**材料接触点，可移动坐标。外侧有解析延拓时第二项自动。允许深侧没有预给连续极限。取 \(p>1\)，例如 \(p=5\)，
\[
 g(r)=\frac{r}{\log^p(1/r)} .
\]
存在固定小 \(R>0\) 使充分大 j 时从 R 向下的第一次超界有半径 \(r_j\to0\)，满足
\[
 M_j(B_{r_j})=M_j(\bar B_{r_j})=g(r_j),\qquad
 M_j(\bar B_s)\le g(s)\quad(r_j\le s\le R).                       \tag{1}
\]
写 \(S_jY=Y/r_j\)。则
\[
 \left\|\frac{(S_j)_*(\mu_j-\zeta M_j)}{g(r_j)}
          \right\|_{\mathrm{TV}(B_L)}\to0
                  \qquad (0<L<\infty).                            \tag{2}
\]
缩放后的两列测度在局部弱星意义相对紧，每对极限为 \((\zeta\lambda,\lambda)\)，其中 \(\lambda\ge0\) 支于 \(x_3\le0\)，
\[
           \lambda(\bar B_1)=1,\qquad
           \lambda(\bar B_L)\le L\quad (L\ge1).                     \tag{3}
\]
不保证单位球面零质量。若没有逐件接触，首次交叉的存在不能由极限包络单独推出。

## 二　任一未放大极限的中心小尾

旋转相位使 \(w>0\)。声软零迹给 \(P|U_j|\ge M_j\)，对任一实线性投影 \(\ell\) 还有
\[
 P|\ell U_j|\ge|\ell\mu_j|,\qquad P(-\ell U_j)_+\ge(-\ell\mu_j)_+ .
\]
在每级真壁上，第二式的边值荷取负法导正部，内点正部截断只增加正测度。也可把第一式减去 \(P(\ell U_j)=\ell\mu_j\) 再除以二。由四维提升 \(e^{kx_4}|U_j|\) 的次平均和固定截断，上确界和内紧集上的荷质量一致有界。

令
\[
    \ell_\pm z=\Re z\pm\Im z,\quad
    v_j=|\ell_+U_j|+|\ell_-U_j|,\quad \rho_j=P v_j\ge M_j.
\]
可任意抽取局部弱星子列 \(v_j\rightharpoonup v\) 于 \(L^\infty\)，\(\rho_j\rightharpoonup\rho,\ M_j\rightharpoonup M,\ \mu_j\rightharpoonup\mu\) 于测度。则 \(\rho=Pv\ge M\ge|\mu|\)。在充分小的外帽中，两实投影极限均正，椭圆内估计给 \(v=2\Re W\)，故 \(\rho\) 支于 \(Y_3\le A|Y'|^2\)。这里不能径取 \(P|W|\) 在外帽为零。

令 \(N(x)=1/(4\pi|x|)\)。取固定非负截断 \(\chi\)，在小球为一，支撑在上述有效范围内。由 \(v,\rho\) 的界，\(N*(\chi\rho)\le C\)，也有 \(N*(\chi\rho_j)\le C\) 一致。具体在内球写
\[
            v_j=B_j-N*(\chi\rho_j),\qquad \Delta B_j=-k^2 v_j .
\]
B 的局部一范数有界，右端有界，故内紧集有一致一阶界。可直接用 Newton 势扣掉有界右端，再对调和余项估计。由等式几乎处处有势上界，正势下半连续给逐点上界。远处直接用质量控制。极限同理，记极限的光滑度 \(C^1\) 的项为 B。

置 \(n=e_3\)。对 \(\rho\) 的支撑及小正 t 有
\[
 |tn-Y|^2\ge t^2+(1-2At)|Y|^2.
\]
由原点势有限，支配收敛给 \(2w=B(0)-N*(\chi\rho)(0)\)。把此式从正射线上的等式扣除。对 \(|Y|\le t/4\)，有 \(N(-Y)-N(tn-Y)\ge c/|Y|\)，对所有其余 Y 该差不小于 \(-Ct/|Y|\)。因此
\[
 \int_{\bar B_{t/4}} |Y|^{-1}d\rho(Y)
 \le C\big(t+|\Re W(tn)-w|\big),\qquad
              M(\bar B_s)\le C s^{1+\min(1,\alpha)}.              \tag{4}
\]
所有常数可对全部子列统一。这里只需正射线上的模差；若它是 \(o(\log^{-p}(1/t))\) 也足够得到 \(M(\bar B_s)=o(g(s))\)。

## 三　首次交叉和背景

先取 R 小，使 (4) 对每份极限在 \(0<s\le 2R\) 给 \(M(\bar B_s)\le g(s)/4\)。则每固定 \(0<\delta<R\) 上，最终所有 \(\delta\le s\le R\) 均有 \(M_j(\bar B_s)<g(s)\)。否则取违例半径极限，再用稍大闭球的弱收敛上界、缩回极限半径即矛盾。

沿子列取
\[
        U_j=H_j-N*(\chi\mu_j),\qquad \Delta H_j=-k^2U_j
\]
于内小球，H 与上节 B 一样可抽到局部一致收敛。外帽极限为 \(W=H-N*(\chi\mu)\)，用同一射线支配收敛得
\[
                    H(0)-N*(\chi\mu)(0)=w.                         \tag{5}
\]
若某子列在 \(0<s\le R\) 始终没有超界，由分层积分
\[
  \int_{\bar B_\delta}|Y|^{-1}dM_j
    \le g(\delta)/\delta+\int_0^\delta g(t)t^{-2}dt
    =O(\log^{1-p}(1/\delta))
\]
得 \(U_j(0)\to w\)，与真材料补零矛盾。故取超界集合
\(\{0<s\le R:M_j(\bar B_s)>g(s)\}\) 的上确界 \(r_j\)。它趋零。由上方非超界半径下降，闭球质量至多 \(g(r_j)\)。由下方超界半径上升，开球质量至少 \(g(r_j)\)。这也处理了其它半径上可能有的整片同心壁。得到 (1)。

更一般地，任取 \(s_j\to0,\ r_j\le s_j\)，记 \(s=s_j\)。在 \(\bar B_s\) 有
\[
 U_j(x)=A_j(x)-N*(\mu_j|_{\bar B_{2s}})(x),\qquad
                    \sup_{\bar B_s}|A_j-w|\to0.                   \tag{6}
\]
确实余下 \(2s<|Y|\le\delta\) 的核至多 \(2N(Y)\)，由 (1) 得到与上段相同的一致小尾；再用 (5) 处理远段，可用固定光滑截断。每一子列都可取如上极限，故 (6) 对整列成立。各级势在真壁上可逐点计算，因逐件光滑压力层势连续。

## 四　坏荷的 Newton 势直接消失

任意固定实投影 \(\ell\) 满足 \(\ell w\ge0\)，令 \(h_j=(-\ell U_j)_+\)。则
\[
          \lim_{\delta\downarrow0}\limsup_j
                                \sup_{B_\delta}h_j=0 .             \tag{7}
\]
若已给整个球内的强二范数收敛和连续极限，这直接由四维次平均得到。一般设左端为 \(m\ge0\)。选 \(x_j\to0\) 及子列使 \(h_j(x_j)\to m\)。固定小 \(\delta\)，在 \((x_j,0)\) 应用半径 \(\delta\) 的四维次平均。球中有比例至少固定 \(c>0\) 的部分，其三维投影在 \(\delta n/2\) 周围的半径 \(\delta/8\) 内，紧含于外帽。在此部分 \(h_j\) 的上极限随 \(\delta\downarrow0\) 趋零。其余部分至多 \(\sup_{B_{2\delta}}h_j\)，提升因子至多 \(e^{k\delta}\)。先令 j 趋无穷，再令 \(\delta\downarrow0\)，得 \(m\le(1-c)m\)，证毕。

写 \(\nu_j=(-\ell\mu_j)_+|_{\bar B_s}\)。由 \(P h_j\ge\nu_j\) 在 \(B_{4s}\) 上用零边 Green 核得到
\[
              \sup_{\bar B_{2s}} N*\nu_j
                       \le C\sup_{B_{4s}}h_j=o(1).                 \tag{8}
\]
事实上 Green 势至多为边界调和提升加 \(k^2\) 倍 h 的 Green 势再减去 h，故上界 \((1+C k^2s^2)\sup h_j\)。在观察点 \(\bar B_{2s}\)、源点 \(\bar B_s\) 上，球的 Green 核由缩放和正性至少为 \(cN\)，对角比值趋一。分布比较也可先在略内球磨光，再由正核取下极限。

在 \(\nu_j\) 的支撑上 \(\Re U_j=0\)。将 (6) 的实部对 \(\nu_j\) 积分，交换 Newton 核两端即得
\[
 (w/2)\nu_j(\bar B_s)
 \le\int_{\bar B_{2s}}(N*\nu_j)dM_j
                   =o(1)M_j(\bar B_{2s}).                        \tag{9}
\]
不必先反推材料容量。若需要容量版本，取 \(\bar B_s\cap K_j\) 的平衡荷替代 \(\nu_j\)，其 Newton 势至多一，得
\(\operatorname{cap}(\bar B_s\cap K_j)\le (2/w)M_j(\bar B_{2s})\)。
再由 (8) 可反得 (9)。

取 \(\ell=\Re,\Im,-\Im\)。对复数 z 有
\[
              |z-|z||\le2((-\Re z)_++|\Im z|).
\]
故 (9) 控制全部相位误差。对任意固定 L 取 \(s=\max(1,L)r_j\)，由 (1) 得 \(M_j(\bar B_{2s})=O_L(g(r_j))\)。转回原相得 (2)。

由局部质量界可抽缩放极限。闭单位球承载至少一单位质量，开 \(B_{L+\delta}\) 上至多 \(L+\delta\)，因 \(g((L+\delta)r_j)/g(r_j)\to L+\delta\)。令 \(\delta\downarrow0\) 得 (3)，支撑由包络缩放。结论不含球面层的更细绝对连续性，也没有把仅有接触而无外侧极限控制的一般固定对直接纳入。
