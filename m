Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070023;
	b=imTlWFTla2Y9lehXILdg/+ON8EnONC104liQ7l+h+bczNZ53TMHZswGfK3tkReclo1wT
	 H/aVkJZ4p5Njgn+1rV9I9q6r4lOwuCEoPqmXiunoKaMrM10ukmqUBk7TFKQLbZV2B4nFc
	 X3tHo6J7hEQrG3eAYr9yI2eNMydY4OJj7VtNC+VhzFKZJG/WCSTptm0xtROMDbbXBNY10
	 NwOTRAXCcX6cJMNiKakKOYhDvQabD4AbZZyExLVeED14bfK2ZrLVJrcMv8z9GwJTnYOs+
	 sdigPFwi9wiUerDsSU7ODZonJHWiBK82tWA4ZX+XVDT9+ep+EwNjA1wKyb3z6iBmOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
	b=3BXUW8mEblPeM29SHQ63br8pcPh3jZCn16aQYB4NW4TME5im5+uu9a/G1NJogUjBhfpM
	 Il37PL5RpYHVZh1nKYeKx3tAxBiP3EZ3MzxxvbKdcz6XnbA2RxUSL/4IE5JXISOnLJBTd
	 VEF71Ubj+ZuvA6aYUEfrKoVgyCekd0encY+kFl3giZKF8EAi4OfaFLedcA+fnFH7dxDx9
	 2V/Yi7m7eShZDNv2p/HKLiHRIy/8k7jADCU5FiXJ5EcwDDXtDZd/vc4OJkbCo7xLLIxV4
	 MgckJyefqJfSiWC9J5jl9SiVdd8LUl8Q1atbt2GVH7clY56S8tMNnfiNZUbkU0m0DfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBeoPZMa;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1045606A31D
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1045606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBeoPZMa
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so605025c88.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070022; x=1797674822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
        b=kBeoPZMaowT82iL1vgzdgwg5NVeTGpvKHR25cUcA93jEv4QUwor4ThqhC+o2cVDFM9
         4VFE8kCDWj/syfAG4uVYq07rX/CZva5un5OW7vCIhf7YW6JViPm6eOUfBhmqUWsN+hO1
         kEDfbOenldoTo4wKsIoOvtzrHqqO38ziT9idKUCxhfartLamd2R6KF3b74RpX5BslGcw
         PQSba+sy+0LYffiBkHUvtuutTIPN7eqwqL34RqJPV6xIKgwSFiIHKLNPBSFg5yZfpXJb
         wFD/pL7GrS2OFEfCIxKwkrtyud49jX78iM6dVbkw1GBAYIc7IDl0EhI3chlnS7hHvbxE
         UsgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070022; x=1797674822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
        b=bO3EeZ/KabG4KumvuqJT3AHR1fTDSsuAByoxUMNEXz2/37W0fvpmr54YhuOSdy/hKv
         V1xge0KTjGM/cPZhMHC+q3QCnUSGtVS51et4q2bi+TW77IQIQhR/6zwTJ/1/PN1ZauvD
         AI6xQ022Q7zg8IMzpv60ZSw5Fjy1qT6Qvsuo48ZrHohBhn2WCbcUqYonssVw1DL8EOzy
         lrs8ua2PzcCIUO4FfWyORfdlDmrCMQjyow8/v4L+rswwX3FR4+Y9edUlLPIdBH20Zv3o
         mfv7hP+wQXaYb5+ukPqFdoScpWyxGoxxw/YDLSCzk91UXcPltovuXEkCQkaPm1zwB3sD
         F2Ww==
X-Forwarded-Encrypted: i=1; AL+hErE0TGveuFXaJrnfC5dadPTKMsAcuKAtq6/vhKKfPQa12ENgUZ7Lw9lbwpxrZjHibKLAel7pSGE7Wn2x@vger.kernel.org
X-Gm-Message-State: APuU4Z+LUzH8s6wmDnUswlu+PPLAUYnZF3s9x8X5YQEf2vOYvbhaVfNG
	DaByWKEDjmJRTpjv7otWXQWsU940LW8P2fNWLfvX2mJ7e8mtFEl+FNqJ
X-Gm-Gg: AZFdTZcp9L4aU/8sfbXmi0QuxDLLLEIEFB2+oKjtWcUW2id8+rWVIGySm26A6zJtsJR
	iS4kXn5PQTpGo+REsXUUtFIr6xy7e5wENmJYaRhnbUjMpTBwXY0ReIlnIpBhaWZRaUFDpVqShoh
	sxGpp8XhuKPUw+ibEAro1H/382eVnvTrLFbVs1bIp13p3LbMLq9OPn3fR7cVwG0fXefoAQbBNfh
	B+uhKAuFqNGSBbYsvLwfcBMCc8pYZvNMMQia2YHLwKJ2cSxW51tPe7fNXCQgByqa6IUKX1fhoxK
	IYAQxGjXqjRDv50GDihD9IzfEmSqP3axONQY1kIWegXYdoFEKZR6LWxkPTYsL8UbMC57bAtYfzH
	R+lx3mdqg6hg/brmlZfoP4dnRwUzXMVV5NMkZ/JeKoFIv711CnFLzjgyrISAk2KzBO1GeFOBfa+
	aYfgerCPzaO5UTS2yoaebElLmRZuMjFq5Rf/JQEnf1PvE19WVAE0WiLLvywRKwdIdsVa74Fp6Bp
	it+SB3x9sZX/eBBVgGZF7X3XbHHWbJqrIQGe+LH+RLL677QFoxpk400iFhEcaM78HhTvM8UyQlm
	fVUIE6mPhXISMkC/lWzaoAPSZf4kl5waEW7g44X6ULau9Cq4TIEZjGW4CKqM4vpn7djcLHNYbAy
	7y2DP0ilfB0sCAWLLEzIqUl+T3qlezryZ1/J5x/SX2T2P8++5CIaDw7THkxb4oqFPkLErfiw2TS
	JtBh5vcbdRNpatG1+ICCo=
X-Received: by 2002:a05:7023:cd6:20b0:1b6:21ef:d44e with SMTP id a92af1059eb24-1b62529f7ccmr270972c88.20.1797070021849;
        Sat, 12 Dec 2026 02:07:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:01 -0800 (PST)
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
Subject: [PATCH 26/30] ALSA: ymfpci: remove gameport support
Date: Sat, 12 Dec 2026 02:02:31 -0800
Message-ID: <20261212100235.42454-27-enelsonmoore@gmail.com>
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
it from the ymfpci sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   3 -
 sound/pci/ymfpci/ymfpci.c                  | 104 ---------------------
 sound/pci/ymfpci/ymfpci.h                  |  13 ---
 sound/pci/ymfpci/ymfpci_main.c             |   2 -
 4 files changed, 122 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 7ed1611b531d..b256431d5a6b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2581,9 +2581,6 @@ mpu_port
 fm_port
     0x388,0x398,0x3a0,0x3a8, 0 (disable) by default
     1 (auto-detect for YMF744/754 only)
-joystick_port
-    0x201,0x202,0x204,0x205, 0 (disable) by default,
-    1 (auto-detect)
 rear_switch
     enable shared rear/line-in switch (bool)
 
diff --git a/sound/pci/ymfpci/ymfpci.c b/sound/pci/ymfpci/ymfpci.c
index 5e8c7e318138..eadf1fb48c71 100644
--- a/sound/pci/ymfpci/ymfpci.c
+++ b/sound/pci/ymfpci/ymfpci.c
@@ -23,9 +23,6 @@ static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
 static long fm_port[SNDRV_CARDS];
 static long mpu_port[SNDRV_CARDS];
-#ifdef SUPPORT_JOYSTICK
-static long joystick_port[SNDRV_CARDS];
-#endif
 static bool rear_switch[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
@@ -38,10 +35,6 @@ module_param_hw_array(mpu_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU-401 Port.");
 module_param_hw_array(fm_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(fm_port, "FM OPL-3 Port.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, long, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address");
-#endif
 module_param_array(rear_switch, bool, NULL, 0444);
 MODULE_PARM_DESC(rear_switch, "Enable shared rear/line-in switch");
 
@@ -57,101 +50,6 @@ static const struct pci_device_id snd_ymfpci_ids[] = {
 
 MODULE_DEVICE_TABLE(pci, snd_ymfpci_ids);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_ymfpci_create_gameport(struct snd_ymfpci *chip, int dev,
-				      int legacy_ctrl, int legacy_ctrl2)
-{
-	struct gameport *gp;
-	struct resource *r = NULL;
-	int io_port = joystick_port[dev];
-
-	if (!io_port)
-		return -ENODEV;
-
-	if (chip->pci->device >= 0x0010) { /* YMF 744/754 */
-
-		if (io_port == 1) {
-			/* auto-detect */
-			io_port = pci_resource_start(chip->pci, 2);
-			if (!io_port)
-				return -ENODEV;
-		}
-	} else {
-		if (io_port == 1) {
-			/* auto-detect */
-			for (io_port = 0x201; io_port <= 0x205; io_port++) {
-				if (io_port == 0x203)
-					continue;
-				r = request_region(io_port, 1, "YMFPCI gameport");
-				if (r)
-					break;
-			}
-			if (!r) {
-				dev_err(chip->card->dev,
-					"no gameport ports available\n");
-				return -EBUSY;
-			}
-		}
-		switch (io_port) {
-		case 0x201: legacy_ctrl2 |= 0 << 6; break;
-		case 0x202: legacy_ctrl2 |= 1 << 6; break;
-		case 0x204: legacy_ctrl2 |= 2 << 6; break;
-		case 0x205: legacy_ctrl2 |= 3 << 6; break;
-		default:
-			if (io_port > 0)
-				dev_err(chip->card->dev,
-					"The %s does not support arbitrary IO ports for the game port (requested 0x%x)\n",
-					chip->card->shortname, (unsigned int)io_port);
-			return -EINVAL;
-		}
-	}
-
-	if (!r) {
-		r = devm_request_region(&chip->pci->dev, io_port, 1,
-					"YMFPCI gameport");
-		if (!r) {
-			dev_err(chip->card->dev,
-				"joystick port %#x is in use.\n", io_port);
-			return -EBUSY;
-		}
-	}
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-
-	gameport_set_name(gp, "Yamaha YMF Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = io_port;
-
-	if (chip->pci->device >= 0x0010) /* YMF 744/754 */
-		pci_write_config_word(chip->pci, PCIR_DSXG_JOYBASE, io_port);
-
-	pci_write_config_word(chip->pci, PCIR_DSXG_LEGACY, legacy_ctrl | YMFPCI_LEGACY_JPEN);
-	pci_write_config_word(chip->pci, PCIR_DSXG_ELEGACY, legacy_ctrl2);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_ymfpci_create_gameport(struct snd_ymfpci *chip, int dev, int l, int l2) { return -ENOSYS; }
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static int snd_card_ymfpci_probe(struct pci_dev *pci,
 				 const struct pci_device_id *pci_id)
 {
@@ -337,8 +235,6 @@ static int snd_card_ymfpci_probe(struct pci_dev *pci,
 		}
 	}
 
-	snd_ymfpci_create_gameport(chip, dev, legacy_ctrl, legacy_ctrl2);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/ymfpci/ymfpci.h b/sound/pci/ymfpci/ymfpci.h
index a408785cfa1b..415b96a06116 100644
--- a/sound/pci/ymfpci/ymfpci.h
+++ b/sound/pci/ymfpci/ymfpci.h
@@ -11,7 +11,6 @@
 #include <sound/rawmidi.h>
 #include <sound/ac97_codec.h>
 #include <sound/timer.h>
-#include <linux/gameport.h>
 
 /*
  *  Direct registers
@@ -161,14 +160,6 @@
 #define YMFPCI_LEGACY2_IMOD	(1 << 15)	/* legacy IRQ mode */
 /* SIEN:IMOD 0:0 = legacy irq, 0:1 = INTA, 1:0 = serialized IRQ */
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK
-#endif
-
-/*
- *
- */
-
 struct snd_ymfpci_playback_bank {
 	__le32 format;
 	__le32 loop_default;
@@ -320,9 +311,6 @@ struct snd_ymfpci {
 	void __iomem *reg_area_virt;
 
 	u16 old_legacy_ctrl;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 
 	struct snd_dma_buffer *work_ptr;
 
@@ -396,7 +384,6 @@ struct snd_ymfpci {
 int snd_ymfpci_create(struct snd_card *card,
 		      struct pci_dev *pci,
 		      u16 old_legacy_ctrl);
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip);
 
 extern const struct dev_pm_ops snd_ymfpci_pm;
 
diff --git a/sound/pci/ymfpci/ymfpci_main.c b/sound/pci/ymfpci/ymfpci_main.c
index 2ccb976e68e0..9ecb4c6eb7db 100644
--- a/sound/pci/ymfpci/ymfpci_main.c
+++ b/sound/pci/ymfpci/ymfpci_main.c
@@ -2173,8 +2173,6 @@ static void snd_ymfpci_free(struct snd_card *card)
 
 	snd_ymfpci_ac3_done(chip);
 
-	snd_ymfpci_free_gameport(chip);
-	
 	pci_write_config_word(chip->pci, PCIR_DSXG_LEGACY, chip->old_legacy_ctrl);
 	
 	release_firmware(chip->dsp_microcode);
-- 
2.43.0

