# 第 1438 轮　球壳斜束最后两行的解析消元

[斜束主稿](paired-1438.md) · [第 1417 轮基壳](sphere-1417.md)

本稿由主稿 (7)、(10) 推出两行不能同时为零。只用 \(0.10<\tau<0.101,\ -43<c<-42,\ 6.98<b<7\)，无需对方向分区作数值求根。下列小数均为精确有理数。证明独立于主稿第六节的区间验证，未给该节读数的定量下界。

## 一　用根的比例化简一次约束

沿用 \(P(z)=(5z^3-3z)/2,\ L(z)=P(\tau z)-cP(z)\)，记
\[
 r^2=\frac{3(\tau-c)}{5(\tau^3-c)},\quad r>0,\quad
 z=ru,\quad x=hr= btr,\quad
 L(ru)=C u(u^2-1),\quad C=\tfrac32(\tau-c)r .
\]
本稿在 \(u=1\) 检验。置
\[
 p=P(r),\quad v=rP'(r),\quad d=\frac p v,\quad
 \omega=\frac{r^2 P''(r)}{v}=3-3d,\quad
 p_1=P'(\tau r),\quad q=\frac{\tau r P''(\tau r)}{p_1}.
\]
这里 d 是标量。直接代入得
\[
 0.60< r^2<0.602,\qquad
 0.001<d=\frac{\tau-\tau^3}{2(\tau^3-c)+3(\tau-\tau^3)}<0.0013,
 \quad -0.067< q=\frac{-10\tau^2r^2}{1-5\tau^2r^2}<-0.06.           \tag{1}
\]
尤其 \(v>0,\ p_1<0,\ 0\le x<5.5\)。例如 \(r^2-\tfrac35=\tfrac35(\tau-\tau^3)/(\tau^3-c)<0.002\)，其余界以所列端点直接外包。

先取 \(x>0\)。因 \(P(\tau r)=cp\)，主稿 (10) 中 \(B_*-cPA_*\) 在变量 u 下为 \(c/h\) 乘
\[
         F(u)=p\cos x\sin(xu)-P(ru)\sin x\cos(xu).
\]
舍去这份非零常倍，记
\[
 J(u)=\frac{F(u)}{C u(u^2-1)},\qquad
 a(u)=1+\tfrac q2(u^2-1),\quad
 \mathcal A=a(u)\partial_u+\tfrac q2 u,\quad
 A=\frac{\sigma p_1}{r},\qquad \sigma=\frac{\tau^{-1}-\tau}{2}.
\]
J 在 1 取可去值，\(P_1=A\mathcal A\)，因为 \(P'(\tau ru)/p_1=a(u)\)。第一行若成立，就是 \(J'(1)+qJ(1)/2=0\)，亦即
\[
                F''(1)=(3-q)F'(1).                                 \tag{2}
\]
推这一步尚未除以 \(F'(1)\)。写 \(S=\sin x\cos x,\ U=\sin^2x\)。因 \(P(ru)\) 在 1 的第零至三阶导为 \(p,v,\omega v,\omega v\)，有
\[
 \begin{array}{ll}
 F'(1)/v=d x-S, & F''(1)/v=2xU-\omega S,\\
 F'''(1)/v=-d x^3+3x^2 S+\omega(3xU-S),&
 F^{(4)}(1)/v=6\omega x^2 S+(4\omega-4x^2)xU .
 \end{array}                                                       \tag{3}
\]
所以 (2) 可写为
\[
              2U=(3-q)d-(-q+3d)\frac S x.                          \tag{4}
\]

在 \(0<x\le\pi/2\) 时先有 \(U<0.002\)，故 \(x<0.05,\ S/x>0.9\)，而 (4) 右端严格负。余下 \(x>\pi/2\)。令 \(s=|\sin x|\)。此时
\[
         2s^2<0.004+0.046s
\]
由 \((3-q)d<0.004,\ 0.06<-q+3d<0.071\) 得到。故 \(s<0.06\)，结合 \(x<5.5,\ \sin(0.061)>0.06\) 得 \(|x-\pi|<0.061\)，特别 \(3<x<3.25\)。若 \(s\le0.03\)，由 (4)
\[
     0.003<(3-q)d\le 2(0.03)^2+0.071(0.03)/3<0.003
\]
矛盾。因此
\[
 0.03<s<0.06,\quad |S|>0.0299,\quad
             |d x/S|<0.15,\qquad |xU/S|<0.2 .                       \tag{5}
\]
由 (3) 得 \(F'(1)\ne0,\ J(1)\ne0\)。

## 二　高两阶导数的粗界已足够

记 \(R_j=F^{(j)}(1)/F'(1)\) 及 \(j_i=J^{(i)}(1)/J(1)\)。由 (3)、(5)
\[
 \begin{split}
 R_3&=\frac{3x^2-dx^3/S+\omega(3xU/S-1)}{dx/S-1}<-17,\\
 R_4&=\frac{6\omega x^2+(4\omega-4x^2)xU/S}{dx/S-1}>-250 .
 \end{split}                                                       \tag{6}
\]
确实公共分母在 \((-1.15,-0.85)\)。第一分子大于
\(27-0.15(3.25)^2-3(1+0.6)>20\)，第二分子绝对值小于
\(18(3.25)^2+4(3.25)^2(0.2)<199\)。
由 \(F=Cu(u^2-1)J\) 求三次、四次导数，
\[
 j_1=-q/2\in(0,0.034),\qquad j_2=R_3/3-1-3j_1<-6,\qquad
 j_3=R_4/4-\tfrac92j_2-3j_1>-36 .                                  \tag{7}
\]

## 三　按微分次序保留二次修正

记 \(\partial=\partial_u,\ \mathcal D=u\partial^2+\partial,\ M=\tau r u\)（乘法算子）。主稿 (7) 中共轭后的 X 在此坐标为
\[
 X=M+\varepsilon(\sigma/r)\partial+
       \varepsilon^2[-3\sigma\mathcal D/(2r)+\ell r u],\qquad
 \ell=-\tau\delta+\sigma b^2(1-t^2)/2,\quad
 \delta=(b^2-a^2)/4 .
\]
这里 \(\delta\) 中的 a 是内球半径。为核实 \(P_2\)，记
\(D P_M(N)=-\tfrac32 N+\tfrac52(M^2N+MNM+NM^2)\)。
交换次序给
\[
 \begin{split}
 D P_M(\mathcal D)
 &=P'(M)\mathcal D+
      \frac{\tau r}2 P''(M)(2u\partial+1)
              +\frac{(\tau r)^2}3P'''(M)u,\\
 \tfrac52(M\partial^2+\partial M\partial+\partial^2 M)
 &=\tfrac{15}2\tau r\,\mathcal D .
 \end{split}
\]
第一式用 \([\mathcal D,u]=2u\partial+1\) 及 \([[ \mathcal D,u],u]=2u\)。因此
\[
 P_2=-\frac{3\sigma}{2r}D P_M(\mathcal D)
             +\ell r u P'(M)+\left(\frac{\sigma}{r}\right)^2
                              \tfrac{15}2\tau r\,\mathcal D .
\]
用 \((\tau r)^2P'''(\tau r)/p_1=q\)，在 1 取得
\[
 \frac{(P_2J)(1)}{A J(1)}
  =\frac{\ell r^2}{\sigma}
        -\frac{5q}4-\frac{3q}2 j_1+
       \left(-\frac32+\frac{15\sigma\tau}{2p_1}\right)(j_2+j_1).
                                                                    \tag{8}
\]

令 \(B(u)=\mathcal A J(u)\)，由第一行 \(B(1)=0\)。主稿的 \(y_{1*}\) 舍去同一份 \(c/h\) 常倍后即 \(-AB/(Cu(u^2-1))\)。在 \(u=1\) 有
\[
 \mathcal A\left(\frac{B}{u(u^2-1)}\right)(1)
      =\frac{B''(1)+(q-3)B'(1)}4 .
\]
确实分母的展开为 \(2(u-1)+3(u-1)^2+(u-1)^3\)。再由
\[
     B'(1)/J(1)=j_2+\tfrac32 q j_1+q/2,\qquad
     B''(1)/J(1)=j_3+\tfrac52 q j_2+2q j_1
\]
得第二行经同样除以 \(A J(1)\) 后为 (8) 右侧再加
\[
 -\frac{\gamma}{4}
   \left[j_3+(7q/2-3)j_2+
     \big(2q+\tfrac32(q-3)q\big)j_1+(q-3)q/2\right],
          \qquad \gamma=\frac{\sigma p_1}{rC}.                      \tag{9}
\]

现在只看符号。由 (1)、(5) 及 \(4<\sigma<5\)，有
\[
 \frac{\ell r^2}{\sigma}
 =\frac{b^2r^2-x^2}{2}-\frac{\tau\delta r^2}{\sigma}
 >\frac{6.98^2(0.60)-3.25^2}{2}
                   -\frac{0.101(49/4)(0.602)}4>8 .
\]
式 (8) 其余项严格正。式 (9) 中 \(0<-\gamma/4<0.05\)，因为 \(|p_1|<3/2,\ 4rC=6r^2(\tau-c)>151.2\)。方括号中除 \(j_3\) 之外各项均正，特别 \(2q+\tfrac32(q-3)q=q(3q/2-5/2)>0\)。由 (7) 整个第二行除后的量严格大于 \(8-0.05(36)>0\)，与零相矛盾。

最后 \(h=0\) 直接由主稿第五节处理。若还希望检验 (10) 本身的连续端点，则归一首项 \((c/h)F(u)\) 在 \(h\to0\) 的极限是
\(cr(pu-P(ru))=-cr(5r^3/2)u(u^2-1)\)，除以 L 后为非零常数。此时 \(\mathcal A\) 作用在 1 的结果非零，第一行即不通过。至此 (10) 在整个闭区间不能同时成立。
