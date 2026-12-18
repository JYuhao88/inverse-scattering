# 第 468 轮　外域非线性体源与夹层的两份场

[逆审](reverse-460.md) · [外壁](hull-161.md) · [绕数](shiftlog-466.md) · [室内自动项](valueflux-467.md)

## 1　从一件的已知外场检验另一实体

频率归一为一，\(D\) 为一件闭实体，或假定同测后的填充并，\(G\) 为其连通外域。用 161 的壁正则性与向外法向。取 \(p=e^{id\cdot x}, U=p+s,\ q=\partial_\nu U,\ s\sim e^{ir}A/r\)。设
\[
 f=-s/p=1-U/p,\qquad J=\nabla f\cdot\nabla f,\qquad
 \Phi(x)=e^{i|x|}/(4\pi|x|).
\]
点乘为双线性。对复多项式 \(P\) 满足 \(P(0)=P'(0)=0\)，取 \(F''=P,\ F(0)=F'(0)=0\)，记
\[
 B=F'(1)=\int_0^1P(t)\,dt,\quad C=B-F(1)=\int_0^1tP(t)\,dt,\qquad
 \rho=1_G p J P(f).
\]
同一体源同时满足
\[
 \boxed{\quad (\Phi*\rho)(y)=p(y)
 \begin{cases} C& y\in D,\\ Bf(y)-F(f(y))&y\in G,\end{cases} \quad}       \tag{1}
\]
\[
 \int_G e^{i(d-\omega)\cdot x}J P(f)=-4\pi B A(\omega)
 \quad(\omega\in S^2),\qquad
 \int_G(1-\bar f)J P(f)=-4\pi (B-C)\overline{A(d)}.                     \tag{2}
\]
后一式包含共轭实测相位。一般 N 或 X 固定对可取第一件的已知场限制到公共外域，(1) 必须覆盖整个填充并，包括第一件没有覆盖的部分。无需从 \(G\) 穿过口袋解析延拓。

**证明。** \(f|_\Gamma=1,\ \partial_\nu f=-\bar p q,\ (\Delta+2id\cdot\nabla)f=0\)。置 \(L=-\Delta-1,\ Y=pF(f)\)。内补 \(Y=pF(1)\)，分布意义有
\[
 LY=B q\delta_\Gamma-\rho .
\]
内法导减外法导给正号。棱边沿用 161 删管，两件光滑场在可达面给有界一阶导数。无穷远 \(f,\nabla f=O(r^{-1}),\ Y,\nabla Y,\rho=O(r^{-4})\)。对固定 \(y\) 在大球用 Green 公式，外球项趋零，得 \(Y=B S q-\Phi*\rho\)，其中 \(S q=\Phi*(q\delta_\Gamma)\)。同样拼接或由辐射表示，\(S q=p\) 于内、\(=-s\) 于外。连续性给壁上取值。对 \(LY\) 测整平面波 \(e^{-i\omega\cdot x}\)，外球项也趋零，得 (2) 首式，无需交换非紧体源的远场极限。再于外域测 \(\bar U\)，壁上 \(\bar U=0\)，
\[
 -\int_G\bar U\rho=-F(1)\int_\Gamma p\bar q
                    =4\pi F(1)\overline{A(d)} .
\]

## 2　仅在室内遗漏一个值时仍可读到内波

设 \(I\Subset O,\ W=O\setminus\bar I\) 为同测严格嵌套。按 466 取任意实单位 \(\theta\)，记 \(p_\theta=e^{i\theta\cdot x}, w=U_I/p_\theta,\ \lambda\notin w(\bar W)\)。以 \(L_0=\log(1-w/\lambda)\) 在内壁为零、外壁为 \(a=2\pi i m\) 的连续提升，置
\[
 \rho_\lambda=1_W p_\theta\,\frac{\nabla w\cdot\nabla w}{w-\lambda}.
\]
不要求外部也遗漏该值。此时
\[
 \boxed{\quad\Phi*\rho_\lambda=
 \begin{cases}
 a(p-\lambda p_\theta)&\text{在 } I,\\
 -a s&\text{在 }\mathbb R^3\setminus\bar O .
 \end{cases}\quad}                                                     \tag{3}
\]
故每个 \(\omega\) 都有 \(\int e^{-i\omega\cdot x}\rho_\lambda=-4\pi a A(\omega)\)，466 的 (1) 是对角情形。

实际计算用 \(Z=p_\theta[(w-\lambda)L_0-w]\)，内补零、外补 \(-a\lambda p_\theta\)。在室内，括号对 \(w\) 的一阶导数为 \(L_0\)，二阶是 \(1/(w-\lambda)\)。故 \(L(Z+a\lambda p_\theta)=a q_O\delta_{\partial O}-\rho_\lambda\)，左侧被作用的函数紧支。取出射逆即得 (3)。对一般室模，右侧来自 \(S_O q_O\)，没有依据把它在内体替为指定的 \(p\)。当 \(m=0\) 两端只给无辐射。非零时若 \(\theta\ne d\)，在内体以 \(\nabla-i\theta\) 测 (3) 得
\[
 2\pi |m|\,|d-\theta|\le
 \int_W\frac{2+|x-y|^{-1}}{4\pi|x-y|}
            \frac{|\nabla w\cdot\nabla w|}{|w-\lambda|}\,dx
 \quad (y\in I).
\]
当 \(\theta=d,\lambda=1\) 内值消失，不能靠它推出 \(m=0\)。

## 3　独立性审计

(1)–(2) 用真实外场，适用于散射波任意零线。只把两实体的多项式等式相减，远场端归零，容易退回紧支原函数的自动等式。(3) 也没有产生第二个可控入射。下一步对 (1) 取几何下界，利用删去差室后正量严格减少。第 465 轮的抽象角幅含逐点评价 \(A(d)\)，一律指定代表，若由角级数辨认该值则取连续代表，真实远幅解析。以上为纸笔推导，尚未得到全称矛盾。
