Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138107;
	b=nOS9oatS6h0gUuabpZG0YXanbvr6na0ZX2zvpMBdi76bJbM0gCOAXAzOs1k4HvORAxfz
	 B/YHh8ftUQ9r6p1BZiM1GMudHGUkm9VqauF+vGJrG0wnZ5jnGpygvKrn3J+iYa/dIWYOz
	 18ap0giTSRaJDqYppLt1lLmfIaYTDVUtwW0bsFrtNmDblHF+UWxc6C81Wg0csg0pLIuTr
	 wV1C+xyePdOWo7yh+NyTIzPMVXzXh4NHceRH99m+OJV46NDUh6xhqf+js85KlnD9E1Isz
	 OUVkbbXCC+KhQX7kD+dyQF4wiqb0BSlk2+3/zs0xT92Qq8QEzI8jL7jUxKLp0Rir+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138107;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JcM3/czAuFVIurkqTD49FtbOAFkyLuUMX2tNFcJsjBE=;
	b=cSQk6C5LtG8je7XpX9DWBKVvAzHR0U5uV+dnAJlfgm6UIkkf+28+4pFdnK/xDj8jMxYO
	 hfBqWoSktQrnWm5quc2Il570U1/8aAe2ErWepd7fhdYzkHMGoQgCdOsnWcb2a//NpQMrF
	 ftZqVFsouWWtTeIGI/ZNBli0IXr4lCsQc9FLd65i1y0fvrQhCSQfd6iRsVUppyMFD0jIu
	 Ej0VYSpIHhSxW9rmjsXtfNFxBDAr25Gp0jjXJq2hvZJ4YZzuzssNnecuiVTCqsQGu8hek
	 W9ZR4GuvDBna66GQMF8r+AErrwcEWrnuMam4pwi3Z/NFxcVwN5PUYrDbeEjrjqoMr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RQC12Rw+;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED27606A324;
	Thu, 24 Dec 2026 18:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED27606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RQC12Rw+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EF8B61A1BEF;
	Thu, 24 Dec 2026 18:48:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C0C89608A0;
	Thu, 24 Dec 2026 18:48:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3C8621155015C;
	Thu, 24 Dec 2026 19:48:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138103; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JcM3/czAuFVIurkqTD49FtbOAFkyLuUMX2tNFcJsjBE=;
	b=RQC12Rw+0Zyy7XJcv67G4fVNpBEELCReuqVDXTc3Kt3JiDlS3UMCeW3uMwmv1sfIYwlOkX
	qXUWkWyuAlPGu8EZaZB4nmfrMiamsnWj3N+n4vhSpntSpwfYqz7RIZW3o+lViJgPJqzJWp
	IoZMNrAUoUCMY5DupYKd+h7SnbBMLwOF4B8QWSvadQAquegDEwP1QLMNpdqRqC8PZ2bObi
	+/5/c9L4zkVHAD8rmb8Eye9Ehtbw+zOY9hD+g/d+vMF5+m1JU9y8OXmGNSs0z6/eo7CXdG
	gNn3n3p9WSw08i8yS5i2ymEpzibYTHR3EivdQzqVCjww60W2jW2+makbZWFtWg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:53 +0100
Subject: [PATCH v2 23/33] MIPS: TXx9: fix the i8259 cascade interrupt with
 forced threading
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-23-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

i8259_interrupt() demultiplexes the PCI-ISA bridge i8259 interrupts and
calls generic_handle_irq() on the pending ISA interrupt. That type of
irq demultiplexing was designed to be done in hard irq context, which
needs to be explicitly requested using IRQF_NO_THREAD for PREEMPT_RT
systems.

But IRQF_NO_THREAD is not an option: the interrupt is a shared PCI INTA
line, and handlers of a shared line must agree on IRQF_ONESHOT, which
forced threading sets on the other handlers. Disable irqs around both
i8259_irq() and generic_handle_irq() instead: i8259_irq() takes
i8259A_lock, which is also taken from hard irq context, and the
interrupt it acknowledges must be handled before irqs get enabled again.

Fixes: 89d63fe17952 ("[MIPS] TXx9: Reorganize PCI code")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/txx9/generic/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/txx9/generic/pci.c b/arch/mips/txx9/generic/pci.c
index a52082878e8c..a6324ca8eddb 100644
--- a/arch/mips/txx9/generic/pci.c
+++ b/arch/mips/txx9/generic/pci.c
@@ -245,6 +245,8 @@ static irqreturn_t i8259_interrupt(int irq, void *dev_id)
 {
 	int isairq;
 
+	guard(irqsave)();
+
 	isairq = i8259_irq();
 	if (unlikely(isairq <= I8259A_IRQ_BASE))
 		return IRQ_NONE;

-- 
2.56.1

