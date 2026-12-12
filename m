Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069965;
	b=pnBt9jnzzhOwKIAytqcRQLmgObsd5hqw70c3KX6OywHI8abr24douvpBMnsjrKNSpAuH
	 0cj7e0ub6rZyP1QdDr6RFRPEafD++OUHG+js6ler3P88UX/clVkDyNyT5/bsa301ZyKEb
	 SgZ6PCeWC+wpDBHCgj4iIQATC2Z90swlIGi7HcM3ZYg8upH6DogaAv2GEP5EYDxGt404j
	 CZfImBZtMoAe41Jj+ucxZNdaWVr9h4vkLHTctriTRyzjp4+KzZ/imRu8SNttaQRuVtU/x
	 qHA9NF31Yp8byFbFXwDteRFVl1ATSvjidVFWnO5SdnoF43xGyUtlSaP92hrCIBWc02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
	b=02kvGfLIJOLzlPWY8cvdeut+418OZL6ANzdIvi/o8qjm6AR87RcXcL0wIvSYGFAraY3A
	 IuYbSZvVoDIosbhH7H5gS3vWVy1wkqXFdE0IKXEkVYEo225voKEaUDb3ZkPYMSrAc7vzo
	 hYIVkfhWfAyCbtZveWkCH/E/RvVoqHYJXZY70xKW2IkYpXFR+mNPdzs41weimjYoxviKD
	 1Abv6nNZrLqkP99pND5e+BMGqca1enkl53+HiSbQUjyQgr0XYY6hzsJkNEZNpkcTgVhax
	 P+0O6ev+4Hg0kMM7ScDxoqNJMvzDcbUIueYQ9q7VFGsW0jLpFwY3EYPjmKqnEXl8ZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPHy4O56;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AE3606A31A
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPHy4O56
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso604776eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069963; x=1797674763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=vPHy4O56QNsSnnt86jVjzrXkFxY//ZYdkxEnT4W4Kfav5J6U46DXLFcx3y6IbP+mU2
         5nDZKtXeYpVD7kXsXNPW+VhPKIzpxxLMGh5JVm0XED6GdrsDh2JFmTGveuKwEWYJViho
         onUbJR2/HaX444CXx89j5nKLnirQeD0kmsT/P8O146OOpTn0sTduKe/rwQ21tugbQD9R
         a7TGPSaFuZ29tBaT8pGR9et0oG3jxqFfOwHJqW5ltpYt/ifb4a+pTI5kn+LNRhVxxnjX
         7r5mnq90xkDayclg19ONESmqsneFqNrneisKG6tg4stKtru2iXwfaasrWrg4H0AEr8vc
         xvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069963; x=1797674763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=pBAG2RrJlV/UWDr/I7dnGuOKQDGwheJDdHOFtD696rQaQLf+986TQmPZSX42+DY8XB
         5r8S2AYs9yZzIhJ5vdcGk/GQddlwlPG7oXqUUnkeS3/JJgTn/nb08T7BEX9MQpARGizg
         oVssHMlnMCT/Ta8DMBGoVTqC1uMyNSSO/jC+gmSeobLQD3euusaZ0jbss1Rk2lG/0PJ6
         WmLWbcWI2/ZrpiIup/MZl1HVeS9VG3FRAlALvKvbNuP1D94lwQDpcJJ1anrhnDGdj1lE
         vdwspW8h6n5bZBArci4bEsE3jBO2avihKKvMQudp0nnpbR0gdyR8aw9lPaSNovZ1XFfm
         cthQ==
X-Forwarded-Encrypted: i=1; AL+hErGDKNbGvZ+2wGGcM+95BM/9liF1DwScv4afUfhjvX711CgMUW96vl+x4cnVzl2HKVm0HA8+W1BvkGlE@vger.kernel.org
X-Gm-Message-State: AB4q+uG0GekwuxgdALi1bEPFkP55HJvYigbNjUAWet9pli/4pFp7W6Tf
	9lQyMT/aVLFOecQf5s0mw9/EmezcAVioXJqskmz/7DCn8Wj6nENYmv08
X-Gm-Gg: AZFdTZeCJFUpDO02y+vSG6VOJXoTdi+di1uTjRFaqRSuYUAZrppl5V4QG5xHhcksSUA
	DH75jDJaIHViOwpOiB/Cbhxrcihyth32UM/tZfbpynBCKwzVS6K6VhJ0iHK/ItjIidIDhODOb23
	8ws5rJCwNykc+yLT4uKyieg5R+aE6bwj7quYqtFvtlOKM9XNrrtV1OiPpmvIuJJhtULCuk4mIij
	XJDPTTEbglJwNA7AIgdbmCqQkoiYna1ZVRlvNuasDRBVn2mC/r2LRzjeYsKQTqASDNY2bpri7Jt
	L7bPxCx/wNlKoFbpJr8UD5ocwx3ijghhkDh8bMzdsNrjMDQJ35fEAcskr6Srn9Hzfho7y9/sxwS
	T8fBK/YfideyYFeKJ8kNcqN/DXrmeoYPIfOr628JtWtfOJk/EKjUOn4n4TBg/ZPgbjGeRlOR2X2
	CfcXPt0sy7g5PShG8i5hxMXhYXLz80TarMGIXSXalhaL+WksbJ1nI/if+6j8oTn5h+nBzaGUJld
	Iq3cNHmw1ccNVAcuk97ELEUtD9HBboehIZNWtEWBMjo+cFQhgtxOILmISsDWeIg7IVg57MobGX/
	9RnTuYMpYxK/fAVYliYAZZ5oYLINcMaBoKXA1LYRMIoQuNYkOaC+CX5OKqGjMOL+RO20nv+QLVh
	PrhftLu/4n5rcdAl9pkaM2ls070zG1GBiU1S/axb/s/YFKIvWA/caSlxGLiPYit7uAyQJOEBzpM
	VBrfTsOlCZT9yPcfEbiHI=
X-Received: by 2002:a05:7300:2d07:b0:369:5583:bf4c with SMTP id 5a478bee46e88-389fc953678mr519072eec.28.1797069963200;
        Sat, 12 Dec 2026 02:06:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:02 -0800 (PST)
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
Subject: [PATCH 19/30] ALSA: msnd-classic: remove gameport support
Date: Sat, 12 Dec 2026 02:02:24 -0800
Message-ID: <20261212100235.42454-20-enelsonmoore@gmail.com>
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
it from the msnd-classic sound driver. (The msnd-classic driver uses
the same source file as msnd-pinnacle, with a macro used to
differentiate them.)

Also remove a stale reference to manual configuration of the Linux
MPU-401 driver, which is no longer necessary.

Code related to gameport configuration remains inside the shell archive
Documentation/sound/cards/multisound.sh because removing it would
require regenerating the archive, and that is not worth the effort for
such old hardware.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 Documentation/sound/cards/multisound.sh    | 28 +++++-----------------
 sound/isa/msnd/msnd_pinnacle.c             | 16 -------------
 3 files changed, 6 insertions(+), 40 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 1c075b89c208..44f98d1abd72 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1568,8 +1568,6 @@ ide_io1
     IDE port #1
 ide_irq
     IDE irq#
-joystick_io
-    Joystick I/O port
 
 The driver requires firmware files ``turtlebeach/msndinit.bin`` and
 ``turtlebeach/msndperm.bin`` in the proper firmware directory.
diff --git a/Documentation/sound/cards/multisound.sh b/Documentation/sound/cards/multisound.sh
index a915a1affcde..e6afcb16bc3d 100755
--- a/Documentation/sound/cards/multisound.sh
+++ b/Documentation/sound/cards/multisound.sh
@@ -76,10 +76,10 @@
 #  The Pinnacle and Fiji cards have an extra config port, either
 #  0x250, 0x260 or 0x270.  This port can be disabled to have the card
 #  configured strictly through PnP, however you lose the ability to
-#  access the IDE controller and joystick devices on this card when
-#  using PnP.  The included pinnaclecfg program in this shell archive
-#  can be used to configure the card in non-PnP mode, and in PnP mode
-#  you can use isapnptools.  These are described briefly here.
+#  access the IDE controller on this card when using PnP.  The included
+#  pinnaclecfg program in this shell archive can be used to configure
+#  the card in non-PnP mode, and in PnP mode you can use isapnptools.
+#  These are described briefly here.
 #
 #  pinnaclecfg is not required; you can use the snd-msnd-pinnacle module
 #  to fully configure the card as well.  However, pinnaclecfg can be
@@ -128,7 +128,7 @@
 #
 #  The second way is by running the card in non-PnP mode.  This
 #  actually has some advantages in that you can access some other
-#  devices on the card, such as the joystick and IDE controller.  To
+#  devices on the card, such as the IDE controller.  To
 #  configure the card, unpack this shell archive and build the
 #  pinnaclecfg program.  Using this program, you can assign the
 #  resource values to the card's devices, or disable the devices.  As
@@ -197,18 +197,6 @@
 #  insmod snd
 #  insmod mpu401 io=0x330 irq=9
 #
-# * To setup the joystick port on the Pinnacle in non-PnP mode (though
-#   you have to find the actual Linux joystick driver elsewhere), you
-#   can use pinnaclecfg:
-#
-#   pinnaclecfg 0x250 joystick 0x200
-#
-#  -- OR you can configure this using snd-msnd-pinnacle with the following:
-#
-#  modprobe snd
-#  insmod snd-msnd-lib
-#  insmod snd-msnd-pinnacle cfg=0x250 io=0x290 irq=5 mem=0xd0000 joystick_io=0x200
-#
 #
 #  snd-msnd-classic, snd-msnd-pinnacle Required Options
 #  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -267,17 +255,13 @@
 #
 #  When the Pinnacle is in non-PnP mode, you can use the following
 #  options to configure particular devices.  If a full specification
-#  for a device is not given, then the device is not configured.  Note
-#  that you still must use a Linux driver for any of these devices
-#  once their resources are setup (such as the Linux joystick driver,
-#  or the MPU401 driver from OSS for the Kurzweil synth).
+#  for a device is not given, then the device is not configured.
 #
 #  mpu_io               I/O port of MPU (on-board Kurzweil synth)
 #  mpu_irq              IRQ of MPU (on-board Kurzweil synth)
 #  ide_io0		First I/O port of IDE controller
 #  ide_io1		Second I/O port of IDE controller
 #  ide_irq		IRQ IDE controller
-#  joystick_io          I/O port of joystick
 #
 #
 #  Obtaining and Creating Firmware Files
diff --git a/sound/isa/msnd/msnd_pinnacle.c b/sound/isa/msnd/msnd_pinnacle.c
index eac6e22362cc..55840ebe44a8 100644
--- a/sound/isa/msnd/msnd_pinnacle.c
+++ b/sound/isa/msnd/msnd_pinnacle.c
@@ -732,7 +732,6 @@ static long ide_io0[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static long ide_io1[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static int ide_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 
-static long joystick_io[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 /* If we have the digital daugherboard... */
 static int digital[SNDRV_CARDS];
 
@@ -774,7 +773,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 module_param_hw_array(ide_io0, long, ioport, NULL, 0444);
 module_param_hw_array(ide_io1, long, ioport, NULL, 0444);
 module_param_hw_array(ide_irq, int, irq, NULL, 0444);
-module_param_hw_array(joystick_io, long, ioport, NULL, 0444);
 #endif
 
 
@@ -953,20 +951,6 @@ static int snd_msnd_isa_probe(struct device *pdev, unsigned int idx)
 		if (err)
 			return err;
 	}
-
-	/* Joystick */
-	if (joystick_io[idx] != SNDRV_AUTO_PORT) {
-		dev_info(pdev, LOGNAME
-		       ": Configuring joystick to I/O 0x%lx\n",
-		       joystick_io[idx]);
-		err = snd_msnd_write_cfg_logical(chip, cfg[idx], 3,
-						 joystick_io[idx], 0,
-						 0, 0);
-
-		if (err)
-			return err;
-	}
-
 #endif /* MSND_CLASSIC */
 
 	set_default_audio_parameters(chip);
-- 
2.43.0

