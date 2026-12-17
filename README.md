# bonato-2
The v1 architecture is an implementation of an unpriviliged RV32I RISC-V core, without system instructions. It is finished and passes all tests, currently being ported over to my Basys 3 [here](https://github.com/MarcoBonato2007/bonasys3).

The v1.0 uses unclocked simulation-only memories, while the v1.1 uses clocked memories which required modifying the pipeline a bit.

The v2 (implementing Zicsr and the machine-level ISA and v3 (adding controllers for GPIO, interrupts, etc.)) architectures are possible future additions, but I currently have no plans of getting started with them.

## The v1 architecture

It's a five-stage pipeline: fetch, decode, execute, memory access, and writeback. Originally, I wasn't sure what stages I should use, but this seemed like the standard across all the research I did and similar projects I looked at. Below is the diagram of the v1 architecture (you can find the logisim file in `/diagrams`), which supports the base instruction set excluding ecall and ebreak.

![v1 architecture](diagrams/v1.png)

## Tests

Check `riscv-arch-test/config/cores/bonato` for testing configurations. Currently all tests pass for the v1. When running any make commands to test this yourself, make sure to run them with your current directory set to `riscv-arch-test`, since quite a few commands use relative paths starting there.

*Note*: the configuration files for the v1 were originally copied from the cv32e20, and then minimized as much as possible.
