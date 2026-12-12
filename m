Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069832;
	b=XMBZoa3/T1gERxSwR53XjHUUgow6wEnLPveJbazFHx+74JgooA03SOkt0ODoM+C52SfT
	 yVCqt7qHLgpIdVz5aOEQnFHNDQjyTcEhgfA3bZiz0I7OIbR4umFB5ArqAZ9s+v16O3vXy
	 CbkZbzH8YjXqL4K953U9Ja1chbTRIJMycn9vAG3hD8t2tSy3D32KXy0AW8SsuuhRz6kYG
	 HkQFz2kRR2AVZMryXrkP2Twe5rHlM9UZCZMejgAez3/RnDsdyLEk5W1wkyTcSudXZ/bMf
	 JQpoWJjvYCKjjleE+0K0BYrTMqtdmcxaxhTmiHmvcwPYvVbgwYvExvLO3bG299VcZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
	b=vJinuJDAIiWsgO4uSplb4TEYSZzAOSoY4aB8bb61ADXvluz2QPKXmcudS+/apcCezrO8
	 5g0o+K5tWBiC3V3uoNQc6YDDoJ35FspJh/5oTNc2Nmpry09AmvnivAwOChZT/nlDQZLpa
	 4FpumLbWTZLxl/BAbpQgsjukAOu0eaw6RlrRNPpUotC7Az63y/eCDB38VAIwGHG/nMeI0
	 N7Yix9jPRAB+uO+9S0TzdPwyDTDxQFyfDW+eWQ2xv1Dk3n0I70BchuegUaMbsc/uK/hw7
	 qRWBX5eFJLbdxTQoQKM+oH0xmF/bXgEDZWln7oSrY4aJdHl6076MyPjglVxfiskWNhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaJZRrfV;
	arc=none smtp.remote-ip=74.125.82.65
Received: from mail-dl1-f65.google.com (mail-dl1-f65.google.com [74.125.82.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B464606A31D
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B464606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaJZRrfV
Received: by mail-dl1-f65.google.com with SMTP id a92af1059eb24-18818daa3e7so526856c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069832; x=1797674632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
        b=NaJZRrfVOzCwCf4sEzN4sYqkNlBks6SmO6BekLsprwEQTB8ugFXCECzHjq2xGrG3nX
         mCLM2NS0kM1xoY0UVIvr4vNGUp6oxzbX+Wv02X5IgF3/qZY/64js9JudLdVhcYidv9zN
         6yt7E6MvT7u23/Z1BeZ85LqjtSKIepN8AAw9+IT8Y4WqtXBxwWJiuMySf4EDQX5/Zd7/
         og0vrJBH5SZKyTj1Zo1nxza0gC5HYOzY2g9LrJZnNc+IFNJg5BQ3OZ52am3q0xwz8TIS
         zQv2TahquIk2WhQam9tvljnrQAAL5yYJwzEZN5T5/ixd9g13RzGumTH79qte48tfMWV0
         oLrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069832; x=1797674632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
        b=cVahmeCxUgXPpZsw5vcgyhUB4jsTGzaJ7qJAdzKHxW+8z1A1kuO+OAUBVoqVDCDteG
         wmRM3+8gbv2LkvdIeK5wLKG1edSnmTY9sOXfvJh5KmwsDIYVeWpTjEBU4zgpjEghVEoQ
         1ogRLHfSvu+kneQGj7eza/WOO5dva3CYEsJuR51xG5EQiwhsZiZKcYGJiYn4rJdIxNsQ
         qtmJmXWuwdspP29Yl7gFV+oSN4m7bIngZH6DBNkJFrPGp0oF+pzhckkUIgkXE64V58rr
         eaCPO/cliURMmZUwo3guPRe5NtCyLA8R5EjL5RrRQ41cK1ZzbYwUsW09r6NeXjd6CgXk
         1e1A==
X-Forwarded-Encrypted: i=1; AL+hErFntZB/T9vMfisHho39Q5tnGepXRcLMRIRv5b3YPvgjUBFzHywEscrd8JmFWCDzNTriOYVLRh8d4lM6@vger.kernel.org
X-Gm-Message-State: APuU4Z/TiIN+Li/oqfiLzpSd2GBaGThiaRsprt8a0GZvsLtOfdGLN8CD
	xG3ULN1XzC+NSHD6f2l0PADnFidToU+rk6hS1cNKVfFLL2ma5+QfUVF2
X-Gm-Gg: AZFdTZcGUx5PI07zqr0v+Oj6lDsP9fwlBG6G1Xqb+L4Uus0VNHijT0yuEGchyJGu8Vo
	1G3pfc/oto0WmHO52RpwKnpAMqaNAzE9aARNb6PGqfgQ4RBCHUo0+0lwFWpINYfCsx4/ZDC5m3N
	/VgXbWoQDcDA/MudukqXds1k1oxIKtthIG/Ne5kIdy917R09eFi8eI5aZKAu2SljrW3ORMGCTwD
	kgwC3XauV1/t4iIH05ygGPRQB9Qb9/lwcOFvRxiY/5bb1+QIeahZTt72rc9lzI+xbJssAOdWoqR
	YXZyN6rfxJVt0Huxfz1oa83dLYxXE9Gyj8DLdCHvydwbBkv7KKeg+Me+v0v0ZJYNvjqr5j/O2N4
	F9jbVpb6sgK2VA+eolSOKk6crcfb7PvpHYpUJminaU0WE7ytKhMyWWqGU6EJD4Ms8JP8CfZhDh5
	9v0HcUPvygnX+eDGJtz+cR1U6dBYCH/vka5cw+HsqW/pFn1CNxFUw+OyY7MukQe2FG5FVGvNdIR
	TzWrtdmls0m76lyr3UIjepiLse5B/4pvQ/JkWYVic1KjQlxS3+B4jGwoS5Ivq0FSDdfJSTJ/rtn
	suqjeGXuur/akuFpeAWgk22kuLcoA0o0Tokcr2bbZBGpu7MlpXz6UpF/9ABuXuzBUdynKlM2dgN
	KoZLpNcWR5lobPpwYBA8EWlntzt/VWdpw+MdMpqoQk9fFUPUOMvnvyaVrjoF80xZYyETc8cm9iW
	l93Ctp2m6fJ8qWwH6L3yc=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1979948c88.11.1797069831456;
        Sat, 12 Dec 2026 02:03:51 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:51 -0800 (PST)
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
Subject: [PATCH 07/30] ALSA: cmipci: remove gameport support
Date: Sat, 12 Dec 2026 02:02:12 -0800
Message-ID: <20261212100235.42454-8-enelsonmoore@gmail.com>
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
it from the cmipci sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 Documentation/sound/cards/cmipci.rst       |  8 +--
 sound/pci/cmipci.c                         | 84 +---------------------
 3 files changed, 4 insertions(+), 90 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index e9b2c62157f9..fede8db2dde4 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -519,8 +519,6 @@ fm_port
     0 = disable
 soft_ac3
     Software-conversion of raw SPDIF packets (model 033 only) (default = 1)
-joystick_port
-    Joystick port address (0 = disable, 1 = auto-detect)
 
 This module supports autoprobe and multiple cards.
 
diff --git a/Documentation/sound/cards/cmipci.rst b/Documentation/sound/cards/cmipci.rst
index 9ea1de6ec4ce..623f5109a97b 100644
--- a/Documentation/sound/cards/cmipci.rst
+++ b/Documentation/sound/cards/cmipci.rst
@@ -254,12 +254,8 @@ I don't know why..
 CMI8768 and newer chips do not have the FM synth.
 
 
-Joystick and Modem
-------------------
-
-The legacy joystick is supported.  To enable the joystick support, pass
-joystick_port=1 module option.  The value 1 means the auto-detection.
-If the auto-detection fails, try to pass the exact I/O address.
+Modem
+-----
 
 The modem is enabled dynamically via a card control switch "Modem".
 
diff --git a/sound/pci/cmipci.c b/sound/pci/cmipci.c
index d120b7bbe024..ff34fc47589e 100644
--- a/sound/pci/cmipci.c
+++ b/sound/pci/cmipci.c
@@ -13,7 +13,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <sound/core.h>
@@ -31,19 +30,12 @@ MODULE_AUTHOR("Takashi Iwai <tiwai@suse.de>");
 MODULE_DESCRIPTION("C-Media CMI8x38 PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable switches */
 static long mpu_port[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] = 1};
 static long fm_port[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)]=1};
 static bool soft_ac3[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)]=1};
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS];
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for C-Media PCI soundcard.");
@@ -57,10 +49,6 @@ module_param_hw_array(fm_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(fm_port, "FM port.");
 module_param_array(soft_ac3, bool, NULL, 0444);
 MODULE_PARM_DESC(soft_ac3, "Software-conversion of raw SPDIF packets (model 033 only).");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address.");
-#endif
 
 /*
  * CM8x38 registers definition
@@ -480,10 +468,6 @@ struct cmipci {
 	/* external MIDI */
 	struct snd_rawmidi *rmidi;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
-
 	spinlock_t reg_lock;
 
 	unsigned int saved_regs[0x20];
@@ -2384,7 +2368,6 @@ DEFINE_SWITCH_ARG(exchange_dac, CM_REG_MISC_CTRL, CM_XCHGDAC, CM_XCHGDAC, 0, 0);
 DEFINE_BIT_SWITCH_ARG(fourch, CM_REG_MISC_CTRL, CM_N4SPK3D, 0, 0);
 // DEFINE_BIT_SWITCH_ARG(line_rear, CM_REG_MIXER1, CM_REAR2LIN, 1, 0);
 // DEFINE_BIT_SWITCH_ARG(line_bass, CM_REG_LEGACY_CTRL, CM_CENTR2LIN|CM_BASE2LIN, 0, 0);
-// DEFINE_BIT_SWITCH_ARG(joystick, CM_REG_FUNCTRL1, CM_JYSTK_EN, 0, 0); /* now module option */
 DEFINE_SWITCH_ARG(modem, CM_REG_MISC_CTRL, CM_FLINKON|CM_FLINKOFF, CM_FLINKON, 0, 0);
 
 #define DEFINE_SWITCH(sname, stype, sarg) \
@@ -2788,67 +2771,6 @@ static void query_chip(struct cmipci *cm)
 	}
 }
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_cmipci_create_gameport(struct cmipci *cm, int dev)
-{
-	static const int ports[] = { 0x201, 0x200, 0 }; /* FIXME: majority is 0x201? */
-	struct gameport *gp;
-	struct resource *r = NULL;
-	int i, io_port = 0;
-
-	if (joystick_port[dev] == 0)
-		return -ENODEV;
-
-	if (joystick_port[dev] == 1) { /* auto-detect */
-		for (i = 0; ports[i]; i++) {
-			io_port = ports[i];
-			r = devm_request_region(&cm->pci->dev, io_port, 1,
-						"CMIPCI gameport");
-			if (r)
-				break;
-		}
-	} else {
-		io_port = joystick_port[dev];
-		r = devm_request_region(&cm->pci->dev, io_port, 1,
-					"CMIPCI gameport");
-	}
-
-	if (!r) {
-		dev_warn(cm->card->dev, "cannot reserve joystick ports\n");
-		return -EBUSY;
-	}
-
-	cm->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(cm->card->dev, "cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-	gameport_set_name(gp, "C-Media Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(cm->pci));
-	gameport_set_dev_parent(gp, &cm->pci->dev);
-	gp->io = io_port;
-
-	snd_cmipci_set_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
-
-	gameport_register_port(cm->gameport);
-
-	return 0;
-}
-
-static void snd_cmipci_free_gameport(struct cmipci *cm)
-{
-	if (cm->gameport) {
-		gameport_unregister_port(cm->gameport);
-		cm->gameport = NULL;
-
-		snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
-	}
-}
-#else
-static inline int snd_cmipci_create_gameport(struct cmipci *cm, int dev) { return -ENOSYS; }
-static inline void snd_cmipci_free_gameport(struct cmipci *cm) { }
-#endif
-
 static void snd_cmipci_free(struct snd_card *card)
 {
 	struct cmipci *cm = card->private_data;
@@ -2863,8 +2785,6 @@ static void snd_cmipci_free(struct snd_card *card)
 
 	/* reset mixer */
 	snd_cmipci_mixer_write(cm, 0, 0);
-
-	snd_cmipci_free_gameport(cm);
 }
 
 static int snd_cmipci_create_fm(struct cmipci *cm, long fm_port)
@@ -3155,8 +3075,8 @@ static int snd_cmipci_create(struct snd_card *card, struct pci_dev *pci,
 	snd_cmipci_set_bit(cm, CM_REG_MISC_CTRL, CM_SPDIF48K|CM_SPDF_AC97);
 #endif /* USE_VAR48KRATE */
 
-	if (snd_cmipci_create_gameport(cm, dev) < 0)
-		snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
+	/* Disable gameport */
+	snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
 
 	return 0;
 }
-- 
2.43.0

