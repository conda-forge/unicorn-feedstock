# Emulate "inc ecx; dec edx" on x86-32 and check the registers, which loads
# libunicorn through the bindings and exercises the JIT.
from unicorn import UC_ARCH_X86, UC_MODE_32, Uc
from unicorn.x86_const import UC_X86_REG_ECX, UC_X86_REG_EDX

ADDRESS = 0x1000000
CODE = b"\x41\x4a"

mu = Uc(UC_ARCH_X86, UC_MODE_32)
mu.mem_map(ADDRESS, 2 * 1024 * 1024)
mu.mem_write(ADDRESS, CODE)
mu.reg_write(UC_X86_REG_ECX, 0x1234)
mu.reg_write(UC_X86_REG_EDX, 0x7890)
mu.emu_start(ADDRESS, ADDRESS + len(CODE))
assert mu.reg_read(UC_X86_REG_ECX) == 0x1235, hex(mu.reg_read(UC_X86_REG_ECX))
assert mu.reg_read(UC_X86_REG_EDX) == 0x788F, hex(mu.reg_read(UC_X86_REG_EDX))
print("ok")
