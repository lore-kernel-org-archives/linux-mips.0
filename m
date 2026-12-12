Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069977;
	b=rFpMwSnJG+LGDd4DLSh4J38KyGw0oTpAjJyKVPAociVi4pyLI3JRqoFf9xXKn2+xrnJP
	 ipRW7DoDlpl1tiBXqqB1pb5AhdsLKnYp+czFOdLCX4olt5/EOkXVmO0oU23Dqw6Hn/2eo
	 oCqG5GBTYbPrl9FFPJuaVxuSSfjjhzv3clAdAMAYY6Z52mzoGE+gR0MlaelrAulZsjI4G
	 ZtkJsdrrfPNqNWFoxIXKUtJqVO9VmhO+N/f0iqqnPzGf8m5jmaj/UK2506ZMpcdjPpegt
	 X9+t5Sb9K1cAG4stgr8FBTgnq6w658Zg7v+8ZJkX0IkGUWv0n9TNT2gesnMPvlW/rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
	b=3gyGwJGjTM25B3X8FXwro22FJj0aU/oXVOwHpihFjxWx91KFGxmg9JQsmg/Q7Ye1ph7+
	 p0hpWBNtoTD/Z+pfgv5uCNBtlk2zRjrfO24OLF7YJ2HEqK310hE7V4I/yvznAYlZj35cy
	 sfkjQvrXdGrwh94EJ768jJYitGPIz8q+CMB1Sdn0dlM9qv+cbsHzH4P+bBqQG2yqfNZuh
	 sGV1m1w5P3PjUUD07Umrt7YP8pHR0ker67HhbRup54/Gf3M0+Hq6EpR8RrfuowaNFRuUI
	 uCUwPtN7lPuJ3FV/BanjT079jakHOum7dRyLPycUSKGpNgWSLewHakkvN5bgQIjzQ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69671606A331
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69671606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578682eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069977; x=1797674777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=Vz2Yr8UG4bh8TLplDfBxjmvdcxSOaB/6OFp+Bh6B52J4BMWrjkvxWDuKmLomH/ky3f
         OrD0rccOMq7GRMrqB+7ywdqpmuoDU1DCxYDU3QbNPdMn7TSe0ghJxAj3Q6SSrznZAGWi
         ExSuDA18MINlZU38lhBfo2FnD/GOJZjh64Fgh1rFNWmvkXWpPAPaxDkmogGSsTZRCmNd
         JUNs9O9DZMzS4DBpR3Z7uLUoSxgjpRp7FVL/ILYmuAZggl3lOh/UZT9jgfDJrPVbxFUa
         FPKXv2akDGTCbe+jbqCJ15PUwvIH2y+imPTYXDvCDAhZcDl7j39yhDfSqLmPy2UK133Z
         wfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069977; x=1797674777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=wZWopm0uky/yASmW1eB2dMpmrlTQc9RLaF5wAg3n+7y124U204tPz2sm/sNoHZgsIv
         lT256c4E8aeLe+Dm+E+LSz3ELPC1Fyqp1//ej0LgRnKaos7DiPNQfiqZs1wZ94mFPtcK
         EGtgiT0mL3RNSrLnFOorltO3OhD1DWyBiw1mD6SBPcvF3vgYHSvAYoeSb2DkOSUZfvDL
         r45slveAz8DAW8JXshClOyk0/2orIRuZzIh7E9vFCFKRbvI8tZiHlebccGxgsHec9ic6
         FRosWuNqRkbNPigySDJ8UIK4PfPa4j2QdVrzLXXSNFkzwiEILjw0N1XOhTt7i0/KnfJg
         FUMQ==
X-Forwarded-Encrypted: i=1; AL+hErGZVFMHiw1nwzHjHxBJALh8HFnMENcDAvzYjD9ocks5T/jRFuE2wgUDBywPPNlec7WtBveCKzPJOn6l@vger.kernel.org
X-Gm-Message-State: APuU4Z8gSDDYtz7j0rkPRBKBsnZLfS4znobj3taTEzQ5RH2GyYGGLViI
	UODbfy6q/4VP42zUAw3mVeQt0R/kv2MozUmRikSIlxtf17Azg6/k8w2p
X-Gm-Gg: AZFdTZfVUA+J86CS7qTdi+cTNfK4nsOvpnydiVLb6CP+4tU31ISohWdavjZ3Hojpyr6
	JIm0wyO45KHjc499jcJvi55CdcTs3WEuAtcZnmmKwyIRh21QPh3VXRnEF3emF1RDafcVWOk8ykj
	+XrSc4K7el2EzleMH/E4BCDIuH4reRTKQUKzC88q1MG2PGmJEw03py72GeAHzgcGnEcr9rqWZif
	DWlR57/oqhSU3hBbi1SdekcaQsviELKo5Y5LF+BlFP3WLl6leB1jJNTuDeIJuYGdUMqScTFQ95i
	ktYfE4cl4GxT5yEYOyd0eBWTMmGYKlAwvHK/6HlKMdfjWqx1i2DgueCEx1dgH/x5W3SamXqe9jn
	jJg+sLre/NwqlVCyyT/+pvT6d3dGYfCcx6OqCRWkTRW26GSo4TWqgm1qE6+3MaagTjTQ0tfho4C
	ESHVi7oOAycJjr5QMknOgAaQx3vSfLZym4lINrE+g2nP/ANuZNRq1/cnJcpxsPwm5toDE2eoHQ+
	6FH0n90s0vxxmj0jqapkSyTAHp6LqHFxHPkZPLQqSX2OHTNgOCPmQYaYpl8D/A+hPbDnuv80vVs
	lm3RZLnSHuyrN83v3wZ5MOqMnbR9OOdJg3ekXE/oy9nPpQIAYpfNLQw2GW65E5feirIjNysH6Fl
	54fSlCOPFMLkFk+HDU+40RiZ3pfZkoRGXig26pYv+a9rw4mfZr4nFQjIsDwBsY0Hn15N/G+jVVJ
	Ls3BOJ8hos9ESazYvLva8l
X-Received: by 2002:a05:701a:cc62:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b621bdc3damr880395c88.36.1797069976574;
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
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
Subject: [PATCH 21/30] ALSA: sc6000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:26 -0800
Message-ID: <20261212100235.42454-22-enelsonmoore@gmail.com>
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
it from the sc6000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sc6000.c                         | 10 +++-------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 9290b8c451fc..a18f496a782f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1998,8 +1998,6 @@ mpu_irq
     MPU-401 IRQ # (5,7,9,10) ,0 - no MPU-401 irq
 dma
     DMA # (1,3,0)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sc6000.c b/sound/isa/sc6000.c
index f75533fe03a4..7075ac2aad41 100644
--- a/sound/isa/sc6000.c
+++ b/sound/isa/sc6000.c
@@ -40,7 +40,6 @@ static long mpu_port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 						/* 0x300, 0x310, 0x320, 0x330 */
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 5, 7, 9, 10, 0 */
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0, 1, 3 */
-static bool joystick[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS-1)] = false };
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for sc-6000 based soundcard.");
@@ -60,8 +59,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpu_irq, "MPU-401 IRQ # for sc-6000 driver.");
 module_param_hw_array(dma, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma, "DMA # for sc-6000 driver.");
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
 
 /*
  * Commands of SC6000's DSP (SBPRO+special).
@@ -365,7 +362,7 @@ static int sc6000_init_mss(struct device *devptr,
 
 static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 				 long xport, long xmpu,
-				 long xmss_port, int joystick)
+				 long xmss_port)
 {
 	cfg[0] = 0;
 	cfg[1] = 0;
@@ -378,8 +375,7 @@ static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 	if (xmss_port == 0xe80)
 		cfg[0] |= 0x10;
 	cfg[0] |= 0x40;		/* always set */
-	if (!joystick)
-		cfg[0] |= 0x02;
+	cfg[0] |= 0x02;		/* disable gameport */
 	cfg[1] |= 0x80;		/* enable WSS system */
 	cfg[1] &= ~0x40;	/* disable IDE */
 	dev_dbg(devptr, "hw cfg %x, %x\n", cfg[0], cfg[1]);
@@ -394,7 +390,7 @@ static void sc6000_prepare_board(struct device *devptr,
 	sc6000->config = sc6000->mss_config |
 			 sc6000_mpu_irq_to_softcfg(mpu_irq[dev]);
 	sc6000_hw_cfg_encode(devptr, sc6000->hw_cfg, port[dev], mpu_port[dev],
-			     mss_port[dev], joystick[dev]);
+			     mss_port[dev]);
 }
 
 static void sc6000_detect_old_dsp(struct device *devptr,
-- 
2.43.0

