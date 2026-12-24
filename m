Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138153;
	b=FhzeQLbjmh86YvzMV3brygX+2q9cFVqPXcICol1FKsjfG/ILKTWGuekNygLwqPQo1nqj
	 acXNK41MPpqYuPkoqzBW3mm13/eTsP/mS7xGbso3hpOgcLFBt6hbJOS9Bfn2WbYtfNy6z
	 PGkw000WjBG9rlAIPiseSm2pqxOp+obNE7LoExfRjYzE2j/fM3kZeCFYOOuxLV3wiW/DF
	 y1EDTkqxcq0QN9Qgx1WFMfQPR4bs9XTbCCBOpcaPSWA1cw6uTkPJVh536N1CT0/c67H5y
	 SBa9v38h75gXSd57AqLDvD5oB54hmSeDnACIZFfWDphToB3xWLmhlp0Ubp9/0VUVglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138153;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=XEjYZALH1y3b5ONwgw8RwJsifQvpp/wEUl1y1gJ0M18=;
	b=cnI912o06YeM6p96htveymFz3MYMF/sLK3O+JIaV56QCk0Oez57B0rpzArew/Bf1ZdUP
	 4A3KuUphb2a5QHFJP0l5cY2FhYgmkjfoP+I64Y4plHZ7DGOd8/GKRnXF+1hqYgOc4gsYP
	 8OEaQNwaFuOIzjbKiQVz62auvszmgu8ooSlYyOeGGxNPWreJG5sc9inWi37MSVdtACNw7
	 bbE6R6GuwIcVjMIoPKOzI+z4vynEt/AGb2TXokH3j4+SRkYGbRXD69eZBL8vufwJ2zMjd
	 25eCdMk8py+lQwCQuHPmK+MfzTrdORGY92iHquX3EtzFWr9AgNMkc+3WD70bg2PRhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BeLk2cUn;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDBD606A691
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 18:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDBD606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BeLk2cUn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B6C1A4E41A97;
	Thu, 24 Dec 2026 18:49:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 84306608A0;
	Thu, 24 Dec 2026 18:49:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5668E11550168;
	Thu, 24 Dec 2026 19:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138148; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XEjYZALH1y3b5ONwgw8RwJsifQvpp/wEUl1y1gJ0M18=;
	b=BeLk2cUn6el7IzsFJashGLhdFkfUtATu+XX/MTfTae0qb5289Ai2CHxytIhgzApu9bhbmm
	ISnBQEwlNivcJ9CT8o4O95ah6aHWRA85+gMH837kzQf5fLv7dCnkLTu9tbNQbn8sAMOUfz
	0IsKeO4h5tFrj6jPNtYO1z75PuLD9FzGxuOKIUCXAAJqw95oTJ5ccf9st/3MrwskWMwDkg
	WfQG3rdmHcRejFhukJycqb/YFuedw4bAQwEsI8haGbMIJvtp7iwo16Pw5FqV0A2/0tM3sg
	0E+ZW+iTevhhQxqten50Syk1ic4XUUDwAjdBdZrHD7sdMkGVWybhbyNlP7IPPw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:46:02 +0100
Subject: [PATCH v2 32/33] MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-32-be8ce9341ef3@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On PREEMPT_RT, run_posix_cpu_timers() cannot run from the timer
interrupt as it takes the sleeping sighand->siglock. Move POSIX CPU
timer expiry to task context.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..b87def49930f 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -88,6 +88,7 @@ config MIPS
 	select HAVE_PERF_EVENTS
 	select HAVE_PERF_REGS
 	select HAVE_PERF_USER_STACK_DUMP
+	select HAVE_POSIX_CPU_TIMERS_TASK_WORK
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_RSEQ
 	select HAVE_SPARSE_SYSCALL_NR

-- 
2.56.1

