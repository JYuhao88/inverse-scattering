# 第 782 轮　移动球心的出射通量与只需一块公开壁的排除

[双源核](flux-650.md) · [端点配方](radial-777.md) · [可变权](lipschitz-779.md) · [公共外域](walls-718.md)

## 一　直接定理

用物理坐标，不改变 Helmholtz 算子。取一族球
\[
        x=C(r)+r n,\qquad n\in S^2,\qquad |C'(r)|\le1/8,
\]
球心光滑，近零及 \(r\ge R\) 分别固定。球严格嵌套，除最内中心外给全空间光滑坐标。\(n\) 也表示对应的单位法向场。设合法内件 \(I\) 严格含最内中心且紧含于末球，壁上
\(\gamma=n\cdot\nu_I>0\)。不要求该件对任何点星形。记
\[
 \tau=\sqrt{1-\gamma^2}/\gamma,\quad
 \mathbf a=\partial_n n,\quad \nabla_T=(1-n\otimes n)\nabla .
\]
在 \(r\le R\) 的闭外带假设有光滑实函数 \(q\)（本篇只作核参数），在 \(R\) 附近恒为 \(q_*\)，满足
\[
 \begin{split}
 0<q\le1/8,\qquad &0\le r\partial_n q\le 1/4,\\
 r|\mathbf a|,\ r|\nabla_Tq|&\le\sqrt q/16,\qquad
           \gamma>2\sqrt q/(1+q)\quad\text{在内壁}.                 \tag{1}
 \end{split}
\]
后一个角度条件只在内壁用。取关于 \(C(R)\) 的任一辅助径向图 \(b(\omega)\ge2R,\ |\nabla_{S^2}\log b|\le1/4\)。则对内件外任一光滑至壁的出射场，**全正频率**有
\[
 \frac{15}{16}\int_{S^2} b^2 |V(C(R)+b\omega)|^2\,d\omega
 \le R\int_{\partial I}\frac{\gamma}{r}
                  \left(1+\frac{16}7\tau^2\right)|V|^2\,dS.          \tag{2}
\]
对原题，只要另一件在这张图上有一块对应角集 \(E\) 的公开壁片，即从无界公共外域可趋近，且
\[
         \frac{15}{16}\int_E b^2\,d\omega >
          R\int_{\partial I}\frac{\gamma}{r}
                         \left(1+\frac{16}7\tau^2\right)dS,           \tag{3}
\]
即排除同测。因为取 \(V\) 为 \(I\) 的实际散射场，已知壁和此公开片上均有 \(|V|=1\)，其余角只用非负性。对手其余壁可折叠、穿过 \(I\) 或造成口袋。称 \(I\) 为内件只相对于末球，不预设两障碍物有包含关系。

## 二　为什么原来的零参数思路错误

取 \(\rho=1/r\) 至 \(R\)，随后为 \(1/R\)。令 \(Q=q\) 至 \(R\)，其后为 \((1+q_*)r^2/R^2-1\)。通量用 [650 §二](flux-650.md) 的核 \(\rho[(\Re f)n+U]\)，\(f=(1-Z)/(1-QZ)\)。写
\[
 u=C'(r)\cdot n,\quad
 \nabla r=\frac{n}{1+u},\quad
 dn|_T=r^{-1}\operatorname{Id},\quad
 \mathbf a=-\frac{C'(r)-u n}{r(1+u)}.
\]
若简单在内段取 \(Q=0\)，法向转动会产生含 \(L_2\overline{L_1}\) 的项，此时没有 \(|L_2|^2\) 可以吸收。具体地，在 \(\mathbf a\ne0\) 处把第一切向轴对齐 \(\mathbf a\)，在该法截面内取三个内点源使 \(\zeta_y\) 为三个不同实数（可取最内球中的点，检验用中心共线移动且在正交纬度取点）。以 Vandermonde 选复强度使 \(L_0=0,L_1^\pm=1,L_2^\pm=T\) 实。则
\[
  \operatorname{div}J/\rho=-2/r-\partial_n\log\rho+|\mathbf a|T
\]
可任意大。这是逐点符号反例。由独立复核发现，下面始终留有正的高阶系数。

## 三　逐源收敛不能从角度小直接推断

令 \(s=(q-1)/(q+1)<0\)。从内壁源到外点的射线方向为 \(v\)，沿线写 \(c=n\cdot v\)。取最后一个内壁接触点。此时 \(v\cdot\nu_I\ge0\)，由 (1) 有 \(c\ge-\sqrt{1-\gamma^2}>s\)。若外点在末球内，线段始终在末球内。在假设的第一个 \(c=s\) 处，
\[
 r\partial_v(c-s)
  =1-c^2+rc\,\mathbf a\cdot v_T
         -\frac{2}{(1+q)^2}(rc\,\partial_nq+r v_T\cdot\nabla_Tq)>0 .
\]
因为法导项有利，且 \(|v_T|=\sqrt{1-c^2}=2\sqrt q/(1+q)\)，两个误差合计至多 \(3|v_T|\sqrt q/16\)。矛盾。于是 \(Q|\zeta_y|^2<1\)。末球外有 \(c\ge\sqrt{1-R^2/r^2}=t\)，且
\(Q|\zeta_y|^2\le(q_*+t^2)/(1+t)^2<1\)。每个离壁紧带上有统一余量，双层表示也可按 779 对源求导。

## 四　吸收法向转动和参数的切导

内段写 \(P=(1+u)^{-1}\in[8/9,8/7]\)，\(E_0=r\partial_n q\)，\(b_0=(1-qZ)^{-1}\)。按 650 §二逐项代入，不用其中调和层的参数关系。法向标架转动和切向微分在核中留下
\[
 \Re\left[
 -\frac{1+q}{2}(1-Z)b_0^2(\zeta\bar{\mathbf a}+\bar\eta\mathbf a)
       + Z b_0^2(\zeta\bar l+\bar\eta l)
 \right],\qquad l=\nabla_T q .                                       \tag{4}
\]
这是 \(-\mathbf a\cdot U\) 与 \(f_Z(D_nZ)_{\rm turn}\) 合并的结果，\(\rho\) 无切导。用 \(r\,\operatorname{div}J/\rho\) 并按两个符号各权一半，置 \(B_0=|V|,\ B_j=q^{(j-1)/2}|L_j^\pm|,\ j\ge1\)。零阶对角为 \(-P B_0^2\)，正阶对角系数为
\[
       E_0(j-(j-1)/q)+P(1-q)-2j(1+q).
\]
第一阶至多 \(-2+8/7+1/4<-1/2\)，\(j\ge2\) 时至多 \(-2j+8/7\le-j\)。

由 \([Z^j]\,(1-Z)b_0^2=(j+1)q^j-jq^{j-1}\)，(4) 的零一交叉至多
\((1+q)r|\mathbf a|B_0B_1\le B_0B_1/8\)。正阶相邻项至多
\[
  \frac{(1+q)|j-(j+1)q|\,r|\mathbf a|+2jr|l|}{\sqrt q}\,B_jB_{j+1}
         \le \tfrac j4 B_jB_{j+1}.
\]
按 \(2xy\le x^2+y^2\) 分给两端，所有项都可吸收。故散度非正。外段照 777 的正段，常倍不改符号。两段通量在球面连续。

## 五　从通量到 (2)

在内壁 (1) 正是 \(\tau<(1-q)/(2\sqrt q)\)。按 777 §四的端点平方，通量上界为
\(\rho\gamma(1+M)|V|^2\)，其中 \(M\le2\tau^2/(1-q)\le16\tau^2/7\)。外壁 \(Q\ge3\)，同一配方下界为
\(\rho(n\cdot\nu_b)(1-M)|V|^2\)，且 \(M\le2(1/4)^2/(Q-1)\le1/16\)。先把内壁取为沿实体外法向的充分小正平行壁，因 (1) 角度严格，端点仍合法。散度定理后令偏移量趋零，右侧上界连续收敛，不需在源上定义各阶矩。外侧按 \((n\cdot\nu_b)dS=b^2d\omega\) 得 (2)。

本证明依赖 650 的逐核微分和 777 的有限端点代数。无共同星心是否确实出现须另作构造。没有从任意光滑几何推出 (1)–(3)。
