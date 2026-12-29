;;;; -f bin -w+all
bits 64
vaddps zmm1{k1}{k2}{k4}, zmm2, zmm3
;;;; -f bin -w+all
bits 64
vaddps zmm1{k4}{k3}, zmm2, zmm3
;;;; -f bin -w+all
bits 64
vaddps zmm1{k1}{z}{k2}, zmm2, zmm3
;;;; -f bin -w+all
bits 64
vaddps zmm1{z}{k7}{k1}{z}, zmm2, zmm3
;;;; -f bin -w+all
bits 64
vaddps zmm1{k0}{k1}, zmm2, zmm3
