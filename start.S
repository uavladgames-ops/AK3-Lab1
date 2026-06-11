.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
  .word __stack_start // верхівка стека
  .word __hard_reset__+1 // reset-обробник у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // завантаження адреси стека
  mov sp, r0 // ініціалізація SP

loop_forever:
  b loop_forever // нескінченний цикл
.size __hard_reset__, .-__hard_reset__
