Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643625;
	b=EqeZTL8PjRLRPxjyhBRZ504pWhU/dNa8jJAZysD/g66iX1dbFM205EA98UlBiofVhgLG
	 UuF9X4EJwHZMin86m7BL8lSp9RONjSXLWbB8dAA4GENidYOjqcQ+UPAwz4zPn5AM7glvA
	 a6bDEl4M05ATanpevW2mon9G4Cm/n88iJVWCPXN6Syb4DAEYAAsquME+VMW0Q1Wxa2YR7
	 P9n9/v7x1IKH8jmE8uU7f8EvNWN4tKVU1wWhPYcjyLlKcRWAyCQbZiUnq6HW976TAR4zE
	 7zJzgpt/D3htVPKe5jDMlJeY7E4+JAKahdsFUrKKz0r3prQxiWBBhUB5ncs4mTErZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yb9CZyTtnHI5kRYFDNtu8KOrLoe2w4X2PaSxC5Dw5LM=;
	b=Z27Fh2hqxndmDPZJTAkhvMN/U+gdfUzbCNSau1BVXuDi1WWsE5qyk8eu/iDDBpJv7qtZ
	 TLDPRxaj92wPTiXdQ3PFlQVMzh8hk8+qYJGAaRnqcbheuQz7/yZ4xr3L2ECy3BHMCr6Ib
	 X9hbTUwBHpjuP7pZptd0+3jzSu+BXCpnXA45avsZY6PFHpfa6CHotUsLS8SDMeUlVIcfr
	 0VMSSifZSjZMzBJPEkEtw2nk7vfnxORPEVXHVZehsplJoo8CXNk+oU/SDkw9sKCP1WSug
	 JwwIWo+kifJum2MegsUbjI/DuEsrDC9WuXopcpr3i9wYS6jc6UJCMMC0d3K5846I3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDMViMM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FE3606A334;
	Mon,  7 Dec 2026 11:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDMViMM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0241F00A3F;
	Mon,  7 Dec 2026 11:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643624;
	bh=Yb9CZyTtnHI5kRYFDNtu8KOrLoe2w4X2PaSxC5Dw5LM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CDMViMM08plib4vU43CG75+4BexbyJ2yd8pfIrBfVkFQzz6IvG4uItcPIrl69nm5i
	 pf3BgoWcy4xPzjSy+j+Lzb+g/A6nBLKQ6TUvkIoDTOPY/6NLe9lLa13+yfWgnpMMQX
	 /FerqN4z4UHJxUm88zN7vIawnGsDwz2Yg+SpQDfA3HuhE1SfU4Xu9g+c/nVKR6mkW4
	 MsUiZNF+SXqIHtgndP/r5BZn9YsmZCisDYR/LvbzPvBnR51A8JPlaRdyDvwmtYPuvK
	 0Rz/95T86rupUS9KKnWkGFlGHsKxPmHZ40a+4QCA2eiNMo4DuyuwBZh9IgyInNm49Q
	 FuGFP+OpebzBw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 17/30] MIPS: PCI: xtalk-bridge: match PIC's register-level differences
Date: Mon,  7 Dec 2026 12:39:31 +0100
Message-ID: <3f890ff8483ccaec3d64b9846e0e1482f0ac784e.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

PIC's config space puts the ASIC at device 0 and the slots at 1-4, its
write-request RAM needs clearing, and b_int_addr[] takes a full XIO
address, which can carry the target CPU's interrupt offset. Handle each,
and clear PIC's NO_SNOOP and RELAX_ORDER bits.

A Bedrock hub takes the target node id at XIO address bit 39, a Hub at
38, so the platform data names the bit.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/pci/bridge.h         | 12 ++++
 arch/mips/pci/pci-xtalk-bridge.c           | 78 +++++++++++++++++-----
 arch/mips/sgi-ip27/ip27-xtalk.c            |  2 +
 include/linux/platform_data/xtalk-bridge.h |  2 +
 4 files changed, 77 insertions(+), 17 deletions(-)

diff --git a/arch/mips/include/asm/pci/bridge.h b/arch/mips/include/asm/pci/bridge.h
index 8738a766d6a1..7f31d8a85a29 100644
--- a/arch/mips/include/asm/pci/bridge.h
+++ b/arch/mips/include/asm/pci/bridge.h
@@ -372,6 +372,12 @@ struct bridge_err_cmdword {
 
 #define BRIDGE_ATE_RAM		0x00010000	/* Internal Addr Xlat Ram */
 
+/* PIC Write Request RAM: three 256-entry, 64-bit arrays. */
+#define PIC_WR_REQ_BUFSIZE	256
+#define PIC_WR_REQ_LOWER	0x00018000
+#define PIC_WR_REQ_UPPER	0x00018800
+#define PIC_WR_REQ_PARITY	0x00019000
+
 #define BRIDGE_TYPE0_CFG_DEV0	0x00020000	/* Type 0 Cfg, Device 0 */
 #define BRIDGE_TYPE0_CFG_SLOT_OFF	0x00001000	/* Type 0 Cfg Slot Offset (1..7) */
 #define BRIDGE_TYPE0_CFG_FUNC_OFF	0x00000100	/* Type 0 Cfg Func Offset (1..7) */
@@ -389,6 +395,7 @@ struct bridge_err_cmdword {
 /* Byte offset macros for Bridge device IO spaces */
 
 #define BRIDGE_DEV_CNT		8	/* Up to 8 devices per bridge */
+#define PIC_NSLOTS		4	/* PIC: 4 devices per bus */
 #define BRIDGE_DEVIO0		0x00200000	/* Device IO 0 Addr */
 #define BRIDGE_DEVIO1		0x00400000	/* Device IO 1 Addr */
 #define BRIDGE_DEVIO2		0x00600000	/* Device IO 2 Addr */
@@ -461,6 +468,10 @@ struct bridge_err_cmdword {
 #define BRIDGE_CTRL_WIDGET_ID(n)	((n) << 0)
 #define BRIDGE_CTRL_WIDGET_ID_MASK	(BRIDGE_CTRL_WIDGET_ID(0xf))
 
+/* PIC-only widget control bits, upper 32 bits of the register. */
+#define PIC_CTRL_NO_SNOOP		(0x1ull << 62)
+#define PIC_CTRL_RELAX_ORDER		(0x1ull << 61)
+
 /* Bridge Response buffer Error Upper Register bit fields definition */
 #define BRIDGE_RESP_ERRUPPR_DEVNUM_SHFT (20)
 #define BRIDGE_RESP_ERRUPPR_DEVNUM_MASK (0x7 << BRIDGE_RESP_ERRUPPR_DEVNUM_SHFT)
@@ -825,6 +836,7 @@ struct bridge_controller {
 	unsigned long		baddr;
 	unsigned long		intr_addr;
 	unsigned long		(*cpu_intr_offset)(int cpu);
+	unsigned int		intr_nasid_shift;
 	struct irq_domain	*domain;
 	unsigned int		pci_int[8][2];
 	unsigned int		int_mapping[8][2];
diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index b0be8858849a..3db0952788b5 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -176,7 +176,7 @@ static int ioc3_cfg_wr(void *addr, int where, int size, u32 value)
 
 static int bridge_nslots(struct bridge_controller *bc)
 {
-	return BRIDGE_DEV_CNT;
+	return bc->is_pic ? PIC_NSLOTS : BRIDGE_DEV_CNT;
 }
 
 static void bridge_disable_swapping(struct pci_dev *dev)
@@ -214,6 +214,8 @@ static int pci_conf0_read_config(struct pci_bus *bus, unsigned int devfn,
 	struct bridge_controller *bc = BRIDGE_CONTROLLER(bus);
 	struct bridge_regs *bridge = bc->base;
 	int slot = PCI_SLOT(devfn);
+	/* PIC config-space device 0 is the PIC ASIC; devices start at 1. */
+	int cfgslot = bc->is_pic ? slot + 1 : slot;
 	int fn = PCI_FUNC(devfn);
 	void *addr;
 	u32 cf;
@@ -226,7 +228,7 @@ static int pci_conf0_read_config(struct pci_bus *bus, unsigned int devfn,
 	if (slot >= bridge_nslots(bc))
 		return PCIBIOS_DEVICE_NOT_FOUND;
 
-	addr = &bridge->b_type0_cfg_dev[slot].f[fn].c[PCI_VENDOR_ID];
+	addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].c[PCI_VENDOR_ID];
 	if (get_dbe(cf, (u32 *)addr))
 		return PCIBIOS_DEVICE_NOT_FOUND;
 
@@ -235,12 +237,12 @@ static int pci_conf0_read_config(struct pci_bus *bus, unsigned int devfn,
 	 * generic PCI code a chance to look at it for real ...
 	 */
 	if (cf == (PCI_VENDOR_ID_SGI | (PCI_DEVICE_ID_SGI_IOC3 << 16))) {
-		addr = &bridge->b_type0_cfg_dev[slot].f[fn].l[where >> 2];
+		addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].l[where >> 2];
 		return ioc3_cfg_rd(addr, where, size, value,
 				   bc->ioc3_sid[slot]);
 	}
 
-	addr = &bridge->b_type0_cfg_dev[slot].f[fn].c[where ^ (4 - size)];
+	addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].c[where ^ (4 - size)];
 
 	if (size == 1)
 		res = get_dbe(*value, (u8 *)addr);
@@ -306,6 +308,8 @@ static int pci_conf0_write_config(struct pci_bus *bus, unsigned int devfn,
 	struct bridge_controller *bc = BRIDGE_CONTROLLER(bus);
 	struct bridge_regs *bridge = bc->base;
 	int slot = PCI_SLOT(devfn);
+	/* See the matching comment in pci_conf0_read_config(). */
+	int cfgslot = bc->is_pic ? slot + 1 : slot;
 	int fn = PCI_FUNC(devfn);
 	void *addr;
 	u32 cf;
@@ -314,7 +318,7 @@ static int pci_conf0_write_config(struct pci_bus *bus, unsigned int devfn,
 	if (slot >= bridge_nslots(bc))
 		return PCIBIOS_DEVICE_NOT_FOUND;
 
-	addr = &bridge->b_type0_cfg_dev[slot].f[fn].c[PCI_VENDOR_ID];
+	addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].c[PCI_VENDOR_ID];
 	if (get_dbe(cf, (u32 *)addr))
 		return PCIBIOS_DEVICE_NOT_FOUND;
 
@@ -323,11 +327,11 @@ static int pci_conf0_write_config(struct pci_bus *bus, unsigned int devfn,
 	 * generic PCI code a chance to look at it for real ...
 	 */
 	if (cf == (PCI_VENDOR_ID_SGI | (PCI_DEVICE_ID_SGI_IOC3 << 16))) {
-		addr = &bridge->b_type0_cfg_dev[slot].f[fn].l[where >> 2];
+		addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].l[where >> 2];
 		return ioc3_cfg_wr(addr, where, size, value);
 	}
 
-	addr = &bridge->b_type0_cfg_dev[slot].f[fn].c[where ^ (4 - size)];
+	addr = &bridge->b_type0_cfg_dev[cfgslot].f[fn].c[where ^ (4 - size)];
 
 	if (size == 1)
 		res = put_dbe(value, (u8 *)addr);
@@ -405,8 +409,32 @@ static struct pci_ops bridge_pci_ops = {
 struct bridge_irq_chip_data {
 	struct bridge_controller *bc;
 	nasid_t nasid;
+	unsigned long intr_offset;
 };
 
+/*
+ * PIC takes the full 48-bit XIO address here, source in bits 55:48, so
+ * it reaches a CPU at any offset from intr_addr.
+ */
+static void bridge_set_int_addr(struct bridge_irq_chip_data *data, int pin,
+				int bit)
+{
+	struct bridge_controller *bc = data->bc;
+	u64 node = (u64)data->nasid << bc->intr_nasid_shift;
+
+	if (bc->is_pic) {
+		void *addr = &bc->base->b_int_addr[pin];
+		u64 xio = (bc->intr_addr + node + data->intr_offset) &
+			  ((1ULL << 48) - 1);
+
+		__raw_writeq(((u64)bit << 48) | xio, addr);
+	} else {
+		bridge_write(bc, b_int_addr[pin].addr,
+			     (((bc->intr_addr >> 30) & 0x30000) |
+			      bit | (node >> 30)));
+	}
+}
+
 static int bridge_set_affinity(struct irq_data *d, const struct cpumask *mask,
 			       bool force)
 {
@@ -417,12 +445,12 @@ static int bridge_set_affinity(struct irq_data *d, const struct cpumask *mask,
 	int ret, cpu;
 
 	/*
-	 * b_int_addr[] holds XIO address bits 47:38 only, the rest comes from
-	 * the b_wid_int registers shared by all pins, so a pin can only reach
-	 * the CPUs at no offset from intr_addr.
+	 * Outside PIC, b_int_addr[] holds XIO address bits 47:38 only, the
+	 * rest comes from the b_wid_int registers shared by all pins, so a pin
+	 * can only reach the CPUs at no offset from intr_addr.
 	 */
 	for_each_cpu_and(cpu, mask, cpu_online_mask)
-		if (!data->bc->cpu_intr_offset(cpu))
+		if (data->bc->is_pic || !data->bc->cpu_intr_offset(cpu))
 			break;
 	if (cpu >= nr_cpu_ids)
 		return -EINVAL;
@@ -430,9 +458,8 @@ static int bridge_set_affinity(struct irq_data *d, const struct cpumask *mask,
 	ret = irq_chip_set_affinity_parent(d, cpumask_of(cpu), force);
 	if (ret >= 0) {
 		data->nasid = cpu_to_node(cpu);
-		bridge_write(data->bc, b_int_addr[pin].addr,
-			     (((data->bc->intr_addr >> 30) & 0x30000) |
-			      bit | (data->nasid << 8)));
+		data->intr_offset = data->bc->cpu_intr_offset(cpu);
+		bridge_set_int_addr(data, pin, bit);
 		bridge_read(data->bc, b_wid_tflush);
 	}
 	return ret;
@@ -496,9 +523,7 @@ static int bridge_domain_activate(struct irq_domain *domain,
 	int pin = irqd->hwirq;
 	u32 device;
 
-	bridge_write(bc, b_int_addr[pin].addr,
-		     (((bc->intr_addr >> 30) & 0x30000) |
-		      bit | (data->nasid << 8)));
+	bridge_set_int_addr(data, pin, bit);
 	bridge_set(bc, b_int_enable, (1 << pin));
 	bridge_set(bc, b_int_enable, 0x7ffffe00); /* more stuff in int_enable */
 
@@ -1030,6 +1055,7 @@ static int bridge_probe(struct platform_device *pdev)
 	bc->base = (struct bridge_regs *)bd->bridge_addr;
 	bc->intr_addr = bd->intr_addr;
 	bc->cpu_intr_offset = bd->cpu_intr_offset;
+	bc->intr_nasid_shift = bd->intr_nasid_shift;
 	bc->is_xbridge = bd->is_xbridge;
 	bc->is_pic = bd->is_pic;
 	if (bc->is_pic) {
@@ -1060,6 +1086,24 @@ static int bridge_probe(struct platform_device *pdev)
 	bridge_set(bc, b_wid_control, BRIDGE_CTRL_PAGE_SIZE);
 #endif
 
+	if (bc->is_pic) {
+		unsigned long ctrl = (unsigned long)&bc->base->b_wid_control;
+		void *ctrl64 = (void *)(ctrl & ~7UL);
+		int i;
+
+		/* Keep DMA snooped and ordered. */
+		__raw_writeq(__raw_readq(ctrl64) &
+			     ~(PIC_CTRL_NO_SNOOP | PIC_CTRL_RELAX_ORDER),
+			     ctrl64);
+
+		/* Clear so a stale entry can't trip a parity error. */
+		for (i = 0; i < PIC_WR_REQ_BUFSIZE * 8; i += 8) {
+			__raw_writeq(0, (u8 *)bc->base + PIC_WR_REQ_LOWER + i);
+			__raw_writeq(0, (u8 *)bc->base + PIC_WR_REQ_UPPER + i);
+			__raw_writeq(0, (u8 *)bc->base + PIC_WR_REQ_PARITY + i);
+		}
+	}
+
 	/*
 	 * Hmm...  IRIX sets additional bits in the address which
 	 * are documented as reserved in the bridge docs.
diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index eb9fbc88c6e8..672308a08aef 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -100,6 +100,8 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 			  (type == XTALK_PIC_BUS1 ? PIC_BUS1_OFFSET : 0);
 	bd->intr_addr	= BIT_ULL(47) + 0x01800000 + PI_INT_PEND_MOD;
 	bd->cpu_intr_offset = ip27_cpu_intr_offset;
+	/* A Bedrock hub takes the target node id at XIO bit 39, a Hub at 38. */
+	bd->intr_nasid_shift = system_is_ip35 ? 39 : 38;
 	bd->nasid	= nasid;
 	bd->masterwid	= masterwid;
 	bd->is_xbridge	= type == XTALK_XBRIDGE;
diff --git a/include/linux/platform_data/xtalk-bridge.h b/include/linux/platform_data/xtalk-bridge.h
index 1d0a19721bce..185e11be0cc3 100644
--- a/include/linux/platform_data/xtalk-bridge.h
+++ b/include/linux/platform_data/xtalk-bridge.h
@@ -15,6 +15,8 @@ struct xtalk_bridge_platform_data {
 	unsigned long intr_addr;
 	/* added to intr_addr to interrupt a given CPU */
 	unsigned long (*cpu_intr_offset)(int cpu);
+	/* XIO address bit of the target nasid */
+	unsigned int intr_nasid_shift;
 	unsigned long mem_offset;
 	unsigned long io_offset;
 	nasid_t	nasid;
-- 
2.47.3

