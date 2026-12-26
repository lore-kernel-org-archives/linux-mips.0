Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302476;
	b=wxmhmPbG7OAUfFqntiba1Lev/DK5q3y6vTJZHF27lrarMMBwScqc+l970ZjsZhCG0koD
	 M8dFWNTkza3sTHVO9ee7NRpQjtnDeuOx2ixm47cKGMZCkrAzbLBv3Ns12BwSXlZiC4wLa
	 JOMClBfbGvjSbbYbFXbjPdeM8kWgR7GNxHELIjt1JBe+yXcA8bnVM744lwJCrsAjmvXIw
	 l4kaS5fB3sbBZ4bFi3f/wX+0zHIt3WuAF7hlYIvr5PokZxPY07zrxFyT0+CG73qtGg4aN
	 WMSQ8O0JdkQH5hC9MUb5locHB78s5w4wiSLuR8zmwbxFSS5cnWsTjurAtFYeNrK+cjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
	b=qmxU7c5UMkFbMul5g+QrNxF9baxv2PXI9PZEzSYcoBiQyLi23CTzOSVHrCzwNJlQeH2h
	 E13fCVnZtUEvvxMIsq6j71maetZMeMssolpXPrRTzGUqLeCZc4euslLFyTK0dLJUivtUb
	 7K7snrYJYkc/hn40ooIfqJpA8sqkUe8egUdVq2pETwn6bDudsG1l7n63BpYvbAeFrsGsg
	 9wlLTrbvmUsM+tD2kNkqnt0A+prpo+PGxtMuBKsnNoJ6UOWjfa/XZmnzapbzyR4ffGv+4
	 +3MGGV7h3Xpz1tH7Bpm4JemFm6zd9cSBCTJL7FJ2y7CyShdgrk/tvU3Xq2Y7CdDqV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKYzkEj7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC1D606A320
	for <linux-mips@vger.kernel.org>; Sat, 26 Dec 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC1D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKYzkEj7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7929181eec.0
        for <linux-mips@vger.kernel.org>; Sat, 26 Dec 2026 08:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302475; x=1798907275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=sKYzkEj7ShAj8TvAmvnODCBLeSZveESITBrnNQaK/EfAjcsn8LhQdQCv3as3qKRAlE
         hFrCIQY96IzwxYoYJg3T/ygJBhX505T5W6w4pMmNxRNd6JQnGxPseuCSlxAoZBqVbIg9
         yvpY4RQc3ID+M8/8xnB3XpfokMlGYjQ8sFOSk8YXwCOFvxYWHaqPO3Ou8s4BNxbQ+8mt
         odQ8IYQNJ7J7Am6iXvoWN65VSdgYSUgszAEtV2/pFPRBDgfnWg4QmNDfSufymTY/fJo5
         UmBblXRP3ka2151S4amdkFI0n7R4Nrn6oE7SGIBubXGGx3nzEmBo7rI1PjRwyV3dYXa8
         7y2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302475; x=1798907275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=BgKuxkma8NsrMqdWVLAmOXL/sIcUeY+wndpPyIPAZQbV5kRKTN4zF5ACtgDYoDxseM
         DkWjKAPcxt/bu0v77100+k7ap7ZsOqO3BKawvmKLFEW/9SRtJg4b3CXxjaWkFLMcxUkw
         5U0EnFpG7aA8F1mBgdQUa49Ee7kXVx1PiaDy+I+ADheKCLZIOvnXjt1lWdPhV3CpRxX3
         WV8Ts8Fx6A3iDc6FQThFjxruUH1xO7R0v+Ba9VAih/g+3nNWgfj+3tbL1ckhWRhKSkz7
         2g6pOyD2V1mNQL0JwKToBgZlfnlnjZdULG58ABOOfih5d2B3Kw47kdZp5yxBXqcTThWn
         TYyw==
X-Gm-Message-State: AB4q+uFnqV7tUOSIry3RXQKNewDuglFuA0Vk0Lz1WzFbvfX0e0Ja4vo6
	1ZdSVCyCp5eHhW9zZF2PAue7LwGWwh3XCvUY3us9PvRK4/xgSNDe/eBkYK8E0Q==
X-Gm-Gg: AZFdTZfIkpR9It6QPWUKr/BbnrmTUo8+74C41k+6ty4nQcgvvEOMDdOz8+EGZhP19Am
	vjBv+qhJChSjlP/vanIXq50x4XMWMJ2P2+6X19pcZwoOYELz2v09X5nDrRCWereIpd967e7ocSx
	E8sAUnGgw2K0KbACjndtlm5+sokaYQtOki01rx6BKaeZCB5RI7INhnpehHVnOk3CMKQ87Gi6VQ1
	Go55fujXKqDZ58AUGrcw1m7tkDEdXsRlPLGayQ+kz1xJf1JvEjtiYoIyt0iVbEnsrs75O9h5MW4
	v+NwnebtrOEdpR1WBCWaWBPEQZr730L3x5bUAdstsmOMQoCoUZH9jgu/MUpmBZFimm2nxNlQ85t
	z9huLV9dTmY1BMEdgjse9mMYOetji/ouMcwNBttDHRC4qnwecNKSsb+PekRy4y++0ePpiAvmzLk
	jQRV0f9lgEBrSOt1FxpPht07ueX4i72xeLkStNDltXXrR4YIPXrwLHgdZTH8tHAAu7fNs3Nk01+
	74XvgzuQy/DlH8mTystV18e+lEGTsxSHDC1cAqmHbGQ9J6tfMVh8uIQlJDxsKMEU+XcTXT5OqqJ
	/7p+HEvXpLbUA78LQXJKLixzSHDcP3kmtUleSQzn//X8mpNMKM0=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr19537738eec.19.1798302474781;
        Sat, 26 Dec 2026 08:27:54 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69603082eec.4.2026.12.26.08.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:27:53 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Cobalt: Use level IRQ handling for directly connected devices
Date: Sat, 26 Dec 2026 08:27:45 -0800
Message-ID: <20261226162747.2673267-1-f.fainelli@gmail.com>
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

The CPU interrupt controller installs handle_percpu_irq() for all
its inputs. On Cobalt, IP3 through IP5 carry device interrupts from
Ethernet, SCSI or the UART. These are level interrupts on a single
CPU.

With forced threading, handle_percpu_irq() unmasks the line on EOI
as soon as the primary handler wakes the thread. If the source is
still asserted the CPU can take the same interrupt again before the
thread gets to service it.

Use handle_level_irq() on these three lines to keep a oneshot IRQ
masked until its thread finishes. Leave the two cascades and the
CP0 timer alone.

Both 32-bit and 64-bit PREEMPT_RT kernels stopped before userspace
on a Cobalt Qube 2. With this change both ran the serial console and
bidirectional network tests with threaded handlers. OpenAI Codex
diagnosed the boot failure, prepared the change and ran the tests.

Fixes: 0f462e3c1281 ("MIPS: Allow forced irq threading")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/cobalt/irq.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/mips/cobalt/irq.c b/arch/mips/cobalt/irq.c
index ead5ae41378d..d1aae343f2da 100644
--- a/arch/mips/cobalt/irq.c
+++ b/arch/mips/cobalt/irq.c
@@ -48,6 +48,15 @@ asmlinkage void plat_irq_dispatch(void)
 void __init arch_init_irq(void)
 {
 	mips_cpu_irq_init();
+
+	/*
+	 * IP3 through IP5 are wired directly to level-triggered devices.
+	 * Keep them masked until a threaded handler has cleared the source.
+	 */
+	irq_set_handler(ETH0_IRQ, handle_level_irq);
+	irq_set_handler(ETH1_IRQ, handle_level_irq);
+	irq_set_handler(SERIAL_IRQ, handle_level_irq);
+
 	gt641xx_irq_init();
 	init_i8259_irqs();
 
-- 
2.53.0

