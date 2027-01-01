# A film of triple meetings

**EE-168 · Orchard planting**

> **Give 2m+1 runners the integer velocities −m through m and integer starting positions on a line. Count unordered triples that coincide at some real time, positive or negative, and forbid four runners meeting together. Can more than (1/8+ε)(2m+1)² triples meet for some fixed ε > 0 and arbitrarily large m?**

## The orchard behind the runners

For velocities $x<y<z$, let $b_x$ denote the start of the first runner, and similarly for the others. The three meet exactly when the points $(x,b_x),(y,b_y),(z,b_z)$ are collinear. The common slope is the negative of the meeting time. The same criterion lets us exclude four on a line without floating point arithmetic.

Take $b_x=-x^3$. The time for $x,y$ is $x^2+xy+y^2$. Subtracting the time for $y,z$ gives $(x-z)(x+y+z)$. Thus exactly the triples of distinct velocities summing to zero meet. A fourth velocity is impossible because any two already determine the third.

## Count the meetings

For a fixed $x$ there are $2m+1-|x|$ choices of $y$ keeping $-x-y$ in range. The number of ordered solutions is $3m^2+3m+1$. Each specified equality such as $x=y$ accounts for $2\lfloor m/2\rfloor+1$ solutions. The only overlaps come from $(0,0,0)$. Remove these repetitions, then divide by six. The result is

$$m(m+1)/2-\lfloor m/2\rfloor=\lceil m^2/2\rceil.$$

For $m=4$ this gives eight meetings among nine runners. The program checks the formula directly and also perturbs individual starts, discarding any configuration with a four-way meeting.

## Further reading

[On sets defining few ordinary lines](https://arxiv.org/abs/1208.4714) studies ordinary lines and the orchard problem for planar sets without our prescribed first coordinates.

[Lean statements and supporting proofs](../Runners/Triples.lean) · [Reproduce the experiments](../experiments/runners.py) · [Collection](../README.md)

AI-assisted candidate. Novelty and open status have not been independently established.
