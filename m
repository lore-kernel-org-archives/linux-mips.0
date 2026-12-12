Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069851;
	b=P+itTv94pk8GZdELdmnWCewkMbStvbYe+TBLXLH7JPyw5+cUqT3rZdVweU6ry3Yao/fH
	 3TMLTEigodoFpcMbEe75Tx4kikAUpjGurPUiRtzu7Ny1NfDtBKYslgggnJe9C6/1rMgTu
	 n/AZKkIEILE7xbDlPAzhMhSj77a0+34MwH78I+WOWWUAgxoQRh1gojF8Vt4LkcZrhIDtT
	 /u2smrRiaJyYTj1P979a8IyR8KA8J8LUh0wgPGzaBVKhS9f2RqyqjSHZkM6+5qO5THdio
	 Xos4DNmYRGJ+m/NwxtiMIkGgnxVaB1rp23DRw8jru0uuNfs5xx3Hj/X1aqearQ5sUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
	b=sBa8JqghcmZ+RGotuVe0d+fBXh0tofdr7lw6iwmgqU6jbrqDNN8gaes4Ygc1lGA+Vq63
	 WB7+XG99XZkKxn/4f+F1S8g6nhBibqRcKgFAu14/8mdduK48kmv9R+Sv9waY/jXL1sWMr
	 EzDSj3xZw/EONMbzhn3o4mff+Q6OM9R9Vv/40VtMPyEm1ix91lhhPnau4G1rBPr9dQFVw
	 jeRkko2GpgYwdtc6uvZ0HLyTeEXzprzjcZsi3sDJ18SJSmqmXcn8G6bvHVJOi2jTv20xb
	 pz3OyZj76h7Q7mcwTe9WBhTnVzL2lW8UN+lL3qvaEwTrLIE/IAN2++rPKKWvGSJcu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM;
	arc=none smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA55606A68C
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA55606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079896c88.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069849; x=1797674649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=yK9WyHoMUe9cLbA+hGpt8mHMF4HQ4IUOjhIUejoUwxEoWArKIwm9ugrOK00P0p0S9S
         OHwgmviFT8M4EHxkXnlZxUvxwQQhw7OPLU5L1GwHTZn+VsVEJfcYKdqbCQZPEU7SP8jf
         Dw7HIr8J0SmwOmS7uGNCrceXbZ7KyZWF+dcwMXsvD4GysXZBGLbPWBdqpJ8uwE9SjDpp
         uAKTobyujUusm98RxWO0MSUoS0fYUWKkMHOLgKr64CfxsYGMd7bp26CxchDsaaifsBOL
         1APqtGfetlo5Q6yu9P6Wdh6fRjNm07/JAldPlWZGxgtyC6I302tmIUl+foamaDhTy4gE
         ZYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069849; x=1797674649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=fxdz4gJa8y4pJVuOjW9PAss+9+j0e53XKkL0lfvbiDJhC19jVnBbOezrMi7Fg982mx
         +EemYyXjOayTnu9Et0ovrcD2np2L95OCZf6JG0JyAN78RM9qQTiO8AjaaL+9Pwe8Aa4W
         zXzVLV4tunpg0rA6RQa4yZN90DOm8kuByBbWGWRLDh4K/K+nmVgyKuGzI+5OUDOmdMTo
         0YwmiVh9vffT9Q4lxuj8Sx58+6NhzTd4R6Ms9fxEkMx/1VGDikthMz0C8t3/w9NOyf9U
         OT6Sm5qyUYwHw10zOOi2z6h8yvR6ULfL0TxDjjoGPrEkQFWbyZkZOLJBDgkIO+Nt4zVq
         dSPA==
X-Forwarded-Encrypted: i=1; AL+hErE6FKbJLC9Y9n/1KxVhg0KwGfkOR/+oLQp2Di14AAsPjjBY+8wxgQU6nakKHibQ5L+c2GpftonQtFDT@vger.kernel.org
X-Gm-Message-State: APuU4Z/w0EuWflCN8hGc1GQUfpjVoJ8lLXJzWd1Ty4OhtpZWUyOPhz4c
	b/ARMZ8boUrJ2LNn/nMXb86yaxchjryXLR1ysp4k16o7uEq6FteLX29r
X-Gm-Gg: AZFdTZcOd06sl1bOdHawjAJjP4yjGiHTw9hKlvQHDHT4+4v+N3IuyRf5ZznEgfu65YP
	JNnXHqWLaI6FbliLA8MazGvep8n+kppYQa1qrIeKshdJenjcheIgBfVKPNFguCHRaX3ECCfVNVO
	t5BwxkW52o715Z/z3x0JJusj6sKEkXdbMVMLyUGBjbG+lmYxqlZk+wHdJTVZWiqaPJ08oALIXsw
	RUuyZmhWISkdKtPFGsk5k5fyDM/vHupFZN5XYmt32wWD6YXRhfERUbqFMcEh/yomX6KfG0w3eRf
	A3x7jx6td/ii/9mtUUyGpsMKTmbJQ81h0UpxYFSP36juWZeoN+EEd98U7BSDnpgNkLnyH6yuIKz
	X0oLOy5qnZS/0AQr9NNrvifZuoAxAZ/CjJXEWHrFcyCiW8di40jWq1hSb01BhR2kBNP+e3chnpg
	DOID/my1wLagLo166/xONgcKGfifq96CDOcsCsd1rS5x+bEgMOR0/sWqvd1jObgSymKy6NZ6Ayc
	NVQT5DyNKP/vKUEaZ5+9DgbVD8odkBBHCSvBBB1nP/hZfDDa3DSdAd2WhwLWkhKNeG+PR/RvJft
	k9DderQjBjkEmOewaKE+s4hi14H0vLOmKvpf76dEa5o3EYw1PWifRtQq4An8uhP1NlzD+Tn+Ksx
	oeACcuFvwBcdzTaHJgIgfal+UTT5I24B6jTXa85OL5PrHWjzJb5VWAP7wpW0vgx9HX/LzETL930
	702SyHmWpWh0LygGBhkRc=
X-Received: by 2002:a05:701b:4651:20b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b62145804fmr1061777c88.19.1797069848959;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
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
Subject: [PATCH 09/30] ALSA: cs46xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:14 -0800
Message-ID: <20261212100235.42454-10-enelsonmoore@gmail.com>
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
it from the cs46xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs46xx/cs46xx.c     |   2 -
 sound/pci/cs46xx/cs46xx.h     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c | 106 ----------------------------------
 3 files changed, 111 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx.c b/sound/pci/cs46xx/cs46xx.c
index a4a0b36290d9..c22becac4c18 100644
--- a/sound/pci/cs46xx/cs46xx.c
+++ b/sound/pci/cs46xx/cs46xx.c
@@ -105,8 +105,6 @@ static int snd_card_cs46xx_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_cs46xx_gameport(chip);
-
 	strscpy(card->driver, "CS46xx");
 	strscpy(card->shortname, "Sound Fusion CS46xx");
 	sprintf(card->longname, "%s at 0x%lx/0x%lx, irq %i",
diff --git a/sound/pci/cs46xx/cs46xx.h b/sound/pci/cs46xx/cs46xx.h
index c4f0a0b94270..fafce27e1205 100644
--- a/sound/pci/cs46xx/cs46xx.h
+++ b/sound/pci/cs46xx/cs46xx.h
@@ -1690,8 +1690,6 @@ struct snd_cs46xx {
 	int accept_valid;	/* accept mmap valid (for OSS) */
 	int in_suspend;
 
-	struct gameport *gameport;
-
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	struct mutex spos_mutex;
 
@@ -1727,6 +1725,5 @@ int snd_cs46xx_pcm_center_lfe(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_mixer(struct snd_cs46xx *chip, int spdif_device);
 int snd_cs46xx_midi(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_start_dsp(struct snd_cs46xx *chip);
-int snd_cs46xx_gameport(struct snd_cs46xx *chip);
 
 #endif /* __SOUND_CS46XX_H */
diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..1800050fde2d 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -37,7 +37,6 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/mutex.h>
 #include <linux/export.h>
 #include <linux/module.h>
@@ -2631,109 +2630,6 @@ int snd_cs46xx_midi(struct snd_cs46xx *chip, int device)
 	return 0;
 }
 
-
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs46xx_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs46xx_pokeBA0(chip, BA0_JSPT, 0xFF);  //outb(gameport->io, 0xFF);
-}
-
-static unsigned char snd_cs46xx_gameport_read(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs46xx_peekBA0(chip, BA0_JSPT); //inb(gameport->io);
-}
-
-static int snd_cs46xx_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs46xx_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs46xx_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs46xx_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for(jst=0;jst<4;++jst)
-		if(axes[jst]==0xFFFF) axes[jst] = -1;
-	return 0;
-}
-
-static int snd_cs46xx_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-int snd_cs46xx_gameport(struct snd_cs46xx *chip)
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
-	gameport_set_name(gp, "CS46xx Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_cs46xx_gameport_open;
-	gp->read = snd_cs46xx_gameport_read;
-	gp->trigger = snd_cs46xx_gameport_trigger;
-	gp->cooked_read = snd_cs46xx_gameport_cooked_read;
-
-	snd_cs46xx_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs46xx_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_cs46xx_gameport(struct snd_cs46xx *chip) { return -ENOSYS; }
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 #ifdef CONFIG_SND_PROC_FS
 /*
  *  proc interface
@@ -2848,8 +2744,6 @@ static void snd_cs46xx_free(struct snd_card *card)
 	if (chip->active_ctrl)
 		chip->active_ctrl(chip, 1);
 
-	snd_cs46xx_remove_gameport(chip);
-
 	if (chip->amplifier_ctrl)
 		chip->amplifier_ctrl(chip, -chip->amplifier); /* force to off */
 	
-- 
2.43.0

