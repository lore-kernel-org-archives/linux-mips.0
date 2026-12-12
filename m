Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069867;
	b=vOrZ/48b0gcGeQoZfHcuXyODXEs8mlH8jjQt/lR2YXzyKsTIUbpfzQaisfmBy8W79Edc
	 V78zWX1DteWw0DTcHg7YgYiyLhm0WQlAIAQxoUbdkT96nefkbbfG58Ge5Fr1pISla7Uor
	 9zQVGDIqmeTHgu20QGfZvyyyc/arCy2jA1n8IMZbGtK1mJ5HPv/M4ifWNB88NTUV4Khd9
	 GJjYZI7C5V94UhIDVoZL4j+L71ZDL9DrCBYpwhiJdvKPJHnsihz0eacDyn25pqNgvQEsj
	 CtB993+PfdM9boyBvtKRpy1G9qZlu2AdwpLETrq5ZEfMauVi6/2DKSdsC5oDGA8cm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
	b=cJ07oHmIp46WlBom+MFyS/6QBmezHCDv8khuvlKXHpFOjo0v6k6oZyd/SGnMczRV/a1x
	 ryR68HbXXUjAOdWtgQqeFS7l2/LLW/2Hz9pAJOSIBYBoZ3mJzkPsKFyourb88KvcEguaP
	 c92zzUpfgybi3uPOCqYY2jVjChkZVKoWi3g8uMJP6OJiJ97t66vbbE9dAlDXI+S8wa+Ip
	 3Ssr+XG+ZRy5NiBD92gxPbNNmHLNIXXGTWFKEIA0u1ZBOZLShoy+JuQUdrlOnIqvUglog
	 pACMyJv2JyKOWcZQ+j65T5KiSO6t5hgmJHr4FObCFlC3lzn2FxXhzH5vcpZiRwf9Q7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D+TFr/Df";
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F47606A327
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+TFr/Df
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso817859c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069866; x=1797674666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=D+TFr/Dfb4nwizOgu9PG2NxOYxl9TjGD7g8p55R6gsyRINDq8ZUrQboA0F2rxmFSGN
         ItJgJuYr2sJvquXQmjgmyQ9cFlW/HRqDkjFEr/Mq5I38DUTWTNakWImNoLZ5+VGNkQyx
         GM52ONlKcF2xLWxYrqAa1kwLPDxNIRaDdgl6cIPsdS4CjvaSn4ASnUqds1aeiCyCGJl9
         6xH/AM3bn3Rw9mjGzcG+R6EtVDk6FEpuoVHoXxehbJ2QXQVDdiQtod+5LncgvQYsxsZM
         YGJ3t0MRWm7fn4iNFvSGLyJBpvS2MoyiMUlF0D9YBW7+9PZowujHzF355SAsjZOc+feu
         U4yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069866; x=1797674666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=j7EOqBQAYbhWfjGtxcTFvyu2JjRQiU2//cwj0HwzhqeYJVkNQeuX4dsRyd3TwHvjcr
         Fmhk5EKPudri/tIpNFP1PZZy245z6BsiOLrsvEkeU9d+GMwiEkahVaYR+ODsGIowsPZM
         rxEQtivZROXcaROsbU+vP6fCw7WSILiw5F26cVP6t7iUIShFG9aORw8MRaxfHXB75Svq
         uMIaNp9rMGR6CiEciITlieEmFKScMAy7exTE6tZgvRAMwRpezE1PAcx4UtSkSxnTa5bU
         wWhu7ROmS5SdR7uD/94ua90uFn3+lOCb05N4vtCnCSm/d1Z5YM2UVXPj07mcjF+Kl34S
         2Mqg==
X-Forwarded-Encrypted: i=1; AL+hErEmLnol294u9lad1BJNRkchvK9BaH4RtvNLD1d6TPSiv8/CZJ4U1LgzZjvRRUSKh3Iujat55a72NYZq@vger.kernel.org
X-Gm-Message-State: APuU4Z+tHGTWHftffVYlTQbOMvVUywsL4MKwsZKxG1WSfjclp0r9XjJI
	vwcemRvQ9tkEgdyK6o9z7suXrGnbFneBVmdcqSxLDu05sKGvs5rlhEfd
X-Gm-Gg: AZFdTZeRTZo647qRd2Ivj7dqa2ejolr7gE5kN3rZLoVMnGuuN86laoKaMzloCLTAolz
	xlTnD/h/8Hl9QhT6rRY0XJTV9VwLwHrQz2jbE2WLul0tDLTPf88BjwD6cd56VQWOr1dePqdxAhr
	md0htmJhum4XxPWT4cbarWaBSpTejcMTmd9nxDuy5QFADWpjgtGj9My/2b6MS9CaBFTppzSyMOe
	cTnbX/wtBY/VGOu2OjcQ995dUFHnh/FwrS1AW5jO2v0ZsIDZi/yH1Pkt25tQh0QaUkgKsPFEc7+
	uoSl/aK3gJMcsEDQz/fEWFBKop5EI03TFmX5jkd3I6KphDy80VPkmHkA6JAENAP197TlZ3XIOQr
	zOBX2/L9l7PR5ccb4vGZFzOpaxBQnrWuNG4g7LW/W7u3wpIMkdRPGa9oA58KJuoCGy9mbocdCAG
	tcyAH4uOLI+mS9v0E7WQSfzPN2MZm0pHRM4nyPfLaiaBOaQdaFRnvnVTtPLgoKzkw3980wmq7OB
	QFszniRfN0D2TOmZRFksRvUEqg2sZJIpeRFu81W9K/WHFu83U2r6K1ermjnXjSqukbv2CVpjfOc
	zlctqGOhGFBA9TonFoqPxmdl+CAShjRx9lOrIpgIm2kcmBSBuGGZ5sVTXvfY1kE1qyLyxTBcqlI
	Ij1oDAaKB3ukYqwowtwd3PfFsfICl2ergq4OaA1yuU+CdsqatZbgQXlLHk+dWjx8STDrAkLRE/r
	2LAJ7UfTWxPV0kF3dDML6nvKba5iVD6Han0YY826h/
X-Received: by 2002:a05:7022:b15f:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b621ab3a56mr951692c88.1.1797069866187;
        Sat, 12 Dec 2026 02:04:26 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:25 -0800 (PST)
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
Subject: [PATCH 11/30] ALSA: ens1370: remove gameport support
Date: Sat, 12 Dec 2026 02:02:16 -0800
Message-ID: <20261212100235.42454-12-enelsonmoore@gmail.com>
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
it from the ens1370 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   7 --
 sound/pci/ens1370.c                        | 133 ---------------------
 2 files changed, 140 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index fede8db2dde4..2fde210284db 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -778,9 +778,6 @@ Module for Ensoniq AudioPCI ES1370 PCI sound cards.
 * SoundBlaster PCI 64
 * SoundBlaster PCI 128
     
-joystick
-    Enable joystick (default off)
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
@@ -794,10 +791,6 @@ Module for Ensoniq AudioPCI ES1371 PCI sound cards.
 * SoundBlaster PCI 128
 * SoundBlaster Vibra PCI
       
-joystick_port
-    port # for joystick (0x200,0x208,0x210,0x218), 0 = disable
-    (default), 1 = auto-detect
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
diff --git a/sound/pci/ens1370.c b/sound/pci/ens1370.c
index c2af7eab633c..8ad42e41b356 100644
--- a/sound/pci/ens1370.c
+++ b/sound/pci/ens1370.c
@@ -18,7 +18,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 
@@ -57,20 +56,9 @@ MODULE_DESCRIPTION("Ensoniq AudioPCI ES1370");
 MODULE_DESCRIPTION("Ensoniq/Creative AudioPCI ES1371+");
 #endif
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable switches */
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-static int joystick_port[SNDRV_CARDS];
-#else
-static bool joystick[SNDRV_CARDS];
-#endif
-#endif
 #ifdef CHIP1371
 static int spdif[SNDRV_CARDS];
 static int lineio[SNDRV_CARDS];
@@ -82,15 +70,6 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for Ensoniq AudioPCI soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable Ensoniq AudioPCI soundcard.");
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address.");
-#else
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick.");
-#endif
-#endif /* SUPPORT_JOYSTICK */
 #ifdef CHIP1371
 module_param_array(spdif, int, NULL, 0444);
 MODULE_PARM_DESC(spdif, "S/PDIF output (-1 = none, 0 = auto, 1 = force).");
@@ -416,10 +395,6 @@ struct ensoniq {
 #ifdef CHIP1370
 	struct snd_dma_buffer *dma_bug;
 #endif
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static irqreturn_t snd_audiopci_interrupt(int irq, void *dev_id);
@@ -1715,111 +1690,6 @@ static int snd_ensoniq_1370_mixer(struct ensoniq *ensoniq)
 
 #endif /* CHIP1370 */
 
-#ifdef SUPPORT_JOYSTICK
-
-#ifdef CHIP1371
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	switch (joystick_port[dev]) {
-	case 0: /* disabled */
-	case 1: /* auto-detect */
-	case 0x200:
-	case 0x208:
-	case 0x210:
-	case 0x218:
-		return joystick_port[dev];
-
-	default:
-		dev_err(ensoniq->card->dev,
-			"invalid joystick port %#x", joystick_port[dev]);
-		return 0;
-	}
-}
-#else
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	return joystick[dev] ? 0x200 : 0;
-}
-#endif
-
-static int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, int dev)
-{
-	struct gameport *gp;
-	int io_port;
-
-	io_port = snd_ensoniq_get_joystick_port(ensoniq, dev);
-
-	switch (io_port) {
-	case 0:
-		return -ENOSYS;
-
-	case 1: /* auto_detect */
-		for (io_port = 0x200; io_port <= 0x218; io_port += 8)
-			if (request_region(io_port, 8, "ens137x: gameport"))
-				break;
-		if (io_port > 0x218) {
-			dev_warn(ensoniq->card->dev,
-				 "no gameport ports available\n");
-			return -EBUSY;
-		}
-		break;
-
-	default:
-		if (!request_region(io_port, 8, "ens137x: gameport")) {
-			dev_warn(ensoniq->card->dev,
-				 "gameport io port %#x in use\n",
-			       io_port);
-			return -EBUSY;
-		}
-		break;
-	}
-
-	ensoniq->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(ensoniq->card->dev,
-			"cannot allocate memory for gameport\n");
-		release_region(io_port, 8);
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES137x");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(ensoniq->pci));
-	gameport_set_dev_parent(gp, &ensoniq->pci->dev);
-	gp->io = io_port;
-
-	ensoniq->ctrl |= ES_JYSTK_EN;
-#ifdef CHIP1371
-	ensoniq->ctrl &= ~ES_1371_JOY_ASELM;
-	ensoniq->ctrl |= ES_1371_JOY_ASEL((io_port - 0x200) / 8);
-#endif
-	outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-
-	gameport_register_port(ensoniq->gameport);
-
-	return 0;
-}
-
-static void snd_ensoniq_free_gameport(struct ensoniq *ensoniq)
-{
-	if (ensoniq->gameport) {
-		int port = ensoniq->gameport->io;
-
-		gameport_unregister_port(ensoniq->gameport);
-		ensoniq->gameport = NULL;
-		ensoniq->ctrl &= ~ES_JYSTK_EN;
-		outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-		release_region(port, 8);
-	}
-}
-#else
-static inline int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, long port) { return -ENOSYS; }
-static inline void snd_ensoniq_free_gameport(struct ensoniq *ensoniq) { }
-#endif /* SUPPORT_JOYSTICK */
-
-/*
-
- */
-
 static void snd_ensoniq_proc_read(struct snd_info_entry *entry, 
 				  struct snd_info_buffer *buffer)
 {
@@ -1853,7 +1723,6 @@ static void snd_ensoniq_free(struct snd_card *card)
 {
 	struct ensoniq *ensoniq = card->private_data;
 
-	snd_ensoniq_free_gameport(ensoniq);
 #ifdef CHIP1370
 	outl(ES_1370_SERR_DISABLE, ES_REG(ensoniq, CONTROL));	/* switch everything off */
 	outl(0, ES_REG(ensoniq, SERIAL));	/* clear serial interface */
@@ -2312,8 +2181,6 @@ static int snd_audiopci_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_ensoniq_create_gameport(ensoniq, dev);
-
 	strscpy(card->driver, DRIVER_NAME);
 
 	strscpy(card->shortname, "Ensoniq AudioPCI");
-- 
2.43.0

