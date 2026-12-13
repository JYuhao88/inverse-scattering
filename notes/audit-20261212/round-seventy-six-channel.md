# 第七十六轮　多入口的静态响应与两室共同谱移

[第 74 轮薄屏](round-seventy-four-travel.md) · [第 75 轮四孔反模型](round-seventy-five-multi.md) · [第 75 轮单孔估计](round-seventy-five-slot.md)

## 1　从几何室取出一个严格必要条件

\(X,Y\) 是三维非空有界光滑连通声软实体，各自外域连通。取同一束 \(e^{ikd\cdot x}\)，\(d\in S^2\) 实，\(0<k\le K\)，总场在己壁为零，修正出射。设 \(E\) 是公共开外域的无界分支，记
\[
 Q_X=\mathbb R^3\setminus(\bar X\cup\bar E),\qquad
 Q_Y=\mathbb R^3\setminus(\bar Y\cup\bar E).
\]
**两室由几何定义，不预设已经同场。** 若完整复远幅相同，Rellich 与唯一延拓使两总场在 \(E\) 相同。对非空 \(Q=Q_X\)，\(U_X\) 在整条 \(\partial Q\) 上为零。在己壁之外的这部分边界，点在 \(\bar E\) 中，又不能同时处于两体外部开集，故落在另一壁，用两侧场的连续性即可。实、虚部经零值附近截断属于 \(H^1_0(Q)\)。若有非零实组合消失，就延拓到 \(X\) 的整个外域，与无穷远该实相的非衰减平面波矛盾。故 \(k^2\) 是 \(Q\) 的 Dirichlet 特征值，**实重数至少二**。另一非空室同理，二者必须取完全相同的频率。无需把散射场作为任意给定的入口载荷。

固定一个光滑有界连通开核心 \(D\)，\(\Gamma=\partial D\)。本文要求
\[
                      D\subset Q,\qquad \varepsilon=|Q\setminus D|\to0.        \tag{1}
\]
不要求 \(\bar D\subset Q\)，也不要求 \(Q\) 连通、有统一直径、具有通道图、孔口正负可控或两实相振幅可比。涉及严格谱移时要求 \(\Gamma\cap Q\ne\varnothing\)。这里 \(D\) 是室内流体核心，不是散射体的静态中心。若两个室都用同一核心，才在它们之间比较同一个极限谱簇。

## 2　谱簇消元与符号

[多入口原生事实 878428395cd8b2e6](../../experiments/danus/signed-runs/round76-channel/878428395cd8b2e6.md) · [核验 404e5cadfb185a80](../../experiments/danus/signed-runs/round76-channel/verification.json) · [回执](../../experiments/danus/signed-runs/round76-channel/receipt.json)

以下均用实函数。写 \(B(u,w)=\int_Q(\nabla u\cdot\nabla w-k^2uw)\)，在 \(H^1_0(Q)\) 中用梯度范数，向外补零。Sobolev 给
\[
             \int_{Q\setminus D}u^2\le C\varepsilon^{2/3}\|\nabla u\|_2^2 .
\]
于是梯度有界列在全空间 \(L^2\) 中有收敛子列，弱 \(H^1\) 极限属于 \(H_0^1(D)\)。把这一点用于单位特征函数并在 \(D\) 测试，知沿子列 \(k^2\to\lambda\in\operatorname{spec}(-\Delta_D)\)。最近的不同特征值最终唯一。取
\[
 V=\ker(-\Delta_D-\lambda),\quad r_v=\partial_{\nu_D} v,\quad
 W=H_0^1(Q)\cap V^{\perp_{L^2}},\quad v\in V .
\]
\(V\) 向外补零。\(B|_W\) 一致可逆。否则梯度单位的近零列在 \(D\) 中用 \(H^1_0(D)\cap V^\perp\) 测试，极限的谱展开迫其为零。强 \(L^2\) 收敛后再自测就与梯度单位矛盾。自伴故满射。

令 \(g_v\in W\) 由下式唯一确定，
\[
 B(g_v,\eta)=-B(v,\eta)=-\int_\Gamma r_v\eta,\qquad\eta\in W .
\]
虽 \(B|_W\) 可以有负方向，响应 \(g_v\) 仍满足
\[
 \|g_v\|_2=o(\|\nabla g_v\|_2),\qquad
 H(v,w):=B(g_v,g_w),\quad H(v,v)=(1+o(1))\|\nabla g_v\|_2^2.              \tag{2}
\]
只需将非零响应按梯度归一，沿用前述紧性。在 \(D\) 内测试右端为零，无须控制归一后 \(v\) 的大小。

若 \(f\) 是室模，取 \(v=P_V f\)。可逆性给 \(f=v+g_v\)，投影在整个同频特征空间单射。再以任意 \(w\in V\) 测试，
\[
 0=B(f,w)=(\lambda-k^2)(v,w)_{L^2(D)}-H(v,w).                          \tag{3}
\]
负号来自 \(B(g_v,w)=-B(g_w,g_v)\)。因此真实同测要求 \(H\) 有重数至少二的特征值 \(\lambda-k^2\)。下一节的估计从几何直接提供这个有限维矩阵的上下界。

## 3　入口大小分层，所有方向均可排除

设 \(\Gamma\cap Q\) 被有限个 \(B(p_j,\rho_j)\) 覆盖，\(p_j\in\Gamma,\ \max\rho_j\to0\)，\(B(p_j,8\rho_j)\) 两两不交，且 \(B(p_j,b\rho_j)\subset Q\)，其中 \(0<b<1/4\) 固定。孔数可发散。记 \(A_j=\Gamma\cap Q\cap B(p_j,\rho_j)\)。在 \(V\) 上定义
\[
          M_\lambda(v,v)=\sum_j\rho_j\int_{A_j}|r_v|^2\,dS .
\]
存在仅依赖 \(D,K,b\) 的 \(C\ge1\)，对充分小的体积差与最大孔径有
\[
                  C^{-1}M_\lambda\le H\le C M_\lambda .              \tag{4}
\]
它不涉及入口之后的连通方式。

证明先估计 \(W\) 上的迹泛函。把每个孔放大到单位尺度，半径二至三的环带内有固定面积的核心面处于孔外，测试函数迹为零。这由 \(C^\infty_c(Q)\) 逼近和固定壁迹定理得到。在半径四的整球先减去球平均，用 Poincaré 与内面迹不等式，通过环带零迹再控制球平均。缩回求和得
\[
    \sum_j\rho_j^{-1}\|\eta\|^2_{L^2(A_j)}\le C\|\nabla\eta\|_2^2 .
\]
加权 Cauchy–Schwarz 给上界。

反向令 \(R_j=\rho_j^{-1}\|r_v\|_{L^2(A_j)}\)。[边界有限阶论证](../../experiments/danus/signed-runs/round55-counter-phase/6bd9767f74e71dd8.md)在 \(D\) 的局部同样适用。若法导全阶平坦，则零迹与方程法向递推使解平坦，调和提升和奇反射的频率界排除。有限多个谱簇与单位球紧性给统一阶数 \(N\) 和喷射下界。按 \(\rho_j\) 缩放至单位切图，Taylor 多项式系数范数至少为 \(c\rho_j^N\|v\|_2\)。小内盘上 \(L^2\) 控制大盘 \(C^1\)，缩放余项 \(O(\rho_j^{N+1}\|v\|_2)\) 可吸收。于是
\[
 \sup_{\Gamma\cap B(p_j,\rho_j)}
 (|r_v|+\rho_j|\nabla_\Gamma r_v|)\le C R_j,\quad
 \int_{\Gamma\cap B(p_j,b\rho_j/4)}|r_v|^2\ge c\rho_j^2 R_j^2,
 \quad R_j\ge c\rho_j^N\|v\|_2 .
\]
用 \(\rho_jr_v\) 的法向常值延拓，截到 \(B(p_j,b\rho_j/2)\) 并在内半球半径范围保持原值，非负截断。求和所得测试函数的梯度能量至多 \(C M_\lambda(v,v)\)，与 \(r_v\) 的边界配对至少为 \(c M_\lambda(v,v)\)。减去 \(V\) 的 \(L^2\) 投影后迹不变，梯度范数只增加固定因子，故可用于 \(W\)。结合 (2) 与一致可逆性得 (4)。

若室特征值重数为 \(m\)，(3)–(4) 迫 \(M_\lambda\) 至少有 \(m\) 个特征值落在
\[
             [(\lambda-k^2)/C,\ C(\lambda-k^2)],\qquad k^2<\lambda .
\]
特别若 \(\lambda\le K^2+1\) 每个簇的相邻降序比均大于 \(C^2\)，则全部实入射方向、全部 \(0<k\le K\) 均不匹配。

**明确的无常数族。** 取该有限谱带内的最大重数 \(h\)，预选 \(h\) 个不同中心，使每个 \(l\) 维簇在前 \(l\) 点的法导求值矩阵可逆。这样的元组开稠密，因为每个开片上的求值都张满对偶空间，否则违反边界 Cauchy 唯一性。取
\[
   \rho_j=a^{s_j},\qquad 1=s_1<\cdots<s_h<5/3,\qquad a\downarrow0 ,
\]
允许其余孔的半径立方和为 \(o(\rho_h^3)\)。当 \(h=1\) 只取 \(s_1=1\)。由于 \(|A_j|\asymp \rho_j^2\)，单位 \(v\) 的主项是
\(\sum_{j\le h}\rho_j |A_j|\,|r_v(p_j)|^2\)。误差由
\(C\sum_{j\le h}(\rho_j^4|r_v(p_j)|+\rho_j^5)+o(\rho_h^3)\)
控制。线性项吸收到半个主项和 \(C\sum\rho_j^5=o(\rho_h^3)\) 中。于是第 \(j\le l\) 个降序特征值与 \(\rho_j^3\) 同阶，相邻比都发散。该判据容许孔后立即汇合、回折或再分叉。


## 4　完全任意的入口集合

[原生事实 db9a706c1f6af70b](../../experiments/danus/signed-runs/round76-channel-static/db9a706c1f6af70b.md) · [核验 3f7172168a921edb](../../experiments/danus/signed-runs/round76-channel-static/verification.json) · [回执](../../experiments/danus/signed-runs/round76-channel-static/receipt.json)

保留 (1) 和 \(\Gamma\cap Q\ne\varnothing\)，删去第 3 节全部孔形和分离假设。在 \(H^1_0(Q)\) 内定义实静态解
\[
 \int_Q\nabla T(b)\cdot\nabla\eta=\int_\Gamma b\eta\,dS,\qquad
 T=T(1),\quad \tau=\int_\Gamma T\,dS=\|\nabla T\|_2^2,\quad d\mu=T\,dS/\tau.
\]
右端用固定曲面的迹，\(\tau>0\) 由一点处的内测试给出，测负部得 \(T\ge0\)。因此 \(\mu\) 是概率测度。令
\[
     A(v,w)=\int_Q\nabla T(r_v)\cdot\nabla T(r_w).
\]
由边界 Cauchy 唯一性，非零 \(v\) 在任何开孔上 \(r_v\) 不能恒零，故 \(A\) 正定。以下是精度不同的两式，
\[
 \begin{split}
 H(v,v)&=(1+o(1))A(v,v),\\
 A(v,w)/\tau &=\int_\Gamma r_v r_w\,d\mu+o(1)\qquad
                       (\|v\|_2=\|w\|_2=1).
 \end{split}                                                        \tag{5}
\]
第一行是**相对误差**，即使移位为 \(o(\tau)\) 亦有效。第二行是归一后的绝对误差。不能在极限矩阵有核时把第二行当作每个小特征值的相对误差。

证明把任意 \(T(b)\ne0\) 按梯度归一。在 \(D\) 中调和，紧性给强 \(L^2\) 极限为零，即 \(\|T(b)\|_2=o(\|\nabla T(b)\|_2)\)，对不同 \(b\) 仍可用。令 \(h=T(r_v)\)，用 \(W\) 测试 \(g_v+h-P_V h\)，得到
\[
      B(g_v+h-P_Vh,\eta)=-k^2\int_Q h\eta-B(P_V h,\eta).
\]
两项的对偶范数为 \(o(\|\nabla h\|_2)\)，因为 \(\|\nabla P_Vh\|_2\le C\|h\|_2\)。因此一致可逆性给
\(\|\nabla(g_v+h)\|_2=o(\|\nabla h\|_2)\)，这就证明第一行。

用同一字母表示 \(b\) 的光滑紧支延拓。将 \(T\) 的测试函数换成 \(b\eta\)，分部积分可得
\[
 \int_Q\nabla(bT)\cdot\nabla\eta
       =\int_\Gamma b\eta+\int_Q T(2\nabla b\cdot\nabla\eta+\eta\Delta b).
\]
故在延拓的 \(C^2\) 有界族中，\(\|\nabla(T(b)-bT)\|_2=o(\sqrt\tau)\)。同时对固定光滑紧支 \(a\)，以 \(aT\) 测试得
\[
             \int_\Gamma aT=\int_Q a|\nabla T|^2+o(\tau).             \tag{6}
\]
取 \(b=r_v,r_w\)，再取 \(a=r_v r_w\)，有限维紧性给出 (5) 第二行。

还有局部体积限制。令 \(N\) 为外法线的紧支光滑延拓，\(|N|\le1\)。在 \(D\) 外分部积分，利用补零处梯度几乎处处为零，
\[
 \int_\Gamma aT=-\int_{Q\setminus D}\big(aN\cdot\nabla T+T\operatorname{div}(aN)\big).
\]
取 \(a=1\)，第二项由 Sobolev 至多 \(C\varepsilon^{5/6}\sqrt{\tau}\)，故
\(\tau\le(1+o(1))\varepsilon\)。再取非负光滑紧支 \(a\)，用 (6)、加权 Cauchy–Schwarz 及 \(2xy\le x^2+y^2\)，得
\[
                      \int_\Gamma aT\le\int_{Q\setminus D}a+o(\varepsilon).
\]
误差按 \(\varepsilon\) 标度，\(\tau\ll\varepsilon\) 时不能直接控制概率测度的相对密度。

从 (3)、(5) 和有序特征值比较可知，真实匹配要求 \(A\) 的至少两个特征值为 \((1+o(1))(\lambda-k^2)\)。若沿子列 \(\mu\) 弱收敛到 \(\mu_*\)，则
\[
                   \left(\int_\Gamma r_i r_j\,d\mu_*\right)_{i,j}
\]
必须有重特征值，包括可能的重零。这里 \(r_i\) 来自 \(V\) 的完整实标准正交基。因此只要每个可能的极限静态测度在全部 \(\lambda\le K^2\) 簇上都给单谱，就排除充分小尺度的一切同测。需要的是几何静态问题，既不用入射波方向，也不用预知真实夹室振幅。

## 5　同孔径、同局部口型的多入口

把上节测度条件进一步化成只用孔心的条件。设孔径参数 \(a\to0\)，有 \(N_a\) 个中心 \(p_j\)。在
\[
       \Phi_j(u,z)=\exp_{p_j}^\Gamma(au)+az\nu_D(\exp_{p_j}^\Gamma(au))
\]
中，使用正交切坐标 \(u\in\mathbb R^2\)。假设 \(R\to\infty,\ aR\to0\)，图像 \(\Phi_j(B_R)\) 两两不交，覆盖 \(\Gamma\cap Q\)，且在图内 \(Q\) 恰为同一个开模型 \(M\cap B_R\) 的像。模型包含 \(\{z<0\}\) 和原点邻域，与平面 \(z=0\) 的交集包含于 \(|u|<1\)。图外任意混合。令
\[
 \gamma_M=\sup_{0\ne\phi\in C^\infty_c(M)}
           \frac{(\int_{z=0}\phi\,du)^2}{\int_M|\nabla\phi|^2}.
\]
它严格正且有限。正性由内球，有限性由平面 \(2<|u|<3\) 上的零迹和第 3 节的局部 Poincaré 论证。截到 \(B_R\) 的常数 \(\gamma_R\uparrow\gamma_M\)。

设 \(c_j\) 是 \(Q\cap\Phi_j(B_R)\) 内以梯度为范数时，右端 \(r_v\) 的迹泛函对偶范数平方。能量变换为模型能量乘 \(a(1+O(aR))\)，面元缩放 \(a^2\)，单位盘上拉回的密度含归一化面元因子为 \(r_v(p_j)+O(a)\)。因此
\[
                 c_j/a^3=\gamma_R |r_v(p_j)|^2+O(aR)
\]
对单位 \(v\) 一致。局部测试空间的正交直和给 \(A(v,v)\ge\sum c_j\)。反向把任意测试拉回各图，在 \(2\le t<2t<R\) 的二进环中选一个梯度能量不超过该图总能量 \(C/\log R\) 的环。该环的中层平面零迹给
\(\int_{\rm 环}\eta^2\le Ct^2\int_{\rm 环}|\nabla\eta|^2\)。
在选中环内截掉外部，迹配对不变，能量至多乘 \(1+C/\log R\)。用每图对偶估计后求和得
\[
 \boxed{\quad
      A(v,v)/(N_a a^3)
      =\gamma_M\,\frac1{N_a}\sum_j |r_v(p_j)|^2+o(1).
      \quad}                                                        \tag{7}
\]
任意孔数均可。首阶不含图外的支路连接信息。公式 (7) 在所有孔都接近同一分量的零点时只说明该方向的首阶项小。

若两室的同一个 \(D,a,M\) 和固定孔数 \(N_1,N_2\) 满足上述条件，孔心经验测度分别趋于 \(\pi_i\)，真实匹配要求同一个
\((\lambda-k^2)/(\gamma_M a^3)\)
的极限同时属于两个矩阵
\[
                 N_i\left(\int_\Gamma r_l r_m\,d\pi_i\right)_{l,m}
\]
的重特征值集合。若每一可能谱簇的两个集合都不交，严格排除全部频带与方向。比较时不能丢掉孔数。


[同尺度公式和以下实例的原生事实 0c7c45fd68d326e5](../../experiments/danus/signed-runs/round76-channel-equal/0c7c45fd68d326e5.md) · [核验 a01df969deccf070](../../experiments/danus/signed-runs/round76-channel-equal/verification.json) · [回执](../../experiments/danus/signed-runs/round76-channel-equal/receipt.json)

### 5.1　两室各自精确三重，仍不能同频

取单位球为 \(D\)。四面体旋转群 \(G\) 由坐标循环置换和同时翻转两个坐标生成。令 \(\mathcal P_1\) 是 \((1,1,1)/\sqrt3\) 的四点轨道，\(\mathcal P_2\) 是 \(e_1\) 的六点轨道。取 \(G\) 不变光滑函数 \(-1\le\psi\le1\)，在两组中心附近分别取 \(1,-1\)，零为正则值。可在第一组不交球帽中取径向光滑凸起，过零时严格递减，帽外为常数 \(-1\)。

令 \(s\downarrow0\)，两层的区域分别为
\[
     1<r<1+s(3-\psi),\qquad 1<r<1+s(3+\psi),
\]
这里 \(r\) 是球半径。各自在对应轨道 \(\mathcal P_i\) 开孔，开孔层的局部厚度为 \(2s\)，另一层局部为 \(4s\)。令 \(a=s^2,\ t=r-1\)，\(\theta\) 是到孔心方向的球面距离。在对应帽中去掉
\[
                 \theta\le a F(\min(t,2s-t)/a).
\]
\(F\) 在 \(z\ge1\) 为 \(1/2\)。在 \(0\le z\le1\) 由参数曲线
\[
    z=\xi(l),\qquad F=\tfrac12+\tfrac14\xi(1-l),\quad
    \xi(l)=\exp(1-1/l)\ (l>0),\quad \xi(0)=0,\quad 0\le l\le1
\]
给出。两端分别一个坐标平坦、另一个导数非零，光滑接到球壁和孔管。剩余开实体仍连通，沿角向离开各孔就到未钻的整层；外域通过孔连通内球和无穷远。两张外壁在 \(\psi=0\) 横交，也有共用的内壁片。

并集填满至两个外半径较大者的整个球层。两个几何室各含 \(D\)，新增体积 \(O(s)\)。取 \(R=s^{-1/2}\)，局部模型正是 \(z<0\) 和 \(z\ge0,\ |u|<F(z)\) 的并。两室分别 \(G\) 不变。

单位球第二特征值是一次球谐对应的三重值。径向 Rayleigh 商中的离心势随角阶严格增加，零阶根为 \(\pi,2\pi,\ldots\)，一阶第一正根在 \((\pi,3\pi/2)\)。故第二簇与前后均有间隔。由包含得到室特征值上界，由第 2 节紧性对有限个正交模同时取极限得到下界。第二至第四模张成的空间向球上第二簇正交投影最终同构，否则正交极限矛盾。投影与群作用交换，球上这三维表示是不可约的，因为双坐标翻号的线性组合分离三条坐标轴，循环置换使轴传递。因此两边各自的三个特征值均严格相同。

在正交基中 \(r_v(p)\) 由同一个非零常数乘方向向量 \(p\) 得出。两组轨道 \(pp^\top\) 的均值都是 \(I/3\)。若只检查归一矩阵，两侧都保留三重。实际未归一谱移的首阶比是 \(4:6\)，这排除任何
\[
                      0<k\le K,\qquad \lambda_2(D)<K^2<\lambda_5(D)
\]
下的真实同测，下标从一含重数。这一例验证不能把同一频率改成分别共振。它还带有对称性与外壁切换的其他限制，未主张旧判据都不能处理它。

### 5.2　入口分布本身触发排除（未单独送审）

对于固定 \(D,K\)，给定单位总质量的光滑严格正密度，使每个有关簇的法导 Gram 矩阵都单谱的密度组成开稠密集。先按第 3 节选取中心，在这些中心取正权重 \(1,\alpha,\ldots,\alpha^{h-1}\) 后归一化。每个 \(l\) 维簇的降序特征值与前 \(l\) 个权重可比，\(\alpha\) 充分小时单谱。将点质量平滑化并加入小的正背景，仍单谱。沿任意正密度到这一正密度的线段，每个判别式是端点非零的多项式，避开有限个参数即可。这样可选取等尺寸、等局部口型的任意多入口阵列，孔心经验测度趋向所选密度。每次先选有限个不同孔心，再取足够小的 \(a\) 保证图分离。由 (7) 排除整个频带，而无需入口半径分层。


## 6　由核心能量恢复一批入口信号（纸笔推论，未单独送审）

这一节把第 3 节和[上轮长孔反传](round-seventy-five-slot.md)接起来。与单孔倍增办法相比，需要控制所有核心开口的覆盖，但不再要求存在任何一处固定尺度的局部星形域。统一的大、小常数只依赖 \(D,K,b\) 及下列固定几何常数。

### 6.1　真实模态能量不能全被相消

在第 3 节下，取任一归一的室特征函数 \(f\)，\(v=P_V f,\ g=g_v\)。第 2 节紧性给 \(\|v\|_2\to1\)。另固定 \(A>10\)，要求 \(B(p_j,4A\rho_j)\) 在全空间的重叠数一致有界。设
\[
 w_j=\rho_j^3 R_j^2,\quad W_*=\sum_j w_j,\quad
 e_j=\int_{B(p_j,4A\rho_j)}|\nabla g|^2,\quad
 L_j=-\int_{A_j}r_v g\,dS .
\]
由 (2)、(4) 及缩放迹估计，
\[
 \sum_j L_j=H(v,v)\ge cW_*,\qquad
 \sum_j e_j\le C W_*,\qquad |L_j|\le C\sqrt{w_j e_j}.
\]
所以存在固定 \(C_0,c_0,c_1>0\)，使
\[
     \mathcal J=\{j:e_j\le C_0w_j,\ L_j\ge c_0w_j\},\qquad
                 \sum_{j\in\mathcal J}w_j\ge c_1 W_* .                \tag{8}
\]
确实，高能异常集的权重至多 \(CW_*/C_0\)，其中绝对配对和至多 \(CW_*/\sqrt{C_0}\)。取 \(C_0\) 大再取 \(c_0\) 小，剩余正配对至少 \(cW_*/2\)，且每项至多 \(C\sqrt{C_0}\,w_j\)。这个筛选没有假定每孔同号，也不要求不同实相选出相同的孔。

对 \(j\in\mathcal J\)，按 \(\rho_j\) 放大，以 \(\rho_j R_j\) 为振幅单位。此时 \(f\) 的零延拓在半径 \(4A\) 的球上 \(H^1\) 一致有界。对 \(g\) 用 \(e_j\) 上界及原二至三倍环面上的零迹 Poincaré。对 \(v\)，在 \(D\) 内有
\[
               |v|+\rho_j|\nabla v|\le C_A\rho_j R_j
                \quad\text{于 } B(p_j,4A\rho_j)\cap D .
\]
因为零迹与特征方程在法坐标中递推，\(v\) 到 \(N+1\) 阶的每个含法向导数的喷射由 \(r_v\) 至低一阶的切向喷射控制。第 3 节的缩放 Taylor 论证控制所有相应系数，固定倍半径的余项由 \(\rho_j^N\|v\|_2\le C R_j\) 吸收。

另一方面，\(L_j\) 下界与 Cauchy–Schwarz 给
\(\|f\|_{L^2(A_j)}\ge c\rho_j^2 R_j\)。故在缩放后的任一固定内球，例如以 \(p_j-2\rho_j\nu_D(p_j)\) 为心的 \(b\rho_j/4\) 球，归一场的均方根有一致正下界。否则沿反例子列将法向转至第三轴，取局部弱 \(H^1\)、强 \(L^2\) 极限。极限在内半球调和，由内球消失得内半球为零，因而平面迹为零。固定平面紧迹和图与平面间的垂向 Cauchy–Schwarz 估计给移动面强 \(L^2\) 迹收敛，违反孔上的下界。这里球半径和倍数都在反设之前固定。

### 6.2　允许全部单孔都不满足星形假设

现在加上[第 75 轮单通道稿](round-seventy-five-slot.md)第 1 节的物理薄屏假设，核心仍是同一个 \(D\)，本侧 \(D\subset Q\)。孔参数 \(\rho_j\le\delta\)。对每孔要求存在一段直圆管，半径 \(a_j\in[b\rho_j,\rho_j]\)，
\[
       x=c_j+a_j(se_j'+y),\qquad e_j'\in S^2,\quad
       y\perp e_j',\quad |y|<1,\quad 0<s<\ell_j .
\]
管内在 \(Q\)，侧面在己壁 \(\partial X\)，\(\ell_j\) 不小于上轮的固定门槛，\(a_j\ell_j\le A\delta\)。要求核心内球中心至 \(s=2\) 的管轴点在 \(Q\) 中有长度至多 \(A\rho_j\)、净空至少 \(b\rho_j\) 的路径。出口轴心距 \(\bar X\) 至少 \(b a_j\)，从此在 \(X\) 的真实外域有到 \(r=2\delta\) 的路径，其代价
\[
                  H_j=\int ds_{\rm phys}/\operatorname{dist}(x,\bar X).
\]
这些出口后的路径可以重合，也可穿过另一实体。没有限定进入弯曲、混合段后的散射模式。

假若真实同测，取 \(f=\Re(zU_X)/S\) 在室内的限制，\(S=\|\Re(zU_X)\|_{L^2(Q)}\ge1,\ |z|=1\)。对 (8) 选出的每个 \(j\)，内球下界沿入口路径用有限个球反传至 \(s=2\) 附近。具体地，在缩放坐标上，各大球 \(L^2\) 有界，提升 \(e^{ka_j t}\) 后调和；若终点固定小球质量趋零，三球插值沿有界步数的等净空球链回到内球，矛盾。因 \(a_j\asymp\rho_j\)，管内 \(1<s<3\) 段在相同振幅归一后有 \(L^2\) 正下界和 \(H^1\) 上界。横向圆盘的 Dirichlet 正交展开由尾能量界给出某个固定有限编号以内的横模，未除以 \(\rho_j R_j\) 的模态系数在该段某处至少
\[
                      c\rho_j R_j\ge c'\rho_j^{N+1}.                  \tag{9}
\]
最低横模可以恰好消失。

从出口端的估计只需[原生事实 a98a2e03fa01b486 证明第 1 步](../../experiments/danus/signed-runs/round75-slot-cap/a98a2e03fa01b486.md)，与入口星形步骤无关。在真实外域沿路径传递共同外场 \(O(1/S)\)，由圆盘径向解析延拓传到出口附近两个相距一个管半径的整截面，界为
\(C\exp(-c e^{-C H_j}\log S)\)。
每个固定横模在管内满足常系数双曲方程，回到 \(1<s<3\) 至多损失 \(Ce^{C\ell_j}\)。与 (9) 比较，
\[
              \log S\le C e^{C H_j}(1+\ell_j+|\log\rho_j|),
                   \qquad j\in\mathcal J .                           \tag{10}
\]
其中 \(S\) 属于所选的同一实相，证明未比较两相振幅。只有 (8) 的正比例孔得到 (10)，没有声称所有孔逐个满足。

### 6.3　最大孔径受到限制

若同一侧还满足[第 75 轮图壁定理完整假设](round-seventy-five-energy.md)，记其中斜率参数为 \(J\ge1\)，\(\delta J^2\le\epsilon_0\)。有 \(\log S\ge\exp(c/(J\delta))\)。如果每个出口代价满足 \(H_j\le C_2(1+\log(\delta/\rho_j))\)，那么 (10) 与 \(\ell_j\le A\delta/(b\rho_j)\) 给
\[
         \max_{j\in\mathcal J}\rho_j\le \exp[-c_2/(J\delta)].
\]
整壁面积有限，分离性给 \(\sum_j\rho_j^2\le C\)。一方面 \(R_j\le C\)，另一方面第 3 节有限阶界可用于最大孔。故
\[
 c(\max_j\rho_j)^{2N+3}\le W_*
 \le C\sum_{j\in\mathcal J}\rho_j^3
 \le C\exp[-c_2/(J\delta)].
\]
缩小常数后，**全部入口的最大半径也必须至多 \(\exp[-c_3/(J\delta)]\)**。例如即使最小孔远小于双指数，只要存在一个固定幂半径的孔，就不能同测。前提包括全体入口的覆盖、局部净空、直管段和出口代价，并保留图壁定理所需的外侧开片质量。这里不能把任意曲管未经验证替换为直管。

## 7　范围与独立反驳

* 第 2 至 5 节的几何谱判据不需要第 6 节的通道、图壁或增长假设。若 \(Q\) 不包含整个固定核心，或新增体积没有趋零，第 2 节的极限空间和补空间可逆性不能照搬。
* 补空间内可能存在较低特征值。真正有正下界的是由核心面源生成的响应，因此负惯性没有被忽略。两个小谱移在极限协方差的共同零空间内仍可共存，归一测度不能分辨，第一行相对估计才保留这一尺度。
* 第 75 轮四孔构造允许改动核心以及两条共振支，而且入口分布有高重对称性。不能从本稿推出所有四孔结构都被排除。相同静态重谱、相同主移位和病态长通道仍留下完整跨壁 Cauchy 数据是否相容的问题。
* 三份原生回执属于 Danus 独立 AI 审查。第 5.2 节和第 6 节是本文纸笔推论，没有另送审。本稿没有声称 PDE 证明通过 Lean 内核，也未得到原题的一般证明或严格反例。
