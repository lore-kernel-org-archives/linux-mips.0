Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138118;
	b=Tq6vz6yAYd7uhDqvZac+tN3x4YRRRe/dfhkMK1gkMjWEzUqL1LiZWcTbG9QX9qol+8el
	 kw8g7fXfqwvw4pjxl7i8LnTb5XT93XXQcVbE7cpe4z7XMjbMbnLgf7oQ9W2EJStKIfawP
	 2/8jskM/+Oz42Y9K273d9BWjSxo80B/k+8Etl1m2xH2jCJR4sllAspe//llwK5rX4Or34
	 qSANWk3hZNpAphJOjkTXteUsa5liiN1PRngwJ7f42hnM10EmFarzsl2+NYcKk8yB0kUfa
	 W1tIIe0qbK/arYjHtcutklIDjMmTV9XsZ/FQq3uPSh2KpmJdbjgGSUVxYecYrzPyvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138118;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Du8YljPsi2m19NRGAg2vTg2ir8cte43/ChTmJcdsLLY=;
	b=1Q+tffV3IR6pDwm9GuY6Qebu023HOsYQOk+bJb0CO7B2vbgzFErAP5kaVdO/WwhRQAif
	 KLP2aYbSYiDOFi8RTawZhMMhge37oVeepeRPwOQ1Z9iME+ix9kLQmwOH+SZEiCT4f/Frs
	 fbKyMVaINEPU554pC1lnvJCgabLXbbz0Gj3dNh2ThdkuyCOx5ZL2rXBPVsS2Gu66TUdQY
	 Hw7r3OIHvGz/nG5XKeO4gFZs63wKeCr8O+G+KtSPnHJeWJpyf8eU531jBAfVXfndxseRE
	 c183pHb2/zIFpL0kPeso1swJ4OwpVM36zCahLWJe+p9uvxm9XBRYPki/qNCx6B3UVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sEWkcEbs;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D7C606A333;
	Thu, 24 Dec 2026 18:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D7C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sEWkcEbs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 54BCD4E41A97;
	Thu, 24 Dec 2026 18:48:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21904608A0;
	Thu, 24 Dec 2026 18:48:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 16F161155015C;
	Thu, 24 Dec 2026 19:48:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138112; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Du8YljPsi2m19NRGAg2vTg2ir8cte43/ChTmJcdsLLY=;
	b=sEWkcEbspFUgZV5EqFK7PM0+daqmoDXKE3a4+uwhCQGHyfsI8+TgYFZV7GG7qttcgQD1n8
	oqLlyE4vC8LGHeqhrYVV3M9sAVoqdPqMauuNIP5lwdk2anaNTgSRZU/OKs4QAH70gqk6L5
	tg7eRCFY7fj4n9YlYWCctRHDWpjLtYSLaNieBORjTSE85zKn+ha8cm4wBd7AHFpwc7HH8e
	+CN40NOPc0nPl2ObLqyZlFEp8ruQWKZWkH7/Y42FzYC++8SnJoyWS31Y8N7dsMuTtpXL/H
	6v1apVTj2nPmmol9idHVlRaAdP3Bq+1rh+KI5Dn4cLdBXIqUzMVOS55aC2xt+g==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:55 +0100
Subject: [PATCH v2 25/33] MIPS: Loongson2EF: mark the bonito dma_timeout
 interrupt IRQF_NO_THREAD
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-25-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Loongson 2E, the bonito dma_timeout interrupt is requested from
arch_init_irq(), before kthreadd exists. With forced irq threading,
creating its irq thread dereferences a NULL kthreadd_task.

Request it with IRQF_NO_THREAD. No need to worry about this handler
adding latency: it is no_action().

Fixes: 42d226c7248a ("[MIPS] New files for lemote fulong mini-PC support")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/loongson2ef/common/bonito-irq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/loongson2ef/common/bonito-irq.c b/arch/mips/loongson2ef/common/bonito-irq.c
index c06ad412ee20..c24d34c3dfa9 100644
--- a/arch/mips/loongson2ef/common/bonito-irq.c
+++ b/arch/mips/loongson2ef/common/bonito-irq.c
@@ -40,7 +40,7 @@ void bonito_irq_init(void)
 
 #ifdef CONFIG_CPU_LOONGSON2E
 	i = LOONGSON_IRQ_BASE + 10;
-	if (request_irq(i, no_action, 0, "dma_timeout", NULL))
+	if (request_irq(i, no_action, IRQF_NO_THREAD, "dma_timeout", NULL))
 		pr_err("Failed to request irq %d (dma_timeout)\n", i);
 #endif
 }

-- 
2.56.1

