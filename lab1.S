.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, function

lab1:
    push {r4, lr}      @ Зберігаємо R4 та адресу повернення

    @ Вхідні значення: r0=a, r1=b, r2=c
    mov r0, #12        @ a = 12
    mov r1, #4         @ b = 4
    mov r2, #2         @ c = 2

    sub r4, r0, r1     @ r4 = a - b (обчислюємо різницю для перевірки умови)
    cmp r4, #0         @ Порівнюємо результат із нулем
    blt case_less      @ Якщо (a-b) < 0, переходимо до мітки case_less

    @ Гілка: (a+b)/c
    add r0, r0, r1     @ r0 = a + b
    sdiv r0, r0, r2    @ r0 = (a + b) / c
    b end_lab          @ Перехід на завершення функції

case_less:
    @ Гілка: (a-b)/c
    @ r4 вже містить значення (a-b)
    mov r0, r4         @ Переносимо різницю в r0 для ділення
    sdiv r0, r0, r2    @ r0 = (a - b) / c

end_lab:
    pop {r4, pc}       @ Повертаємо R4 та виходимо через PC
.size lab1, .-lab1
