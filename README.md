A project that simulates a hardware PWM module.
It takes a maximum value and a compare value.
if the counter value is smaller than compare value, output is 1 and 0 otherwise.
The module takes into account duty cycle/frequency modifications during an existing cycle and buffers them so they take action at the next period.
Error is 1 if the module is not initialized, 0 otherwise.
Sample waveform:
<img width="1915" height="356" alt="image" src="https://github.com/user-attachments/assets/cc74da73-f30e-4157-8c73-661ae087b9c7" />
Module:
<img width="1467" height="398" alt="image" src="https://github.com/user-attachments/assets/e79ac7db-6b28-451c-812b-24605661d019" />
