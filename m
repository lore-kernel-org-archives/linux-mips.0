Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069920;
	b=qXcXmbL9Wf5tu5mbKy3qqq9Td/cont7VnrfE2X6hmwBo4ebduPSiaf5eoR/1TFvDStlm
	 WDW7kkBK6lhDacjnTu4IPoDzg0jA4XxTuVKl2oISKvUDVhfCDOtyFFXLvzaoWkHjcFp0r
	 JkED6UhQnUKlqAAqinhMFnd/Q9SeZ0g63DBR3SF6y2Guf8hyJJnu0gYUZhclmfGMbuuko
	 Pz9abRyodczfRKQQS0YEjtd5Th/QhehmWbNjnJjJ35ltYxecEueumfYLz5K3R/HGzU16Y
	 2ZZqx+i7S1rPKglXJyElgSSFPiF9BnaxemhJj1I0jJo+5Phr3GR/JB+OMxwL1wODXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
	b=Mz7uf66aBRzygAc8oTaHyWDSfv2LPyZJVG32X9Z6vMrTgnLDYys07UM5IMnD+JjOw3d3
	 jnBNTY0laA9Sv3my3HG2/9qA6oFcMZuZ+py4qNHNyhdpu1hpt8Fz2tRWzXj61k4dhn/XM
	 /KFq8maySVzHCH4wX7Nc5g+nMWI3u0udG5gUfI1JEsvqLGbM26t1b2hGjgUllwUuhglTF
	 6T3CzUwqR7iPb07VGb64gtnBv0MLjroJFGjE+abgqb48jiidhWoB05GnCztZyIt/9lix4
	 MFFVgb/bQBtU6TvDnbjG+8EmJ12PvG2Cn/vED0UDxnkgTXcVNRcyi2uciagEc0YcToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED3C606A325
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED3C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578213eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069919; x=1797674719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=z5MvV++AWk51cg3jRWCDytOzfzT0mjjihLiUhn0IYe8MubEfBw2RYd8skINfyN4yaY
         pV36yK3bb2+zHf8lKCIqEPwCMEVPP0J6XdMOdBV02FmMFEJcoQ7ymqoxv0F7WZYidnZI
         in2i2va7DToUE+Tf3vaY1unHUJo996nLLCi6iyE2oEHyjdVslAeGq8mNjoTeK/S5p5y2
         uWdHf1N6YhzzvAKqqYS3A4KXzTVTekSyhgkcQEjHqnkqovFsBr8f3jPgOBPIfvgjMk4X
         xUHDF3b2fft+xyUl3wv7zIDs7H+1hDe2wGvawCED/M0UUBvxrHTORKG6aAn3XtH5F4bN
         rZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069919; x=1797674719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=aor071BuZ6qVAA7tO01gdqZp5Nm8FxoqAmxP+gAXkjNXuopie6Yzhuv14KAXzDjmny
         nduIkZxlrD09MWM3RLeyvuTwQRg+HhDt9uaNv6/e0cOc6MTPZ021+Mq1lKDJy4V4Q9V2
         vnkAHgXDAUWQFAPzdbHOlSUofRozyjJkACfnPNOW1sGQMoJ1jVREoZDrRzwzmx3ksuzE
         UkeZAiqzz+OvS6tHTFhQ0d4+Il58bDXjLQag0917BzTMQ7f0L1/8326vxkoUIxVVSx3l
         VfUlqy4l/nQX1zCsJfVGKFEckHgV3VPpVpnZIpd8N5qG/IUA68D82NzA1h8XXDtBttrT
         y7Xg==
X-Forwarded-Encrypted: i=1; AL+hErG5ngI8vhtomSrimemfwr5ua7wYAvkit5rsD4n0tHzV4nvWbTnx34pp4BMSJKntCHXJmbnBgRkbaCJv@vger.kernel.org
X-Gm-Message-State: APuU4Z90ZPN9YnBDdLXMcK8iAy47z59R6wWULMvY09uNW3jzpottVUBM
	kTiVCdxco/94t9yP6nRrwFyEYTbBgXZqKByCReW06QJa3heKr3KyWdRd
X-Gm-Gg: AZFdTZcsEr7S40phc+0cBm9zy8tkwGzw5U5nagVWH9sf2MJ7f71Cq5s47OM0lSsRglo
	Fvvt/WcR5hh2nerOdAqDfrb08mBe2zqhOTKsewILbrp1MBWgx9fByfTdZGRFj1Polj9DO1xtbcw
	2C43VFlzgXzM60+rffB8qO+Mj7kQ3Tbd4Jl0lZvAFV57IOh38aXxc3jIWN0eBH6w86FqbKoz9zD
	vxC2GqHeQPnuwt/6X7jkUyWcd7XkYQJ4gYaDC6ST4Mvjs7iE4QtuAZ9i2+IW7+6b4yd5ldYQsMc
	c3VDs5zeZHoG2C+oD8CDVUtpOf0CxmJ5n25Sc1pYlQ853JPE657IKdC0m6+7G49piJI+kFM83dn
	HrIYchXwGBm6PXxYX1PCEZbYBzmOnaYXOfRz/AD+aByTRATZI74XkcL0FFIMCFk8b1mAAuFH81R
	Nw9F3ijPDlUsQDV8bq+G/VquKsPT7HzgAdsV2o1s2vgB1pqB59J1mlHTlxOF8sgMiOGJD8W2LmY
	u7iQ6phCA6dsH1IRPIQtYBmvfGAiGc+QxdXbzw9deuz6hIFA7qu+5q9bBbhUO6mJOerGMWzFsAR
	/ThfRxUFygN6oG4VmJZXuKv242g0Aqw8hD9QIcXQ+nKXCXxI75nglKn9NgcW1PS40pQkTI8e5K3
	xvkDF96vKzxeROxKk0Rgx5CTUeHU/FE95YZcnQT7YSJTwxVWlck+fxSWSUy+sZTZQdQwohX4CIl
	Pm8hjiM+uycSIEAST3Eb0=
X-Received: by 2002:a05:7022:b15e:10b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b621b86ebcmr917565c88.17.1797069919154;
        Sat, 12 Dec 2026 02:05:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:17 -0800 (PST)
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
Subject: [PATCH 14/30] ALSA: es1938: remove gameport support
Date: Sat, 12 Dec 2026 02:02:19 -0800
Message-ID: <20261212100235.42454-15-enelsonmoore@gmail.com>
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
it from the es1938 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/es1938.c | 52 ++--------------------------------------------
 1 file changed, 2 insertions(+), 50 deletions(-)

diff --git a/sound/pci/es1938.c b/sound/pci/es1938.c
index a612368fd0b1..ec6af45102f5 100644
--- a/sound/pci/es1938.c
+++ b/sound/pci/es1938.c
@@ -36,7 +36,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -53,10 +52,6 @@ MODULE_AUTHOR("Jaromir Koutek <miri@punknet.cz>");
 MODULE_DESCRIPTION("ESS Solo-1");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -181,7 +176,6 @@ struct es1938 {
 	unsigned long sb_port;
 	unsigned long vc_port;
 	unsigned long mpu_port;
-	unsigned long game_port;
 	unsigned long ddma_port;
 
 	unsigned char irqmask;
@@ -213,9 +207,6 @@ struct es1938 {
 	spinlock_t mixer_lock;
         struct snd_info_entry *proc_entry;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 	unsigned char saved_regs[SAVED_REG_SIZE];
 };
 
@@ -1452,40 +1443,6 @@ static int es1938_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1938_pm, es1938_suspend, es1938_resume);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_es1938_create_gameport(struct es1938 *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES1938");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_port;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1938_free_gameport(struct es1938 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1938_create_gameport(struct es1938 *chip) { return -ENOSYS; }
-static inline void snd_es1938_free_gameport(struct es1938 *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static void snd_es1938_free(struct snd_card *card)
 {
 	struct es1938 *chip = card->private_data;
@@ -1495,8 +1452,6 @@ static void snd_es1938_free(struct snd_card *card)
 	if (chip->rmidi)
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0);
 
-	snd_es1938_free_gameport(chip);
-
 	if (chip->irq >= 0)
 		free_irq(chip->irq, chip);
 }
@@ -1530,7 +1485,6 @@ static int snd_es1938_create(struct snd_card *card,
 	chip->sb_port = pci_resource_start(pci, 1);
 	chip->vc_port = pci_resource_start(pci, 2);
 	chip->mpu_port = pci_resource_start(pci, 3);
-	chip->game_port = pci_resource_start(pci, 4);
 	/* still use non-managed irq handler as it's re-acquired at PM resume */
 	if (request_irq(pci->irq, snd_es1938_interrupt, IRQF_SHARED,
 			KBUILD_MODNAME, chip)) {
@@ -1541,8 +1495,8 @@ static int snd_es1938_create(struct snd_card *card,
 	card->sync_irq = chip->irq;
 	card->private_free = snd_es1938_free;
 	dev_dbg(card->dev,
-		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx, game: 0x%lx\n",
-		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port, chip->game_port);
+		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx\n",
+		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port);
 
 	chip->ddma_port = chip->vc_port + 0x00;		/* fix from Thomas Sailer */
 
@@ -1752,8 +1706,6 @@ static int snd_es1938_probe(struct pci_dev *pci,
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0x40);
 	}
 
-	snd_es1938_create_gameport(chip);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

