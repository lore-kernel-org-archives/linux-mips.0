Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070004;
	b=x5LvJqID50m4dOQ5q8ku5PcmW2LES+IDJAudcN5qgel59VqrCeO3mwngt3Y68biUKcKT
	 0O7iLtI2dXgKnU++ZAvZGSqn7S2mQhwl35slZXqCHt2IPy2chQBfUWNGWw+C2ktZOm1/1
	 cQbWgn0YQ37y2kj6ePjZEauYGnTFRt39KTluXTPdKhzpGqg9+A9D8rNnksnfbB77FnKLl
	 euIVWvkWBFZAjEgfZkNgdzTVOkAG/LXGkhTbF/52+QNK0vSfs0mq5f/2RZ9JQUtUAbhra
	 gRjJseSxuhYv97tHh6gQeKVyRzqtwr76tcLtgOiLoEskyClNENkoKvf3D48ImdARuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
	b=mfF6VfaHICQcydpDSHPRelal+c+KDLZd+gpBuA1C/RqEDOfjrP2qyrPyTv0QnXgrthTj
	 5CLbUFeF3UCX3GJyp6PjzXGzFyxs9SPKjfcGjBZvktEDcOnA2TRrnddfncm1aMBFB1Q5Q
	 acQoHiWpHPwalTVSJ1W3AmzuW1Ty5k3j8lHkPCdJ04nUQac0q5/a/o15PjdKuXMZ4gdgF
	 7HRbW/4jZHrOGv6hEqs9Mn00xmYI85hf2I88/+mauIrrXcJJWqDmd0eX5m/vY9RUCzpOK
	 jg5THgGlDSpT4fuKGHycpWNXMFzXHV9y3B2AEjJRJKhqJplir44Ui+p3IBQ6p+asayA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED59D606A31D
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED59D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso604960eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070003; x=1797674803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=yfqbEv4OJP/qJA+wmxbx9JQIagtg5DCsHckTqrfu/yela5rqyIFtwA3y9iINJTHLOV
         yl4toSWV3ogUppO3ulFTkZPXjJjSR7Pcwt2fRHpAuJpVRVSNM6MPyNQGbb80t6W0xVkD
         MYR9UaNGBFlYFgD+apkcWDR/C53WJyZGnbXJwRaB1nJ2pXFFXqS3euPTV3D3XLGEqE4k
         3shWzzl/A0MkB/v78vII6EvBepVsgqyWN6q1b6Qn7iVmbfyEaqGa6Sc/erQSisHyxbBA
         Diqh9GD2BOAeLY+DddfZXdztxz6aT27/Wrz32HRfWYLjtY0+zBu8j3a/wtFeT5e9zQIi
         KQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070003; x=1797674803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=pKiQMqll2RrPRRKI2HeCa/O1uT4eGC9fi2jprAGx+H6lxGUmwj+xD3nnJ3yBKL2XE/
         xTheb53sWU3Ck8855hxCP9FS9PwvPPj2fnbFfaXO32HYdKMXeG1RJdemEazzJnM76Twe
         NFn1Gi/9BeZSge8AO7KmoPS+PQ7WnTkcdY5n8MjgYfzorHtTo9hxK4+sd4K5uCkQ/GIH
         HEQgR7GtsxmqCuMVFvaC2BQokRYbojNqfn/YQIySDQHy1aMnXle7orVYVKYC3A2w+VPG
         /UAzvLwN/XS9O14kXc3gSP9Lin9ZARFrcdndAOJJrQQPIPa5DK6wdWUaiQfPP3PopZ7j
         HdTA==
X-Forwarded-Encrypted: i=1; AL+hErEbMh9/Sj3NIIIjO1HDxG2krMJyvrHnzXb3IMSQWtpjeziWRgrajm3tY0cJ34Rt3e+vF4jHgY3NNAn2@vger.kernel.org
X-Gm-Message-State: APuU4Z95pftFHaC+sVijmdqVYhCzgtv63jSr6ovbLFnHyFqWrDkDDu0Y
	1Uhy02W3yDNMoZSNA2IFydwovehG0QyAqKzDhQLNuXAyNL4MjtXEe4zw
X-Gm-Gg: AZFdTZe5ElHqD38scY/j7yE2Rq4E5RaU6rz73VFgrMPQWrY+tFufXhitT0FNYHFzrOE
	mMM6eryTa+MxqpWDguZqsX8EUEGp5985Se84rY+2ADzVKx35rU46XXbVCj8jwoaxWqxQdUxotZS
	Iy1mq3dg8ZN/WLLlGk8/Vl5yGvWioG0A3NJo2TQTD0kqhRysUIfdmcUN7L3HnQ9DCrD8eJZFt5m
	x5wS2NqAKQSvpi8CCoEgq31VFo87RfiqwyCOLlCLRGlZ0nA7UmhH+/YRxNP6MbtYZrvrmcweMLU
	4ECPl+4xrLLCLPi+fiOu/uRLsCnY9Z0ojmweLCBaZcvqzH7zj9FwIQyYVFr6fWM93GpWVjm44RK
	U4Y6aidsyKhnqhjxxCzWpzkaCkTC+uKBeFTSxfB4J6Xut0j3dWcMNZ4ahJxPIsydzPJrHiNrGca
	q1e3DNxncbgzL7mflJdli/ybiQHqqyaDdXAAnQGRd/Y0laerFmtmQOSG12zw8zuZY3DTk5Fy26W
	yr86S3XO6hanYPjlEa0XtALOBWBTRdmTgQCkMgWvYvu2epIUbi/36x1Ky//wssZzXOUtyptNYY0
	cYHLm8asguhNI+ZoGMKdXXTwNO46lPaUwuV5PePMvdZzQGjhOincUZlFrFpYd/ca5wT8sZCWXAl
	axs7UjWdzw4YIjbTdv5VOHCaRN129jBYM26yIejJsCbTwzJPFxqoyFFjiiLzDuJuR0zoGqSGmMj
	s+2P7Pb6u/w1IT/nuPvvs=
X-Received: by 2002:a05:701a:6985:10b0:188:e51:e86a with SMTP id a92af1059eb24-1b6251617a1mr289187c88.2.1797070003036;
        Sat, 12 Dec 2026 02:06:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:42 -0800 (PST)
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
Subject: [PATCH 24/30] ALSA: trident: remove gameport support
Date: Sat, 12 Dec 2026 02:02:29 -0800
Message-ID: <20261212100235.42454-25-enelsonmoore@gmail.com>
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
it from the trident sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/trident/trident.c      |   2 -
 sound/pci/trident/trident.h      |   3 -
 sound/pci/trident/trident_main.c | 103 -------------------------------
 3 files changed, 108 deletions(-)

diff --git a/sound/pci/trident/trident.c b/sound/pci/trident/trident.c
index 8dcbd022ca1f..e6611eeb06ff 100644
--- a/sound/pci/trident/trident.c
+++ b/sound/pci/trident/trident.c
@@ -128,8 +128,6 @@ static int snd_trident_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_trident_create_gameport(trident);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/trident/trident.h b/sound/pci/trident/trident.h
index ed2d4eecc704..da91f8e2a6d0 100644
--- a/sound/pci/trident/trident.h
+++ b/sound/pci/trident/trident.h
@@ -392,8 +392,6 @@ struct snd_trident {
 	struct snd_kcontrol *ctl_cvol;	/* center volume */
 
 	spinlock_t reg_lock;
-
-	struct gameport *gameport;
 };
 
 int snd_trident_create(struct snd_card *card,
@@ -401,7 +399,6 @@ int snd_trident_create(struct snd_card *card,
 		       int pcm_streams,
 		       int pcm_spdif_device,
 		       int max_wavetable_size);
-int snd_trident_create_gameport(struct snd_trident *trident);
 
 int snd_trident_pcm(struct snd_trident *trident, int device);
 int snd_trident_foldback_pcm(struct snd_trident *trident, int device);
diff --git a/sound/pci/trident/trident_main.c b/sound/pci/trident/trident_main.c
index fa8d7f271eaf..eaf2d5427dd5 100644
--- a/sound/pci/trident/trident_main.c
+++ b/sound/pci/trident/trident_main.c
@@ -19,7 +19,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
-#include <linux/gameport.h>
 #include <linux/dma-mapping.h>
 #include <linux/export.h>
 #include <linux/io.h>
@@ -3056,107 +3055,6 @@ static int snd_trident_mixer(struct snd_trident *trident, int pcm_spdif_device)
 	return err;
 }
 
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static unsigned char snd_trident_gameport_read(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return inb(TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static void snd_trident_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	outb(0xff, TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static int snd_trident_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-	int i;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	*buttons = (~inb(TRID_REG(chip, GAMEPORT_LEGACY)) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] = inw(TRID_REG(chip, GAMEPORT_AXES + i * 2));
-		if (axes[i] == 0xffff) axes[i] = -1;
-	}
-        
-        return 0;
-}
-
-static int snd_trident_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	switch (mode) {
-		case GAMEPORT_MODE_COOKED:
-			outb(GAMEPORT_MODE_ADC, TRID_REG(chip, GAMEPORT_GCR));
-			msleep(20);
-			return 0;
-		case GAMEPORT_MODE_RAW:
-			outb(0, TRID_REG(chip, GAMEPORT_GCR));
-			return 0;
-		default:
-			return -1;
-	}
-}
-
-int snd_trident_create_gameport(struct snd_trident *chip)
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
-	gameport_set_name(gp, "Trident 4DWave");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-
-	gameport_set_port_data(gp, chip);
-	gp->fuzz = 64;
-	gp->read = snd_trident_gameport_read;
-	gp->trigger = snd_trident_gameport_trigger;
-	gp->cooked_read = snd_trident_gameport_cooked_read;
-	gp->open = snd_trident_gameport_open;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_trident_free_gameport(struct snd_trident *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_trident_create_gameport(struct snd_trident *chip) { return -ENOSYS; }
-static inline void snd_trident_free_gameport(struct snd_trident *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 /*
  * delay for 1 tick
  */
@@ -3583,7 +3481,6 @@ static void snd_trident_free(struct snd_card *card)
 {
 	struct snd_trident *trident = card->private_data;
 
-	snd_trident_free_gameport(trident);
 	snd_trident_disable_eso(trident);
 	// Disable S/PDIF out
 	if (trident->device == TRIDENT_DEVICE_ID_NX)
-- 
2.43.0

