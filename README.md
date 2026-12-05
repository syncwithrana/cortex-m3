# Embedded Systems Architecture — A Continuous Learning Journey

## Purpose

A long-term effort will be undertaken to develop a deep understanding of embedded processors, computer architecture and embedded systems engineering.

The journey will begin with ARM Cortex-M3 and will gradually expand into Cortex-A and broader SoC architecture.

Learning will be driven primarily through programming, experimentation, debugging and architectural investigation. Concepts will be understood by observing actual processor behaviour rather than relying exclusively on theoretical explanations.

A single bare-metal firmware project will be continuously developed and extended throughout the journey. Previously implemented functionality will be retained, and new capabilities will be introduced incrementally.

The objective will be to understand how embedded systems work, why they are designed the way they are, and how their individual components interact to form complete systems.

## Learning approach

- [ ] A single evolving firmware project will be maintained.
- [ ] Concepts will be explored through bare-metal C and assembly.
- [ ] Processor registers and memory will be inspected during execution.
- [ ] Generated disassembly will be studied alongside source code.
- [ ] Debugger-controlled experiments will be performed.
- [ ] Processor state will be modified during paused execution wherever appropriate.
- [ ] Architectural behaviour will be investigated through controlled experiments.
- [ ] Edge cases, failure conditions and unexpected behaviour will be explored.
- [ ] Previously implemented functionality will be preserved.
- [ ] Experiments will be designed to remain independently testable.
- [ ] Architectural guarantees will be distinguished from implementation-specific behaviour.
- [ ] Physical hardware validation will be identified wherever simulation is insufficient.

---

## Cortex-M3 Processor Architecture

The ARM Cortex-M3 architecture will be studied in depth, beginning with the processor's fundamental execution model.

- [ ] ARMv7-M architecture and Cortex-M3 overview.
- [ ] Processor functional blocks and execution model.
- [ ] Processor state and programmer's model.
- [ ] General-purpose registers R0–R12.
- [ ] Stack Pointer, Link Register and Program Counter.
- [ ] APSR, IPSR, EPSR and xPSR.
- [ ] Special registers and their access mechanisms.
- [ ] Thread mode and Handler mode.
- [ ] Privileged and unprivileged execution.
- [ ] CONTROL register and privilege transitions.
- [ ] Thumb and Thumb-2 instruction architecture.
- [ ] Instruction encoding and decoding.
- [ ] Arithmetic, logical and data-processing instructions.
- [ ] Load/store instructions and addressing modes.
- [ ] Branching, function calls and returns.
- [ ] Instruction fetch, decode and execution concepts.
- [ ] Pipeline architecture and branch behaviour.
- [ ] Exclusive access instructions.
- [ ] Memory and instruction synchronisation barriers.
- [ ] Processor execution behaviour under different conditions.

## Reset, Startup and Firmware Execution

The complete journey from processor reset to application execution will be investigated.

- [ ] Processor reset behaviour.
- [ ] Initial stack pointer loading.
- [ ] Reset vector loading.
- [ ] Vector table organisation and alignment.
- [ ] Reset handler execution.
- [ ] Exception vector entries.
- [ ] Startup code responsibilities.
- [ ] Data section initialisation.
- [ ] BSS initialisation.
- [ ] C runtime initialisation.
- [ ] Freestanding C execution.
- [ ] Compiler, linker and startup responsibilities.
- [ ] Reset sources and reset sequencing.
- [ ] Vector table relocation.
- [ ] Firmware entry and execution handoff.

## Function Execution, Stack and Calling Conventions

Function execution will be investigated at the processor and ABI levels.

- [ ] ARM procedure call standard.
- [ ] AAPCS calling conventions.
- [ ] Function argument passing.
- [ ] Return value conventions.
- [ ] Caller-saved and callee-saved registers.
- [ ] Function prologues and epilogues.
- [ ] Stack frame construction.
- [ ] Local variable placement.
- [ ] Nested function calls.
- [ ] Recursive execution.
- [ ] Function pointers and indirect branches.
- [ ] Stack alignment requirements.
- [ ] Register preservation.
- [ ] Compiler-generated function execution.
- [ ] Inline assembly interactions with compiler-generated code.
- [ ] Reentrant function behaviour.

## Memory Architecture

The processor memory architecture and its interaction with firmware will be explored.

- [ ] Cortex-M3 memory map.
- [ ] Code, SRAM and peripheral memory regions.
- [ ] System control space.
- [ ] Address decoding concepts.
- [ ] Memory access widths.
- [ ] Alignment requirements.
- [ ] Little-endian representation.
- [ ] Memory attributes and access permissions.
- [ ] Memory-mapped I/O.
- [ ] Read and write side effects.
- [ ] Volatile semantics.
- [ ] Bit-banding architecture.
- [ ] SRAM and peripheral bit-band regions.
- [ ] Bit-band alias address calculations.
- [ ] Memory Protection Unit architecture.
- [ ] MPU regions and subregions.
- [ ] Access permissions and execute-never attributes.
- [ ] Privileged and unprivileged memory access.
- [ ] Memory protection violations.
- [ ] Memory access fault behaviour.

## Linker, ELF and Firmware Image Architecture

The transformation of source code into an executable firmware image will be investigated.

- [ ] Compilation and linking stages.
- [ ] ELF file structure.
- [ ] ELF headers and program headers.
- [ ] Section headers and symbol tables.
- [ ] Relocation entries.
- [ ] Object files and linking.
- [ ] Linker scripts and memory definitions.
- [ ] Virtual Memory Address and Load Memory Address.
- [ ] Linker symbols and section placement.
- [ ] Text, read-only data and writable data sections.
- [ ] BSS and uninitialised sections.
- [ ] NOLOAD sections.
- [ ] Stack and heap placement.
- [ ] Section alignment.
- [ ] Vector table placement.
- [ ] Map file analysis.
- [ ] Symbol and relocation analysis.
- [ ] Firmware binary generation.
- [ ] Section garbage collection.
- [ ] Firmware memory footprint analysis.

## Stack Architecture

Stack behaviour will be understood independently of any operating-system implementation.

- [ ] Main Stack Pointer.
- [ ] Process Stack Pointer.
- [ ] MSP and PSP selection.
- [ ] Stack growth direction.
- [ ] Stack alignment.
- [ ] Stack frame organisation.
- [ ] Register preservation.
- [ ] Stack usage and watermarking.
- [ ] Stack overflow detection.
- [ ] Stack corruption.
- [ ] Exception-related stack frames.
- [ ] Stack selection during exception entry.
- [ ] Stack restoration during exception return.
- [ ] EXC_RETURN values and interpretation.

## Exception and Interrupt Architecture

The complete exception-handling mechanism will be investigated.

- [ ] Exception model and exception types.
- [ ] Exception numbering and priority.
- [ ] Vector table lookup.
- [ ] Exception triggering and acceptance.
- [ ] Exception entry sequence.
- [ ] Automatic register stacking.
- [ ] Exception handler execution.
- [ ] Exception return sequence.
- [ ] Automatic unstacking.
- [ ] Nested exceptions.
- [ ] Exception preemption.
- [ ] Tail-chaining.
- [ ] Late arrival.
- [ ] Exception latency.
- [ ] Exception priority interactions.
- [ ] Nested interrupt behaviour.
- [ ] Stack alignment during exception entry.
- [ ] Exception return validation.

## NVIC and Interrupt Controller Architecture

Interrupt handling and priority resolution will be studied at the hardware level.

- [ ] NVIC architecture.
- [ ] Interrupt enable and disable mechanisms.
- [ ] Pending and active interrupt states.
- [ ] Interrupt priority registers.
- [ ] Implemented priority bits.
- [ ] Priority grouping.
- [ ] Preemption priority and subpriority.
- [ ] Interrupt nesting.
- [ ] Interrupt preemption.
- [ ] Software-pended interrupts.
- [ ] PRIMASK.
- [ ] BASEPRI.
- [ ] FAULTMASK.
- [ ] Interrupt masking behaviour.
- [ ] Interrupt latency and response time.
- [ ] Shared data between interrupt handlers and foreground execution.
- [ ] Atomicity and interrupt-safe access.
- [ ] Race conditions involving interrupts.

## System Control and Processor Exceptions

System-level processor control mechanisms will be explored.

- [ ] System Control Block architecture.
- [ ] Processor identification registers.
- [ ] Interrupt Control and State Register.
- [ ] Vector Table Offset Register.
- [ ] Application Interrupt and Reset Control Register.
- [ ] System Control Register.
- [ ] Configuration and Control Register.
- [ ] System Handler Priority Registers.
- [ ] System Handler Control and State Register.
- [ ] System reset requests.
- [ ] SysTick architecture and registers.
- [ ] SysTick-generated exceptions.
- [ ] SVC instruction and exception handling.
- [ ] Privileged service mechanisms.
- [ ] PendSV architecture.
- [ ] Debug Monitor exception.
- [ ] System exception priority configuration.

## Context Switching and Scheduling Mechanisms

Execution contexts will be created and managed through bare-metal experiments.

No external RTOS will be used as a dependency.

- [ ] Execution context and processor state.
- [ ] Hardware context saving.
- [ ] Software context saving.
- [ ] Register preservation during context switching.
- [ ] Independent execution stacks.
- [ ] Initial execution context construction.
- [ ] Context restoration.
- [ ] EXC_RETURN interaction with context switching.
- [ ] MSP and PSP interaction.
- [ ] PendSV-based context switching.
- [ ] Context-switch latency.
- [ ] Cooperative scheduling.
- [ ] Preemptive scheduling.
- [ ] Round Robin scheduling.
- [ ] Priority-based scheduling.
- [ ] Scheduling latency.
- [ ] Starvation and priority inversion.
- [ ] Priority inheritance concepts.
- [ ] Deadline-based scheduling fundamentals.
- [ ] Rate Monotonic Scheduling.
- [ ] Earliest Deadline First scheduling.
- [ ] Real-time scheduling behaviour.

## Fault Architecture and Diagnostics

Processor faults will be deliberately introduced and investigated.

- [ ] Fault architecture overview.
- [ ] HardFault.
- [ ] MemManage.
- [ ] BusFault.
- [ ] UsageFault.
- [ ] Fault priority and escalation.
- [ ] Configurable fault handlers.
- [ ] Configurable Fault Status Register.
- [ ] HardFault Status Register.
- [ ] System Handler Control and State Register.
- [ ] Memory Management Fault Address Register.
- [ ] BusFault Address Register.
- [ ] Fault address interpretation.
- [ ] Fault stack-frame analysis.
- [ ] Invalid instruction behaviour.
- [ ] Memory protection violations.
- [ ] Invalid memory access.
- [ ] Stack corruption and overflow.
- [ ] Fault recovery and reset strategies.
- [ ] Post-failure diagnostics.

## Debug and Trace Architecture

Processor debugging facilities and execution observability will be explored.

- [ ] CoreSight architecture overview.
- [ ] Debug architecture.
- [ ] Debug access port concepts.
- [ ] Hardware breakpoints.
- [ ] Software breakpoints.
- [ ] Watchpoints.
- [ ] Flash Patch and Breakpoint unit.
- [ ] Data Watchpoint and Trace unit.
- [ ] Instrumentation Trace Macrocell.
- [ ] Trace architecture concepts.
- [ ] Debug Monitor.
- [ ] Single-step execution.
- [ ] Register and memory inspection.
- [ ] Exception handler debugging.
- [ ] Execution profiling.
- [ ] Cycle counting where supported.
- [ ] GDB remote debugging architecture.
- [ ] Debugger and processor interaction.

## Timing, Performance and Low-Power Behaviour

Processor timing and power-management mechanisms will be investigated.

- [ ] Instruction cycle behaviour.
- [ ] Pipeline effects on execution time.
- [ ] Branch timing.
- [ ] Memory access latency.
- [ ] Memory wait states.
- [ ] Bus access latency.
- [ ] Interrupt response time.
- [ ] Execution-time measurement.
- [ ] Worst-case execution-time concepts.
- [ ] Deterministic execution.
- [ ] Sleep mode.
- [ ] Deep Sleep.
- [ ] Wait For Interrupt.
- [ ] Wait For Event.
- [ ] Event mechanisms.
- [ ] Wake-up sources.
- [ ] Interrupt interaction with low-power states.
- [ ] System Control Register configuration.
- [ ] Low-power design considerations.

## Embedded Platform and Bus Architecture

The hardware surrounding the processor will be studied to understand complete embedded platform behaviour.

- [ ] AMBA architecture overview.
- [ ] AHB-Lite architecture.
- [ ] APB architecture.
- [ ] Bus master and slave concepts.
- [ ] Bus transactions.
- [ ] Address and data phases.
- [ ] Wait states.
- [ ] Bus arbitration.
- [ ] Bus bridges.
- [ ] Peripheral bus architecture.
- [ ] Memory-mapped peripheral registers.
- [ ] Register access semantics.
- [ ] Read-only and write-only registers.
- [ ] Write-one-to-clear registers.
- [ ] Set and clear register mechanisms.
- [ ] Polling and interrupt-driven I/O.
- [ ] Timer architecture.
- [ ] GPIO architecture.
- [ ] Watchdog architecture.

## DMA, Clock and Reset Architecture

Interactions between the processor and other hardware components will be explored.

- [ ] DMA controller architecture.
- [ ] DMA descriptors.
- [ ] Source and destination addressing.
- [ ] Transfer widths and alignment.
- [ ] DMA completion interrupts.
- [ ] CPU and DMA ownership.
- [ ] Buffer management.
- [ ] DMA and memory interactions.
- [ ] Clock sources and clock trees.
- [ ] Clock dividers.
- [ ] PLL concepts.
- [ ] Peripheral clock gating.
- [ ] Reset sources and sequencing.
- [ ] Reset domains.
- [ ] Clock-domain crossing fundamentals.
- [ ] Hardware synchronisation concepts.

## Bootloader and Firmware Architecture

Firmware loading, execution handoff and recovery mechanisms will be investigated.

- [ ] Bootloader architecture.
- [ ] Firmware image placement.
- [ ] Application vector table placement.
- [ ] Vector table relocation.
- [ ] Bootloader-to-application handoff.
- [ ] Stack pointer initialisation during handoff.
- [ ] Reset handler transition.
- [ ] Firmware image validation.
- [ ] Image integrity.
- [ ] Secure boot fundamentals.
- [ ] Firmware update concepts.
- [ ] Recovery and fallback strategies.
- [ ] Reset and startup reliability.

---

## Future Architectural Exploration

After the Cortex-M3 architecture and its surrounding platform mechanisms have been thoroughly investigated, the learning environment will be extended to Cortex-A.

The following subjects will be explored where they cannot be adequately demonstrated or explained through Cortex-M3.

- [ ] AArch64 execution model.
- [ ] ARMv8-A architecture.
- [ ] Exception levels.
- [ ] MMU architecture.
- [ ] Virtual memory.
- [ ] Address translation.
- [ ] Translation tables.
- [ ] Cache architecture.
- [ ] Cache maintenance.
- [ ] Cache coherency.
- [ ] Generic Interrupt Controller.
- [ ] Multicore and SMP architecture.
- [ ] Shared-memory communication.
- [ ] Advanced synchronisation mechanisms.
- [ ] Advanced memory barriers.
- [ ] AXI interconnect architecture.
- [ ] Memory controllers.
- [ ] Hardware/software co-design.
- [ ] Clock, reset and power-domain integration.
- [ ] Advanced SoC architecture.
- [ ] System-level performance analysis.

## Engineering Practice and Continuous Improvement

Technical understanding will be reinforced through increasingly complex engineering investigations.

- [ ] Existing architecture will be analysed before new functionality is introduced.
- [ ] Design alternatives and trade-offs will be investigated.
- [ ] Performance bottlenecks will be identified and analysed.
- [ ] Failure scenarios will be deliberately reproduced.
- [ ] Reliability and recovery mechanisms will be evaluated.
- [ ] Hardware and software interactions will be investigated.
- [ ] System-level design decisions will be documented where useful.
- [ ] Physical hardware validation will be pursued when required.
- [ ] Architecture reviews will be performed on the evolving laboratory.
- [ ] The implementation will be continuously improved as understanding develops.

## Completion Criteria

A subject will be considered sufficiently explored when its underlying mechanism has been understood, the relevant implementation has been incorporated into the laboratory, and its behaviour has been investigated through debugging and controlled experiments.

Where simulation limitations exist, the need for physical hardware validation will be explicitly identified.

The progress of this journey will be measured through understanding, implementation and the ability to reason about complete system behaviour.

**The objective is not merely to learn a processor or complete a checklist. It is to develop the knowledge and engineering judgement required to understand, build, analyse and architect complex embedded systems.**

This effort will be approached as a continuous investment in technical depth, engineering capability and a better tomorrow.