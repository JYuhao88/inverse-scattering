# 第 1032 轮　固定实验的指数压力矩及足够强的反向检验

[840 纯束代价](cost-840.md) · [843 径向抵消](cancel-843.md) · [1007 共同荷](common-1007.md) · [1006 反查](screen-1006.md) · [1025 双壁传递](transfer-1025.md)

**结论与止损。** 下面的指数矩有精确正平方和，适用于单一指定 \(k,d\)，包括 N 及带任意口袋的 X。将同一纯束相位投影到正平方里，可得严格的不等式。然而对**每一个零迹室模**，同样的公式会对所有试探方向同时成立。仅把这些条件同原有的压力差、方向矩联立，不会排除物理命中。本轮给出这一候选路线失效的精确原因，不将它计为一般唯一性增量。

## 一　符号和真实壁

用 [1007](common-1007.md) 的 \(G,X_i,Q_i,w_i=U_i-V,\ L=\Delta+k^2,\ \rho_i=L U_i,\ \mu_i=Lw_i\)。实体及公共区域均按该稿补零。在各个 \(Q_i\) 只取 \(u=U_i\)，它在 \(\partial Q_i\) 为零，口袋不作同支认定。设
\[
 A_i=\partial D_i\setminus\partial G,\qquad
 E_i=(\partial D_{3-i}\cap\partial G)\setminus\partial D_i .
\]
在 \(A_i\) 上差室外法向为 \(-\nu_i\)，在 \(E_i\) 上为 \(\nu_{3-i}\)。前者附近无 \(G\)，后者附近无第 \(i\) 件，且另一件图上方在 \(G\)，下方为差室。记 \(g_i=\partial_{\nu_i}U_i\) 从本件流体取迹。后者的 \(u\) 梯度从 \(G\) 一侧读出，故差室外法导分别为 \(-g_i,g_{3-i}\)。

对给定实单位向量 \(e\)，\(z=e\cdot x\)，\(\lambda>0\)，定义实际有符号量
\[
 D_i(\lambda,e)=
      \int_{E_i}e^{\lambda z} e\cdot\nu_{3-i}|g_{3-i}|^2
          -\int_{A_i}e^{\lambda z} e\cdot\nu_i |g_i|^2 .
\]
面元略去。则
\[
 \boxed{\quad
    \mu_i=g_i\,dS|_{A_i}-g_{3-i}\,dS|_{E_i},\qquad
    D_i(\lambda,e)=2\lambda\int_{Q_i}
                      |\partial_e(e^{\lambda z/2}u)|^2 .
 \quad}                                                                    \tag{1}
\]

说明接缝。令 \(S=\partial D_1\cap\partial D_2\cap\partial G\)，[1007 §一](common-1007.md) 给两份压力均在此处面积几乎处处为零。各自壁上切向导数为零，因此两侧单件梯度也在那里几乎处处为零。除 \(S\) 外只在光滑片上积分。可在距 \(S\) 为 \(\epsilon\) 至 \(2\epsilon\) 处乘 Lipschitz 截断，导数 \(O(1/\epsilon)\)。\(u\) 从自身外域光滑至壁，取该侧的光滑延拓用于估计。对固定紧区的任意连续非负 \(b\)，自身壁法管投影给
\[
  \limsup_{\epsilon\downarrow0}\epsilon^{-1}
        \int_{\operatorname{dist}(x,S)<2\epsilon} b(x)\,dx
                                  \le C\int_S b\,dS_i .
\]
确实管内底点离 \(S\) 至多 \(4\epsilon\)，再用一致连续及面积测度从上连续。对 \(b=|u|+|\nabla u|\) 及其平方，右侧均为零。故前述截断的全部伪边界项消失，覆盖任意不可达接触及无穷多接缝。若 \(S\) 空则不需截断。积分 \(Lu=0\) 及零延拓给 (1) 第一式。

## 二　精确配方

用 \(F=F(z)\) 光滑，\(Z=Fe,\ a=F'/2\)，对 \(Lu=0\) 乘 \(2\overline{Z\cdot\nabla u+au}\) 取实部。散度通量为
\[
    2\Re\big((F\partial_e\bar u+a\bar u)\nabla u\big)
          +(k^2|u|^2-|\nabla u|^2)Fe-|u|^2\nabla a .
\]
零迹使边界项为 \(F(e\cdot N)|\partial_Nu|^2\)。因 \(2a=\operatorname{div}Z\)，散度在体内正好是 \(2F'|\partial_e u|^2-F'''|u|^2/2\)。若 \(F'>0\)，在真实差室完整积分并令 \(b=(\log F')'\)，得
\[
 \int_{\partial Q_i}F(e\cdot N)|\partial_N u|^2
     =\int_{Q_i}2F'|\partial_e u+b u/2|^2
                     +\tfrac12\int_{Q_i} F' b'|u|^2 .                   \tag{2}
\]
交叉项分部为 \(-\int F'''|u|^2\)。指数权给 \(b=\lambda\) 即 (1)。当 \(Q_i\ne\varnothing\)，右侧严格正，因为紧支且 \(\partial_e(e^{\lambda z/2}w_i)\equiv0\) 迫 \(w_i=0\)，与单件唯一延拓矛盾。固定 \(\lambda\) 的严格性不代表随权优化仍有统一间隙。若只在人工底面以上积分，\(u\) 不必在底面为零，(2) 的交叉项会留下 \(F''|u|^2\) 边界贡献及原通量。高处饱和的 \(F=1-e^{-\lambda(z-z_0)}\) 虽有 \(b'=0\)，但 \(F''(z_0)=-\lambda^2\)，不能删掉底面项。\(F=(z-z_0)^p,\ p>1\) 则有 \(b'=-(p-1)/(z-z_0)^2<0\)。

## 三　纯束相位投影究竟增加了什么

令 \(p_d=e^{ikd\cdot x}\)，保持与实验同一方向。设 \(Q_i\) 非空，记
\[
         J_i=\int e^{\lambda z}\bar p_d\,d\mu_i,\qquad
         H_i=\int_{Q_i}e^{\lambda z}\,dx .
\]
把 \(L\) 移到光滑测试上，使用紧支性，
\[
 J_i=\lambda(\lambda-2ik e\cdot d)\int_{Q_i}e^{\lambda z}\bar p_d\,u
     =-2\lambda\int_{Q_i}e^{\lambda z/2}\bar p_d\,
                                      \partial_e(e^{\lambda z/2}u).
\]
于是
\[
                  |J_i|^2<2\lambda H_i D_i(\lambda,e).                 \tag{3}
\]
若取等，导数必须为常数乘 \(e^{\lambda z/2}p_d\)。几乎每条平行 \(e\) 的直线在室内每个有限开截段上有两端零值，而 \(e^{(\lambda/2+ik e\cdot d)z}\) 在任一正长截段上积分非零，故该常数只能是零，与 (1) 严格正矛盾。更精确地，令 \(\Pi\) 为按这些截段分别取平均的正交投影，则 (3) 的非严格版本可把 \(H_i\) 换成
\(\|(1-\Pi)(e^{\lambda z/2}p_d)\|_{L^2(Q_i)}^2\)。用 \(w_i\) 的连续零迹逐段积分即得，截段可用所含有理点的第一编号枚举，故投影可测。

**失败位置。** (1) 的差室版和 (3) 的整条推导对任一光滑有界室及任意非零复 Dirichlet 模成立，此时 \(\mu=-\partial_Nu\,dS\)。测试方向甚至可与指定入射无关。联合使用任意多个 \(e,\lambda,d\) 的 Gram 矩阵依旧是同一室模的正交投影。尤其对 [1006](screen-1006.md) 的两分量真实同测，将 \(I\Subset O\) 的中心夹层单独取作 \(Q\)，使用同一真纯束、同一真实两壁法导及完整辐射，所有上述差室式仍成立。公共远件的压力在两份源的差中消去，不能在该模型上套用本稿针对连通原件的共同壁荷消失。即使不依赖 1006 的构造，同心球壳中同一角阶一的两个独立实模的复组合已足以反驳“投影严格性本身与双相壳模矛盾”。

因此暂停指数权组合。恢复条件是出现一项只对单束真实出射成立，能**独立**限制同一壁荷且不能被分离控制件吸收的界。下次回到整壁反例，先检验能不能在不改变控制区的前提下使其不再是公共分量。
