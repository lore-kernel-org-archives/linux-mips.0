Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138065;
	b=ZldY7hRMoT+0cc/JqKa0lQBv2x8sTi9mSAZI/6OwasJsFMAXq7XgVsOs++Fo3UOrsOSP
	 n3N45qyeQoaXGmIaKGORG9CMEal5qIrOHcxXjKBPnDLgBLccSktqBgCnh0SrAkE6BbwHe
	 D6xUXDdjaB7sBwNHPEVctMGJCLNgs3OrG0Ycg9QxtH+yOPBfWvyqL29QNm69Rfldmi02K
	 Cz3+0iUB6hzPaKJ6zCyS0M6gtjQScAvvlTaEq2gIzEuQZ7I8qvtbZx1/Ep9ulZHpvRj5k
	 kE9hM1GqpToIA2KJuOK/IhMa5tVbbO7rVlLOj64cPqaGk557l6Kgx3BI8htQIxxcg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138065;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=CNuYoOacz8tS0PqvVKv3mT8mZLIhaj+PPFfXrJFxUsU=;
	b=gfoPG4fyCIMNZ7b1/Iimm9TZG0MoiJe+MlI1JnKKLrNI1/iCMIFDhxwEkpl4x1hzPOo6
	 HIqJrSve8BoQz13qt29xYz5s7YslOFVETx1mQZubLPqKeNIDRZMfXGuuEcuy4F8yJ2UCa
	 yyER5n3X3+9YOQDJ95fS1BuOgW571alzWLn6nBEnecbm90WWEuh5tVZTa5pZAik5VRvcz
	 i5gREw/JsgLXdImPOIX41vAR5K1dmHcXrxqpCu4K8aBXbusFBe2m/oCh+kTep5e/wnjM4
	 IzU+GISqVqm2eohacUOIJwVy8+hKYJhL68/qMJN+m+Ip/81P0aa+juLNMQdQ5lZbxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hb8dlctM;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03BA606A326
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 18:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03BA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hb8dlctM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4D5D8C0D61E;
	Thu, 24 Dec 2026 18:47:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A4CE608A0;
	Thu, 24 Dec 2026 18:47:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A68611550168;
	Thu, 24 Dec 2026 19:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138061; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CNuYoOacz8tS0PqvVKv3mT8mZLIhaj+PPFfXrJFxUsU=;
	b=Hb8dlctMNvsH4XdDdH2YWS8gERDtwYJijGvV1QEM0rQsT3wkutxU2Xjk968/VSA1qkREg0
	R6i3j0AlSbDmLZ4dxjB91xtxgFI6ygo1+kDaIfl4/CnNBoFHor807mrR4unPX0hMjipvNk
	tezHKbGrYxFpiL+wYggBk9VsTzyWNEcdFazd3Xwim1OwC3ccBWGqX6tvcj2ETwUQ7vzzIv
	cioNQ1Hv2rOmzonXm4/4SEG1ZHes1Zy2MosMELxfFHyYnzEL6N6PHASaf6Y+qewFBQG9wA
	Kk402QN15jWOft/DRNnZtQxHAYkWWEAwQ3Iv0ZxVlchGkgtRvIjswM7Pon5hAg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:48 +0100
Subject: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts off
 in R4K TLB flushes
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Florian Fainelli <f.fainelli@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

On UP the flush_tlb_range() and flush_tlb_page() macros call the
local helpers directly. Unlike the SMP wrappers, they do not disable
preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
smp_processor_id() in preemptible context on the MTX-1 during exec
and mprotect. local_flush_tlb_page() has the same ordering.

Move the CPU lookup and the context check into the existing IRQ-off
section. Use an irqsave guard so that interrupts are restored on the
empty-context path too.

OpenAI Codex traced the warnings on the MTX-1, prepared the change
and tested it with DEBUG_PREEMPT.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
index dd8d002aed78..608c72c17fc3 100644
--- a/arch/mips/mm/tlb-r4k.c
+++ b/arch/mips/mm/tlb-r4k.c
@@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 	unsigned long end)
 {
 	struct mm_struct *mm = vma->vm_mm;
-	int cpu = smp_processor_id();
+	int cpu;
 
+	guard(irqsave)();
+	cpu = smp_processor_id();
 	if (cpu_context(cpu, mm) != 0) {
-		unsigned long size, flags;
+		unsigned long size;
 
-		local_irq_save(flags);
 		start = round_down(start, PAGE_SIZE << 1);
 		end = round_up(end, PAGE_SIZE << 1);
 		size = (end - start) >> (PAGE_SHIFT + 1);
@@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 			drop_mmu_context(mm);
 		}
 		flush_micro_tlb();
-		local_irq_restore(flags);
 	}
 }
 
@@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
 
 void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 {
-	int cpu = smp_processor_id();
+	int cpu;
 
+	guard(irqsave)();
+	cpu = smp_processor_id();
 	if (cpu_context(cpu, vma->vm_mm) != 0) {
-		unsigned long old_mmid;
-		unsigned long flags, old_entryhi;
+		unsigned long old_mmid, old_entryhi;
 		int idx;
 
 		page &= (PAGE_MASK << 1);
-		local_irq_save(flags);
 		old_entryhi = read_c0_entryhi();
 		htw_stop();
 		if (cpu_has_mmid) {
@@ -252,7 +252,6 @@ void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 			write_c0_memorymapid(old_mmid);
 		htw_start();
 		flush_micro_tlb_vm(vma);
-		local_irq_restore(flags);
 	}
 }
 

-- 
2.56.1

