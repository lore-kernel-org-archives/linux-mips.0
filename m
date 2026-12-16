Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436146;
	b=EiEeY3iorvf9sna43EEOcb+5neI/tL3wImvfkeBsYtQ34wcpl16Ef6EF29d278YENKii
	 rHbXJ2EovQIcgOph7zMeJw7TxgTghBTBZY8rFbPjCYvAKPWfHETDIt3PkQ0iFY/J+rQNU
	 zqJm6iQHrYQzMkmg/mTyEtMIhVahRPw1el/WsIvKvkhr+xYtBEsI//DXtf5+Ikyo5pAxv
	 mPt6NvwygkVstgKxJlaQIh5SPJ414R3thrCtCxE0ckcAfZjfMaPAu4Fv0wiQlf4ogmiBu
	 uRGbvJw9V+DPZgczpjx9pZFtKWAyya5wkqE6PhMX7wBvsjV+RoRd8PClCABuqDKvZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436146;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=nqz+BD3YSfuIvp6AItrf38KHNv1HJbiTny0FHpvkn2Y=;
	b=n5gpc2dAAQNOxEFc8Ke1udV2F8EU6f6zm4BeaPIu9QZ0lbfbtpfnMrmQbxuBrfJAUjmc
	 pGKwVSPwaSbZSNTr0f7SJwXlCBluNw3VpAsK0SJYxM+Hai5jLuHmLpdPJ6ffvjYKKvyy6
	 gmzVQ/Nd09qgLI1wRNPr7hkwY/SDQPGRo4Ot0G98UtPe3CIKM5cf/m8GUlwGo9eHMcV3p
	 K/ws8pNf7nSxZ/5nhL59p2sUgS2Hi2JWg9KZfsI1nKh6VA3jBQISXJ/UTcpLGuS16iuWm
	 6bzhX/FgrM9N9x5TogoVjZ4w1c/dzScZuKZWEbAlPQwrnb6ViO6pgzL23x1NNA7aN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kW3RL4DG;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FFE606A321;
	Wed, 16 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FFE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kW3RL4DG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 82BB74E419E2;
	Wed, 16 Dec 2026 15:49:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 435E360887;
	Wed, 16 Dec 2026 15:49:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DCD18103C1F84;
	Wed, 16 Dec 2026 16:48:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436137; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=nqz+BD3YSfuIvp6AItrf38KHNv1HJbiTny0FHpvkn2Y=;
	b=kW3RL4DGaIi0kYJkHJwon76eWEUZU5neal8iVs5+8SZLZiVkVupu0o0+dNaT43lyME4HBT
	BNVdvO1kT1mqomNZXOcOFJZFdsN/73nJmq/N7qbd+AM3oluouH8PLy+spl5kgK1QO8jqBd
	DA5E9a1UhEm8HmHndLeZ13xRH7J6ApbIkKbm3Lz7kuhsIqY+YPMG1xGb78bYrP8CrJXtXx
	+dQoSHo0v9bdozP07hUtvNWCN2xDM9slVlpNp/4uG1bFgXtdmp6qXNh6f99XMViNrWECaA
	oEQM6PnIA+cXmrTP9iOQzumlLnCxITDyR3HF9soSBYxHrLf2hSnuezaxIRiqnQ==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: [PATCH v8 0/5] irqchip: add EyeQ5 PCIe MSI controller
Date: Wed, 16 Dec 2026 16:46:23 +0100
Message-Id: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NzU7DMBAE4FepfCbIXq/XDifeAyHkX2pEE4hDR
 FXl3XHKoUbhONJ8MxdW4pRjYQ+HC5vikksehxrM3YH5ox1eY5dDzQw4kOBguniOn+rlVHJnyFo
 RVM/JIKv9jymm/H3denr+zeXLvUU/bwNb45jLPE7n69kitt5/u4voeOeRUCtITqn06MZxfs/Dv
 R9PbFte4GYrbi1Ui9bKIIkbTri3srXYWlktGKKkJfggzd5iYwW1FjcbBUjpuEDH91Y1FlRrVbU
 aJJIPgmtJe0s3C1y2lqo1KUWN2KMLsLe6tbq1ulobIzfOY++N/mvXdf0BRUo6Zx4CAAA=
X-Change-ID: 20261028-eyeq5_msi-86aa1d590684
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,

This series adds support for the MSI controller present in the
Mobileye EyeQ5 PCIe ports.

Although the driver uses the standard MSI library, the EyeQ5 hardware
has several specific features. First, each PCIe port has its own MSI
controller, which snoops the MSI write TLPs that the port receives. A
port supports a maximum of 4 MSI vectors, and the memory-region
property gives the base address of the doorbell window. In addition,
the GCSR mode selects the role: in root complex mode the driver
registers a PCI MSI parent, while in endpoint mode it registers a
platform MSI parent. The last specific point is that the driver handles
the parent GIC interrupt with a regular interrupt handler installed from
the domain init() callback, so the handler is in place before the domain
is published.

The series adds the binding document, the irqchip driver, the EyeQ5
DTS changes, and the MAINTAINERS entry. In particular, the DTS changes
add the two MSI controllers to the EyeQ5 SoC.

I tested the series on two EyeQ5 SoCs that have a PCIe link. One SoC
acted as the host and the other SoC acted as the endpoint. The
pci_endpoint_test kselftest passed the MSI-X and DOORBELL_TEST cases.
The MSI test uses one vector because the controller does not support
standard Multi-MSI. Additional tests made sure that each MSI-X vector
uses its target CPU (using affinity), and that concurrent MSI delivery
and disable_irq()/enable_irq() races do not lose or duplicate interrupts.

This eighth series fixes the remaining disable_irq()/enable_irq() race
and addresses the review of v7. See the changelog below for the details.
The setup and teardown ordering follows the documentation posted by Thomas
Gleixner in "[patch 0/5] genirq/irqdomain: Setup/teardown related updates
and documentation":
https://lore.kernel.org/r/20261211162752.390735087@kernel.org

Grégory

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
Changes in v8:
- irqchip: ack the vector unconditionally in eyeq_msi_pre_redirect() and in
  the UP ack path, so a disabled vector can no longer keep the
  level-triggered parent asserted; with the vector disabled,
  handle_edge_irq() latches IRQS_PENDING.
- irqchip: select HARDIRQS_SW_RESEND so the pending edge is replayed when
  enable_irq() unmasks a vector whose MSI was already acked. Without a
  replay mechanism (no irq_retrigger, no software resend) the edge was
  lost on the SMP disable_irq() race.
- irqchip: mask on disable through the parent chip (irq_chip_disable_parent)
  instead of relying only on IRQ_DISABLE_UNLAZY, which __free_irq() clears
  and request_irq() does not restore.
- irqchip: validate the MSI vector memory region: the doorbell base must be
  32-byte aligned and below 2^37, and the region must cover the four-vector
  window.
- irqchip: install the demultiplex handler from the domain init() callback
  and tear it down in exit(), so the handler is in place before the domain
  is published. Store the domain pointer before it can be used and clear
  it again if installing the handler fails.
- irqchip: use a regular interrupt handler instead of a chained one, so the
  core provides re-entrancy protection, interrupt storm handling and procfs
  visibility.
- irqchip: protect the vector bitmap and acknowledge path with msi->lock in
  the alloc and free callbacks, since the bitmap is also accessed from the
  ISR.
- The redirect, MSI race and disable race tests, the MSI affinity test and
  the pci_endpoint MSI/MSI-X kselftest pass with this revision.
- Link to v7: https://patch.msgid.link/20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com

Changes in v7:
- irqchip: ack the vector from the parent irq_data in irq_pre_redirect()
  before a possible redirect, so a redirected dispatch does not leave
  GCSR_IRQSTATUS set on the source CPU and storm the level-triggered
  parent GIC IRQ; the flow-handler ack is a no-op under CONFIG_SMP.
- irqchip: recheck under the controller lock that a vector is still unused
  before masking and acking it, so a vector reallocated concurrently is
  not silenced.
- irqchip: use devm_of_iomap() and remove the manual iounmap() paths.
- The missing irq_pre_redirect() (reported by Thomas Gleixner and
  Sashiko) was reproduced with a dedicated redirect test on EyeQ5
  hardware; the fixed driver passes it.
- Link to v6: https://patch.msgid.link/20261203-eyeq5_msi-v6-0-8ffe74494bd2@bootlin.com

Changes in v6:
- irqchip: address the ACK path review from Thomas Gleixner:
  - acknowledge from the irq_chip callback under desc->lock instead of
    write-one-to-clearing GCSR_IRQSTATUS in the chained handler, so a
    concurrent disable_irq() cannot clear a status bit that must stay
    latched;
  - skip the acknowledge while the vector is disabled so the hardware
    retriggers it on unmask;
  - drop the bulk acknowledge and only mask and acknowledge unmapped
    vectors under the controller lock;
  - cache GCSR_IRQMASK and dispatch from a lockless READ_ONCE() snapshot;
  - move the per-iteration declarations into the loop scope.
- irqchip: delegate the acknowledge to the parent irq_data with
  MSI_CHIP_FLAG_SET_ACK, so the callback gets the right chip_data/hwirq.
- The issue was reproduced with a dedicated MSI race test on EyeQ5
  hardware, and the same test passes with this revision.
- Link to v5: https://patch.msgid.link/20261125-eyeq5_msi-v5-0-72346cd10736@bootlin.com

Changes in v5:
- irqchip: fix the MSI loss. Mask the vector on disable_irq() with
  IRQ_DISABLE_UNLAZY so the MSI stays pending in GCSR_IRQSTATUS until
  enable_irq(). (sashiko)
- irqchip: filter GCSR_IRQSTATUS with GCSR_IRQMASK in eyeq_msi_isr()
  so a masked vector is not dispatched when a sibling fires. (sashiko)
- irqchip: clear GCSR_IRQSTATUS on vector alloc and free, so a reused
  vector does not deliver a stale MSI to its new owner.
- irqchip: program the hardware before creating the IRQ domain, so no
  vector can be allocated before the hardware is ready.
- irqchip: bound the ISR loop, so a device that keeps setting a vector
  cannot hang a CPU.
- Link to v4: https://patch.msgid.link/20261116-eyeq5_msi-v4-0-2e1233b014b0@bootlin.com

Changes in v4:
- irqchip: use a plain raw_spinlock() in the mask/unmask callbacks, which
  run with interrupts disabled.
- irqchip: use guard_chained_irq() to balance the chained handler on every
  return path.
- irqchip: simplify the domain alloc/free callbacks now that nr_irqs is
  always 1.
- irqchip: reformat the MSI flag macros and use a distinct "EYEQ-P-" prefix
  for the platform MSI parent.
- MIPS: move the EYEQ5_MSI selection into a separate MIPS patch, out of the
  irqchip driver patch.
- Link to v3: https://patch.msgid.link/20261104-eyeq5_msi-v3-0-2866f732cd38@bootlin.com

Changes in v3:
- Address review comments from sashiko.
- dt-bindings: drop the interrupt-controller, #interrupt-cells and label
  properties.
- irqchip: use handle_edge_irq() with an ack callback instead of
  handle_simple_irq(), so a vector is masked while disabled and a second
  MSI is not lost while the first is in progress. For this one, I ran
  some tests to confirm that the issue was real (it was) and that the fix
  resolves it.
- irqchip: convert to a platform driver because the node is no longer an
  interrupt controller and is no longer probed by of_irq_init().
- irqchip: stop parsing the label property and use the node full name in
  the boot message.
- MIPS: dts: update the MSI nodes according to the binding changes.
- Link to v2: https://patch.msgid.link/20261102-eyeq5_msi-v2-0-4aa3d3608064@bootlin.com

Changes in v2:
- Address review comments from Krzysztof Kozlowski, Thomas Gleixner and
  sashiko.
- dt-bindings: drop the num-vectors property (all ports have four
  vectors) and simplify the example.
- irqchip: use the fixed four-vector count, add lockdep assertions, and
  dispatch through generic_handle_demux_domain_irq() with a redirect-based
  irq_set_affinity() callback.
- irqchip: drop MSI_FLAG_MULTI_PCI_MSI (standard Multi-MSI cannot work
  with the address-based vector decoding) and MSI_FLAG_NO_AFFINITY; add
  MSI_FLAG_PCI_MSI_MASK_PARENT.
- irqchip: keep vectors masked during allocation, mask all vectors and
  clear pending status before installing the chained handler, and reject
  of_irq_get() returning 0.
- MIPS: dts: drop the num-vectors property from both MSI nodes.
- Reformat the driver for the 100-column limit.
- Link to v1: https://patch.msgid.link/20261028-eyeq5_msi-v1-0-c464752fb55f@bootlin.com

To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
To: Benoît Monin <benoit.monin@bootlin.com>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Théo Lebrun <theo.lebrun@bootlin.com>
To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Gregory CLEMENT (5):
      dt-bindings: interrupt-controller: add Mobileye EyeQ5 PCIe MSI controller
      irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI controller driver
      MIPS: eyeq: select the EyeQ5 MSI controller
      MIPS: dts: eyeq5: add MSI controllers
      MAINTAINERS: add EyeQ5 MSI controller entry

 .../interrupt-controller/mobileye,eyeq5-msi.yaml   |  76 +++
 MAINTAINERS                                        |   2 +
 arch/mips/Kconfig                                  |   1 +
 arch/mips/boot/dts/mobileye/eyeq5.dtsi             |  22 +
 drivers/irqchip/Kconfig                            |   6 +
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-eyeq5-msi.c                    | 510 +++++++++++++++++++++
 7 files changed, 618 insertions(+)
---
base-commit: 08b814ca0a6945b8effc1a0d64999d562f24c923
change-id: 20261028-eyeq5_msi-86aa1d590684

Best regards,
--  
Grégory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

