Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643594;
	b=r47NurfRMBRZTDYpCAwm5rsBgVDgoGKAd2f7QJST7ouUCtc86OMp3BGbR6jS/p81ZJE4
	 sKAgzB/iuoQnFxk6wpAOSgg81oK8iJ2KU5t5Ei6+KfA4WPHuP79JK5ZXloMDLo+ujJDXI
	 MyoGoYBiS46B9F4C/x0XZpOr3FOtA19TYtp8VNaMPjI021Ebmgo+vFjuHRc5vUn1V+DeE
	 cwUVMb4nmPx65H1bj+HF0IWMuR77TBGA/aI8H8sbMdCdDTCKu82J/K08nYbD5WzmRKfV9
	 Rg+KDrtSekZpjlFJSe+gU+a1DQTfMDFWITlaezNCAafcR4NdJ2se/rv8IB8f7RNsL8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mAH4yfbPApQtPr3CHo+2BtGTWno86fKOPyfCVXsBTHs=;
	b=hALFYDe2MNo4sPt+khvb93KcUdYSLVDz5YdnLJE9diDYtylafFYnl+r7ol+hCni6bIt5
	 HSBocg0+LQ7Xh6cLYE4JfXeUtiv7//4L5EOxfh8lPXryC1ecR5HTa+ucZ8jcrnfyWCST2
	 12LwOGo7O3voYljVqS5lG66fkyZHk3V1x69ABteNw7tsDWFQtdBatuXWQeCzm2rA47noM
	 pUxq8DqCoqLpz1efoy2kS3wPcvnP0+DeSBHMJl0h3TRGAgr0qoqDrSz07qHoHJbbf5e+F
	 fowDors/1lSk6o1wNb2hqiSzIxJUo2khDC/9wC0pn73JDX9IW/f4Uosz+C+XGee+Deg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqVdfudP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A16606A321;
	Mon,  7 Dec 2026 11:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqVdfudP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962EF1F00936;
	Mon,  7 Dec 2026 11:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643594;
	bh=mAH4yfbPApQtPr3CHo+2BtGTWno86fKOPyfCVXsBTHs=;
	h=From:To:Cc:Subject:Date;
	b=QqVdfudPTeBgkX54Kl10hn6uCd7Kiel8mj/RRKZdOyDsTZinXHXDiM53h0oTfL9o5
	 Q1aUTPMLgchhKP5twajFvj7dyBiZF3H7NPxpalUvYjtUSKi/AIYzZZ1WF4wTym8n2b
	 5cyMI0sn6asXZQvyB0/SSsB7EQSfOJS7GvYObYHLFkAhedKgL+jAkBK2RFedXRQoPi
	 sGpa9fsWNJSzJRw/xVI8R0s9JwcAz/h6OXsSIzK7CEwQLhCjvHNrZJuq0h0qWCoECe
	 0khlXHIWEX5kt+R4MaF6reqgCw67Qld613JC1WC3gUmuABifqWtIisjDQlQKxRQfC2
	 lzcV3SxQQ7HMQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/30] MIPS: SGI-IP27: add support for the IP35 (Bedrock hub) machines
Date: Mon,  7 Dec 2026 12:39:14 +0100
Message-ID: <cover.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the SGI machines built around the Bedrock
hub (IP35), such as Fuel and Tezro, to the IP27 platform code. Patches
1-12 of v2 are in mips-next; this version is based on it and holds the
remaining MIPS patches.

Patches 1 and 2 follow up on two of the applied patches.

Patches 3-11 teach the IP27 code the rest of the Bedrock hub: the node
id, CPU slots, memory banks, both PIs and the kernel load address.

Patches 12-17 add the PXBow crossbar and the XBridge and PIC bridges,
and pick a device's DMA address form by its mask.

Patches 18-27 take the early console UART from the PROM, add the L1
system controller and what it provides (reset and power-off, the
Ethernet address, the board part numbers, the machine type), register
the Odyssey graphics widget, take the console from the KLCONFIG header
and give each CPU its own topology package id.

Patch 28 updates ip27_defconfig to the onboard hardware of these
machines. Patches 29 and 30 drive the Fuel and Tezro front panels
through the L1; patch 30 registers the "ip35-leds" device for the LED
driver.

This version is for the MIPS tree only. The rest of v2, except
pata_sgiioc4, goes to the other trees as separate series:
- mfd: IOC4 support with its <asm/sn/ioc4.h> header, the IP34 system
  board entry and the Origin 300 IO8 serial interrupt crossing;
- serial: the IOC4 UARTs in 8250_ioc3;
- rtc: the m48t35 1968 year base;
- leds: leds-ip35;
- net: the ioc3-eth patch that takes the MAC address from a device
  property, already sent to net-next; patch 20 provides the address
  on these machines.
pata_sgiioc4 needs the IOC4 support of the mfd series, and with
Damien Le Moal's OK it goes through the MIPS tree once that is merged.
The ip27_defconfig lines for pata_sgiioc4 and leds-ip35 follow once
those drivers are merged.

A Fuel's serial console and Ethernet are IOC3 cells that only the mfd
IP34 entry creates. With this series alone a Fuel prints its kernel
messages on the early console only, and then "Warning: unable to open
an initial console". A Tezro's console is on its IOC4, which the mfd
series adds.

On a multi-node IP35 system, interrupts targeted at another node use
the node id at XIO address bit 39 (patch 17). This is untested, as I
have no such system.

On IP27 (Hub) machines:
- patch 11 moves the kernel up by 144KB, and the 144KB below it stays
  reserved and unused;
- with patch 14 a device whose DMA mask is narrower than 64 bits uses
  the 32-bit window behind a classic Bridge too, and SWIOTLB takes 64MB
  of node 0 when DRAM passes 2GB.

Tested on a Fuel, a dual-CPU Tezro and an Octane. The Fuel and the
Tezro ran the series with the mfd, ioc3-eth and LED driver patches of
the other series added:
- Fuel: boots to userspace with its serial console and Ethernet, the
  MAC address from the L1; the longest interrupts-off window at boot
  is 23 ms, against 51 ms with the L1 locking of v2; reboot, power-off
  and the reboot after a panic go through the L1.
- Tezro: both CPUs come up with the IOC4 serial console; the SCSI
  interrupt on PIC follows an affinity change to the CPU on PI1, where
  with v2 it stopped arriving; reboot from either CPU while the other
  drives the L1, and power-off.
- Octane: the QLogic SCSI and IOC3, which set 64-bit masks, map DMA
  as on mips-next; a device left at the default 32-bit mask now uses
  the 32-bit window.
ip27_defconfig builds without warnings at every patch.

Patch 7 keeps Bridge and XBridge interrupts on CPUs of PI0; the
XBridge side is untested, as I have no Origin 300.

checkpatch reports "spaces required around that ':'" in patches 3 and
10 for the GAS numeric local labels 1: and 2: in assembler macros.

Changes in v3:
- Based on mips-next with v2 1-12 applied; the patches for other
  trees are left out (see above), as are v2 49 and 53, the defconfig
  lines for pata_sgiioc4 and leds-ip35.
- New patches 1 and 2: system_is_ip35 is __ro_after_init, and a
  comment on multifunction slots in bridge_setup_slot().
- Patch 3 (was 13 and 14): the header is asm/sn/sn1/bedrock.h, with
  BEDR_ prefixes in place of _IP35 suffixes and without the unused
  window bases; hub.h includes xwidget.h for the assembler only.
- Patch 4 (was 15): system_is_ip35 is tested once, outside the loop.
- Patches 6 and 9 (were 17 and 20): the messages say what the PROM
  keeps below 64MB and why the CPU table is ready in per_cpu_init().
- Patch 7 (was 18): a hub interrupt starts on a CPU of PI0, and a
  Bridge or XBridge pin takes an affinity only to a PI0 CPU, as its
  interrupt address cannot select the PI.
- Patch 14 (was 26), retitled: narrow-mask devices behind a classic
  Bridge use the 32-bit window as well.
- Patch 16 (was 28): comment on PIC writes next to write-1-to-clear
  bits.
- Patch 17 (was 29): a PIC interrupt is addressed to the PI of its
  target CPU, and the node id sits at XIO bit 39 on a Bedrock hub.
- Patch 18 (was 32), retitled: the early console treats the UART at
  uart_base as an IOC3 one on both chips, so the series needs no IOC4
  header.
- Patches 19, 20, 24 and 29 (were 33, 34, 41 and 50): the L1 lock
  covers one request/response exchange; the Ethernet address and the
  board part numbers are read under a mutex.
- Patch 21 (was 35): the bridge driver takes the part numbers from
  its platform data, which ip27-xtalk.c fills from the L1.
- Patch 27 (was 44): the message names the effect on cache flush IPIs.
- v2: https://lore.kernel.org/r/cover.1791890466.git.kaloz@kernel.org
- v1: https://lore.kernel.org/r/cover.1790857966.git.kaloz@kernel.org

Imre Kaloz (30):
  MIPS: SGI-IP27: mark system_is_ip35 __ro_after_init
  MIPS: PCI: xtalk-bridge: comment on multifunction slots
  MIPS: SGI-IP27: decode a Bedrock hub's node id and system size
  MIPS: SGI-IP27: put a Bedrock hub's boot CPU in slot 0
  MIPS: SGI-IP27: lay out node memory in 1GB banks on Bedrock hubs
  MIPS: SGI-IP27: reserve the bottom 64MB of node 0 on Bedrock hubs
  MIPS: SGI-IP27: route interrupt masks and slices through both PIs
  MIPS: SGI-IP27: address a CPU's own PI for NMI, IPI and RT counter
  MIPS: SGI-IP27: take a CPU's node from the CPU table in per_cpu_init()
  MIPS: SGI-IP27: resolve the mapped-kernel node shift at runtime
  MIPS: SGI-IP27: load the kernel at node offset 0x40000
  MIPS: SGI-IP27: xbow_probe(): recognize KLTYPE_PBRICK_XBOW
  MIPS: ip27_defconfig: enable the IOC3 MFD, its cell drivers and tg3
  MIPS: SGI-IP27: pick the bridge DMA address form by mask
  MIPS: SGI-IP27: recognize the PXBow crossbar
  MIPS: PCI: xtalk-bridge: recognize the PIC widget's 64-bit-only
    registers
  MIPS: PCI: xtalk-bridge: match PIC's register-level differences
  MIPS: SGI-IP27: take the IP35 early console UART from uart_base
  MIPS: SGI-IP27: add L1 system controller support
  MIPS: SGI-IP27: wire the L1 into reset and the Ethernet address
  MIPS: PCI: xtalk-bridge: take the board part number from the L1
  MIPS: SGI-IP27: don't register a w1 master on an XBridge or PIC
  MIPS: SGI-IP27: report a Bedrock machine as SGI IP35
  MIPS: SGI-IP27: identify the machine by the L1 brick type
  MIPS: SGI-IP27: register the Odyssey graphics widget
  MIPS: SGI-IP27: take the console from the KLCONFIG header on IP35
  MIPS: SGI-IP27: give each CPU its own topology package id
  MIPS: ip27_defconfig: update for the onboard hardware
  MIPS: SGI-IP27: add L1 front-panel LED and display requests
  MIPS: SGI-IP27: show the OS state on the Fuel and Tezro front panels

 arch/mips/Kconfig                             |   4 +
 arch/mips/configs/ip27_defconfig              | 184 +---
 .../include/asm/mach-ip27/kernel-entry-init.h |  33 +-
 arch/mips/include/asm/pci/bridge.h            |  91 +-
 arch/mips/include/asm/sn/agent.h              |   5 +-
 arch/mips/include/asm/sn/arch.h               |   8 +
 arch/mips/include/asm/sn/intr.h               |  14 +-
 arch/mips/include/asm/sn/kldir.h              |   1 +
 arch/mips/include/asm/sn/l1.h                 |  32 +
 arch/mips/include/asm/sn/mapped_kernel.h      |   6 +-
 arch/mips/include/asm/sn/sn0/hub.h            |  37 +-
 arch/mips/include/asm/sn/sn0/hubni.h          |   3 +
 arch/mips/include/asm/sn/sn1/bedrock.h        |  37 +
 arch/mips/include/asm/sn/sn1/kldir.h          |  14 +
 arch/mips/include/asm/xtalk/xwidget.h         |   7 +
 arch/mips/pci/pci-xtalk-bridge.c              | 217 ++++-
 arch/mips/sgi-ip27/Makefile                   |   4 +-
 arch/mips/sgi-ip27/Platform                   |  11 +-
 arch/mips/sgi-ip27/ip27-berr.c                |   4 +-
 arch/mips/sgi-ip27/ip27-console.c             |   9 +-
 arch/mips/sgi-ip27/ip27-init.c                | 171 +++-
 arch/mips/sgi-ip27/ip27-irq.c                 |  44 +-
 arch/mips/sgi-ip27/ip27-l1.c                  | 857 ++++++++++++++++++
 arch/mips/sgi-ip27/ip27-memory.c              |  55 +-
 arch/mips/sgi-ip27/ip27-nmi.c                 |  38 +-
 arch/mips/sgi-ip27/ip27-reset.c               |  47 +-
 arch/mips/sgi-ip27/ip27-smp.c                 |  43 +-
 arch/mips/sgi-ip27/ip27-timer.c               |  12 +-
 arch/mips/sgi-ip27/ip27-xtalk.c               | 151 ++-
 include/linux/pci_ids.h                       |   1 +
 include/linux/platform_data/xtalk-bridge.h    |   8 +
 31 files changed, 1849 insertions(+), 299 deletions(-)
 create mode 100644 arch/mips/include/asm/sn/l1.h
 create mode 100644 arch/mips/include/asm/sn/sn1/bedrock.h
 create mode 100644 arch/mips/include/asm/sn/sn1/kldir.h
 create mode 100644 arch/mips/sgi-ip27/ip27-l1.c


base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
-- 
2.47.3

