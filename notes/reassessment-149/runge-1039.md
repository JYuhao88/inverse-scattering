# 第 1039 轮候选引理　暗侧趋零与亮侧紧集可达仍允许界面层爆发

## 结论的量词

取波数一，坐标为 \((x,z,s)\)，\(0<r<1/8\)，\(B=(-r,r)^3\)。亮侧为 \(s>0\)，暗侧为 \(s<0\)。取任意复常数 \(c\ne0\)，记
\[
                   F=c\,1_{\{s>0\}}\sin s,\qquad \mathcal L=\Delta+1 .
\]
若以 \(s\) 为第 1007 轮屏下深度，取 \(c=-2i e^{iL}\) 即是该稿长屏的局部比较场。一般固定正波数用长度缩放恢复。

**局部反模型。** 对每个充分小 \(\epsilon>0\)，存在实解析图 \(s=f_\epsilon(x)\) 及 \(B\) 中两场 \(U_1,U_2\)。第一实体在图下，第二实体在 \(B\) 内为空。令
\(G_\epsilon=B\cap\{s>f_\epsilon(x)\}\)。有

* \(f_\epsilon=2\epsilon+O(\epsilon^2)\) 于 \(C^1([-r,r])\)。图上两场都是精确的完整复零迹，第一场在实体内补零。第二场在整个 \(B\) 是光滑的齐次 Helmholtz 解，第一场在图上方是同一个解。每个实验中两实相在每个流体开片上实线性独立。
* 图上方是唯一的局部公共外部，且连通。两场在其上逐点相等。每个亮侧紧集最终都在该公共外部，特别可以预先固定一个可达小球。盒内没有公共口袋或共同原壁。
* \(\|U_1-F\|_{L^\infty(B)}=O(\epsilon)\)，\(\|U_2\|_{C^1(\bar B\cap\{s\le0\})}=O(\epsilon^2)\)。但有 \(b>0\) 使
\[
                 \|U_2\|_{L^1(B\cap\{0<s<\epsilon\})}
                                      \ge \exp(b/\epsilon).                  \tag{1}
\]
两份场都用同一个坐标系，未在两侧另选常相或归一化。

这是对**局部推理**的反例。它保留局部方程、公共区域等场、非零复法导和差室的 Kato 不等式。没有构造纯平面波加出射修正的全局场，没有给出两件光滑有界障碍物，也没有给出全角远幅相等的原题反例。特别是局部公共区域在全局可否通向无穷远，局部实体和隐藏场在盒外如何闭合，均不由本构造解决。

## 一　实整解的两个指定区

令 \(\lambda=\epsilon,\ \kappa=\sqrt{1-\lambda^2}\)。在 \((x,s)\) 平面上取
\[
         K_+=[-r,r]\times[\epsilon,r],\qquad
         K_-=[-r,r]\times[-r,0].
\]
可选实值整解 \(h=h_\epsilon\) 满足
\[
 \begin{split}
   (\Delta_{x,s}+\kappa^2)h&=0,\\
   \|h-\sin(\kappa(s-2\epsilon))\|_{C^2(K_+)}
                           +\|h\|_{C^2(K_-)}&\le\epsilon^2 .                 \tag{2}
 \end{split}
\]

这里给出所需 Runge 步骤，常数和近似复杂度均可依赖 \(\epsilon\)。将两矩形各自向外扩 \(\epsilon/4\)，令其开内部的并为 \(O\)，则闭包的补连通。若 \(g\in L^2(O)\) 在双线性配对下消去全部同频平面波，则把 \(g\) 补零后的二维出射基本解势 \(v=G_\kappa*g\) 远幅为零，故由 Rellich 及唯一延拓在 \(\mathbb R^2\setminus\bar O\) 为零。于是 \((\Delta+\kappa^2)v=-g\)，\(v\) 支于 \(\bar O\)。对任一在 \(\bar O\) 的邻域分片齐次的光滑函数 \(H\)，可取紧支光滑延拓在 \(\bar O\) 的邻域保持原值，用分布分部积分得 \(\int_O gH=0\)。故同频平面波有限和的 \(L^2(O)\) 闭包包含所需的两个分片目标，取实部仍为整解。对近似误差在两个原矩形上分别用齐次方程的内估计，即得 (2)。可把 \(C^2\) 提至任意预先指定的有限阶，不要求阶数随参数变化时有统一估计。

在 \(K_+\) 上 \(\partial_s h>1/2\)，在 \(s=\epsilon\) 及 \(s=3\epsilon\) 的值严格异号。故每条相应竖线在该矩形内只有一个零点，给出实解析图 \(f_\epsilon\)。由中值定理及隐函数微分，
\[
              \|f_\epsilon-2\epsilon\|_{C^1([-r,r])}\le C\epsilon^2 .
\]
在 \(0<s<\epsilon\) 内没有要求第二场的零集或符号。

## 二　两场、真实局部法导和公共侧

定义
\[
      U_2(x,z,s)=c\,e^{i\lambda z}h(x,s),\qquad
      U_1(x,z,s)=1_{\{s>f_\epsilon(x)\}}U_2(x,z,s).
\]
由 \(\kappa^2+\lambda^2=1\)，第二场在整个盒中齐次。图上的复迹精确为零，故补零后的第一场连续且局部 \(H^1\)。在任何流体开片都有 \(h\ne0\) 的开子片，在该子片让 \(z\) 变化，\(e^{i\lambda z}\) 的两实相不可能实线性相关。此处 \(\lambda\to0\)，没有给两相的定量分离。由 (2) 及平移 \(2\epsilon\)、相位 \(e^{i\lambda z}=1+O_r(\epsilon)\)，得上述第一场一致逼近和第二场暗侧估计。

按第一实体朝流体的单位法向 \(\nu\)，图上
\[
        \partial_\nu U_1
            =c\,e^{i\lambda z}\sqrt{1+|f'_\epsilon(x)|^2}\,
                                      \partial_s h(x,f_\epsilon(x)).
\]
模长一致离零。在盒内的分布意义下
\[
   \rho_1=\mathcal L U_1=(\partial_\nu U_1)dS,\qquad \rho_2=\mathcal L U_2=0.
\]
记 \(V=1_{G_\epsilon}U_1=U_1\)，\(w_i=U_i-V\)。则 \(w_1=0\)，\(w_2\) 为 \(U_2\) 限制到图下并向上补零。因而
\(\mathcal Lw_2=-\rho_1\)，且 \(\mathcal L|w_2|\ge|\rho_1|\)。后式直接对图下用 Kato 不等式，法向非零的图上给模长的正壁项。这正是第 1007 轮在局部无口袋时的压力控制。它与 (1) 相容。

## 三　为什么被遗漏的亮侧层会指数大

令
\[
           M_\epsilon=\int_{[-r,r]^2}|h(x,s)|\,dx\,ds .
\]
在 \(|x|\le3r/4,\ 0\le s\le\epsilon\)，有 \(|h|\le C_r M_\epsilon\)。这是在整个固定方盒中取固定半径的内均值估计，可将 \(h\) 乘 \(e^{\kappa t}\) 作三维调和提升。由 (2)，窄矩形 \(|x|<3r/4,\ 0<s<\epsilon\) 的两条水平边上 \(|h|\le C\epsilon\)。置
\[
 B_\epsilon(x,s)=
  \left(C_1\epsilon+C_2 M_\epsilon
        \frac{\cosh(x/(2\epsilon))}{\cosh(3r/(8\epsilon))}\right)
              \cos\!\left((s-\epsilon/2)/\epsilon\right).
\]
取固定充分大常数 \(C_1,C_2\)，则边界上 \(B_\epsilon\ge |h|\)，且矩形内
\((\Delta_{x,s}+\kappa^2)B_\epsilon\le0\)。确实常数项对应 \(\kappa^2-\epsilon^{-2}\)，双曲余弦项对应 \(\kappa^2-3/(4\epsilon^2)\)。轴向 Poincaré 使该矩形首根至少 \(\pi^2/\epsilon^2>\kappa^2\)，故测试 \((\pm h-B_\epsilon)_+\) 即得全矩形上的比较。特别地，
\[
       \sup_{|x|\le r/2,\ 0<s<\epsilon}|h|
               \le C\epsilon+C M_\epsilon e^{-r/(8\epsilon)} .              \tag{3}
\]

另一方面，取固定非负 \(\psi\in C_c^\infty((-r/2,r/2)^3)\)，在 \(s=0\) 平面上积分非零。由于 \(\mathcal L F=c\,\delta_{\{s=0\}}\)，有
\[
   0<c_0=|\langle\mathcal L F,\psi\rangle|
          =\left|\int (F-U_2)\,\mathcal L\psi\right|.
\]
在 \(s\notin(0,\epsilon)\) 的积分为 \(O(\epsilon)\)，带内用 (3) 得
\(c_0\le C\epsilon+C\epsilon M_\epsilon e^{-r/(8\epsilon)}\)。
从而 \(M_\epsilon\ge c_1\epsilon^{-1} e^{r/(8\epsilon)}\)。由 (2) 窄带以外的质量有固定上界，乘回 \(|c|\) 并对 \(z\) 积分即得 (1)，例如可取 \(b=r/16\)。

**结论。** 即使已经证明亮侧每个紧集最终全在公共外部，暗侧的 \(L^1\) 小量本身仍不控制界面与这些紧集之间的任何移动薄带。要排除这种局部行为，需要额外输入，例如对该层的定量上界，或由真实纯束、出射性与有界差室闭合推出的全局限制。

状态为纸笔推导，未作 Lean 核验或外审。
