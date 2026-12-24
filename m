Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138128;
	b=3ifsvuyIqmLZpicsjctaHmBrsr9ClmsEyMoiD+g7j5T174dWXsjI8vsk/qp8lP1Y+yht
	 tFjqd2nx3SaBl185CGePID5wObwg5JiM1VO+g9tewIIUpFS+J6FcwPtmtZojzpjiZxV0g
	 XrBE8w4qt58G4h+GaqSm9hVaLcTwBtFCyfGg/E+iorjQB4w5tZNB9tf9im3Y/65oZ3cUl
	 5uWhExzAE/JXk9waALL7z6wObZLf9EKLtvsZ9omCIGhwoc/gpLxKn/F9m6cITTgdS6PBh
	 M/9mwexK04eBrt1s49BCyAwYUchHDGedzVEhwVoAkXf+zaVPucQb5BvnPR9t+82iMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138128;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=BdroRYSNxrXTwVC5E5x/DAzdtvDPVwGTJWeQgj8l4N0=;
	b=JtySjXcAwNs9fVx5Yeesk90Qs/LW8UQZF0oJcq36HW4f2ectUXrtqlaYm+VhYe/LHJBY
	 lUJb8+tiuQOJMoY/ktjGQipW1AB6gcrGugS3eTwDRGbuSwesRzaKyPLopwWIlFg87Dj74
	 Hlxkd9nDlnCCjLz1/8OkVfXbaH5CVGtxoPG+d/Bzo+dXHoqPSctivoBH0RnQAQ6xVFMvC
	 YOdwCYxpNL+coQUqBNOgLPTZA1lAJY6Wz6I/IcKrBMXFwPmqAcBvEuD92sucUa518sGKe
	 tZlTqK5VmbNe/91XpHY4AL4papvYaNJHltyiH1ansUiYV6P1bqdyoXnlxMSElJZ00qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IKz5Knui;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F99E606A68C
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 18:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F99E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IKz5Knui
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 234EE1A1BEF;
	Thu, 24 Dec 2026 18:48:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E9CE9608A0;
	Thu, 24 Dec 2026 18:48:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E47361155015C;
	Thu, 24 Dec 2026 19:48:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138122; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BdroRYSNxrXTwVC5E5x/DAzdtvDPVwGTJWeQgj8l4N0=;
	b=IKz5KnuiBLDLTXbBxroKY3EY3YJH/ljCVQFYrSck+ORGnBSAkiEQRkPKwEUxBq5XUNqojv
	DiLg74hKmrTInNORg3+FUE0m/wCayTLxZDyK8jMRkejWux03vISZDqssnrEMJEO711Yx+3
	Abrea2ldG6+WKiCf63Y2HuYa+fN0Xz6Z4iJDkUJxFPJeqljVlK0n7THz/OdG5kQNijC8P3
	Iztz5G91e/7LbYCdh8IT2fPyVhTUb32WUlS4i/R16jsNZjhT7nxOo0lhQ97Uex0BpPo1yL
	1vBTEnaN5H26ELSFzZdb4urD1auPmhaoIW5JyPpSjaJW10smXf85rTRNUsikbQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:57 +0100
Subject: [PATCH v2 27/33] irqchip/ingenic: mark the INTC cascade interrupt
 IRQF_NO_THREAD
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-27-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Lars-Peter Clausen <lars@metafoo.de>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The INTC cascade interrupt is requested from init_IRQ(), before kthreadd
exists. With forced irq threading, creating its irq thread dereferences
a NULL kthreadd_task. Also, intc_cascade() demultiplexes interrupts
using generic_handle_domain_irq(), which must be done in hard irq
context.

Request it with IRQF_NO_THREAD.

Fixes: 9869848d1260 ("MIPS: JZ4740: Add IRQ handler code")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Cc: Lars-Peter Clausen <lars@metafoo.de>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/irqchip/irq-ingenic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-ingenic.c b/drivers/irqchip/irq-ingenic.c
index 27d8c7f87dad..4e63a50dcf79 100644
--- a/drivers/irqchip/irq-ingenic.c
+++ b/drivers/irqchip/irq-ingenic.c
@@ -124,7 +124,8 @@ static int __init ingenic_intc_of_init(struct device_node *node,
 		irq_reg_writel(gc, IRQ_MSK(32), JZ_REG_INTC_SET_MASK);
 	}
 
-	if (request_irq(parent_irq, intc_cascade, IRQF_NO_SUSPEND,
+	if (request_irq(parent_irq, intc_cascade,
+			IRQF_NO_SUSPEND | IRQF_NO_THREAD,
 			"SoC intc cascade interrupt", NULL))
 		pr_err("Failed to register SoC intc cascade interrupt\n");
 	return 0;

-- 
2.56.1

