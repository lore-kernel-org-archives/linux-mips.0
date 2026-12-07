Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643607;
	b=xw9HfRIapJjSmva4jmAl0czw5kQoSTwi2vtG+YQxnhH65Wsq/Sw5H1czh0L+0e+jY4k5
	 SFah2KqB7zKVfleYsodifjivKXTTuc8vys938E4T9VcMNApj+NhkcfyCZdDB3JbwBXiIa
	 UScAjQn0aDu4+mgmvfTLyCcdBlT1cZJJ5vqxOEvOdk49bygbUK00AolIDLuVyahjc7Hb9
	 w0MEvbITxI4QK3uq99IBj2vk3eFxzBqY/0t7ff/pv7uelKASNgZvpDD5J5hS4NsA6bDm6
	 +zLPtNbNslQ985FS8mmf4ENF6iXEEkeSHbzmcExhPNvwOMvHlWiIn4MuLimojFryUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MMfSjSn75WZwCu/8jLvZXeJ2cfrUBFl1JNlrnpo/epc=;
	b=oQ7ooiPUrZqJSHinRfs86Ye7Qn0NIuD5dcYJzAJ1ZeUUTBtkNTOhsF49nqax58NdZnzJ
	 1my51e+uPTkSXOtIas4qItVPLnhjXWy6ljIoXMNcG/ZeAMVvcbRFe9Xfkn3Mmb6rHM22x
	 xFNSqv/omYXD9HqZAeth1InncZ3EfCSxZ3AZGNawOOeGg7InMQ4DiXpStEMmcBmrzZcX5
	 IRulo6cI2/IvjK1fe+yaJMZsKm9e8eBOTRmvwkxMV2enM5Bz0kNuVKVmBaJrqxiOZmyJL
	 emj6s4Z287Hm3BS83JK7eZ8ZVcvZHUum9DEJI7AvgKCrrlvXt6QuqTXi2u0j7o55NCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITovxmVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AE3606A686;
	Mon,  7 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITovxmVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AC21F00AC8;
	Mon,  7 Dec 2026 11:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643606;
	bh=MMfSjSn75WZwCu/8jLvZXeJ2cfrUBFl1JNlrnpo/epc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ITovxmVx8miZ5eGkfAPpaKAdeYf8mDF7iW3hcwxNJ/sWJ0y13PH8kRxX4rEUj839O
	 2HcSAq9fyJG1Ss29q9EBljOZURKJRHC2/8MeLL3UoMJLRAUq1aNBO/NLXMuVqgLp0L
	 6+xICI+iYuZuc8gB+bfUPb1zffRoNyWO0BMfnfKqCM2aSCrko65QpqlgZJb00ikzPP
	 +XnvxCDrSwE6PojRcCWpkvEmxgyAZIZw4sAaSgiQt+PIpjArqkLlj0T4zWQTeRTU+d
	 qCcd2dSlBUw7M8zAJxOpyBGuPT1TS83GF01QMU7JvnxVF0qKmgJ5FzBNJd8ARzBHIp
	 GG2BxzwHSb+Hg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 07/30] MIPS: SGI-IP27: route interrupt masks and slices through both PIs
Date: Mon,  7 Dec 2026 12:39:21 +0100
Message-ID: <a26aec53c9918246e662e340a528e67e9063915b.1796598827.git.kaloz@kernel.org>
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

cputoslice() and PI_CPU_NUM return a physid, 0-3 across a Bedrock hub's
two PIs, where a Hub has a plain A/B bit. Add helpers splitting it into
A/B slot and PI block, and give every remote access the slice's PI
block. Local accesses already reach the running CPU's own PI.

A Bridge pin cannot choose the PI, so tell the bridge driver each CPU's
interrupt address offset and keep such pins on PI0.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/pci/bridge.h         |  1 +
 arch/mips/include/asm/sn/arch.h            |  8 ++++
 arch/mips/include/asm/sn/intr.h            | 10 +++--
 arch/mips/pci/pci-xtalk-bridge.c           | 15 +++++++-
 arch/mips/sgi-ip27/ip27-berr.c             |  4 +-
 arch/mips/sgi-ip27/ip27-irq.c              | 44 ++++++++++++++++------
 arch/mips/sgi-ip27/ip27-smp.c              | 16 ++++----
 arch/mips/sgi-ip27/ip27-timer.c            |  4 +-
 arch/mips/sgi-ip27/ip27-xtalk.c            |  7 ++++
 include/linux/platform_data/xtalk-bridge.h |  2 +
 10 files changed, 82 insertions(+), 29 deletions(-)

diff --git a/arch/mips/include/asm/pci/bridge.h b/arch/mips/include/asm/pci/bridge.h
index eaeafccd82c7..02c348d34867 100644
--- a/arch/mips/include/asm/pci/bridge.h
+++ b/arch/mips/include/asm/pci/bridge.h
@@ -805,6 +805,7 @@ struct bridge_controller {
 	struct bridge_regs	*base;
 	unsigned long		baddr;
 	unsigned long		intr_addr;
+	unsigned long		(*cpu_intr_offset)(int cpu);
 	struct irq_domain	*domain;
 	unsigned int		pci_int[8][2];
 	unsigned int		int_mapping[8][2];
diff --git a/arch/mips/include/asm/sn/arch.h b/arch/mips/include/asm/sn/arch.h
index 9a9682543e89..602219f98b04 100644
--- a/arch/mips/include/asm/sn/arch.h
+++ b/arch/mips/include/asm/sn/arch.h
@@ -18,7 +18,15 @@
 #endif
 
 #define cputonasid(cpu)		(sn_cpu_info[(cpu)].p_nasid)
+/*
+ * The slice is the CPU's physid: on a Bedrock hub 0-3 across two PI blocks,
+ * bit 0 selecting a PI's A/B register slot and bit 1 the PI block.
+ */
 #define cputoslice(cpu)		(sn_cpu_info[(cpu)].p_slice)
+#define slicetoab(slice)	((slice) & 1)
+#define slicetosubnode(slice)	(((slice) >> 1) & 1)
+#define cputoab(cpu)		slicetoab(cputoslice(cpu))
+#define cputosubnode(cpu)	slicetosubnode(cputoslice(cpu))
 
 #define INVALID_NASID		(nasid_t)-1
 #define INVALID_PNODEID		(pnodeid_t)-1
diff --git a/arch/mips/include/asm/sn/intr.h b/arch/mips/include/asm/sn/intr.h
index 3d6954d370dc..90b613f68623 100644
--- a/arch/mips/include/asm/sn/intr.h
+++ b/arch/mips/include/asm/sn/intr.h
@@ -29,13 +29,15 @@ do {								\
 	LOCAL_HUB_L(PI_INT_PEND0);				\
 } while (0);
 
-#define REMOTE_HUB_CLR_INTR(hub, level)				\
+/* An interrupt is pending in the PI block of the CPU it is routed to. */
+#define REMOTE_HUB_PI_CLR_INTR(hub, sn, level)			\
 do {								\
 	nasid_t	 __hub = (hub);					\
+	int __sn = (sn);					\
 								\
-	REMOTE_HUB_S(__hub, PI_INT_PEND_MOD, (level));		\
-	REMOTE_HUB_L(__hub, PI_INT_PEND0);			\
-} while (0);
+	REMOTE_HUB_PI_S(__hub, __sn, PI_INT_PEND_MOD, (level));	\
+	REMOTE_HUB_PI_L(__hub, __sn, PI_INT_PEND0);		\
+} while (0)
 
 /*
  * Hard-coded interrupt levels:
diff --git a/arch/mips/pci/pci-xtalk-bridge.c b/arch/mips/pci/pci-xtalk-bridge.c
index 2107c0f2e19b..5ad4ae659d0d 100644
--- a/arch/mips/pci/pci-xtalk-bridge.c
+++ b/arch/mips/pci/pci-xtalk-bridge.c
@@ -332,9 +332,19 @@ static int bridge_set_affinity(struct irq_data *d, const struct cpumask *mask,
 	int pin = d->hwirq;
 	int ret, cpu;
 
-	ret = irq_chip_set_affinity_parent(d, mask, force);
+	/*
+	 * b_int_addr[] holds XIO address bits 47:38 only, the rest comes from
+	 * the b_wid_int registers shared by all pins, so a pin can only reach
+	 * the CPUs at no offset from intr_addr.
+	 */
+	for_each_cpu_and(cpu, mask, cpu_online_mask)
+		if (!data->bc->cpu_intr_offset(cpu))
+			break;
+	if (cpu >= nr_cpu_ids)
+		return -EINVAL;
+
+	ret = irq_chip_set_affinity_parent(d, cpumask_of(cpu), force);
 	if (ret >= 0) {
-		cpu = cpumask_first_and(mask, cpu_online_mask);
 		data->nasid = cpu_to_node(cpu);
 		bridge_write(data->bc, b_int_addr[pin].addr,
 			     (((data->bc->intr_addr >> 30) & 0x30000) |
@@ -935,6 +945,7 @@ static int bridge_probe(struct platform_device *pdev)
 	bc->baddr = (u64)bd->masterwid << 60 | PCI64_ATTR_BAR;
 	bc->base = (struct bridge_regs *)bd->bridge_addr;
 	bc->intr_addr = bd->intr_addr;
+	bc->cpu_intr_offset = bd->cpu_intr_offset;
 
 	/*
 	 * Clear all pending interrupts.
diff --git a/arch/mips/sgi-ip27/ip27-berr.c b/arch/mips/sgi-ip27/ip27-berr.c
index 9eb497cb5d52..b176856aa77c 100644
--- a/arch/mips/sgi-ip27/ip27-berr.c
+++ b/arch/mips/sgi-ip27/ip27-berr.c
@@ -63,7 +63,7 @@ static int ip27_be_handler(struct pt_regs *regs, int is_fixup)
 {
 	unsigned long errst0, errst1;
 	int data = regs->cp0_cause & 4;
-	int cpu = LOCAL_HUB_L(PI_CPU_NUM);
+	int cpu = slicetoab(LOCAL_HUB_L(PI_CPU_NUM));
 
 	if (is_fixup)
 		return MIPS_BE_FIXUP;
@@ -84,7 +84,7 @@ static int ip27_be_handler(struct pt_regs *regs, int is_fixup)
 void __init ip27_be_init(void)
 {
 	/* XXX Initialize all the Hub & Bridge error handling here.  */
-	int cpu = LOCAL_HUB_L(PI_CPU_NUM);
+	int cpu = slicetoab(LOCAL_HUB_L(PI_CPU_NUM));
 	int cpuoff = cpu << 8;
 
 	mips_set_be_handler(ip27_be_handler);
diff --git a/arch/mips/sgi-ip27/ip27-irq.c b/arch/mips/sgi-ip27/ip27-irq.c
index 7e5aa04c6695..3a6a4aa07455 100644
--- a/arch/mips/sgi-ip27/ip27-irq.c
+++ b/arch/mips/sgi-ip27/ip27-irq.c
@@ -72,7 +72,7 @@ static void disable_hub_irq(struct irq_data *d)
 static void setup_hub_mask(struct hub_irq_data *hd, const struct cpumask *mask)
 {
 	nasid_t nasid;
-	int cpu;
+	int cpu, sn;
 
 	cpu = cpumask_first_and(mask, cpu_online_mask);
 	if (cpu >= nr_cpu_ids)
@@ -80,12 +80,13 @@ static void setup_hub_mask(struct hub_irq_data *hd, const struct cpumask *mask)
 
 	nasid = cpu_to_node(cpu);
 	hd->cpu = cpu;
-	if (!cputoslice(cpu)) {
-		hd->irq_mask[0] = REMOTE_HUB_PTR(nasid, PI_INT_MASK0_A);
-		hd->irq_mask[1] = REMOTE_HUB_PTR(nasid, PI_INT_MASK1_A);
+	sn = cputosubnode(cpu);
+	if (!cputoab(cpu)) {
+		hd->irq_mask[0] = REMOTE_HUB_PI_PTR(nasid, sn, PI_INT_MASK0_A);
+		hd->irq_mask[1] = REMOTE_HUB_PI_PTR(nasid, sn, PI_INT_MASK1_A);
 	} else {
-		hd->irq_mask[0] = REMOTE_HUB_PTR(nasid, PI_INT_MASK0_B);
-		hd->irq_mask[1] = REMOTE_HUB_PTR(nasid, PI_INT_MASK1_B);
+		hd->irq_mask[0] = REMOTE_HUB_PI_PTR(nasid, sn, PI_INT_MASK0_B);
+		hd->irq_mask[1] = REMOTE_HUB_PI_PTR(nasid, sn, PI_INT_MASK1_B);
 	}
 }
 
@@ -117,6 +118,16 @@ static struct irq_chip hub_irq_type = {
 	.irq_set_affinity = set_affinity_hub_irq,
 };
 
+static int hub_pi0_cpu(const struct cpumask *mask)
+{
+	int cpu;
+
+	for_each_cpu_and(cpu, mask, cpu_online_mask)
+		if (!cputosubnode(cpu))
+			return cpu;
+	return -1;
+}
+
 static int hub_domain_alloc(struct irq_domain *domain, unsigned int virq,
 			    unsigned int nr_irqs, void *arg)
 {
@@ -124,11 +135,22 @@ static int hub_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	struct hub_irq_data *hd;
 	struct hub_data *hub;
 	struct irq_desc *desc;
-	int swlevel;
+	int swlevel, cpu;
 
 	if (nr_irqs > 1 || !info)
 		return -EINVAL;
 
+	/*
+	 * Use a CPU connected to the nearest hub, and one on PI0, which a
+	 * bridge's interrupt address names until an affinity change.
+	 */
+	hub = hub_data(info->nasid);
+	cpu = hub_pi0_cpu(&hub->h_cpus);
+	if (cpu < 0)
+		cpu = hub_pi0_cpu(cpu_online_mask);
+	if (cpu < 0)
+		return -ENODEV;
+
 	hd = kzalloc_obj(*hd);
 	if (!hd)
 		return -ENOMEM;
@@ -141,13 +163,11 @@ static int hub_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	irq_domain_set_info(domain, virq, swlevel, &hub_irq_type, hd,
 			    handle_level_irq, NULL, NULL);
 
-	/* use CPU connected to nearest hub */
-	hub = hub_data(info->nasid);
-	setup_hub_mask(hd, &hub->h_cpus);
+	setup_hub_mask(hd, cpumask_of(cpu));
 	info->nasid = cpu_to_node(hd->cpu);
 
 	/* Make sure it's not already pending when we connect it. */
-	REMOTE_HUB_CLR_INTR(info->nasid, swlevel);
+	REMOTE_HUB_PI_CLR_INTR(info->nasid, cputosubnode(hd->cpu), swlevel);
 
 	desc = irq_to_desc(virq);
 	desc->irq_common_data.node = info->nasid;
@@ -253,7 +273,7 @@ void install_ipi(void)
 {
 	int cpu = smp_processor_id();
 	unsigned long *mask = per_cpu(irq_enable_mask, cpu);
-	int slice = LOCAL_HUB_L(PI_CPU_NUM);
+	int slice = slicetoab(LOCAL_HUB_L(PI_CPU_NUM));
 	int resched, call;
 
 	resched = CPU_RESCHED_A_IRQ + slice;
diff --git a/arch/mips/sgi-ip27/ip27-smp.c b/arch/mips/sgi-ip27/ip27-smp.c
index 0b2a842ef6a6..127c49495f9b 100644
--- a/arch/mips/sgi-ip27/ip27-smp.c
+++ b/arch/mips/sgi-ip27/ip27-smp.c
@@ -98,15 +98,17 @@ void cpu_node_probe(void)
 
 static __init void intr_clear_all(nasid_t nasid)
 {
-	int i;
+	int i, sn, pis = system_is_ip35 ? 2 : 1;
 
-	REMOTE_HUB_S(nasid, PI_INT_MASK0_A, 0);
-	REMOTE_HUB_S(nasid, PI_INT_MASK0_B, 0);
-	REMOTE_HUB_S(nasid, PI_INT_MASK1_A, 0);
-	REMOTE_HUB_S(nasid, PI_INT_MASK1_B, 0);
+	for (sn = 0; sn < pis; sn++) {
+		REMOTE_HUB_PI_S(nasid, sn, PI_INT_MASK0_A, 0);
+		REMOTE_HUB_PI_S(nasid, sn, PI_INT_MASK0_B, 0);
+		REMOTE_HUB_PI_S(nasid, sn, PI_INT_MASK1_A, 0);
+		REMOTE_HUB_PI_S(nasid, sn, PI_INT_MASK1_B, 0);
 
-	for (i = 0; i < 128; i++)
-		REMOTE_HUB_CLR_INTR(nasid, i);
+		for (i = 0; i < 128; i++)
+			REMOTE_HUB_PI_CLR_INTR(nasid, sn, i);
+	}
 }
 
 static void ip27_send_ipi_single(int destid, unsigned int action)
diff --git a/arch/mips/sgi-ip27/ip27-timer.c b/arch/mips/sgi-ip27/ip27-timer.c
index 5f4da05cb2c9..aee14a7aad8a 100644
--- a/arch/mips/sgi-ip27/ip27-timer.c
+++ b/arch/mips/sgi-ip27/ip27-timer.c
@@ -30,7 +30,7 @@
 static int rt_next_event(unsigned long delta, struct clock_event_device *evt)
 {
 	unsigned int cpu = smp_processor_id();
-	int slice = cputoslice(cpu);
+	int slice = cputoab(cpu);
 	unsigned long cnt;
 
 	cnt = LOCAL_HUB_L(PI_RT_COUNT);
@@ -47,7 +47,7 @@ static irqreturn_t hub_rt_counter_handler(int irq, void *dev_id)
 {
 	unsigned int cpu = smp_processor_id();
 	struct clock_event_device *cd = &per_cpu(hub_rt_clockevent, cpu);
-	int slice = cputoslice(cpu);
+	int slice = cputoab(cpu);
 
 	/*
 	 * Ack
diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 10834880c261..5519eeb3f339 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -23,6 +23,12 @@
 #define XXBOW_WIDGET_PART_NUM	0xd000	/* Xbow in Xbridge */
 #define BASE_XBOW_PORT		8     /* Lowest external port */
 
+/* A CPU takes interrupts through INT_PEND_MOD in its own PI block. */
+static unsigned long ip27_cpu_intr_offset(int cpu)
+{
+	return cputosubnode(cpu) ? HUBPI_OFFSET : 0;
+}
+
 static void bridge_platform_create(nasid_t nasid, int widget, int masterwid)
 {
 	struct xtalk_bridge_platform_data *bd;
@@ -83,6 +89,7 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid)
 
 	bd->bridge_addr = RAW_NODE_SWIN_BASE(nasid, widget);
 	bd->intr_addr	= BIT_ULL(47) + 0x01800000 + PI_INT_PEND_MOD;
+	bd->cpu_intr_offset = ip27_cpu_intr_offset;
 	bd->nasid	= nasid;
 	bd->masterwid	= masterwid;
 
diff --git a/include/linux/platform_data/xtalk-bridge.h b/include/linux/platform_data/xtalk-bridge.h
index 51e5001f2c05..b01333e4a745 100644
--- a/include/linux/platform_data/xtalk-bridge.h
+++ b/include/linux/platform_data/xtalk-bridge.h
@@ -13,6 +13,8 @@ struct xtalk_bridge_platform_data {
 	struct resource io;
 	unsigned long bridge_addr;
 	unsigned long intr_addr;
+	/* added to intr_addr to interrupt a given CPU */
+	unsigned long (*cpu_intr_offset)(int cpu);
 	unsigned long mem_offset;
 	unsigned long io_offset;
 	nasid_t	nasid;
-- 
2.47.3

