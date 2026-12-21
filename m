Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858290;
	b=Vvg5qRRWc/PxMqSYLWF0PlEP9F1O9LzH9tCz3Vi3Z+PekCI0zMt598jNaG/8i81tXh35
	 FuW7l1InRmQUySmOfXe/nMPrbDv9UZa6rOnrqAMQN2eqO9S9ENSHaetuzJr5hJ7zP9VhK
	 1b308iIt0Q9c04+lD566+cnihxR41rAu/ndkFdFu6xFWeBW4+FMaHOtFENlv0ruvQdXwi
	 2QgGQ1bCOdwVCNjnvwzP+ROknZXBJazVCU9tnq+mkFtsBJryL+cj+JCrq8ENdBUeKhUwW
	 3XfZi+ddZMkbu25Qk9A/baEI9nGstOaMvPE7tI+1gdqWccPePJ2cxdB6DejhCfH/wtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858290;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=qRyl28VZaWjYjRMDch4ah5UJxCr3BREJMjJ2Zywn0nQ=;
	b=sP+IHtC2NB3Q/o1H2RaepMypUXbyyiNmJ23NT5Mf70t5eqEYdGCekjgSpMepnTe6ghPM
	 +ToqB5RzJBp7/b2slFNWSo0kfMMyLRYfJ9CkwBxALJTXT5oPa0VtLHOqB71wRUjajcrWk
	 C/ICipziwso45wRcGBk54tIY7tp9cxLf+lChSSI31HJIC0f0m0OSt1PO5D2fFldeHgrK4
	 bLK9Ezkx+q0BYBrtgHtuiOjoJukuN+oJeLBuni+Fvundje+3ELpGgH9Nnc1GYHkl43wyD
	 lBq0papmh3WOHJsgxGhg23zi+u8i87Hk6weVi9JXuZWHcJ71GHRQHLLAhlt8UFQPVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hh4rHaSs;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20003606A683
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 13:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20003606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hh4rHaSs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 01B941A1B7F;
	Mon, 21 Dec 2026 13:04:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6A1560360;
	Mon, 21 Dec 2026 13:04:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 81351103C10BC;
	Mon, 21 Dec 2026 14:04:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858285; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qRyl28VZaWjYjRMDch4ah5UJxCr3BREJMjJ2Zywn0nQ=;
	b=Hh4rHaSscVXLRGzh5r9mox4fasmm6zhZWQOSSCRlHvExqHQT88gJPCB6uS0Rm62+HGW3mn
	sciPsAbwN+C/MMp9Coeza72RSLEzJ95fIasx7KiawQazKpz06LrbTUUC4yNAR7QZ0uPRMp
	0AieIMJdPOxDBqnwu7SrtHoTqZVctPWl/O7BHKJKrD9qMDSYMGunC9sQdAH4Qgc0AHDHGN
	GYHk8S1qQqBqMJ0bfhfzsAVI5+swtI03WuESfx3yKwYoIpD5Dsjv134eKjMkwWoO2PsErN
	BKXMk365QL0/15tJMM85/Skz6GUgp9ODUmI0jMAm2RVCU1M2x72tbLqqCcGSQQ==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH 15/21] MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
Date: Mon, 21 Dec 2026 14:03:40 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-15-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

i8259_interrupt() demultiplexes the PCI-ISA bridge i8259 interrupts and
calls generic_handle_irq() on the pending ISA interrupt. That type of
irq demultiplexing was designed to be done in hard irq context, which
needs to be explicitly requested using IRQF_NO_THREAD for PREEMPT_RT
systems.

But IRQF_NO_THREAD is not an option: the interrupt is a shared PCI INTA
line, and handlers of a shared line must agree on IRQF_ONESHOT, which
forced threading sets on the other handlers. Use
generic_handle_irq_safe() instead, which disables irqs around the flow
handler and can be called from a thread.

Fixes: 89d63fe17952 ("[MIPS] TXx9: Reorganize PCI code")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/txx9/generic/pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/txx9/generic/pci.c b/arch/mips/txx9/generic/pci.c
index a52082878e8c..dfe2e6358aa1 100644
--- a/arch/mips/txx9/generic/pci.c
+++ b/arch/mips/txx9/generic/pci.c
@@ -248,7 +248,7 @@ static irqreturn_t i8259_interrupt(int irq, void *dev_id)
 	isairq = i8259_irq();
 	if (unlikely(isairq <= I8259A_IRQ_BASE))
 		return IRQ_NONE;
-	generic_handle_irq(isairq);
+	generic_handle_irq_safe(isairq);
 	return IRQ_HANDLED;
 }
 

-- 
2.56.1

