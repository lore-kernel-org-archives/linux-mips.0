Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069997;
	b=0B5tS89cXiLOwC0RNdMohBq6Azu4i2nAI9LUuZt1blYyXStlc6nycfX15CrAkXwodTZX
	 xgOufBDE2URIE8DN71x2fmJ5jsttP9hbNGiU5ZzYijw1y6sKBbOoaDLPBPUgcyYg3qE1i
	 us6A7ROzKLHrNfSyPsouq2bKE0AUtOOW1nDfPB09B9/xPvl3MovH0lKyUmACG+ugxtLsi
	 lGX2V/mhCng/afQfe4J8MYWyfdz98vSDXVtO/BvqbiN/qkYrfIRmwJlDfLn45N7Vxf46R
	 /LGaCPpoabHG5IlXHShdJCPiR1fymCkcjqlD1J9gwUgH7QlmISzMz0LC8QC/tSMsVzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
	b=R220ZuFdelBctApXkiy8wHVw+zwiMIPDp+hEXtoSGJJUT22pHKKK6hqfqKqm4Xh++LJ1
	 S6IIrzvK0Gr29h6cfrcLKIboS7x7XvAvFDb2pH1bX6Bc9JoUBT8f5zdYMeKdAAP724ydj
	 eYbG14UjgBjHpNoUrkZsaRSQ1TJ5IxJfRcqycB+tGHSSIjEIWn/jpcqvngvGdkVaWs+Qx
	 zdiGD3ijviGcQbS32tvUNJUszDF1AKvCIoAQfkZF1Z0cxW4NsBvKIm73Xyco0v80ClpJ+
	 8VLUFLJi79LUBoohtb5VkyK1apXYEUeMlQaJH0xnCjs/dYlFVY+CV/DmoEF1xVW7bNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EC1606A31A
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso133730eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069996; x=1797674796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=KFWAl0J84QCjbm4m7HHUIhUq1qHESDgGyCz+wYB/Pqt3KH7sOoeuXhXy6oOA0dc02k
         zzppvNbjuU66HkZQmcQMaqalKRCmUoPSc1GEC7wBniiY4QOdXHa9JjZ5k4s7Ll3xcLzB
         jesGr36bfIZW4QXyA8ivlIoJb9JmkJR3turpb0LiSMrjLt+c40D7FIaOF44V4jyHgH5x
         2Bw32o/dyNiNQZI5eIP+7xqDJBIXEfrfSzE2/y1cy1GYnQ0Leg6mMXaksyMiP9a9S0kM
         tOWVRW7g7MYbEdQN+Z8OCggfiRwKnlh/HSvNwMAqvtyK5Y2FapjGj94iFqb3qDQY5388
         MaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069996; x=1797674796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=DALL8R2LTKLjwTEqNzebxwbOo4J+WdgA0k1PSLq0UZXD+gva6IiVunXsFuSAlWI3/a
         9oIEtDkk228BZ8G4ZtXNNyNNe1wbP45ZTSns6myGZzVVWo+P1wzwdckEuaauJx4eghQj
         a4kEU3ESOMXBI6735fMmP1WOqcoLO4eZXW34npYUuU0wfxWRZK3ixY+URn7mv75/iJJF
         ucq7+vlmIWlgQjwdGD7u15odZDp5Z/eH4yL2grSSYWMUm8N8z/cac0Sr0JTOBpXcvDLe
         njlfz+ogIgAiZevfbArhAiFHZ8GG9v8+rvLtj6Ovs2RlLqdCbOkPjzpFgQAMCwTcBcK4
         Q9uw==
X-Forwarded-Encrypted: i=1; AL+hErEseYlD87B+pjyTknK7JHFnXnH8F5KyDjS3e7Q0L/PuTwAoVPU/tMij6r9Qa0g/ZvAH4kRfazq6/QdS@vger.kernel.org
X-Gm-Message-State: AB4q+uElaz/iTsmdDZ8i1mgeRAjM7azSvXpT2RFmiQuxYiCyLtQNNmFM
	uqW3svzQWlhp6SHCfQH+fhg4Y9/4vjtYaOfwEt8LGlDDpAnU/U4M4Slr
X-Gm-Gg: AZFdTZfq6v76r1wvuUk+DdZOX1mNB4scSs+pmC6GIP/+/lncCUM9SE/V2YU5q5oBLQG
	TFT/7IRYp9phVu2ZCXcUv7Gx0gDhLCFowp6uQCNi3coZDPLtZVi0iFp7I6v89IjxoxN5OTQ2i/o
	P8RK1fv4aTBEQiVguRm05rquMWTjNBlrH+8mRc3QUAM19yvlOc39WbkX+aBacluur6CcBIpyA/K
	I9F8laqr8hlY7JvZIayMLnnTexpMSkqXjqi1arh6Gb89MX3JKRkgoj1RvleLrabOKj7Afn+6nBu
	Ilv4jvtKbiKFwh+WyYjB8t0Rx8uA546kIlNN30AgWtoAyOshkxHSNzGphiYy2Ky5BenvBVFapsD
	PtaHhgvsue4ieISOz+EAWSnSfXzN40iwp8k3B/UxRuz5MMj5cV4IJJAduQ0Ob/kl+mOiCRAYZ3D
	h9rwNbS9rqdZ+XTW2FEX15iMHNusfprr4LM1EwyTxB1Efo2UYwKvw78G3wYHdm3HYn44KpmSwfI
	zz9ooOaXfhBqHwd7ZtN2SDysYGbzEv5Fz9Muy2mj0u5QZ7rZTxtsNvOKHmqCSupciCJ9l4NpAG0
	2eb9xJ0Kca5Xf+Mc1zoe1aiZJgR5cl6R/T+gSS5MAx4mQwHoL4ZSquZpK16gchryc0Nt87WG+h6
	I2y0fgbJjJcnnw+DIsit6bPes6tkkrv0pgxyyvmQ0PaI7WGIKkj/UFsmPfBi7V3NHbYOgrfelG5
	pY6kwj1mWozB2dYnS3kzc=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1525547eec.16.1797069995806;
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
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
Subject: [PATCH 23/30] ALSA: sscape: remove gameport support
Date: Sat, 12 Dec 2026 02:02:28 -0800
Message-ID: <20261212100235.42454-24-enelsonmoore@gmail.com>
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
it from the sscape sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sscape.c                         | 10 +---------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index a18f496a782f..920443d1cf2b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2020,8 +2020,6 @@ dma
     DMA # (PnP setup)
 dma2
     2nd DMA # (PnP setup, -1 to disable)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sscape.c b/sound/isa/sscape.c
index 9b615b588cdf..500e1eecf9fb 100644
--- a/sound/isa/sscape.c
+++ b/sound/isa/sscape.c
@@ -41,7 +41,6 @@ static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static bool joystick[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index number for SoundScape soundcard");
@@ -67,9 +66,6 @@ MODULE_PARM_DESC(dma, "DMA # for SoundScape driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for SoundScape driver.");
 
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
-
 #ifdef CONFIG_PNP
 static int isa_registered __ro_after_init;
 static int pnp_registered __ro_after_init;
@@ -143,7 +139,6 @@ struct soundscape {
 	struct snd_wss *chip;
 
 	unsigned char midi_vol;
-	bool joystick;
 	bool midi_enabled;
 	struct device *dev;
 };
@@ -168,7 +163,6 @@ static void sscape_store_settings(struct soundscape *sscape, int dev)
 	sscape->mpu_irq = mpu_irq[dev];
 	sscape->dma1 = dma[dev];
 	sscape->dma2 = dma2[dev];
-	sscape->joystick = joystick[dev];
 }
 
 /*
@@ -706,7 +700,7 @@ static unsigned get_irq_config(int sscape_type, int irq)
 
 /*
  * Program the SoundScape's board-specific routing and enable the
- * codec path using the resolved IRQ, DMA and joystick settings.
+ * codec path using the resolved IRQ and DMA settings.
  */
 static int sscape_configure_board(struct soundscape *sscape)
 {
@@ -740,8 +734,6 @@ static int sscape_configure_board(struct soundscape *sscape)
 
 		mpu_irq_cfg |= mpu_irq_cfg << 2;
 		val = sscape_read_unsafe(sscape->io_base, GA_HMCTL_REG) & 0xf7;
-		if (sscape->joystick)
-			val |= 0x08;
 		sscape_write_unsafe(sscape->io_base, GA_HMCTL_REG, val | 0xd0);
 		sscape_write_unsafe(sscape->io_base, GA_INTCFG_REG,
 				    0xf0 | mpu_irq_cfg);
-- 
2.43.0

