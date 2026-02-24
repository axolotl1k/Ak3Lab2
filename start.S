.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function
vtable:
    .word __stack_start       @ Початок стеку
    .word __hard_reset__ + 1  @ Адреса скидання з Thumb-бітом
    .size vtable, .-vtable

__hard_reset__:
    ldr r0, =__stack_start  @ Завантажуємо адресу стеку
    mov sp, r0             @ Встановлюємо вказівник стеку

    bl lab1		   @ Перехід до обчислень
_loop: 
    b _loop		   @ Нескінченний цикл
    .size __hard_reset__, .-__hard_reset__
