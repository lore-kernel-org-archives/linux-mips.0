Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069910;
	b=26fcSjby/khiLbv/IHtzrmmx8D61x2udUMotT7EpEkKOGtXsjjFXNGOXjCAvrhWuvlAV
	 Cu5OJMvTIYQuSWpYa4RIUolik6FTDWAZPBD6ChJQYsiJ6IYfD8B+fmqPhGNESkow+UjKG
	 m8wSCyjFW0gtma0BQx3uyP8HeLpZ/b3uYCPmVsxsSJMnJ6tjl7qybt+MtBvFmKJrULmfW
	 PKOYj8gbukNOgDBCy4zh1iIvOh7A+ZPkmLJ7zp/7OViEoY1znPQQ9Duk+26UJlAmomSKK
	 FFtx+z74Qg8dV6NMbOl4K7MHPy0foNkaLlCjPN2+h88NsKhw71OWXGUWiqFUKbkyIxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
	b=hqoCHyEtb9sRYblLRGMNFcF4omxJUlPt/ZYG5CRT/5o4XyHGhADMbV8+ccuXGf2BEOOm
	 E38ex+tnbf3U52gFM1qI7a/X5B+6iyHPf9KAnIXVkGwCtvyQqMzryyXcaQk9CUjH36BsU
	 1B5pRxI0pTlYZq+HdzO5JVLGHu+TXYVxzP0UFNm1d2f7/PrzI3UeQ2y7hgJpheEVEyI4+
	 quU1GhpJb3u//B3DuwginwYPvdir+5dVkE56uYDwauhnUzyax/nMdXyStDXjBdg0lc/lf
	 LP20JsZkuMP5S63pUTsJsrYAgBfXv6MiMPCjvx93kNeVfkZx4gHuT1s40se+ie3z6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2EF606A329
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so267974c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069909; x=1797674709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=xZQZFQuXuw0rkl+FbtBhNxay00cRcyKMwPKj9eqwDfDP4GLGv7bR7R7xJN5xtU86GB
         bFLxa0b1PGu3oK9VdCPYgDcYkxnYbh1iYRT3teEJG8l5AwX8qkSdvjHCflG1C4Uye4du
         mZJPrTmhkSbK9WrZ7SAQgdgvuag8ngJ32sQhFwZgBTy7O4AQ39wX3Q1vuQSkHOG6XMvt
         0PiC1iibDFfsdjmp/6Aquvwy3JynRVw10hAU06C+6MTcC2G58tnK41xYWAEWUwmQRBPt
         CY9FqvgNYetBO6aCxOswcLnwxEGIDH4cakEXsLMiKuvQPHyvGpSH1d0SiVjpIlOiI8Iq
         iHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069909; x=1797674709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=2ckxGRvXST7PjCpJQmspLJxYB3ipT4V0/VH71BO/bZBVkoIwRowBqZTINEeM9AUSb7
         134m7deVEGwzjpodg4ratM90K7PMhJ2+JZPV3aXCndCHir5r2p+UmePgQlTbah5fIBRK
         9TnP9A13LSjwa0WbMbbeQR1DAhF2GYU/aJ3blLeD10NpNxd9+1C6w4CMALupkOtE2QK8
         2UCU76vRDvACHey6TG3mczxHJoPT6cEeJwH4M3ugpq2BRds5cDasXPkZJ3Vlhz8iSGO3
         q3BWAez69R4oSO8ldvk/A/mpI+5Vssm/oC4432Jr6QiMVUGe+WtmzxCnZC7Ri8Wpu5Si
         jGhA==
X-Forwarded-Encrypted: i=1; AL+hErFbM6PFcQSkEg6Chp7Pw6a5Q+DlZJIc687LQFiBfjKUpU5zRqwThx7Y5ROTEtsgZA238W5ZdM/6rq0t@vger.kernel.org
X-Gm-Message-State: APuU4Z+2M1eMIJ8cBwu0WQhtfQvZDvTMShDh6FF1G3ebmMG9Oi/ZWdaU
	7opwdKBRhwT40hoaYDUBHwRB3N0agz7fyimeVDNi25mUk5xHm+aJ3nAi
X-Gm-Gg: AZFdTZc2tGdVn0t2BAPJNzdzAwqrP6bwQwJ+diuObnN+rgqoZnO52fG3btYGLyT6I+l
	zoLfL8K6nhIl7Yv4K4CyDPeWk6sPY0DzvkMxkpHBEpLDYZw8kcCsoVXgx7skbRuakv85dfmtmQN
	QQi384B3UusuJxbAaHFDgq5qH1CXP4KtQtbAUZeTpJil/lnywNT5S2cJWxo8Z/8wZ1Y+3UxLAWJ
	WIN6SCTox5GaMjXgb+NE6kdBHGvHHGc87SprUrz2+/SyTlugv7rFQx3bGOvq2e/znO2WYG0aolb
	7x4zp714eVHfQdCBGx/gtuQDELcMQ8iDOQFbrX9Qg0sS8gjsVkJDFDew4qsr8pXDNWpVDDmPF6V
	uOuHJ5Rr6lZKMtgG60z4xTpWqdLnLdKJnvPffcxzJ+TNDlNWzX+3NWAE2tigpQgC/SvIoiCUTNV
	UCgLNHnZ/MLqNtt2saDzXCKjv4oeKxEB/8aP4qyKzZRX6iTCk5qgnQG+v8GiZ5FM7lYdr+3pTrW
	BfXoXYy16FO0NwqGhK4EVW/peknRE1iXzfJvmQCBsJo6JoLvfAAKbNOsvAD31sXcjAqdj7w0Nv2
	1N0KZ0EVPHrFBKM3Kw1xSw63ErZwb7C4djdc1IrT3HxIwfbwAt8zaMagauiOTyvbfI2qcjf+x46
	Z5twPA4/4MM8+VgY7xgB0go6HcLFSB3pDijnoKicZuqMCxx4u1bPtLb3fBCosOytxiCtjxq0kWd
	mJYrxcXKU743WCfZGawD3mdrxgpO1SqEz8+YjqVrEB
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr290969c88.16.1797069908648;
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 13/30] ALSA: es18xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:18 -0800
Message-ID: <20261212100235.42454-14-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the es18xx sound driver. The value of the joystick bit in
register 0x40 is a guess based on the es1688 driver, but very likely to
be correct given that it is the only bit set in that driver,

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es18xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/isa/es18xx.c b/sound/isa/es18xx.c
index 3cadbf7cf238..6a891ac63ec8 100644
--- a/sound/isa/es18xx.c
+++ b/sound/isa/es18xx.c
@@ -1458,10 +1458,9 @@ static int snd_es18xx_initialize(struct snd_es18xx *chip,
 		snd_es18xx_mixer_write(chip, 0x64, 0x06);
 		if (mpu_port > 0 && mpu_port != SNDRV_AUTO_PORT) {
 			/* MPU401 share irq with audio
-			   Joystick enabled
 			   FM enabled */
 			snd_es18xx_mixer_write(chip, 0x40,
-					       0x43 | (mpu_port & 0xf0) >> 1);
+					       0x42 | (mpu_port & 0xf0) >> 1);
 		}
 		snd_es18xx_mixer_write(chip, 0x7f, ((irqmask + 1) << 1) | 0x01);
 	}
-- 
2.43.0

