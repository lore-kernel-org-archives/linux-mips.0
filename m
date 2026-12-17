Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494358;
	b=EZk66+E+kjwm6rP4Pi6yhH1HgSM0YNSAJ7guJ2ZrNhcBaKaqcDuqByt4BTyxVz2W0i1f
	 md1GxVpoHp+kLfMECVcjwY6gHAw/kV90kLBKLYVENdhb7DQMHKjMRHBXnXmqLxPtMlQYs
	 EHZMa7UkoGWlHpJTS89FPpPM4TWuu7iAA42oPNq8r3ousYANEOI+t0VO2qrsP0GkfRO3h
	 P4fNty/IXlWJCQZr2tSSP5eE94+UyJkra6OsTgmES+BFPIFvjcQPLp1PgwYcWWbWf8T3D
	 +xdy8ww8xcr5wTLlUkzrlGQqe8l4bRBT2otPmKYdDuJzm49z6WnDkQ9yrpUqb1tZ00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
	b=qhjbzdGjETZyNroo/ftdStHlxFJPGW9pp10fjgHnwSTGACX6k5ytit8KMfeyg7iEL1SS
	 21wcPT1aA3PaAt1aYvu5Focetm9n05ByXQBAZzulb7yUqiqs2Gjs0Mf2SZxgj0vWEkzVw
	 ZP32EH5jtuAn5mlyMa7xJM+58QEEJnAy0aL8XU9kTRVQm71Rq04R1FRJQq/bcDX/lizTR
	 ARPDCa5kMXGiZV++1KWBuQ3kgKOQrQf0mIE8BltN706ziTYjNR/6cRsLS74yR+/f1u5YO
	 3noiriI88sw2juOps5FiwQDU+8lkdPXea7G8/ZuqN94E7lTPa0+GBwBDpLBir1IPTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zwc/+jXv";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276F1606A32D
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 07:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zwc/+jXv
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo297992f8f.3
        for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 23:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494356; x=1798099156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
        b=Zwc/+jXvf72JZ6aT5JqkVi8cgRW/RLUd7U9yh6UNMEtqRUoPjbk/+XMMZGEUkkXzcJ
         JBh6XnnJqgl2C+WI+f8ep5KFa4n3IA0PGY/eXGpqslHVp8nG1Wcb+IZ6yncWrG5gI3Eb
         YBMjDXymnlf20fuVKlZGvQjwI1zl5e08Dw8RhIazuGQ7QTYeXOQTm2u1ovuPVY1ndg98
         BiEQKDU9hOKfH47ppVMaktk+Jz2r0G3F1BD1Na7kJVkJ+P2+JjrDdMwrQuExdJLVw0yk
         hkn7hHVYKP+IdOvuyvssm+OMfKX7eGgqr7bIlfH/FF2FuHCTD+1okVDiTEEQ2j3fFuaA
         2WYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494356; x=1798099156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
        b=lCPd4k4c+j8r3AwtyEvkAOm4j66Hr9pfAz9VdTJBpzdNi8YNwtM2piPMGZDzyKBM/J
         ow9ooEAIvmYvmyt4d7KFQsvvLq8K5IqDwbxRRbmyVrNRkz9qzoTdCbyIQr0LD4h70yg+
         fwSHnAtj4+M6TK8XpcHpeSyzj0Yw2ubDgPqMQYF7qXyn+MouoALhu4FMzntOeS304jUX
         YybUUbdz4+i5298U7H9SzdXA5smYmAd/eXcJpgWg3OD3Zo5Almp6xNykE7fhNhLxKfZv
         LtBCo0/mOhC2nH7CHSC0pByxKBMhIw4CUykz+gpQVs7TkOsKHIdCkKh5KFLPo0fraVM/
         ZxdQ==
X-Forwarded-Encrypted: i=1; AL+hErF/K9Wmg2EOYUkX7LplEj1/YlqAI2Yq+UKbTYacm8ElT4y8Z9OE4dLCmPWcjTWohgkd5S2vBL8+6/MO@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCqGZmIPwfOPtYVf89s8V0SdzROnI1a2srYzjrzZAlfgwp3cb
	vA0MRAWX9sez5S6ChrO5D6qRD8nP3RNvUHTOx9J68Bm+dxv3YxRXeyex
X-Gm-Gg: AZFdTZdmeXExsxUPCIft3XeSE7OpeJBtbCrKHQO68FsSuoancJyK3L/8n9KrX445MxH
	E2GUbyzzKqBC1M+SG6asPjXi6dXf16bd9cpt6eRw34VS4IWYX5/7/XxADiZtFzrIeCduBnkNleL
	N0lPwW28WwY1l+BmRobowO/VrHGI9OlMqCn1vbyxsI+gU70o5rCSmRXgHZpGWEKfvlNR8EHOwYZ
	2Oydn4vXzx50tMUSOG57LUo+Z2K5vCMow/fnGRSvX5DsuKznGyzG8cHD3r9UFQladWy7xakzRb1
	dfINcEUpxg2+FqXsS9hd9OiXRRXOUE+Q41KnL6UnEY8TiwwNqhRFU96yolvb66Bb2qdhm7TczXA
	iwxVlia248cCqA0+WLU3sPWLcSFZnoizoKgjVJOsEzh0mYLZZQ/5CyBMxjznXIa3i9CyXFIVrfo
	MBsqyNZnqYVPElW9jm9J0q1Oa8fee0Ai7D/yZR17gHc0FeTbW+069FFRjdygM5P2EZH9ectqfoM
	Q4thA1M1JctEPPpg2UJ7fV1bJT+aDAg4VMp65piCLd/JQoPAjlUcgL6I7kI780oIEIQnxPIXx5F
	okgVd5FEFP5lVlKxv0KMwEfMi3KIw3id2ZXigywPpDjBETI9/L7KyG2uD/z0M4s=
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4ec1efbf6e7mr1995918f8f.51.1797494356048;
        Wed, 16 Dec 2026 23:59:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm11590756f8f.7.2026.12.16.23.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:59:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: tglx@kernel.org
Cc: tsbogend@alpha.franken.de,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	radu@rendec.net,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	paulburton@kernel.org,
	paul@crapouillou.net,
	maz@kernel.org,
	linux-mips@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v5] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
Date: Thu, 17 Dec 2026 15:59:09 +0800
Message-ID: <20261217075909.392373-1-shanshanzhang711@gmail.com>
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

The TCU irq_chip callbacks call regmap_write() with gc->lock held.
This nests the spinlock_t of the syscon regmap inside a raw spinlock,
which violates the rules checked by CONFIG_PROVE_RAW_LOCK_NESTING.

The cascade handler only reads the interrupt flags and mask. The
callbacks set or clear individual bits by writing to separate set
and clear registers. None of these accesses needs a read-modify-write
on a register shared with other TCU drivers.

Use the generic irqchip MMIO helpers for these accesses and leave
the shared regmap to the other TCU drivers. The mask callback now
does the same as irq_gc_mask_disable_reg(), so use it directly.

I found this by static analysis and have no runtime trace.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Hi Thomas and Sebastian,

Sorry for the delay. I missed the guard_chained_irq() conversion
when I prepared v4. Thanks for pointing this out.

Changes in v5:
- Rebase on tip irq/drivers and keep guard_chained_irq().
- Move the declaration of base below that of tcu.
- Explain the lock nesting and how I found it.

Changes in v4:
- Use irq_gc_mask_disable_reg(), drop the MFD_SYSCON selection and
  update the TCU documentation.
- Clarify the cascade handler's locking context.

Changes in v3:
- Correct the subject prefix and capitalization.

Changes in v2:
- Access the IRQ registers directly instead of publishing another
  regmap for the shared TCU node.

Previous version:
https://lore.kernel.org/all/20261211020457.496198-1-shanshanzhang711@gmail.com/

 Documentation/arch/mips/ingenic-tcu.rst |  6 ++-
 drivers/irqchip/Kconfig                 |  1 -
 drivers/irqchip/irq-ingenic-tcu.c       | 54 +++++++++----------------
 3 files changed, 23 insertions(+), 38 deletions(-)

diff --git a/Documentation/arch/mips/ingenic-tcu.rst b/Documentation/arch/mips/ingenic-tcu.rst
index 2ce4cb1314dc..22fe0663290f 100644
--- a/Documentation/arch/mips/ingenic-tcu.rst
+++ b/Documentation/arch/mips/ingenic-tcu.rst
@@ -64,8 +64,10 @@ watchdog     drivers/watchdog/jz4740_wdt.c
 ===========  =====
 
 Because various functionalities of the TCU that belong to different drivers
-and frameworks can be controlled from the same registers, all of these
-drivers access their registers through the same regmap.
+and frameworks can be controlled from the same registers, most of these
+drivers access their registers through the same regmap. The interrupt
+controller maps the registers directly to avoid taking the regmap lock
+while holding the generic IRQ chip's raw spinlock.
 
 For more information regarding the devicetree bindings of the TCU drivers,
 have a look at Documentation/devicetree/bindings/timer/ingenic,tcu.yaml.
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 639c4c26d194..e798815fd56b 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -433,7 +433,6 @@ config INGENIC_TCU_IRQ
 	bool "Ingenic JZ47xx TCU interrupt controller"
 	default MACH_INGENIC
 	depends on MIPS || COMPILE_TEST
-	select MFD_SYSCON
 	select GENERIC_IRQ_CHIP
 	help
 	  Support for interrupts in the Timer/Counter Unit (TCU) of the Ingenic
diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index 0cd0c74e2fc2..4a0db2cf2823 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -9,12 +9,10 @@
 #include <linux/irqchip.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
-#include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
-#include <linux/regmap.h>
 
 struct ingenic_tcu {
-	struct regmap *map;
 	struct clk *clk;
 	struct irq_domain *domain;
 	unsigned int nb_parent_irqs;
@@ -26,13 +24,12 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *desc)
 	struct irq_chip *irq_chip = irq_data_get_irq_chip(&desc->irq_data);
 	struct irq_domain *domain = irq_desc_get_handler_data(desc);
 	struct irq_chip_generic *gc = irq_get_domain_generic_chip(domain, 0);
-	struct regmap *map = gc->private;
-	uint32_t irq_reg, irq_mask;
+	u32 irq_reg, irq_mask;
 	unsigned long bits;
 	unsigned int i;
 
-	regmap_read(map, TCU_REG_TFR, &irq_reg);
-	regmap_read(map, TCU_REG_TMR, &irq_mask);
+	irq_reg = irq_reg_readl(gc, TCU_REG_TFR);
+	irq_mask = irq_reg_readl(gc, TCU_REG_TMR);
 
 	guard_chained_irq(irq_chip, desc);
 
@@ -47,37 +44,23 @@ static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.enable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.enable);
 	*ct->mask_cache |= mask;
 }
 
-static void ingenic_tcu_gc_mask_disable_reg(struct irq_data *d)
-{
-	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
-	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
-	u32 mask = d->mask;
-
-	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.disable, mask);
-	*ct->mask_cache &= ~mask;
-}
-
 static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 }
 
 static int __init ingenic_tcu_irq_init(struct device_node *np,
@@ -86,19 +69,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
-	struct regmap *map;
+	void __iomem *base;
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
-		return PTR_ERR(map);
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
 
 	tcu = kzalloc_obj(*tcu);
-	if (!tcu)
+	if (!tcu) {
+		iounmap(base);
 		return -ENOMEM;
-
-	tcu->map = map;
+	}
 
 	irqs = of_property_count_elems_of_size(np, "interrupts", sizeof(u32));
 	if (irqs < 0 || irqs > ARRAY_SIZE(tcu->parent_irqs)) {
@@ -127,19 +110,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	gc = irq_get_domain_generic_chip(tcu->domain, 0);
 	ct = gc->chip_types;
 
+	gc->reg_base = base;
 	gc->wake_enabled = IRQ_MSK(32);
-	gc->private = tcu->map;
 
 	ct->regs.disable = TCU_REG_TMSR;
 	ct->regs.enable = TCU_REG_TMCR;
 	ct->regs.ack = TCU_REG_TFCR;
 	ct->chip.irq_unmask = ingenic_tcu_gc_unmask_enable_reg;
-	ct->chip.irq_mask = ingenic_tcu_gc_mask_disable_reg;
+	ct->chip.irq_mask = irq_gc_mask_disable_reg;
 	ct->chip.irq_mask_ack = ingenic_tcu_gc_mask_disable_reg_and_ack;
 	ct->chip.flags = IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE;
 
 	/* Mask all IRQs by default */
-	regmap_write(tcu->map, TCU_REG_TMSR, IRQ_MSK(32));
+	irq_reg_writel(gc, IRQ_MSK(32), TCU_REG_TMSR);
 
 	/*
 	 * On JZ4740, timer 0 and timer 1 have their own interrupt line;
@@ -172,6 +155,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	irq_domain_remove(tcu->domain);
 err_free_tcu:
 	kfree(tcu);
+	iounmap(base);
 	return ret;
 }
 IRQCHIP_DECLARE(jz4740_tcu_irq, "ingenic,jz4740-tcu", ingenic_tcu_irq_init);

base-commit: 50116671ec4397e3d1cc6b90599b32afc8c2de33
-- 
2.43.0

