#include <stdio.h>
#include <stdint.h>
#include <unistd.h>

#include "system.h"
#include "altera_avalon_pio_regs.h"

/* Mapping theo đúng macro trong system.h */
#define PIO_IMEM_ADDR_BASE   RISCV_IMEM_ADDR_EXTERNAL_CONNECTION_BASE
#define PIO_IMEM_WDATA_BASE  RISCV_IMEM_WDATA_BASE
#define PIO_IMEM_WE_BASE     RISCV_IMEM_WE_BASE
#define PIO_IMEM_RDATA_BASE  RISCV_IMEM_RDATA_BASE
#define PIO_RISCV_RUN_BASE   RISCV_RUN_BASE
/* =========================================================
 * Macro mapping theo đúng system.h của bạn
 * ========================================================= */
#define IMEM_ADDR_BASE   RISCV_IMEM_ADDR_EXTERNAL_CONNECTION_BASE
#define IMEM_WDATA_BASE  RISCV_IMEM_WDATA_BASE
#define IMEM_WE_BASE     RISCV_IMEM_WE_BASE
#define IMEM_RDATA_BASE  RISCV_IMEM_RDATA_BASE
#define RUN_BASE         RISCV_RUN_BASE

/* =========================================================
 * Ghi 1 lệnh 32-bit vào Instruction Memory của RISC-V
 *
 * addr: chỉ số word trong ROM, từ 0 đến 63
 * data: mã máy RISC-V 32-bit
 * ========================================================= */
static void imem_write(uint32_t addr, uint32_t data)
{
    IOWR_ALTERA_AVALON_PIO_DATA(IMEM_ADDR_BASE, addr);
    IOWR_ALTERA_AVALON_PIO_DATA(IMEM_WDATA_BASE, data);

    /* Tạo xung write enable */
    IOWR_ALTERA_AVALON_PIO_DATA(IMEM_WE_BASE, 1);
    usleep(10);

    IOWR_ALTERA_AVALON_PIO_DATA(IMEM_WE_BASE, 0);
    usleep(10);
}

/* =========================================================
 * Đọc ngược lại 1 word trong Instruction Memory
 * ========================================================= */
static uint32_t imem_read(uint32_t addr)
{
    IOWR_ALTERA_AVALON_PIO_DATA(IMEM_ADDR_BASE, addr);
    usleep(10);

    return IORD_ALTERA_AVALON_PIO_DATA(IMEM_RDATA_BASE);
}

int main(void)
{
    /*
     * Chương trình RISC-V test:
     *
     * address  instruction       machine code
     * 0        nop               0x00000013
     * 1        addi x1, x0, 1    0x00100093
     * 2        addi x2, x0, 2    0x00200113
     * 3        add  x3, x1, x2   0x002081B3
     */
    uint32_t program[] = {
        0x00000013,
        0x00100093,
        0x00200113,
        0x002081B3
    };

    uint32_t readback;
    int i;
    int number_of_instructions = sizeof(program) / sizeof(program[0]);

    printf("\n==============================\n");
    printf("Nios II -> RISC-V IMEM Loader\n");
    printf("==============================\n");

    /* Giữ RISC-V reset/dừng khi đang nạp chương trình */
    IOWR_ALTERA_AVALON_PIO_DATA(RUN_BASE, 0);
    usleep(10);

    printf("RISC-V is held in reset.\n");
    printf("Loading program into instruction memory...\n");

    /* Nạp từng lệnh vào ROM của RISC-V */
    for (i = 0; i < number_of_instructions; i++) {
        imem_write((uint32_t)i, program[i]);

        printf("Write IMEM[%d] = 0x%08lx\n",
               i,
               (unsigned long)program[i]);
    }

    printf("\nReadback verification:\n");

    /* Đọc ngược lại để kiểm tra dữ liệu đã nạp */
    for (i = 0; i < number_of_instructions; i++) {
        readback = imem_read((uint32_t)i);

        printf("Read  IMEM[%d] = 0x%08lx",
               i,
               (unsigned long)readback);

        if (readback == program[i]) {
            printf("  PASS\n");
        } else {
            printf("  FAIL - expected 0x%08lx\n",
                   (unsigned long)program[i]);
        }
    }

    /* Cho RISC-V bắt đầu thực thi chương trình vừa nạp */
    printf("\nRelease RISC-V reset and start execution.\n");

    IOWR_ALTERA_AVALON_PIO_DATA(RUN_BASE, 1);

    printf("RISC-V is now running.\n");

    while (1) {
        usleep(1000000);
    }

    return 0;
}
