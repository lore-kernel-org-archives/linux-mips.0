Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546722;
	b=FlgjA1Y5MCrK8yk259TjiV8nZ2CPNaHp6YpADkr73xMqyQPBEQSKsbXhb0dX3n3cr4fm
	 LzWWrujZCctz19aKR7aW3FUVEEoaw2Uy7IvpshhW0yFqvLcl6lb47bkalEGBdl/sKnoOi
	 KFDO9v4JSlxS73dml5IEj57lUVQU+rL88tigBXpHD2U29nmkzzUrdViAWOMwGrq27Nv3R
	 eahI46pbmSxNFWBTLkpm+79i4YZTsKXkrp3lafXc2OsAffxoInyibObgthnjR1BHxjI8j
	 QCnHgzlDAYwNDfdk/aVseFC8/If8kPYc+YMORyWFxmeQYUEIY3NLxGmcN+vWXWiQesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546722;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lQriTYOwwVgMmdkLVuscwxJfmdaeKSP1x8/U5cRhYmg=;
	b=vanMuHyEb4jm3r6ij/ktfxj6iIPHeIVatU58opJS7KxLjDl8JHht1oEXDRaH/trp9YO4
	 c8a+iGhXO6bzD4VFMf7NkyeZtsmlA/Gdncfwe9CMI/x0jG2hRZFRLpMXedDy5307NuRfV
	 up/46qJa17NmOIohPkKFZdaICOtAnwwIbClRuUCrmS0dZCWoWouYuwxRfGLoeEKeUNWo/
	 dRC+GCFxvsBkYQOSdxrdUNVrHTVRhSpOdFRpcO8fgZH9Noz/Z5cQu4EMLBcXT97i2uIEG
	 hYF+GWz087LZGp2ylmXOijE961gTiZlfnC3IEYFcpkp6tF9vqcAaKCobwrZ+uJl37sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=yetSfmcu;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6A4606A31F;
	Tue, 29 Dec 2026 12:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=yetSfmcu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798546713; bh=dScF9Y3yapJY/GVV7gid0WvZjVKDd/iLs987n2flZG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=yetSfmcuDVxQfsgAou2DqY1jQX3nIWSHK0ifdw1UIhibKvOWluD2oaC9Y1Ve39XV1
	 7gfMBZaxFWgSVGn0NECGQfN9SyZNdaX2qHEKPnSw/YZUJKriEeAZOHuAupWz4OaazM
	 Wj2NE3wuxn51T9weNd0JtqTe5+4Iws/VAb1WxAbAbTl0GY9txvi5vjS9afic+FAiuZ
	 VqaBro3WLJiwBXikhj7P4INVO4bBnegCEpv42wiBgSJqZRQaVQFXJkqCPcum9f3K1h
	 plVrgQQXJOJtgO+2b93e2qoh4FUSPFFd7JO+X8xGvqcegq0p9NuDOV0uVvOrR35Xrg
	 L4hzCI8USe8hw==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 07D111201AA; Tue, 29 Dec 2026 13:18:33 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 31F14500217; Tue, 29 Dec 2026 13:18:30 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Lohoff <f@zz.de>
Subject: [PATCH 3/3] MIPS: octeon: set pm_power_off
Date: Tue, 29 Dec 2026 13:18:30 +0100
Message-ID: <20261229121830.542208-4-f@zz.de>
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

Only _machine_halt is set, so as soon as a driver registers a power-off
handler the generic MIPS machine_power_off() hangs with the watchdogs
still armed, and the board restarts.

Use octeon_halt(), which disables the watchdog on each core, for power
off too.

Tested on CN73xx.

Signed-off-by: Florian Lohoff <f@zz.de>
---
 arch/mips/cavium-octeon/setup.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/mips/cavium-octeon/setup.c b/arch/mips/cavium-octeon/setup.c
index d6f571e9143c..8c4891f36e54 100644
--- a/arch/mips/cavium-octeon/setup.c
+++ b/arch/mips/cavium-octeon/setup.c
@@ -24,6 +24,7 @@
 #include <linux/tty.h>
 #include <linux/time.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/serial_core.h>
 #include <linux/serial_8250.h>
 #include <linux/of_fdt.h>
@@ -928,6 +929,8 @@ void __init prom_init(void)
 
 	_machine_restart = octeon_restart;
 	_machine_halt = octeon_halt;
+	/* turns the watchdogs off, unlike the generic MIPS hang */
+	pm_power_off = octeon_halt;
 
 #ifdef CONFIG_KEXEC
 	_machine_kexec_shutdown = octeon_shutdown;
-- 
2.47.3

