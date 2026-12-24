# 第 1486 轮　正容量、消失投影与两列真实局部零迹场

[球帽压力](flux-1485.md) · [斜网格](reviewgrid-1485.md) · [相对增长](relative-1485.md) · [截断](clip-1486.md) · [原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md)

**局部反模型，纸笔候选。** 在临界频率和主象限外帽，光滑材料及外域均连通，实际两列局部实 Helmholtz 场在同一真壁精确零迹，主压正且在负一阶逼近光滑正球面荷，另一列由一份自由解析场以指数精度逼近。该解析场在材料及壁上连同梯度都指数小，无容量例外集。仍可使材料有固定正 Newton 容量而在**所有平面**上的正交投影面积一致趋零，解析场在任何固定同心小球都达不到同阶指数小。

这只反查以容量或较弱的采样误差代替 [斜网格](reviewgrid-1485.md)、[相对增长](relative-1485.md) 的尝试。没有给出全局单束、第二障碍物、差室内两列场或精确拼接。原题真对是否另有正面积投影下界仍未判定。

## 一　参数与结论

单位球 B，\(S=\partial B,\ p=(1,1,0)/\sqrt2\)，\(r=|X|\)。令 \(\rho\) 为 \(j_2\) 首正根，
\[
    L=\Delta+\rho^2,\qquad Y(X)=j_2(\rho r)X_1X_2/r^2,
        \qquad U=\mathbf1_B Y .
\]
取足够小固定同心球 \(O'\Subset O\)，中心 p，\(LU=\sigma\,dS\) 在 O 内，\(\sigma=-\partial_rY\ge c>0\)。令 \(R\to\infty\)，取
\[
        N=4\left\lfloor\frac{R}{4\log R}\right\rfloor,\qquad
        a=e^{-R},\qquad \delta=\sqrt R/N .
\]
构造连通光滑闭材料 \(K_R\Subset B\)，外域连通。令 \(u,v\) 在 \(O\setminus K_R\) 解实方程，向材料补零，\(h\) 在整个 O 解实方程。记 \(\mu=Lu\)。可有
\[
\begin{split}
 &\|u-U\|_{H^1(O)}+
       \|\mu-\sigma dS\|_{H^{-1}(O)}
     \le C\sqrt\delta\le C R^{-1/4}\sqrt{\log R},                   \tag{1}\\
 &\mu\ge0,\qquad
 \operatorname{cap}(K_R\cap\overline{O'})\ge c_{O'}>0,\qquad
 \sup_{\dim P=2} |\operatorname{proj}_P K_R|\le C N^2 a,             \tag{2}\\
 &\|h\|_{L^2(O)}\le1,\qquad
   \sup_{K_R\cap O}(|h|+a|\nabla h|)\le C a^2,\qquad
   \sup_{O'}|h|\ge e^{-C N},                                        \tag{3}\\
 &\|v-h\|_{H^1(O)}+\|v-h\|_{W^{1,\infty}(O')}
                  \le C a,\qquad
   \int_{O'}(|h|+|\nabla h|)\,d\mu
      +\int_{\partial K_R\cap O'}|\partial_\nu u\,\partial_\nu v|\,dS
                  \le C a .                                        \tag{4}
\end{split}
\]
\(\nu\) 指向流体。故即使把梯度乘积控制加强到总变差，单独用固定正容量，或仅假设负阶误差为 \(O(R^{-\beta})\) 且 \(\beta<1/4\)，均不能推出 \(\sup_{O'}|h|\le C e^{-cR}\)。尚未触及 [相对增长稿 §四](relative-1485.md) 的充分尺度 \(R^{-1/2}\)。

## 二　临界网和光滑管

取 p 附近的球坐标 \((r,\theta,\phi)\)，\(\theta\) 为余纬，\(\phi\) 为经度。固定较小角矩形，包含 O 的角投影并有固定余量，\(\sin\theta\ge 9/10\)。令 \(m=N/2\)，取
\[
 \begin{split}
 &T''+\cot\theta\, T'+(N(N+1)-m^2/\sin^2\theta)T=0,\qquad
                 T(\pi/2)=1,\quad T'(\pi/2)=0,\\
 &(r^2 F')'=(N(N+1)-\rho^2 r^2) F,\qquad
                 F(1-\delta)=0,\quad F'(1-\delta)=1,\\
 &h=e^{-C_1N}F(r)T(\theta)\sin(m(\phi-\pi/4)).
 \end{split}                                                        \tag{5}
\]
球坐标公式给 \(Lh=0\)。仅用局部解，不要求延至原点。把各一阶导除 N 转成一阶系统，在稍大的固定区域增长至多 \(e^{C N}\)。选 \(C_1\) 大使 h 的二阶范数有界且二范数至多一。在 \(r=1-\delta+1/N\) 有 \(F\ge c/N\)，由 F 方程在起点右边正增长直接得到。取 \(\theta=\pi/2,\ \phi=\pi/4+\pi/(2m)\) 即给 (3) 中的下界。

经线取正弦零点，纬线取 T 零点。相邻间距均在 \(c/N,C/N\) 之间，角矩形内任何一点离各自最近一线至多 \(C/N\)。对 T 置 \(W=\sqrt{\sin\theta}\,T\)，则
\(W''+[(N+1/2)^2+(1/4-m^2)/\sin^2\theta]W=0\)。方括号在 \(cN^2,CN^2\) 间，\((W'/N,W)\) 的连续极角导数在 \(cN,CN\) 间，给出所需间距。取矩形网的一块完整子网，仍覆盖 O 的角投影并有余量。

在 \(r=1-\delta\) 上保留该块经纬格线段；每个交点再接径向线段到 \(r=1-20a\)。整张图在三维中连通。每段上 (5) 三个因子至少两个同时为零，故 h 和完整梯度恒零。将图加厚成管，包含半径 \(c a\) 的细管，轮廓离中心图不超过 \(10a\)。于是材料严格内含于 B，二阶导界给 (3) 的上界。沿各段按长 a 分块，格线总长 \(O(N)\)，径向段总长 \(O(N^2\delta)\)，端点数 \(O(N^2)\)。所需半径 \(C a\) 的球数至多 \(C(N^2/a+N^2)\)，给 (2) 的所有投影上界。

具体可在球坐标的三个实坐标中取半径 a 的直管，顶点以半径 \(3a\) 的球接各管，交圈正则且彼此分离，用带号距离为横坐标统一磨圆，保留中心 \(a/2\) 管。末端也取同样的球帽。因顶点模板有限、最小非邻接间距远大于 a，再经固定球坐标映射，每个壁点在尺度 \(c a\) 有一致二阶图界。每个顶点球去有限盘仍有连通外皮，沿各边管相连，形成一张连通光滑嵌入闭面。材料连通且补集无有界分支。闭环只增加把手数。可令所有管和磨圆落在 \(1-2\delta<r<1\)。

## 三　被管挡住的测试函数

对 \(\zeta\in H^1_0(O\setminus K_R)\) 以零延拓，有
\[
           \int_{S\cap O}|\zeta|^2
             \le C\left(\delta+\frac R{N^2\delta}\right)
                                      \int_O |\nabla\zeta|^2 .       \tag{6}
\]
先取紧支光滑测试。对 \(1-3\delta/4\le r\le1-\delta/4\)，把每个经纬格在两向各平分，用各交点为心的矩形小胞覆盖 O 的角投影。胞宽可比 \(1/N\)，中心半径 \(c a\) 的角盘已在管内。沿每胞内由中心出发的平面射线积分，Cauchy–Schwarz 给
\[
 |\zeta(s,\beta)|^2\le
   \log\big(C/(Na)\big)
   \int_{ca}^{s}|\partial_t\zeta(t,\beta)|^2 t\,dt
                   \quad(s\ge ca)
\]
其中 \(s,\beta\) 只表示该角胞内平面极坐标。再以 \(s\,ds\,d\beta\) 积分，得每胞二范数平方至多 \(C R/N^2\) 乘角梯度能量。角面元、欧氏面积和对应梯度一致可比。沿径向由该 r 推到 1，平方后代价至多二倍原值平方加 \(2\delta\) 乘径向导数的区间能量。对上述 r 区间取平均并合并各胞即为 (6)。O 外已补零，侧缘不生边界项。

取 O 小到 \(\int(|\nabla z|^2-\rho^2 |z|^2)\) 在 \(H^1_0(O)\) 上强制。取 \(U_\delta\) 为 U 乘径向光滑截断，在 \(1-r\le 2\delta\) 为零，在 \(1-r\ge3\delta\) 为一，导数 \(O(1/\delta)\)。则 \(U_\delta\ge0\)，
\(\|U_\delta-U\|_{H^1(O)}\le C\sqrt\delta\)，因为 U 在内领至多 \(C(1-r)\)。令 \(u-U_\delta\in H^1_0(O\setminus K_R)\)，在此测试空间解 \(Lu=0\)。由 (6) 及 \(\delta=\sqrt R/N\)，对任意允许测试有
\[
     |\langle LU_\delta,\zeta\rangle|
       \le C\sqrt\delta\,\|\zeta\|_{H^1}
                              +\left|\int_S\sigma\zeta\right|
       \le C'\sqrt\delta\,\|\zeta\|_{H^1}.
\]
强制性给 (1)。取负部测试得 \(u\ge0\)，故 \(\mu=\partial_\nu u\,dS_{\partial K_R}\ge0\) 在 O 内，由壁光滑及局部零迹可逐点取内侧导数。此处不对全域的最大曲率取一致上界。

取固定非负 \(\chi\in C_c^\infty(O')\) 在 p 附近为一。(1) 给
\(\int\chi\,d\mu\ge c>0,\ \|\chi\mu\|_{\dot H^{-1}(\mathbb R^3)}\le C\)，后式由截断及三维 Sobolev 不等式。对在 \(K_R\cap\overline{O'}\) 上至少为一的光滑紧支函数配对，给 Newton 容量下界，完成 (2)。另以大一圈截断得 \(\mu(O')\le C\)。

## 四　第二列的真实零迹与壁上应力

选光滑截断 \(\chi_a\) 在 K 上恒一，支于离图 \(C a\) 内，梯度至多 \(C/a\)，可由略大图邻域指标函数磨光。该邻域内
\(|h|\le C a^2,\ |\nabla h|\le C a\)。以 \((1-\chi_a)h\) 作提升，在和 u 相同的空间解 \(Lv=0\) 且取零壁迹。强制性及 \(Lh=0\) 给
\(\|v-h\|_{H^1(O)}\le C\|\chi_a h\|_{H^1(O)}\le C a\)。又在流体中 \(v-h\) 齐次，其全部边值模至多 \(C a^2\)。用 \(C' a^2\cos(\rho(X-p)_1)\) 作正屏障比较，得 \(\|v-h\|_\infty\le C a^2\)。这一步即使圆球侧面与管壁相切亦成立，因超过屏障的正部可由零迹差项的紧支逼近截断得到。

距壁至少 \(c a\) 时由内点估计得 \(|\nabla(v-h)|\le C a\) 于 \(O'\)。距壁更近时，v 在半径 \(C a\) 的邻域内至多 \(C'a^2\)，由第二节统一的缩放图及齐次零迹边界内估计得 \(|\nabla v|\le C a\)。材料内部直接用 (3)。故 (4) 中两个积分均由 \(C a\,\mu(O')\) 控制。两列确为局部齐次零迹解，数据没有被独立指定在管壁的两侧。

## 五　只给正容量时的指数

以上计算同样适用于 \(N\asymp A\sqrt R\)，仍取 \(\delta=\sqrt R/N\)。若 A 为充分大固定常数，则 (1) 右边的第一界为 \(C/\sqrt A\)。针对固定 \(O'\) 选 A，使误差小到第三节的正容量下界仍成立，并使 (5) 中用作下界的点留在 \(O'\)。由 (3)(4) 仍有
\[
      \sup_{O'}|v|\ge e^{-C_A\sqrt R},
      \qquad \sup_{\partial K_R\cap O'}|\partial_\nu v|\le C e^{-R}.
\]
若改取 \(A=\log R\)，则负阶误差也趋于零，同时 \(\sup_{O'}|v|\ge e^{-C\sqrt R\log R}\)。二者中 \(\partial K_R\) 面积都至多 \(C N^2 a\)，由同一管模板分块。因此第二列绝对壁压在内帽的总变差为 \(O(N^2 a^2)\)。对绝对 Newton 势作如下估计。每个半径 \(C a\) 的管块上，面积荷的 Newton 势至多 \(C a\)，由缩放图的面积增长界逐环求和得到。块数至多 \(C N^2/a\)，故乘第二列压力上界后总势至多 \(C N^2 a\)。用这条较粗的无符号界已足以保留指数小量。因而 [截断稿 §四](clip-1486.md) 的纯容量反查可保留两列局部共同零迹，仍不能把根号指数提高到任何更大的幂。

**仍然缺失。** 这些局部解在远离本帽的边界按模型选择。没有要求 u 在管内接上一个真实差室模，也未实现第二列的平面波入射和辐射条件。本文排除的是无速率的容量传递及过弱的负阶采样假设，不能代替对完整异对的几何审查。
