Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658359;
	b=v2eYCvSuLtkioXU4+vFrCH9EA7dbmU+xzBXbWPJCyAdJAkVKozKaRu3HjkdNf71E2beS
	 JCqmYjHz3/KsQKiJ2DgrwTciBWGagfOs4+ESMGT6YKeQicVaiC+MzMsDhbquyAatBh8tI
	 0MLQenw3sZGMzbxPFlPCPdAMycOL1GCxiGkppDMUHfVC7e8E1XapJZl8Vi0GNg25iLbJd
	 Br80o15klSOeGNMBFeEEfrmXdf28OU7sdTrut30IGtURAkmhBYt7dr3V+x+4Ht92fhE2n
	 FJm3MclZkn5IF965QK6r8dJdUnop0obgDnKWKpwtUQpTCvELWNRL3TWEvrdfHF1wSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658359;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=1rmiIsASkJXrL/zDBl10pKly3FWbvD6IXOfF/4ouvuM=;
	b=4t0j+h2I+Z0Vus0p5vfQhKtAVDfPy00UCj9v66j+FzmKfKmEiysFhQMynCmaGvIluYeF
	 0kfNl+i/QC30OyaWrPZ78N5SJqHmSLK7uGNpgTcpKQtH6NPeADsfwcQrEwhLL7kzHX704
	 2BpTwDq659FQKWs/BJCtL1ONqjIUalrDq2wQuD5ieLu2ZVBkp/OlIBx57jjiPVK9xM/or
	 9GIovC8ak0bze2A+PGXtQodHPvnJLhTfOJlXVNw+0dZKtlzLO1DFjrqM92WhuoTnZcqdz
	 OxBYL+kp7Mo09JmGnEkKexMN4RYGx3K307t9ECGyzLBca5SfkO57IEx3xutLT2NI/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkZtcVZ7;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09708606A688;
	Mon,  7 Dec 2026 15:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09708606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkZtcVZ7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B3CF01A19C2;
	Mon,  7 Dec 2026 15:45:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F5F6602E2;
	Mon,  7 Dec 2026 15:45:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2115511EA15EB;
	Mon, 07 Dec 2026 16:45:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796658356; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1rmiIsASkJXrL/zDBl10pKly3FWbvD6IXOfF/4ouvuM=;
	b=YkZtcVZ7LOX5fIHr18qnW6wYupJngh1fjLxEo/CAkUFJHeo8ANrmgU1fvWHzKeBUguDd9L
	FNVBTbklczNFt73p641WwxquSjtnmzkPT3c6sggEx7iTRgjT+zDmpUAdbprFTjCEOqGQ4G
	vg094SxFLcrsaoqKTwhzm31ZTfN1aA2UTi29szA2HCOrhw4V8tjUyW38aJrnLswbVvSuR0
	ns3vx0VmARhlqheNkxkgkOVI+amUkfvvaxZANsTn0GsxwdzzQh/1KhsT1Ola4iEPz/LeAI
	VFUzhP1lueFNc6WpzzWWRN25ZQE0VF2kyRRiNoOOIMlLjgoYnLa6qjgvQh6lMA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Mon, 07 Dec 2026 16:45:07 +0100
Subject: [PATCH v7 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
In-Reply-To: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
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

Each EyeQ5 PCIe port has its own MSI controller. The controller snoops the
MSI write TLPs that the port receives. It raises an interrupt when a write
targets the doorbell window. A port supports a maximum of 4 MSI vectors.

The driver supports two roles, selected by the GCSR mode. In root complex
mode, it registers a PCI MSI parent. In endpoint mode, it registers a
platform MSI parent. The driver chains the snooper domain to one GIC
interrupt.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 drivers/irqchip/Kconfig         |   5 +
 drivers/irqchip/Makefile        |   1 +
 drivers/irqchip/irq-eyeq5-msi.c | 503 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 509 insertions(+)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 90daedb7554ae..5d5a2e31d5eab 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -827,6 +827,11 @@ config APPLE_AIC
 	  Support for the Apple Interrupt Controller found on Apple Silicon SoCs,
 	  such as the M1.
 
+config EYEQ5_MSI
+	bool
+	select IRQ_DOMAIN
+	select IRQ_MSI_LIB
+
 config MCHP_EIC
 	bool "Microchip External Interrupt Controller"
 	depends on ARCH_AT91 || COMPILE_TEST
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e2..4b96194e70b72 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -132,6 +132,7 @@ obj-$(CONFIG_MACH_REALTEK_RTL)		+= irq-realtek-rtl.o
 obj-$(CONFIG_WPCM450_AIC)		+= irq-wpcm450-aic.o
 obj-$(CONFIG_IRQ_IDT3243X)		+= irq-idt3243x.o
 obj-$(CONFIG_APPLE_AIC)			+= irq-apple-aic.o
+obj-$(CONFIG_EYEQ5_MSI)			+= irq-eyeq5-msi.o
 obj-$(CONFIG_MCHP_EIC)			+= irq-mchp-eic.o
 obj-$(CONFIG_SOPHGO_SG2042_MSI)		+= irq-sg2042-msi.o
 obj-$(CONFIG_SUNPLUS_SP7021_INTC)	+= irq-sp7021-intc.o
diff --git a/drivers/irqchip/irq-eyeq5-msi.c b/drivers/irqchip/irq-eyeq5-msi.c
new file mode 100644
index 0000000000000..6d9c824524402
--- /dev/null
+++ b/drivers/irqchip/irq-eyeq5-msi.c
@@ -0,0 +1,503 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Mobileye EyeQ5 MSI interrupt controller
+ *
+ * Copyright Mobileye (2026)
+ */
+
+#define pr_fmt(fmt) "eyeq5-msi: " fmt
+
+#include <linux/bitfield.h>
+#include <linux/bitmap.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqchip/irq-msi-lib.h>
+#include <linux/irqdomain.h>
+#include <linux/msi.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+/*
+ * The snooper decodes the vector number from TLP address bits [4:3], so a
+ * port can serve at most 4 vectors.
+ */
+#define EYEQ_MSI_MAX_VECTORS		4
+
+/*
+ * Vector n is raised by a write to the doorbell base + n * 8.
+ */
+#define EYEQ_MSI_VECTOR_STRIDE		8
+
+/*
+ * Maximum number of loops in the ISR: each vector may be handled twice, then
+ * we stop. A device that keeps setting a vector that is still active must not
+ * hold the CPU in the ISR. The level-triggered parent IRQ calls the handler
+ * again for any status bits still pending.
+ */
+#define EYEQ_MSI_MAX_DRAIN		(EYEQ_MSI_MAX_VECTORS * 2)
+
+#define GCSR_CONFIG			0x00
+#define GCSR_CONFIG_RC			BIT(0)
+
+#define GCSR_IRQSTATUS			0x0a
+#define GCSR_IRQSTATUS_MASK		GENMASK(15, 12)
+
+#define GCSR_IRQMASK			0x0c
+#define GCSR_IRQMASK_MASK		GENMASK(15, 12)
+
+#define MSI_BASE_LO			0x00
+#define MSI_BASE_HI			0x02
+
+#define MSI_CTRL			0x04
+#define MSI_CTRL_EN_OVERRIDE		BIT(15)
+#define MSI_CTRL_BAR_MATCH_MODE		BIT(10)
+#define MSI_CTRL_BAR_COMPARE		GENMASK(9, 7)
+
+#define VECTOR_ADDR_LO			GENMASK_ULL(20, 5)
+#define VECTOR_ADDR_HI			GENMASK_ULL(36, 21)
+
+struct eyeq_msi {
+	raw_spinlock_t			lock;
+	struct irq_domain		*msi_domain;
+	DECLARE_BITMAP(used, EYEQ_MSI_MAX_VECTORS);
+
+	void __iomem			*gcsr_base;
+	void __iomem			*msi_base;
+
+	phys_addr_t			vector_phys;
+
+	u16				mask_cache;
+
+	int				irq;
+};
+
+static void __eyeq_msi_mask_irq(struct eyeq_msi *msi, unsigned int bit)
+{
+	u16 value;
+
+	lockdep_assert_held(&msi->lock);
+
+	value = READ_ONCE(msi->mask_cache);
+	value &= ~FIELD_PREP(GCSR_IRQMASK_MASK, BIT(bit));
+	WRITE_ONCE(msi->mask_cache, value);
+	writew(value, msi->gcsr_base + GCSR_IRQMASK);
+}
+
+static void __eyeq_msi_unmask_irq(struct eyeq_msi *msi, unsigned int bit)
+{
+	u16 value;
+
+	lockdep_assert_held(&msi->lock);
+
+	value = READ_ONCE(msi->mask_cache);
+	value |= FIELD_PREP(GCSR_IRQMASK_MASK, BIT(bit));
+	WRITE_ONCE(msi->mask_cache, value);
+	writew(value, msi->gcsr_base + GCSR_IRQMASK);
+}
+
+static void __eyeq_msi_ack_irq(struct eyeq_msi *msi, unsigned int bit)
+{
+	/* Write-one-to-clear the status bit. */
+	writew(FIELD_PREP(GCSR_IRQSTATUS_MASK, BIT(bit)),
+	       msi->gcsr_base + GCSR_IRQSTATUS);
+}
+
+static void eyeq_msi_mask_irq(struct irq_data *data)
+{
+	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
+
+	guard(raw_spinlock)(&msi->lock);
+	__eyeq_msi_mask_irq(msi, data->hwirq);
+}
+
+static void eyeq_msi_unmask_irq(struct irq_data *data)
+{
+	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
+
+	guard(raw_spinlock)(&msi->lock);
+	__eyeq_msi_unmask_irq(msi, data->hwirq);
+}
+
+static void eyeq_msi_compose_msg(struct irq_data *data, struct msi_msg *msg)
+{
+	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
+	phys_addr_t address;
+
+	memset(msg, 0, sizeof(*msg));
+
+	address = msi->vector_phys + data->hwirq * EYEQ_MSI_VECTOR_STRIDE;
+
+	msg->address_lo = lower_32_bits(address);
+	msg->address_hi = upper_32_bits(address);
+	msg->data = data->hwirq;
+}
+
+#ifdef CONFIG_SMP
+/*
+ * The status is acked in eyeq_msi_pre_redirect() before a deferred flow
+ * handler runs, so the flow-handler ack is a no-op.
+ */
+static void eyeq_msi_ack_irq(struct irq_data *data) { }
+
+/*
+ * Runs with desc->lock held on every dispatch, before the flow handler may
+ * be deferred to another CPU. Ack the status so the level parent deasserts.
+ * A disabled vector is already masked by IRQ_DISABLE_UNLAZY; keep its status
+ * latched so unmask retriggers it.
+ */
+static void eyeq_msi_pre_redirect(struct irq_data *data)
+{
+	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
+
+	if (irqd_irq_disabled(data))
+		return;
+
+	__eyeq_msi_ack_irq(msi, data->hwirq);
+}
+#else
+/*
+ * Runs under desc->lock, which serializes with irq_disable(). Leave the
+ * status bit latched while disabled so unmask retriggers it.
+ */
+static void eyeq_msi_ack_irq(struct irq_data *data)
+{
+	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
+
+	if (irqd_irq_disabled(data))
+		return;
+
+	__eyeq_msi_ack_irq(msi, data->hwirq);
+}
+#endif
+
+static struct irq_chip eyeq_msi_irq_chip = {
+	.name			= "EyeQ5-MSI",
+	.irq_mask		= eyeq_msi_mask_irq,
+	.irq_unmask		= eyeq_msi_unmask_irq,
+	.irq_ack		= eyeq_msi_ack_irq,
+	.irq_compose_msi_msg	= eyeq_msi_compose_msg,
+#ifdef CONFIG_SMP
+	.irq_set_affinity	= irq_chip_redirect_set_affinity,
+	.irq_pre_redirect	= eyeq_msi_pre_redirect,
+#endif
+};
+
+static void eyeq_msi_isr(struct irq_desc *desc)
+{
+	struct irq_chip *parent_chip = irq_desc_get_chip(desc);
+	struct eyeq_msi *msi = irq_desc_get_handler_data(desc);
+	void __iomem *status_reg = msi->gcsr_base + GCSR_IRQSTATUS;
+
+	guard_chained_irq(parent_chip, desc);
+
+	for (int i = 0; i < EYEQ_MSI_MAX_DRAIN; i++) {
+		unsigned long mask, pending;
+		unsigned int bit;
+
+		pending = FIELD_GET(GCSR_IRQSTATUS_MASK, readw(status_reg));
+		if (!pending)
+			break;
+
+		/*
+		 * Masked vectors stay latched so that unmask re-asserts the
+		 * parent interrupt.
+		 */
+		mask = FIELD_GET(GCSR_IRQMASK_MASK, READ_ONCE(msi->mask_cache));
+		pending &= mask;
+		if (!pending)
+			break;
+
+		for_each_set_bit(bit, &pending, EYEQ_MSI_MAX_VECTORS) {
+			if (generic_handle_demux_domain_irq(msi->msi_domain, bit))
+				continue;
+
+			/*
+			 * Unmapped vector: mask and ack it, unless it was
+			 * reallocated in the meantime.
+			 */
+			guard(raw_spinlock)(&msi->lock);
+			if (test_bit(bit, msi->used))
+				continue;
+			__eyeq_msi_mask_irq(msi, bit);
+			__eyeq_msi_ack_irq(msi, bit);
+		}
+	}
+}
+
+static int eyeq_msi_domain_alloc(struct irq_domain *domain, unsigned int virq,
+				 unsigned int nr_irqs, void *args)
+{
+	struct eyeq_msi *msi = domain->host_data;
+	unsigned long bit;
+
+	if (WARN_ON_ONCE(nr_irqs != 1))
+		return -EINVAL;
+
+	scoped_guard(raw_spinlock_irqsave, &msi->lock) {
+		bit = find_first_zero_bit(msi->used, EYEQ_MSI_MAX_VECTORS);
+		if (bit >= EYEQ_MSI_MAX_VECTORS)
+			return -ENOSPC;
+
+		set_bit(bit, msi->used);
+
+		/*
+		 * Drop a stale latch left by a previous owner so the new
+		 * owner does not receive a spurious MSI on unmask.
+		 */
+		__eyeq_msi_ack_irq(msi, bit);
+	}
+
+	irq_domain_set_info(domain, virq, bit, &eyeq_msi_irq_chip, msi,
+			    handle_edge_irq, NULL, NULL);
+
+	/* Mask on the first disabled edge; the state-aware ack keeps it latched. */
+	irq_set_status_flags(virq, IRQ_DISABLE_UNLAZY);
+
+	return 0;
+}
+
+static void eyeq_msi_domain_free(struct irq_domain *domain, unsigned int virq,
+				 unsigned int nr_irqs)
+{
+	struct irq_data *data = irq_domain_get_irq_data(domain, virq);
+	irq_hw_number_t hwirq;
+	struct eyeq_msi *msi;
+
+	if (WARN_ON_ONCE(nr_irqs != 1))
+		return;
+
+	if (WARN_ON_ONCE(!data))
+		return;
+
+	msi = irq_data_get_irq_chip_data(data);
+	hwirq = data->hwirq;
+
+	guard(raw_spinlock_irqsave)(&msi->lock);
+
+	if (!test_and_clear_bit(hwirq, msi->used)) {
+		pr_warn("attempt to free unused hwirq %lu\n", (unsigned long)hwirq);
+		return;
+	}
+
+	__eyeq_msi_mask_irq(msi, hwirq);
+	__eyeq_msi_ack_irq(msi, hwirq);
+}
+
+/*
+ * The same callbacks serve the PCI MSI parent (root complex mode) and the
+ * platform MSI parent (endpoint mode).
+ */
+static const struct irq_domain_ops eyeq_msi_domain_ops = {
+	.alloc	= eyeq_msi_domain_alloc,
+	.free	= eyeq_msi_domain_free,
+	.select	= msi_lib_irq_domain_select,
+};
+
+#define EYEQ_MSI_FLAGS_REQUIRED		(MSI_FLAG_USE_DEF_DOM_OPS |	\
+					 MSI_FLAG_USE_DEF_CHIP_OPS |	\
+					 MSI_FLAG_PCI_MSI_MASK_PARENT)
+
+#define EYEQ_MSI_FLAGS_SUPPORTED		(MSI_FLAG_PCI_MSIX |		\
+					 MSI_GENERIC_FLAGS_MASK)
+
+static bool eyeq_msi_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
+				       struct irq_domain *real_parent,
+				       struct msi_domain_info *info)
+{
+	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
+		return false;
+
+#ifdef CONFIG_SMP
+	/*
+	 * Ack in the parent irq_data before a redirect, and make the device
+	 * chip ack a no-op so it is not acked twice.
+	 */
+	info->chip->irq_ack = eyeq_msi_ack_irq;
+	info->chip->irq_pre_redirect = irq_chip_pre_redirect_parent;
+#endif
+
+	return true;
+}
+
+static const struct msi_parent_ops eyeq_msi_parent_ops = {
+	.required_flags		= EYEQ_MSI_FLAGS_REQUIRED,
+	.supported_flags	= EYEQ_MSI_FLAGS_SUPPORTED,
+	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
+	.bus_select_token	= DOMAIN_BUS_NEXUS,
+	.bus_select_mask	= MATCH_PCI_MSI,
+	.prefix			= "EYEQ-",
+	.init_dev_msi_info	= eyeq_msi_init_dev_msi_info,
+};
+
+/*
+ * In endpoint mode the snooper is a platform MSI controller: the host writes
+ * the doorbell and the snooper raises a local interrupt. Expose it as a
+ * platform MSI parent so endpoint functions can allocate doorbells.
+ */
+static const struct msi_parent_ops eyeq_msi_platform_parent_ops = {
+	.required_flags		= EYEQ_MSI_FLAGS_REQUIRED,
+	.supported_flags	= EYEQ_MSI_FLAGS_SUPPORTED,
+	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
+	.bus_select_token	= DOMAIN_BUS_NEXUS,
+	.bus_select_mask	= MATCH_PLATFORM_MSI,
+	.prefix			= "EYEQ-P-",
+	.init_dev_msi_info	= eyeq_msi_init_dev_msi_info,
+};
+
+static int eyeq_msi_create_domain(struct eyeq_msi *msi, struct device_node *node, bool is_rc)
+{
+	const struct msi_parent_ops *parent_ops = is_rc ?
+		&eyeq_msi_parent_ops : &eyeq_msi_platform_parent_ops;
+	struct irq_domain_info info = {
+		.fwnode		= of_fwnode_handle(node),
+		.ops		= &eyeq_msi_domain_ops,
+		.host_data	= msi,
+		.size		= EYEQ_MSI_MAX_VECTORS,
+		/*
+		 * The composed doorbell address does not depend on affinity,
+		 * as required by platform MSI doorbell consumers.
+		 */
+		.domain_flags	= is_rc ? 0 : IRQ_DOMAIN_FLAG_MSI_IMMUTABLE,
+	};
+
+	msi->msi_domain = msi_create_parent_irq_domain(&info, parent_ops);
+	if (!msi->msi_domain)
+		return -ENOMEM;
+
+	return 0;
+}
+
+static int eyeq_msi_parse_vector_region(struct eyeq_msi *msi, struct device_node *node)
+{
+	struct device_node *memory_node;
+	struct resource resource;
+	int ret;
+
+	memory_node = of_parse_phandle(node, "memory-region", 0);
+	if (!memory_node) {
+		pr_err("missing memory-region property\n");
+		return -EINVAL;
+	}
+
+	ret = of_address_to_resource(memory_node, 0, &resource);
+	of_node_put(memory_node);
+
+	if (ret) {
+		pr_err("failed to parse MSI vector memory region: %d\n", ret);
+		return ret;
+	}
+
+	msi->vector_phys = resource.start;
+
+	return 0;
+}
+
+static void eyeq_msi_program_hardware(struct eyeq_msi *msi, bool is_rc)
+{
+	u16 control, value;
+	u32 match_bar;
+
+	guard(raw_spinlock_irqsave)(&msi->lock);
+	value = readw(msi->gcsr_base + GCSR_IRQMASK);
+	value &= ~GCSR_IRQMASK_MASK;
+	WRITE_ONCE(msi->mask_cache, value);
+	writew(value, msi->gcsr_base + GCSR_IRQMASK);
+	writew(GCSR_IRQSTATUS_MASK, msi->gcsr_base + GCSR_IRQSTATUS);
+
+	/*
+	 * The register holds address bits 5..36.
+	 */
+	writew(FIELD_GET(VECTOR_ADDR_LO, msi->vector_phys), msi->msi_base + MSI_BASE_LO);
+
+	writew(FIELD_GET(VECTOR_ADDR_HI, msi->vector_phys), msi->msi_base + MSI_BASE_HI);
+
+	/*
+	 * RC mode uses BAR 2 as the no-translation BAR, endpoint mode uses
+	 * BAR 3 as the MSI BAR.
+	 */
+	match_bar = is_rc ? 2 : 3;
+
+	/*
+	 * MSI_ADDR_MASK is left to zero: the vector region only differs from
+	 * its base on address bits [4:3], which hardware excludes from the
+	 * comparison since they hold the vector number.
+	 */
+	control = MSI_CTRL_EN_OVERRIDE | MSI_CTRL_BAR_MATCH_MODE |
+		FIELD_PREP(MSI_CTRL_BAR_COMPARE, match_bar);
+
+	writew(control, msi->msi_base + MSI_CTRL);
+}
+
+static int eyeq_msi_probe(struct platform_device *pdev, struct device_node *parent)
+{
+	struct device_node *node = pdev->dev.of_node;
+	struct eyeq_msi *msi;
+	bool is_rc;
+	int ret;
+
+	msi = devm_kzalloc(&pdev->dev, sizeof(*msi), GFP_KERNEL);
+	if (!msi)
+		return -ENOMEM;
+
+	raw_spin_lock_init(&msi->lock);
+	bitmap_zero(msi->used, EYEQ_MSI_MAX_VECTORS);
+	msi->irq = -1;
+
+	msi->gcsr_base = devm_of_iomap(&pdev->dev, node, 0, NULL);
+	if (IS_ERR(msi->gcsr_base)) {
+		pr_err("failed to map GCSR registers\n");
+		return PTR_ERR(msi->gcsr_base);
+	}
+
+	msi->msi_base = devm_of_iomap(&pdev->dev, node, 1, NULL);
+	if (IS_ERR(msi->msi_base)) {
+		pr_err("failed to map MSI registers\n");
+		return PTR_ERR(msi->msi_base);
+	}
+
+	ret = eyeq_msi_parse_vector_region(msi, node);
+	if (ret)
+		return ret;
+
+	msi->irq = of_irq_get(node, 0);
+	if (msi->irq <= 0) {
+		ret = msi->irq ?: -EINVAL;
+		pr_err("failed to obtain parent IRQ: %d\n", ret);
+		return ret;
+	}
+
+	is_rc = FIELD_GET(GCSR_CONFIG_RC, readw(msi->gcsr_base + GCSR_CONFIG));
+
+	eyeq_msi_program_hardware(msi, is_rc);
+
+	ret = eyeq_msi_create_domain(msi, node, is_rc);
+	if (ret) {
+		pr_err("failed to create IRQ domain: %d\n", ret);
+		goto err_dispose_irq;
+	}
+
+	/*
+	 * Install the chained handler only once the domain and hardware are
+	 * ready, otherwise an interrupt could arrive unhandled.
+	 */
+	irq_set_chained_handler_and_data(msi->irq, eyeq_msi_isr, msi);
+
+	pr_info("%s: initialized in %s mode with %u vectors, parent IRQ %d\n",
+		of_node_full_name(node), is_rc ? "root-complex" : "endpoint",
+		EYEQ_MSI_MAX_VECTORS, msi->irq);
+
+	return 0;
+
+err_dispose_irq:
+	irq_dispose_mapping(msi->irq);
+	return ret;
+}
+
+IRQCHIP_PLATFORM_DRIVER_BEGIN(eyeq5_msi)
+IRQCHIP_MATCH("mobileye,eyeq5-msi", eyeq_msi_probe)
+IRQCHIP_PLATFORM_DRIVER_END(eyeq5_msi)

-- 
2.53.0

