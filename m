Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791234;
	b=fM2OxUfAMU8UpKcweM7EYWZQ9OTAHQEyLw7lGSD4CI5qN3po6BErFgD60q/+qsHXPO8z
	 tWjFcKmJQBaeTB4uMLjYwBMWX6w+mHfjb5KhYB9eYwRHquV6KyFa2eLgSJ+GsygjFA8Mh
	 VqWhUGigGL4/jryfANmbZd6tZw2N8qrSzNmex8Cu0JkJoyuypmB0D0pcrC9azZlvu1QGq
	 N9bcS1yeEzmXcRQ+5YSPOMmwvwYDk88MH7KOoNgvn336MbXHOAMt26YLNWnKaBF2PoEHt
	 2dEsivOuC5aKw/AC17uybNaFes6ZV0axgbMNFY/TO0uDQiiJarduiGkgmyQb982TN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791234;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=4ctQK8ENJ3CM3eKyzXE/Y+TKEEg9IvkDN6OVM6z3Ng8=;
	b=bVvfcRab4PyyPjWj+UyLWt9A8EV3sTZK3h6bKuuV4oUvvrlql7wfx3/AMlrR2+mo74DQ
	 t7Gd+SEMiCKmlBslFvHvOfT2ExiJanrrd3WFDkRzkdGy6zFJdPcwwmbYsWc73Y1ZdRXUD
	 ep3J34hHPzd7a3qAzJiyMiJqGHmjRlxaRBc1frh12RnPDWqUhXWzT5o8J3HXVFA/Shnz9
	 QDh4+XDSVPeBm9FQ+/gotqybXG9Pi79Pykk26xIdL0FpK6jzloK2SKFQ8d/+kq5/KnkbO
	 ZWDU47A4A6F/uZeq4zZA4skS74v2fSKhQPhLCbU2ozLizi00cvfpdRtBnRTgnzH8rOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B9B606A31A;
	Sun, 20 Dec 2026 18:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id B6C1E10055F; Sun, 20 Dec 2026 19:27:03 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 74153C02A7; Sun, 20 Dec 2026 19:26:48 +0100 (CET)
Date: Sun, 20 Dec 2026 19:26:48 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: torvalds@linux-foundation.org
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] MIPS changes for v7.5
Message-ID: <aygd6E7TalmoMaav@alpha.franken.de>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mips/linux.git/ tags/mips_7.5

for you to fetch changes up to 75a4086856ce8dfda60e09466f28820f7ac1070c:

  MIPS: eyeq5_defconfig: enable HugeTLB support (2026-12-19 14:55:19 +0100)

----------------------------------------------------------------
CORE:
  enable R10000 LL/SC workaround during boot

INGENIC:
  added support for X1600, X2000 and X2600 SoCs
  SMP support

Loongson:
  DTS updates

OCTEON:
  fix wrong register usage
  fix warnings

SiFlower:
  added support for SF19A2890 boards

SGI:
  workaround for CRIME 1.1 bugs on IP32
  rework IP27 to allow using it for IP35
  added first part of IP35 support

Others:
  cleanup and fixes

----------------------------------------------------------------
Aibing Chen (1):
      EDAC/octeon: enlarge the L2C error message buffer

Arnd Bergmann (1):
      mips: txx9: drop linux/gpio.h inclusion

Carl Smith (1):
      MIPS: Octeon: Verify the device tree so that /sys/firmware/fdt is created

Chuanhong Guo (2):
      MIPS: Add support for Siflower MIPS SoCs
      MIPS: siflower: Override the kmalloc alignment

Ethan Nelson-Moore (1):
      MIPS: replace GPLv2 license headers with SPDX-License-Identifier

Florian Fainelli (7):
      MIPS: SiByte: Fix missing function prototypes
      clk: ingenic: Poll JZ4780 CPU1 power status atomically
      MIPS: Skip generic IPI setup for platform-specific callbacks
      MIPS: SiByte: Fix missing function prototypes
      MIPS: Ingenic: Allow assembler reordering in the XBurst secondary entry
      MIPS: SiByte: Update effective IRQ affinity
      MIPS: Cobalt: Make cobalt_board_id __ro_after_init

Guangshuo Li (2):
      MIPS: ath25: Prevent manual unbind of the AR2315 PCI host
      MIPS: pci-rt3883: Keep the legacy PCI host bound

H. Nikolaus Schaller (7):
      MIPS: Kconfig: Allow user selection of BUILTIN_DTB with description
      MIPS: Ingenic: Configure CONFIG_BUILTIN_DTB=y for Ingenic based devices
      MIPS: Ingenic: Do not force BUILTIN_DTB in Kconfig
      MIPS: Ingenic: Update Ingenic XBurst implementation IDs
      MIPS: generic: Add MACH_INGENIC type and compatible for X1600 and X2600
      MIPS: Ingenic: Expand Kconfig for X1600, X2000, and X2600 SoCs
      MIPS: Ingenic: Expand Kconfig by MACH_JZ4730

Hunter Laux (1):
      MIPS: kexec: Fix kexec on 32-bit non-EVA systems with HIGHMEM

Imre Kaloz (50):
      MIPS: sgi-ip32: Clear latched CRIME errors at boot
      MIPS: sgi-ip32: Reserve the firmware memory
      MIPS: SGI-IP27: Install the cache error vector on every CPU
      MIPS: mm: Add an R10000 family cache error handler
      MIPS: lib/uncached: fix run_uncached()'s stack switch
      MIPS: sgi-ip22: Add prototype for ip22_eisa_init() to header
      MIPS: ip22_defconfig: correct CPU type, add EISA and refresh config
      MIPS: ip30_defconfig: drop add-in drivers, enable the LED driver
      MIPS: ip32_defconfig: drop dead options and add-in drivers, add audio
      MIPS: Octeon: don't mark octeon_pci_pcibios_map_irq() __init
      MIPS: sgi-ip32: Fence PIO reads on CRIME 1.1
      MIPS: SGI-IP22: Retry the third timer calibration sample on zero
      MIPS: PCI: xtalk-bridge: disable byte swapping for SGI RAD1
      MIPS: PCI: xtalk-bridge: refuse device numbers past the last slot
      MIPS: PCI: xtalk-bridge: assign slots the PROM leaves unconfigured
      MIPS: PCI: xtalk-bridge: write a type 1 IOC3 through the type 1 window
      MIPS: PCI: xtalk-bridge: flush config space writes
      MIPS: PCI: xtalk-bridge: reassign slots whose devio window maps elsewhere
      MIPS: Xtalk: guard the widget identification table from assembly
      MIPS: SGI-IP27: dump the NMI save areas the CPU scan recorded
      MIPS: SGI-IP27: add REMOTE_HUB_PI_S()/REMOTE_HUB_PI_L()
      MIPS: SGI-IP27: detect Bedrock hubs at boot
      MIPS: SGI-IP27: widen Kconfig for the Bedrock-based machines
      MIPS: SGI-IP27: fold the dead SN1 arm out of klconfig.h
      MIPS: SGI-IP27: choose the node address layout at runtime
      MIPS: vmlinux.lds.S: Keep .sbss in every vmlinux link
      MIPS: SGI-IP27: mark system_is_ip35 __ro_after_init
      MIPS: PCI: xtalk-bridge: comment on multifunction slots
      MIPS: SGI-IP27: decode a Bedrock hub's node id and system size
      MIPS: SGI-IP27: put a Bedrock hub's boot CPU in slot 0
      MIPS: SGI-IP27: lay out node memory in 1GB banks on Bedrock hubs
      MIPS: SGI-IP27: reserve the bottom 64MB of node 0 on Bedrock hubs
      MIPS: SGI-IP27: route interrupt masks and slices through both PIs
      MIPS: SGI-IP27: take a CPU's node from the CPU table in per_cpu_init()
      MIPS: SGI-IP27: resolve the mapped-kernel node shift at runtime
      MIPS: SGI-IP27: load the kernel at node offset 0x40000
      MIPS: ip27_defconfig: enable the IOC3 MFD, its cell drivers and tg3
      MIPS: SGI-IP27: pick the bridge DMA address form by mask
      MIPS: SGI-IP27: recognize the PXBow crossbar
      MIPS: PCI: xtalk-bridge: recognize the PIC widget's 64-bit-only registers
      MIPS: PCI: xtalk-bridge: match PIC's register-level differences
      MIPS: SGI-IP27: take the IP35 early console UART from uart_base
      MIPS: SGI-IP27: address a CPU's own PI for NMI, IPI and RT counter
      MIPS: Use SC_BEQZ in the futex and sysmips ll/sc loops
      MIPS: Select the R10000 LL/SC workaround at boot
      MIPS: SGI-IP27: Report all CPUs to the R10000 LL/SC workaround
      MIPS: tlbex: Follow the boot-time R10000 LL/SC choice
      bpf, mips: Follow the boot-time R10000 LL/SC choice
      MIPS: c-r4k: Flush the cache error vector before writing it uncached
      MIPS: SGI-IP27: find the xbow board by midplane class

Joseph Telaak (3):
      dt-bindings: mips: Add Siflower SF19A2890 based boards
      MIPS: dts: Add Siflower SF19A2890 and GL.iNet GL-SFT1200
      MIPS: configs: Add sf19a2890_defconfig

Mingjie Shen (1):
      MIPS: OCTEON: irq: Use %pOFn for the CIB node name

Nicolas Thibert (1):
      MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering

Orgad Shaneh (6):
      MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX
      MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
      MIPS: OCTEON: set PKO_REG_QUEUE_MODE on CN63XX and CN66XX
      MIPS: OCTEON: program L2C_CTL on CNF71XX too
      MIPS: Octeon: flash: allocate the map per device
      MIPS: Octeon: flash: use the simple map accessors without a shared eMMC

Pengpeng Hou (1):
      MIPS: malta: use IS_ENABLED(CONFIG_BLK_DEV_FD) for floppy activation

Philippe Mathieu-Daudé (2):
      MIPS: malta: Fix LCD register offset
      MIPS: malta: Rename ASCII display node to 'display'

Randy Dunlap (8):
      MIPS: mm/c-octeon: fix missing function prototype warnings
      MIPS: Octeon: cvmx-helper: fix missing function prototype warning
      MIPS: Octeon: cvmx-interrupt: fix missing function prototype warning
      MIPS: c-octeon: fix missing function prototype warning
      MIPS: Octeon: octeon-platform: fix missing function prototype warning
      MIPS: msi-octeon: fix missing function prototype warning
      MIPS: Octeon: pci: fix missing function prototype warnings
      MIPS: Octeon: octeon.h: fix missing function prototype warning

Rong Zhang (10):
      MIPS: Loongson64: env: Don't warn if UART has clocks node when fixing up FDT
      MIPS: Loongson64: dts: ls7a-pch: Add missing #address-cells to pic node
      MIPS: Loongson64: dts: ls7a-pch: Use hex in ranges and reg properties
      MIPS: Loongson64: dts: ls7a-pch: Add miscellaneous clock node
      MIPS: Loongson64: dts: ls7a-pch: Bind UART nodes to miscellaneous clock
      MIPS: Loongson64: dts: ls7a-pch: Add watchdog node
      MIPS: loongson3_defconfig: Enable LOONGSON1_WDT by default
      MIPS: kprobes: Flush out-of-line instruction slots before use
      MIPS: Keep interrupts as they are in breakpoint handler
      MIPS: tlb-r4k: Only apply 'ntlb' option to VTLB

Rosen Penev (1):
      mips: ralink: mt7621: avoid casting away __iomem in wraparound test

Sasha Levin (1):
      MIPS: PCI: xtalk-bridge: use pci_assign_unassigned_bus_resources()

Suyuan Wang (2):
      MIPS: rtlx: Drop in_open count when rtlx_init() fails
      MIPS: rtlx: Call finish_wait() when rtlx_open() is interrupted

Thomas Bogendoerfer (1):
      Revert "EDAC/octeon: enlarge the L2C error message buffer"

Thorsten Blum (10):
      mips: n64: Use DEFINE_RES_*() helpers
      mips: n64: Simplify framebuffer allocation
      mips: n64: Rename the video interface register helper
      mips: n64: Use SZ_8M in plat_mem_setup()
      MIPS: decompress: Print full 64-bit addresses in puthex()
      MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn
      MIPS: smp: Stop sibling search early in calculate_cpu_foreign_map()
      MIPS: r4k-bugs64: Restore -mdaddi test
      MIPS: r4k-bugs64: Mark read-only panic strings as __initconst
      MIPS: setup: Fix early boot crash with bare rd_start/rd_size

Théo Lebrun (3):
      mips: drop redundant 'bool' in 'config EYEQ'
      MIPS: eyeq5_defconfig: drop implicit lines
      MIPS: eyeq5_defconfig: enable HugeTLB support

Tzu-Ching Yang (1):
      MIPS: Fix genex.S build with LLVM before 21

周琰杰 (Zhou Yanjie) (3):
      MIPS: Ingenic: Add XBurst SMP support
      MIPS: CI20: Enable SMP with two CPUs
      MIPS: Ingenic: Add a new CPU_XBURST2 type

 .../devicetree/bindings/mips/siflower.yaml         |  26 ++
 MAINTAINERS                                        |  13 +-
 arch/mips/Kbuild                                   |   1 +
 arch/mips/Kconfig                                  |  68 ++-
 arch/mips/alchemy/common/platform.c                |   5 +-
 arch/mips/ath79/clock.c                            |  19 +-
 arch/mips/boot/compressed/dbg.c                    |  12 +-
 arch/mips/boot/compressed/decompress.c             |   4 +-
 arch/mips/boot/compressed/decompress.h             |   1 -
 arch/mips/boot/dts/Makefile                        |   1 +
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi          |  49 ++-
 arch/mips/boot/dts/mti/malta.dts                   |   4 +-
 arch/mips/boot/dts/siflower/Makefile               |   2 +
 .../dts/siflower/sf19a2890-glinet-gl-sft1200.dts   |  27 ++
 arch/mips/boot/dts/siflower/sf19a2890.dtsi         |  97 +++++
 .../cavium-octeon/executive/cvmx-helper-errata.c   |   1 +
 arch/mips/cavium-octeon/executive/cvmx-helper.c    |   3 +-
 .../cavium-octeon/executive/cvmx-interrupt-rsl.c   |   2 -
 arch/mips/cavium-octeon/executive/cvmx-pko.c       |  14 +-
 arch/mips/cavium-octeon/flash_setup.c              |  83 +++-
 arch/mips/cavium-octeon/octeon-irq.c               |   4 +-
 arch/mips/cavium-octeon/octeon-platform.c          |   5 +-
 arch/mips/cavium-octeon/setup.c                    |   3 +-
 arch/mips/configs/ci20_defconfig                   |   3 +
 arch/mips/configs/cu1000-neo_defconfig             |   1 +
 arch/mips/configs/cu1830-neo_defconfig             |   1 +
 arch/mips/configs/eyeq5_defconfig                  |   3 +-
 arch/mips/configs/ip22_defconfig                   |  79 +---
 arch/mips/configs/ip27_defconfig                   |   7 +
 arch/mips/configs/ip30_defconfig                   |  13 +-
 arch/mips/configs/ip32_defconfig                   |  36 +-
 arch/mips/configs/loongson3_defconfig              |  54 +--
 arch/mips/configs/qi_lb60_defconfig                |   1 +
 arch/mips/configs/rs90_defconfig                   |   1 +
 arch/mips/configs/sf19a2890_defconfig              |  15 +
 arch/mips/fw/arc/memory.c                          |  11 +-
 arch/mips/generic/Platform                         |   1 +
 arch/mips/generic/board-ingenic.c                  |   8 +-
 arch/mips/generic/init.c                           |   3 +
 arch/mips/include/asm/asm.h                        |   7 +-
 arch/mips/include/asm/bootinfo.h                   |   2 +
 arch/mips/include/asm/bugs.h                       |   1 +
 arch/mips/include/asm/cacheflush.h                 |   1 +
 arch/mips/include/asm/cpu-type.h                   |   1 +
 arch/mips/include/asm/cpu.h                        |  13 +-
 arch/mips/include/asm/futex.h                      |   5 +-
 arch/mips/include/asm/ingenic-smp.h                |  20 +
 arch/mips/include/asm/io.h                         |  11 +
 arch/mips/include/asm/kexec.h                      |   7 +-
 arch/mips/include/asm/mach-ath79/ar71xx_regs.h     |   7 +
 arch/mips/include/asm/mach-generic/read-fence.h    |  20 +
 .../mips/include/asm/mach-ip27/kernel-entry-init.h |  33 +-
 arch/mips/include/asm/mach-ip32/read-fence.h       |  30 ++
 arch/mips/include/asm/mach-siflower/kmalloc.h      |   9 +
 arch/mips/include/asm/octeon/cvmx-gmxx-defs.h      |   1 +
 arch/mips/include/asm/octeon/octeon.h              |   3 +
 arch/mips/include/asm/pci/bridge.h                 |  91 +++-
 arch/mips/include/asm/r10k-llsc.h                  |  29 ++
 arch/mips/include/asm/r4kcache.h                   |   5 +
 arch/mips/include/asm/sgi/ip22.h                   |   1 +
 arch/mips/include/asm/sgialib.h                    |   3 +
 arch/mips/include/asm/sibyte/sb1250.h              |  16 +
 arch/mips/include/asm/sn/addrs.h                   |  39 +-
 arch/mips/include/asm/sn/agent.h                   |   5 +-
 arch/mips/include/asm/sn/arch.h                    |   8 +
 arch/mips/include/asm/sn/intr.h                    |  14 +-
 arch/mips/include/asm/sn/klconfig.h                |  19 +-
 arch/mips/include/asm/sn/kldir.h                   |   1 +
 arch/mips/include/asm/sn/mapped_kernel.h           |   6 +-
 arch/mips/include/asm/sn/sn0/addrs.h               |   8 +-
 arch/mips/include/asm/sn/sn0/hub.h                 |  37 +-
 arch/mips/include/asm/sn/sn0/hubni.h               |   3 +
 arch/mips/include/asm/sn/sn1/addrs.h               |  22 +
 arch/mips/include/asm/sn/sn1/bedrock.h             |  37 ++
 arch/mips/include/asm/sn/sn1/kldir.h               |  14 +
 arch/mips/include/asm/traps.h                      |   2 +
 arch/mips/include/asm/txx9/smsc_fdc37m81x.h        |   6 +-
 arch/mips/include/asm/txx9/tx4938.h                |   7 +-
 arch/mips/include/asm/xtalk/xwidget.h              |   9 +
 arch/mips/ingenic/Kconfig                          |  42 ++
 arch/mips/ingenic/Makefile                         |   5 +
 arch/mips/ingenic/ingenic-smp-entry.S              |  51 +++
 arch/mips/ingenic/ingenic-smp.c                    | 260 ++++++++++++
 arch/mips/kernel/Makefile                          |   3 +-
 arch/mips/kernel/cpu-probe.c                       |   9 +-
 arch/mips/kernel/genex.S                           |  10 +-
 arch/mips/kernel/idle.c                            |  32 +-
 arch/mips/kernel/kgdb.c                            |   5 +-
 arch/mips/kernel/kprobes.c                         |   9 +
 arch/mips/kernel/module.c                          |   5 +
 arch/mips/kernel/r10k-llsc.c                       | 111 +++++
 arch/mips/kernel/r4k-bugs64.c                      |   8 +-
 arch/mips/kernel/rtlx.c                            |   5 +-
 arch/mips/kernel/setup.c                           |  11 +-
 arch/mips/kernel/smp.c                             |  19 +-
 arch/mips/kernel/syscall.c                         |   2 +-
 arch/mips/kernel/traps.c                           |   6 +
 arch/mips/kernel/vmlinux.lds.S                     |  25 +-
 arch/mips/lib/uncached.c                           |   7 +
 arch/mips/loongson64/env.c                         |   6 +
 arch/mips/mm/Makefile                              |   1 +
 arch/mips/mm/c-octeon.c                            |   1 -
 arch/mips/mm/c-r3k.c                               |   9 +-
 arch/mips/mm/c-r4k.c                               |  20 +-
 arch/mips/mm/cache.c                               |   1 +
 arch/mips/mm/cerr-r10k.c                           | 141 +++++++
 arch/mips/mm/cerr-sb1.c                            |   2 -
 arch/mips/mm/cex-r10k.S                            | 125 ++++++
 arch/mips/mm/dma-noncoherent.c                     |   1 +
 arch/mips/mm/tlb-r4k.c                             |  13 +-
 arch/mips/mm/tlbex.c                               |   7 +-
 arch/mips/mti-malta/malta-setup.c                  |   4 +-
 arch/mips/n64/init.c                               |  81 ++--
 arch/mips/net/bpf_jit_comp.c                       |   5 +-
 arch/mips/net/bpf_jit_comp.h                       |  12 +-
 arch/mips/net/bpf_jit_comp32.c                     |   1 +
 arch/mips/net/bpf_jit_comp64.c                     |   5 +-
 arch/mips/pci/fixup-cobalt.c                       |   2 +-
 arch/mips/pci/msi-octeon.c                         |   2 +-
 arch/mips/pci/pci-ar2315.c                         |   1 +
 arch/mips/pci/pci-octeon.c                         |   2 +-
 arch/mips/pci/pci-rt3883.c                         |   2 +
 arch/mips/pci/pci-xtalk-bridge.c                   | 460 ++++++++++++++++++++-
 arch/mips/pci/pcie-octeon.c                        |   2 +-
 arch/mips/ralink/mt7621.c                          |   2 +-
 arch/mips/sgi-ip22/ip22-int.c                      |   2 -
 arch/mips/sgi-ip22/ip22-time.c                     |   4 +-
 arch/mips/sgi-ip27/Platform                        |  11 +-
 arch/mips/sgi-ip27/ip27-berr.c                     |   4 +-
 arch/mips/sgi-ip27/ip27-console.c                  |   9 +-
 arch/mips/sgi-ip27/ip27-init.c                     |  31 +-
 arch/mips/sgi-ip27/ip27-irq.c                      |  44 +-
 arch/mips/sgi-ip27/ip27-memory.c                   |  55 ++-
 arch/mips/sgi-ip27/ip27-nmi.c                      |  54 ++-
 arch/mips/sgi-ip27/ip27-smp.c                      |  55 ++-
 arch/mips/sgi-ip27/ip27-timer.c                    |  12 +-
 arch/mips/sgi-ip27/ip27-xtalk.c                    |  59 ++-
 arch/mips/sgi-ip32/crime.c                         |  15 +
 arch/mips/sgi-ip32/ip32-memory.c                   |   3 +
 arch/mips/sibyte/bcm1480/irq.c                     |   7 +-
 arch/mips/sibyte/bcm1480/smp.c                     |   6 +-
 arch/mips/sibyte/bcm1480/time.c                    |   4 +-
 arch/mips/sibyte/common/bus_watcher.c              |   2 +-
 arch/mips/sibyte/sb1250/irq.c                      |   8 +-
 arch/mips/sibyte/sb1250/setup.c                    |   1 +
 arch/mips/sibyte/sb1250/smp.c                      |   6 +-
 arch/mips/sibyte/sb1250/time.c                     |   4 +-
 arch/mips/sibyte/swarm/rtc.h                       |  15 +
 arch/mips/sibyte/swarm/rtc_m41t81.c                |   1 +
 arch/mips/sibyte/swarm/rtc_xicor1241.c             |   1 +
 arch/mips/sibyte/swarm/setup.c                     |  18 +-
 arch/mips/txx9/generic/irq_tx4938.c                |   9 +-
 arch/mips/txx9/generic/smsc_fdc37m81x.c            |   7 +-
 arch/mips/txx9/rbtx4927/setup.c                    |   2 +-
 drivers/clk/ingenic/jz4780-cgu.c                   |   4 +-
 drivers/edac/octeon_edac-pc.c                      |   4 +-
 include/linux/pci_ids.h                            |   1 +
 include/linux/platform_data/xtalk-bridge.h         |   6 +
 158 files changed, 2664 insertions(+), 567 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mips/siflower.yaml
 create mode 100644 arch/mips/boot/dts/siflower/Makefile
 create mode 100644 arch/mips/boot/dts/siflower/sf19a2890-glinet-gl-sft1200.dts
 create mode 100644 arch/mips/boot/dts/siflower/sf19a2890.dtsi
 create mode 100644 arch/mips/configs/sf19a2890_defconfig
 create mode 100644 arch/mips/include/asm/ingenic-smp.h
 create mode 100644 arch/mips/include/asm/mach-generic/read-fence.h
 create mode 100644 arch/mips/include/asm/mach-ip32/read-fence.h
 create mode 100644 arch/mips/include/asm/mach-siflower/kmalloc.h
 create mode 100644 arch/mips/include/asm/r10k-llsc.h
 create mode 100644 arch/mips/include/asm/sn/sn1/addrs.h
 create mode 100644 arch/mips/include/asm/sn/sn1/bedrock.h
 create mode 100644 arch/mips/include/asm/sn/sn1/kldir.h
 create mode 100644 arch/mips/ingenic/Makefile
 create mode 100644 arch/mips/ingenic/ingenic-smp-entry.S
 create mode 100644 arch/mips/ingenic/ingenic-smp.c
 create mode 100644 arch/mips/kernel/r10k-llsc.c
 create mode 100644 arch/mips/mm/cerr-r10k.c
 create mode 100644 arch/mips/mm/cex-r10k.S
 create mode 100644 arch/mips/sibyte/swarm/rtc.h
-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
