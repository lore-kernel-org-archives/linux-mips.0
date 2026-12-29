Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546722;
	b=VwK+ST/VQoJCTeV5RSHKQNOoSsPtyfqI5WAmfgYUbo00bKIbzyuDEoJoqKcrd0tF8VO4
	 5dndh44K/kYZ5sJF9LYJ4P+/0pk6L3yiz8v8T1EhRUKVXMRoVwPZvHrIh6TC6e4UhKggA
	 ns7q7ts1V3w8/4tdamiBnbfloJ6A9ETyXTauNKHre/nBKzpwumrqf2QWen9MzZCFQOU3k
	 fFisyiVM7I1MJMNUoZZ04py5ugmZ9zZko+YqZXjYWFc6uGoHRzfJORqc7ewWr1a5mM5gC
	 2zGx0JfTmJTLqBnXkGw01iE774WGGyVTAuVEUorJbHS2Pb3uehUxzi20kBDkmflNX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546722;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yAh8idhch77Poh0nU48L6NVDsy3FzpQ0KSvRHcnHYLY=;
	b=nM00dne4sFPhk2hArWou669vuVTqB83tbmfWpim9rRDBKdbtvTJr/c11hdBfcbZdKZ2h
	 AEB54w0MvftuZodY8tlYg8HT3KzI4kJIt2bx+3vb5Owxh0tHR5Q8RhfFJIcT1Qnpg7Uxw
	 j+9Myun/qAxH7cbJGqtUaTwmKK8Y9Uy+FtyqUM3JY0/+pG7VQSOEINh67CLbMF28/qT1/
	 DeDHLmKx9uLrmluiOAg+Kb6uPSlFFWDEifiAHbprR8/YLcDUop5W0l7inXhZW4UvqOiMB
	 wjxQ/EzZb1OaDM8uWWvgc+mcCE3cXaYv6rhcjIQVGcua4VKIAsWRfbqKVZxiTTfZy4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=xGqkqzso;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7E2606A335;
	Tue, 29 Dec 2026 12:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7E2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=xGqkqzso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798546713; bh=OYbtnqih4xl5kcVmKjrrFDy8tMU44Qy4pLKcQnoQiR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=xGqkqzso7zQR0EDpA2mn1sq0U7UAxCKVAwNwNXAYuQyFihC2Pn5fZwtM0T8RlHeAf
	 fWqUuNgV1pQOEZ6zR5zuR7gbf5hCzN4aB7e/upvGJmpWsFSC0OPV7jtPiDtJB0biW1
	 dt79Ky3BuqUoT+rrTB7OoWBqOENpiTNHTRAJlqq2U9mvPpKpD7AW/kkbeJppruhw/A
	 9N9q+astDXGTjrq72Yb55h6NoPtA6jz4iKpe62ZILPoucK7YEqnbBNFjzh5TLatpHj
	 ys6/OuVFFRiy7piNWaCnKNIx/UhSeXSCshHuaTgc7xYTyZxQuNwunvn1fGRZbANHF/
	 9DhTCc7fawL2w==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 1A9EF1201A3; Tue, 29 Dec 2026 13:18:33 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 2D349500089; Tue, 29 Dec 2026 13:18:30 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Lohoff <f@zz.de>
Subject: [PATCH 2/3] MIPS: octeon: add IRQ work based on self-IPI
Date: Tue, 29 Dec 2026 13:18:29 +0100
Message-ID: <20261229121830.542208-3-f@zz.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229121830.542208-1-f@zz.de>
References: <20261229121830.542208-1-f@zz.de>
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

Without an IRQ work interrupt, irq_work_sync() waits for an RCU grace
period. sched_mm_cid_exit() calls it whenever the last user of an mm
goes away, so every process exit and execve() is stalled.

Implement arch_irq_work_raise() with a mailbox IPI to the local CPU, as
commit dceafc180309 ("MIPS: loongson64: add IRQ work based on self-IPI")
did for Loongson64. CIU3 parts use mailbox 3.

On a CN7360 with HZ=100, 100 process exits drop from 5.9s to 0.11s and
100 fork+exec+exit from 12.0s to 0.18s.

Tested on CN73xx only. The CIU mailbox path for older chips is compile
tested only.

Fixes: 653fda7ae73d ("sched/mmcid: Switch over to the new mechanism")
Signed-off-by: Florian Lohoff <f@zz.de>
---
 arch/mips/cavium-octeon/smp.c    | 24 ++++++++++++++++++++++++
 arch/mips/include/asm/irq_work.h |  4 +++-
 arch/mips/include/asm/smp.h      |  2 +-
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/arch/mips/cavium-octeon/smp.c b/arch/mips/cavium-octeon/smp.c
index 0e557e76d616..19efd5e94886 100644
--- a/arch/mips/cavium-octeon/smp.c
+++ b/arch/mips/cavium-octeon/smp.c
@@ -9,6 +9,7 @@
 #include <linux/delay.h>
 #include <linux/smp.h>
 #include <linux/interrupt.h>
+#include <linux/irq_work.h>
 #include <linux/kernel_stat.h>
 #include <linux/sched.h>
 #include <linux/sched/hotplug.h>
@@ -49,6 +50,7 @@ static void (*octeon_message_functions[8])(void) = {
 	scheduler_ipi,
 	generic_smp_call_function_interrupt,
 	octeon_icache_flush,
+	irq_work_run,
 };
 
 static irqreturn_t mailbox_interrupt(int irq, void *dev_id)
@@ -64,6 +66,7 @@ static irqreturn_t mailbox_interrupt(int irq, void *dev_id)
 	BUILD_BUG_ON(SMP_RESCHEDULE_YOURSELF != (1 << 0));
 	BUILD_BUG_ON(SMP_CALL_FUNCTION       != (1 << 1));
 	BUILD_BUG_ON(SMP_ICACHE_FLUSH        != (1 << 2));
+	BUILD_BUG_ON(SMP_IRQ_WORK            != (1 << 3));
 
 	/*
 	 * Load the mailbox register to figure out what we're supposed
@@ -444,6 +447,12 @@ static irqreturn_t octeon_78xx_icache_flush_interrupt(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t octeon_78xx_irq_work_interrupt(int irq, void *dev_id)
+{
+	irq_work_run();
+	return IRQ_HANDLED;
+}
+
 /*
  * Callout to firmware before smp_init
  */
@@ -467,6 +476,12 @@ static void octeon_78xx_prepare_cpus(unsigned int max_cpus)
 			octeon_78xx_icache_flush_interrupt)) {
 		panic("Cannot request_irq for ICache-Flush");
 	}
+	if (request_irq(OCTEON_IRQ_MBOX0 + 3,
+			octeon_78xx_irq_work_interrupt,
+			IRQF_PERCPU | IRQF_NO_THREAD, "IRQ-Work",
+			octeon_78xx_irq_work_interrupt)) {
+		panic("Cannot request_irq for IRQ-Work");
+	}
 }
 
 static void octeon_78xx_send_ipi_single(int cpu, unsigned int action)
@@ -506,6 +521,15 @@ static const struct plat_smp_ops octeon_78xx_smp_ops = {
 #endif
 };
 
+#ifdef CONFIG_IRQ_WORK
+void arch_irq_work_raise(void)
+{
+	extern const struct plat_smp_ops *mp_ops;	/* private */
+
+	mp_ops->send_ipi_single(smp_processor_id(), SMP_IRQ_WORK);
+}
+#endif
+
 void __init octeon_setup_smp(void)
 {
 	const struct plat_smp_ops *ops;
diff --git a/arch/mips/include/asm/irq_work.h b/arch/mips/include/asm/irq_work.h
index d4fa2d80aabc..1b32351b13d8 100644
--- a/arch/mips/include/asm/irq_work.h
+++ b/arch/mips/include/asm/irq_work.h
@@ -4,6 +4,8 @@
 #define _ASM_MIPS_IRQ_WORK_H
 static inline bool arch_irq_work_has_interrupt(void)
 {
-	return IS_ENABLED(CONFIG_MACH_LOONGSON64) && IS_ENABLED(CONFIG_SMP);
+	return IS_ENABLED(CONFIG_SMP) &&
+	       (IS_ENABLED(CONFIG_MACH_LOONGSON64) ||
+		IS_ENABLED(CONFIG_CAVIUM_OCTEON_SOC));
 }
 #endif /* _ASM_MIPS_IRQ_WORK_H */
diff --git a/arch/mips/include/asm/smp.h b/arch/mips/include/asm/smp.h
index a545568f1cac..53896980dc21 100644
--- a/arch/mips/include/asm/smp.h
+++ b/arch/mips/include/asm/smp.h
@@ -50,7 +50,7 @@ extern int __cpu_logical_map[NR_CPUS];
 #define SMP_CALL_FUNCTION	0x2
 /* Octeon - Tell another core to flush its icache */
 #define SMP_ICACHE_FLUSH	0x4
-/* Loongson64 - Self IPI for IRQ work */
+/* Loongson64, Octeon - Self IPI for IRQ work */
 #define SMP_IRQ_WORK		0x8
 
 /* Mask of CPUs which are currently definitely operating coherently */
-- 
2.47.3

