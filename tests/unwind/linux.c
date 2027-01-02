/* Runs functions of assembly instruction by instruction on Linux. At each one libgcc unwinds the
   stack with the tables from `--unwind`, and the registers have to be those of the caller.

   maint/fuzz_unwind.py builds it with random functions and reads what it prints. */
#define _GNU_SOURCE
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ucontext.h>
#include <unwind.h>

typedef void Function(void *buffer, void (*callback)(void));

/* The list ends with a zero. It starts with the first function of its object, which is the last one
   in the program with code of its own. */
extern Function *functions[];

/* The linker puts it after the code. */
extern const char etext[];

struct bases {
    void *text, *data, *function;
};
extern const void *_Unwind_Find_FDE(void *pc, struct bases *bases);

/* Calls the function step by step. Every register that it has to keep has a value of its own. */
void enter(Function *function, void *buffer, void (*callback)(void));
__asm__(".text\n"
        ".globl enter\n"
        ".type enter, @function\n"
        "enter:\n"
        ".cfi_startproc\n"
        "push %rbx\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset rbx, 0\n"
        "push %rbp\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset rbp, 0\n"
        "push %r12\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset r12, 0\n"
        "push %r13\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset r13, 0\n"
        "push %r14\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset r14, 0\n"
        "push %r15\n.cfi_adjust_cfa_offset 8\n.cfi_rel_offset r15, 0\n"
        "sub $8, %rsp\n.cfi_adjust_cfa_offset 8\n"
        "mov %rdi, %rax\n"
        "mov %rsi, %rdi\n"
        "mov %rdx, %rsi\n"
        "movabs $0x0b0b0b0b0b0b0b03, %rbx\n"
        "movabs $0x0b0b0b0b0b0b0b06, %rbp\n"
        "movabs $0x0b0b0b0b0b0b0b0c, %r12\n"
        "movabs $0x0b0b0b0b0b0b0b0d, %r13\n"
        "movabs $0x0b0b0b0b0b0b0b0e, %r14\n"
        "movabs $0x0b0b0b0b0b0b0b0f, %r15\n"
        /* The first trap comes after the call. */
        "pushfq\n.cfi_adjust_cfa_offset 8\n"
        "orl $0x100, (%rsp)\n"
        "popfq\n.cfi_adjust_cfa_offset -8\n"
        "call *%rax\n"
        "add $8, %rsp\n.cfi_adjust_cfa_offset -8\n"
        "pop %r15\n.cfi_adjust_cfa_offset -8\n.cfi_restore r15\n"
        "pop %r14\n.cfi_adjust_cfa_offset -8\n.cfi_restore r14\n"
        "pop %r13\n.cfi_adjust_cfa_offset -8\n.cfi_restore r13\n"
        "pop %r12\n.cfi_adjust_cfa_offset -8\n.cfi_restore r12\n"
        "pop %rbp\n.cfi_adjust_cfa_offset -8\n.cfi_restore rbp\n"
        "pop %rbx\n.cfi_adjust_cfa_offset -8\n.cfi_restore rbx\n"
        "ret\n"
        ".cfi_endproc\n"
        ".size enter, .-enter\n");

/* Functions call it where they never go on. The handler goes back to the caller of the function. */
extern const char bail[];
__asm__(".text\n"
        ".globl bail\n"
        ".type bail, @function\n"
        "bail:\n"
        ".cfi_startproc\n"
        "int3\n"
        "nop\n"
        ".cfi_endproc\n"
        ".size bail, .-bail\n");

/* The registers to keep, with their numbers in the tables and in the context of a signal. */
static const struct {
    int table, signal;
} KEPT[] = {{3, REG_RBX}, {6, REG_RBP}, {12, REG_R12}, {13, REG_R13}, {14, REG_R14}, {15, REG_R15}};
enum { COUNT = sizeof KEPT / sizeof *KEPT };

enum { ADDRESS, CALLER, REGISTER, NO_TABLE, KINDS };
static const char *const NAMES[] = {"Address", "Caller", "Register", "NoTable"};
static const uint64_t TRAP_FLAG = 0x100;
/* Longer calls go on without a check. */
static const uint64_t MOST_STEPS = 200000;

static uint64_t caller_rip, caller_rsp, caller_kept[COUNT];
static int active;
static uint64_t steps, checks, wrong;
static uintptr_t start;
static struct {
    uint64_t count, place;
    char text[400];
} problems[KINDS];

struct search {
    int frames, found, bare;
    uint64_t rip, kept[COUNT];
};

/* Whether an address in the code of the functions has no table. Any other address without one comes
   from a wrong table. */
static int is_bare(uintptr_t address) {
    struct bases bases;
    int inside = address >= (uintptr_t)functions[0] && address < (uintptr_t)etext;
    return inside && !_Unwind_Find_FDE((void *)address, &bases);
}

static _Unwind_Reason_Code look(struct _Unwind_Context *context, void *data) {
    struct search *search = data;
    int exact = 0;
    uint64_t rip = _Unwind_GetIPInfo(context, &exact), top = _Unwind_GetCFA(context);
    if (top == caller_rsp) {
        search->found = 1;
        search->rip = rip;
        for (int index = 0; index < COUNT; index++)
            search->kept[index] = _Unwind_GetGR(context, KEPT[index].table);
        return _URC_NORMAL_STOP;
    }
    search->rip = rip;
    search->bare = is_bare(rip - !exact);
    return ++search->frames > 64 ? _URC_NORMAL_STOP : _URC_NO_REASON;
}

static void problem(int kind, uint64_t place, const struct search *search) {
    wrong += kind != NO_TABLE;
    if (problems[kind].count++)
        return;
    char *text = problems[kind].text;
    size_t size = sizeof problems[kind].text;
    problems[kind].place = place;
    if (!search)
        return;
    int length = snprintf(text, size, ", rip %#lx for %#lx", search->rip, caller_rip);
    for (int index = 0; search->found && index < COUNT; index++)
        if (search->kept[index] != caller_kept[index])
            length += snprintf(text + length, size - length, ", register %d is %#lx for %#lx",
                               KEPT[index].table, search->kept[index], caller_kept[index]);
}

static void check(uint64_t rip) {
    struct search search = {0};
    checks++;
    _Unwind_Backtrace(look, &search);
    if (!search.found)
        problem(search.bare ? NO_TABLE : CALLER, rip, &search);
    else if (search.rip != caller_rip)
        problem(CALLER, rip, &search);
    else if (memcmp(search.kept, caller_kept, sizeof caller_kept))
        problem(REGISTER, rip, &search);
}

static void handler(int number, siginfo_t *info, void *data) {
    (void)number, (void)info;
    greg_t *registers = ((ucontext_t *)data)->uc_mcontext.gregs;
    uint64_t rip = registers[REG_RIP], rsp = registers[REG_RSP];
    uint64_t place = rip - (uintptr_t)bail;
    /* The second one is after the `int3`, which runs when there are no more checks. */
    if (place <= 1) {
        if (!place)
            check(rip);
        for (int index = 0; index < COUNT; index++)
            registers[KEPT[index].signal] = caller_kept[index];
        registers[REG_RIP] = caller_rip;
        registers[REG_RSP] = caller_rsp;
        registers[REG_EFL] &= ~TRAP_FLAG;
        active = 0;
        return;
    }
    if (!active) {
        active = 1;
        steps = 0;
        caller_rip = *(uint64_t *)rsp;
        caller_rsp = rsp + 8;
        for (int index = 0; index < COUNT; index++)
            caller_kept[index] = registers[KEPT[index].signal];
    } else if (rsp >= caller_rsp || ++steps > MOST_STEPS) {
        if (rsp >= caller_rsp && rip != caller_rip)
            problem(ADDRESS, rip, NULL);
        registers[REG_EFL] &= ~TRAP_FLAG;
        active = 0;
        return;
    }
    check(rip);
}

static volatile int called;

__attribute__((noinline)) static void callback(void) {
    /* Everything that a function may change and that is not in use for the stack. */
    __asm__ volatile("mov $0x0c0c0c0c, %%eax\n mov %%rax, %%rcx\n mov %%rax, %%rdx\n"
                     "mov %%rax, %%rsi\n mov %%rax, %%rdi\n mov %%rax, %%r8\n"
                     "mov %%rax, %%r9\n mov %%rax, %%r10\n mov %%rax, %%r11\n"
                     :
                     :
                     : "rax", "rcx", "rdx", "rsi", "rdi", "r8", "r9", "r10", "r11", "cc");
    called++;
}

int main(int count, char **arguments) {
    int rounds = count > 1 ? atoi(arguments[1]) : 2;
    static _Alignas(64) unsigned char buffer[4096];
    struct sigaction action = {0};
    action.sa_sigaction = handler;
    action.sa_flags = SA_SIGINFO;
    sigaction(SIGTRAP, &action, NULL);
    int index = 0;
    for (; functions[index]; index++) {
        memset(problems, 0, sizeof problems);
        start = (uintptr_t)functions[index];
        for (int round = 0; round < rounds; round++) {
            memset(buffer, round % 2 ? 255 : 0, sizeof buffer);
            enter(functions[index], buffer, callback);
        }
        for (int kind = 0; kind < KINDS; kind++)
            if (problems[kind].count)
                printf("problem %s %d %lu times, first at %#lx%s\n", NAMES[kind], index,
                       problems[kind].count, problems[kind].place - start, problems[kind].text);
        /* The next function may end the program. */
        fflush(stdout);
    }
    printf("Report { functions: %d, checks: %lu, wrong: %lu }\n", index, checks, wrong);
    return 0;
}
