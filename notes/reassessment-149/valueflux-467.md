# 第 467 轮　落在值域中的平移、零线和相反试验方向的严格平均律

[复平移](shiftlog-466.md) · [相位流量](flux-205.md) · [高模长绕数](../audit-20261212/round-117-seed.md)

## 1　不需要排除任何零集

在严格嵌套的 \(W\) 内仍用第 466 轮的原总场 \(U\)，取任意单位实向量 \(\theta\) 仅作试验。\(w=e^{-i\theta\cdot x}U,\ v=w-\lambda,\ R=|v|,\ M=\int|U|^2\)。允许任意 \(\lambda\in\mathbb C\)，取
\[
       X=\nabla R,\qquad Y=\Im(\bar v\nabla v)/R,\qquad
       H_\theta(\lambda)=M-\int_W|X|^2 .
\]
零集上取零，实解析性给其体积为零。\(X,Y\) 均受 \(|\nabla w|\) 控制。以下成立
\[
 \begin{split}
 \int X\cdot Y&=0,\qquad
 H_\theta(\lambda)=\int |Y|^2-M
   =-\tfrac12\int\frac{\bar w-\bar\lambda}{w-\lambda}\,
                               \nabla w\cdot\nabla w,                 \tag{1}\\
 \partial_{\bar\lambda}H_\theta(\lambda)
      &=\tfrac12\int \frac{\nabla w\cdot\nabla w}{w-\lambda}.           \tag{2}
 \end{split}
\]
(1) 的积分为普通 Lebesgue 积分，(2) 用分布或几乎处处意义，\(\partial_{\bar\lambda}=(\partial_x+i\partial_y)/2\) 只作用在值平面。

证明。令 \(J=\Im(\bar v\nabla v)+R^2\theta\)。其散度为零。因 \(R\) 在两张壁取同一常数，
\(\int J\cdot\nabla\log\sqrt{R^2+\epsilon^2}=0\)。被积项用 \(|\nabla w|^2+R|\nabla w|\) 控制，取极限给 \(\int X\cdot Y=0\)，其中漂移项为 \(\int\theta\cdot\nabla R^2/2=0\)。再用 \(\int |X|^2+|Y|^2=2M\) 即得 (1)。有界角核的分布导数在奇点无原子，挖小圆时边界项是半径量级，导核 \(1/|w-\lambda|\) 在值平面局部可积。Fubini 给 (2)。\(H_\theta\) 由控制收敛连续，且在无界遗漏分支为零。第 466 轮 (1) 正是 (2) 在遗漏值上的特例。

## 2　零线贡献由通量而非单一整数给出

在 \(R>0\) 上写 \(e^{i\psi}=v/R\)，则
\[
 H_\theta(\lambda)=\int_{R>0}J\cdot\nabla\psi
       =2\pi\int_{\{\psi=t\bmod 2\pi,\ R>0\}} J\cdot n_\psi\,dS        \tag{3}
\]
对几乎所有 \(t\) 成立，\(n_\psi=\nabla\psi/|\nabla\psi|\)。首式因
\(\int\theta\cdot\Im(\bar v\nabla v)=-M\)。对任意光滑周期 \(F\)，以 \(\chi(R/\epsilon)F(\psi)\) 测 \(J\) 的散度，截断在一以下为零、二以上为一。两壁边界值同为常数，故净边界项零。环带误差由 \(C\int_{0<R<2\epsilon}(|\nabla w|^2+R|\nabla w|)\) 控制，趋零。于是 \(J\cdot\nabla\psi\) 对角度的推前为常密度，余面积给第二式。这里是**带符号**通量。正则平移值对应的内部零线是这些截面的边缘，不要求实际 \(\lambda=1\) 正则，也不预设有限条线。当 \(\theta=d,\lambda=1\) 时，\(J\) 就是真散射波的能流。

## 3　固定一个半径的严格平均

令 \(r=|U|\)，\(j=\Im(\bar U\nabla U)\)，取 \(0<s<\max r\)，记
\[
 \begin{split}
 A_s&=\int_{r>s}
   \left[(1-s^2/r^2)|j|^2/r^2+(s^2/r^2)|\nabla r|^2\right],\\
 B_s&=\int_{r>s}(1-s^2/r^2)j .
 \end{split}
\]
则有**精确仿射式**
\[
     \frac1{2\pi}\int_0^{2\pi} H_\theta(s e^{it})\,dt
                     = A_s-\theta\cdot B_s .                         \tag{4}
\]
因而对任意一对相反试验方向再平均，结果严格正。没有改变实际入射方向。特别若 \(\max|U|>1\)，至少一个这样的试验方向有正测度的单位平移给出正截面通量。

证明。固定 \(w\) 先对 (1) 的角核平均，用单位圆内外的几何级数，
\[
 \mathbb E_t\frac{\bar w-se^{-it}}{w-se^{it}}
    =\begin{cases}
       (1-s^2/r^2)\bar w/w,& r>s,\\
       0,& r\le s .
     \end{cases}
\]
等号半径直接约分。故平均为
\[
 -\tfrac12\int_{r>s}(1-s^2/r^2)
       \big(|\nabla r|^2-|j|^2/r^2+2\theta\cdot j-r^2\big).
\]
用 \(\Delta r=|j|^2/r^3-r\) 及紧支测试 \((r-s^2/r)_+\)（在零处定义为零）得到
\[
 \int_{r>s}(1+s^2/r^2)|\nabla r|^2
       =\int_{r>s}(1-s^2/r^2)(r^2-|j|^2/r^2).
\]
代入即得 (4)。严格正性 \(A_s>0\) 只需 \(r\) 在非空开集 \(\{r>s\}\) 不可能恒为正常数，由壁零迹和 \(r^2\) 的内解析性即得。

## 4　对最终闭合的判断

(1)–(4) **全部可由一般复 Dirichlet 室模推出**，此处不需要真实 \(A(d)\)。所以从进入值域起，不能再把 (3) 右边当作第 466 轮的整数乘外流量。举例，实非零首模也有 \(A_s>0\)，却不能作为纯束总场。要取得原题增量，须另从外部把跨面通量的大小或符号固定。停止单独研究该平均的高阶版本。
