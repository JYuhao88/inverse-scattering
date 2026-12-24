# 第 978 轮　球面自由支的闭包不能含反足

[原题](../../experiments/danus/single-wave-uniqueness/PROBLEM.md) · [967 整件球面二择](sphere-967.md) · [965 体源与根支](rays-965.md)

## 一　命题与尺度

沿用 967 第二支。真实整件总场在外域实球面的一张开片上消失，\(\Omega\) 是球面去掉闭件 \(K\) 后包含此片的连通分支。任意非反足的 \(p,q\in\Omega\) 对应的正交圆 \(C(p,q)\) 都避开 \(K\)。则以球心为原点有
\[
         \overline\Omega\cap(-\overline\Omega)=\varnothing ,
   \qquad \inf_{p,q\in\Omega}|p+q|>0.
\]
因此整个点对域对应的复球坐标有界。这里不要求邻壁实解析，也不限制两壁相交时真实压力的消失阶。结论只排除闭包有反足的候选。

平移、将长度除以球半径 \(R\)，记 \(\kappa=kR>0\)。去掉常模一相因子后，967 §二给出如下两式。若 \(w=A+iB\)，\(w^2=1\) 且
\[
            p,q=\frac{A\pm A\times B}{|A|^2}\in\Omega,
\]
则对从实对角延拓来的根支，
\[
       e^{\pm i\kappa d\cdot w}
           =\int_K b_\pm(y)\,
             \frac{e^{\pm i\kappa r_y(w)}}{r_y(w)}\,dy,
   \qquad r_y^2=Q_y=1+|y|^2-2w\cdot y.                              \tag{1}
\]
常数及符号并入光滑体密度。它们在 \(\partial K\) 全阶平坦。任意实参数区间上若上述点对连续且始终在域中，可以先抵达一个端点再连续选根。以下不需点对域上的全局单值性。

两个分母的共同估计为
\[
          |r_y|\ge \operatorname{dist}(y,C(p,q))
                    \ge \operatorname{dist}(y,\partial K)
                 \qquad (y\in K).
\]
确实，设 \(y-A\) 在 \(B\) 方向的分量为 \(u\)，垂直分量的长为 \(v\)。则
\[
 |Q_y|^2=\big(u^2+(v-|B|)^2\big)\big(u^2+(v+|B|)^2\big),
\]
第一因子是到圆的距离平方。点圆时结论直接成立。因此任意可测源子集的绝对积分至多为固定常数乘该子集上的 \(\sup e^{\kappa\sqrt{|Q_y|}}\)。特别当 \(|w|=O(N)\) 时全势至多 \(C e^{C\sqrt N}\)。

## 二　非轴反足与共同内法

由 967 §四至五，\(\Omega\cap(-\Omega)=\varnothing\)，且相对边界为光滑正交交线。若 \(a,-a\in\overline\Omega\)，则两点都在相对边界。两点在 \(\Omega\) 内侧的球面单位法向是同一向量 \(\nu\in a^\perp\)。事实上在 \(a\) 处两不交开域 \(\Omega,-\Omega\) 的开切半平面必须不交，否则可沿共同内方向同时进域。两内法因而相反，再拉回反足映射得断言。

若 \(a\ne\pm d\)，取单位 \(v\in a^\perp\)，使 \(v\cdot\nu>0\) 且 \(d\cdot(a\times v)\ne0\)。取
\[
                A=Nv,\qquad B=\sqrt{N^2-1}\,(a\times v).
\]
相应 \(p,q=\pm\sqrt{1-N^{-2}}\,a+v/N\) 在大 \(N\) 时都进入 \(\Omega\)。(1) 中较大入射项按 \(e^{cN+o(N)}\) 增长，其中 \(c>0\)，与上界矛盾。

## 三　两点恰在入射轴上

现在 \(\pm d\) 都在边上。取 \(\nu\times\tau=d\) 的正交单位标架，令 \(h=\nu+i\tau\)。在 \(\pm d\) 附近的两图用 \((x\cdot\nu,x\cdot\tau)\) 为球坐标，由共同内法与光滑性，存在 \(M>0\)，使两图中
\[
                        x\cdot\nu>M(x\cdot\tau)^2
\]
的点都在 \(\Omega\)。固定 \(0<\alpha<\beta\) 且 \(M\beta^2<1\)。对实 \(t\in[\alpha,\beta]\) 取
\[
    c_N(t)=\frac{1+Nt^2}{4N},\qquad
    w_N(t)=Nh+i\sqrt N\,t d+c_N(t)\bar h.
\]
因 \(h^2=0,\ h\cdot\bar h=2\)，有 \(w_N^2=1\)。按 (1) 前的公式，
\[
              p,q=\frac{\nu\pm\big((N-c_N)d-\sqrt N\,t\tau\big)}
                           {N+c_N}.
\]
这两点随 \(N\to\infty\) 一致趋于 \(\pm d\)，且 \(N+c_N>MNt^2\)，故在整个实区间上均入域。选 (1) 的负号，左端正是 \(e^{\kappa\sqrt N t}\)。现在它与全势估计同在 \(\sqrt N\) 尺度。

将右端分为近轴 \(|h\cdot y|<\epsilon\) 的 \(I_N\) 与其余的 \(J_N\)，其中 \(\epsilon>0\) 固定。实区间上近轴源满足
\[
 |Q_y(w_N(t))|\le 2N\epsilon+O(\sqrt N),\qquad
 \limsup_{N\to\infty}\frac{\log\|I_N\|_\infty}{\sqrt N}
                              \le\kappa\sqrt{2\epsilon}.           \tag{2}
\]
仅对远轴源，把参数延拓到任意事先给定的复盘 \(|t|<\beta+L+1\)。这里
\[
             Q_y(w_N(t))=-2Nh\cdot y+O_L(\sqrt N)
\]
一致成立。大 \(N\) 时首项模至少 \(2N\epsilon\)，余项不到首项模的一半。可用 \(t=\alpha\) 的原支及比值选根，得到与原区间相符的全盘全纯延拓。逐源积分的一致控制给
\[
            \sup_{|t|<\beta+L+1}|J_N(t)|\le C e^{C\sqrt N}.          \tag{3}
\]
指数常数 \(C\) 可与 \(L\) 无关，因为只要 \(N\) 足够大，就有 \(N\epsilon\le|Q_y|\le 3N\sup_K|y|\) 于远轴部。门槛可依赖 \(L,\epsilon\)。若远轴部为空，直接取零。

取 \(n=\lfloor\delta\sqrt N\rfloor\)，\(s=(\beta-\alpha)/n\)，对实区间恒等式施以
\[
      D_N f=2^{-n}\Delta_s^n f(\alpha),\qquad
                 \Delta_s f(t)=f(t+s)-f(t).
\]
这个泛函在一致范数下的范数至多一。平面波给
\[
  D_N e^{\kappa\sqrt N t}
      =e^{\kappa\sqrt N\beta}
            \left(\frac{1-e^{-\kappa\sqrt N s}}{2}\right)^n .
\]
其对数除以 \(\sqrt N\) 的极限为
\[
    \kappa\beta+\delta\log\frac{1-e^{-\kappa(\beta-\alpha)/\delta}}{2}
                >\kappa\beta/2
\]
只要先取 \(\delta>0\) 充分小。再取 \(\epsilon\) 使 (2) 右端小于 \(\kappa\beta/2\)，则 \(D_N I_N\) 已不足。对 (3) 用半径 \(L\) 的 Cauchy 估计，逐次应用实微积分基本定理，得
\[
  |D_N J_N|\le (s/2)^n\|J_N^{(n)}\|_{L^\infty[\alpha,\beta]}
    \le C e^{C\sqrt N} n!\left(\frac{s}{2L}\right)^n
    \le C e^{C\sqrt N}\left(\frac{\beta-\alpha}{2L}\right)^n .
\]
最后固定足够大的 \(L\) 使此项指数率为负，再令 \(N\) 趋于无穷，矛盾。这里没有要求近轴势在任何固定复盘延拓。

## 四　范围

由紧性即得正分离，代回 967 (2) 得复坐标有界。该证明不排除直径严格小于 \(\pi\) 的球面角域，也没有从闭包反足分离推出开半球包含性。它没有将接触圆视作真实场的奇点。本文为纸笔推导，未作 Lean 核验或外部同行评审。
