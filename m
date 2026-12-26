Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302581;
	b=n04BN4Q9n/djuE4AgyWbGvn+Ry1ZVZr89C/9hFj9WaYGwuK45CbbfbJFLcqiszOb7DCP
	 uAQlOSjnzV/oNHFQLBSWdIc6nTt7EKU8gp9v6RhBWSS9nUxPHpg2w04+MiuSYaRSdDtWK
	 09yNxeOyIUCjHPd9ttBc49TdDqcnIrE0+cKtJbyyirkqaG37oU6tDHjpDBVydAZlmMXHp
	 rWrnMm0ZVuXZczxuXIAXXdIpcFErcNt/87DV71Gt7QZlPMcIz1xDrs0E57Wbu/B1VSQnQ
	 7VvBlbhxwosmZT0NWy3x6V3ecykChH2MawnZKu2vQbvPn1MElcNqqhsaO+o52j5j4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
	b=15dSsZLVWBcG70Rw1QzS7Cw+2ybHhicmkGD6tjfGHqrNWDQw9kqVtNXvkDMnvqkK9aMU
	 vat4EKd27TcSCpfA+3EpQohK+31KBRyaCgf7kQFTUB3zFudlr7lK5YIBTZA1tzU/EpIZ7
	 g9sYIXHruDjHDbKWZfVnWv6ptk8kFR4SxJnrQZgiaZpQiUiqwl5jUm5p3s8ozxtZ8WvYS
	 5Dmu2NRTk32ea14H9pZxRT1+vVt/rOOjsNSTbvsLUuHWSQ7OIkMUCqyYXpikZss+GaoAx
	 s0Bh3m//O13QP+1EeRnjmYG1mn9ydrZSu5LV8VfTR3HNofNWDFUGg56Jh+kgsSJPijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+th+W8m;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EA1606A31F
	for <linux-mips@vger.kernel.org>; Sat, 26 Dec 2026 16:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+th+W8m
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6920587eec.1
        for <linux-mips@vger.kernel.org>; Sat, 26 Dec 2026 08:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302580; x=1798907380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=z+th+W8m65e9PjJOgodJbEorkljcYM9UzpSfjcTZfcgo3FCz6v/mmL8xDyb1AsLtww
         /WJd3lid95OuR3d6c+mgVQkZ44y+SbN5VHox7E1bmr4SXnwCF+ojWV1xQhWTU7fHarrU
         IdUVkProztYA9viQGebeXgcAdjviEUEM+G7aTj/YgaxXP+rT50dVhHcEW//LvXbHOhZR
         UtrMSGZDHb4fzPK2tnNr5IV76303RjM+fdaC4wyc5VXo4i+9y3If1+48s+nkFhqn7Ipw
         VdAUodMGJC8iwrHVI3QgXHbflBGo3IFnxOspIipTIjMtQMQCHLwn51tQiUgfSevKp7mq
         RYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302580; x=1798907380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=gcFkEFU8bH+TnnXR3ANxgKbk3Q+ntGd11ndK8mMCTu1xZt93OkTLTHNVk4QbELYGnP
         9an2YNmDhwiVpS/OM+Z0ZlvgvGPXkxjXenkp3ZoSMbp0eIruANLRtJ2PnfLrnpbQ+zU8
         lnl64L38YHyagtazs3r1oX31eYdbjd2qFW4jy69wzlNEM3qu34SUZS9BRRXn3fvi12my
         v9MMPhWxVFV0mkQD7yoYmtV3TDByz9Ue1w56lLQFDkUZNNyzyOnVtLtysTey1WI4bY1+
         cjjo6ZHDcUZYdYo61gSr1YxcU1XhWIlqdbPBd3BwXZwattAtpOWVvEdoU90bUHMpR0ZV
         1bgg==
X-Gm-Message-State: AB4q+uEZIUeUXmSvMsdltlFV4/zDkqxiVACKZXUb2setG0W87cX7PK1L
	GPv7jmSYMGJ+PSMWNrYSUKYRvSzgiZQMYJXyGXpks6ox0uk/0zzGWxlD8xDLmw==
X-Gm-Gg: AZFdTZfmx7HRtp7cwV3ed5OQKVZhJ+aUQoUvNLWazqz8Ry49IHyBKKXaYbqnBMpxFG8
	qMgpo2lZ5+gAmJAqKIM8TBmKlGPA0YYzV3HjBHN3FLPqmJZRXVkJMRBa0eUtxp4Q91rCJD72IN6
	4uzkWx0iPYa193uTSo0RATxpFwP43qioqy4Y3YZ8ryA0pASqkWLEhK+93hML0cepSfrCMTB0fGI
	pjWGqEaXSaALNZPieQ1t2hbxOOOi25QCJlIujXzfCOq10W/Wnc5Ek7ORs4g3erC9IGUr4Fit1Gb
	TnTh+spysHsyvzYABoCgzqgVigRInGBaTlz4Lp4Yl/amiQ7afcqEYMzaAOi/K0y6XG6qXnZwrDq
	B++GCq1wW+FfUGlP5rkHpc9oNmc2y1dUQLgtE2KI59RmI1gFsiraH5mk8OroZc/OeKm7AzsBLZe
	1CTKyC2zKFHbm+TWnPemaSUd8dOw9r7UkuZXMbZB2d2UaTomE42yk8tx7a4oVlsnDd+IO52f0SV
	g8wX2hdtbboJYmmHQxj2NDe/E1RNuxBduwoo5apPIcEBQsUav/QKWJ4SVAWki/yTObg50uk5Xnb
	9rvVG0CDrHszS+MahqitqbeEbpMFL70=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr20402222eec.10.1798302579927;
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm23380839eec.22.2026.12.26.08.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Manuel Lauss <manuel.lauss@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Alchemy: Serialize USB block control with a mutex
Date: Sat, 26 Dec 2026 08:29:32 -0800
Message-ID: <20261226162935.2673378-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

During OHCI probe on an MTX-1, alchemy_usb_control() takes a
spinlock before calling __au1xx0_ohci_control(). clk_get() then
takes a mutex in clk_find_hw(). The clock prepare and unprepare
operations may sleep too.

Use a mutex to serialize USB block control. The platform power
callbacks run in sleepable context. The syscore suspend and resume
paths access the registers separately and do not take this lock.

OpenAI Codex reproduced the lockdep report with and without
PREEMPT_RT, prepared the change and tested OHCI probe on the MTX-1.

Fixes: 3feae78416ae ("MIPS: Alchemy: usb: use clk framework")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/alchemy/common/usb.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/mips/alchemy/common/usb.c b/arch/mips/alchemy/common/usb.c
index a55f32bf517c..4b74e60619eb 100644
--- a/arch/mips/alchemy/common/usb.c
+++ b/arch/mips/alchemy/common/usb.c
@@ -14,7 +14,7 @@
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/io.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include <linux/syscore_ops.h>
 #include <asm/cpu.h>
 #include <asm/mach-au1x00/au1000.h>
@@ -93,7 +93,7 @@
 #define USB_INTEN_OHCI1			0x02
 #define USB_INTEN_OHCI0			0x01
 
-static DEFINE_SPINLOCK(alchemy_usb_lock);
+static DEFINE_MUTEX(alchemy_usb_lock);
 
 static inline void __au1300_usb_phyctl(void __iomem *base, int enable)
 {
@@ -477,10 +477,9 @@ static inline int au1000_usb_control(int block, int enable, unsigned long rb,
  */
 int alchemy_usb_control(int block, int enable)
 {
-	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&alchemy_usb_lock, flags);
+	guard(mutex)(&alchemy_usb_lock);
 	switch (alchemy_get_cputype()) {
 	case ALCHEMY_CPU_AU1000:
 	case ALCHEMY_CPU_AU1500:
@@ -501,7 +500,6 @@ int alchemy_usb_control(int block, int enable)
 	default:
 		ret = -ENODEV;
 	}
-	spin_unlock_irqrestore(&alchemy_usb_lock, flags);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(alchemy_usb_control);
-- 
2.53.0

