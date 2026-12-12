Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069902;
	b=q7fHWjQdHyV40hVrKEHxNUBG+VSjV7cdwP01rBcunuFwqIhyi9/PpUMzb+LPgMxbsbJ9
	 gISjmc6wvHVfczeTIP81n3sSHY9l3+wF9jZYLThnwTwdRnKFL/Nhy6Kj+aFiEcuvGYuvy
	 QI2AkZKsRoBYKv8Rc+mIsY/xsOv4btUbEjRSmBIPG2yrMLzqMjW0CkYq4+VvcK1lS4Dck
	 N+4RayPS0LDRs2RrgTGFgCHTnUt/YECmO4DRZZGT5lkfJlP+McOIJ+siGlKih5bk6t4dE
	 NRTUpuqAAe/+aEXigskwSZ+bdSGpAz6K3+qpyWeJ1jtX0xRvHFa64tPTqdzEqn60t5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	b=NHQBWB3wtt0fRYUSaqtO4cKrL4DQWZCmx4SrWfe67uwH4p0Vj3kbmlXr8tmTCOqpuXTN
	 5i5CHTUyrDekbMvsd+bXQReaGOytMDpLrGV/Gzdn0ptWxisJcuMmA2d/wDE2FmY8N8uR8
	 6RjCs1RKVA1ex1zUZpL1EVCgsMM4SPPXaRV/wR01Konc8YxUatA66QDYdxNpnaL52l8vF
	 twUY0XDaVNaQPIKqhsd79SnHwRKgzuNGiA30L4+/UeaR4QJ8cpJMG5ZiunkLOEJObqZ2o
	 jhC/jpU2Vx9OuMuSWDEBreg+QlBOnhrM9hrPTEV3OLWoS2vHKJCZQ3KTFjNZpJJlKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/iR4rg";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6622F606A31D
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6622F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/iR4rg
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso604562eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=bT/iR4rgJWIA+lk7n7VrqJFnyhdHDAwlFJC6BwFBcPHi7K9IeBvJKpw05M+BMGpYMW
         oSq/I48ZXmKcbvcSCJ6tkIOeokKQeZzCozObdiWifZXxmZgaDwy9RzeSQdkqsel+lhMr
         UyKKS9zq3/yXUR1jN1x3++Y7Ob7mu5QBptJ5PH81tYxN4ht2uE8gb67DNhsZqsT3WQvQ
         aiJIgoorxOQd7z6Jt23v//XhKcl8pnoow0C0m/cxW7dezos8//yjtCMI/1tmeyyharCJ
         QjWyp563p9SJDzmqkZMgSrIdJwYK96nyI5LPraWfDxFtPjomh2w6mfRtNlAfsEMBUwUO
         +1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=16fZF/+qjSuey1/xmWWLiPi2lsEt+gGDXraLrAjWQ+ZSWKByJHBPCI+/2Y3jdLn6Qe
         ONcwBRzMorwTIK0vfqeFCZGcy19JMNi1kU0ROnIj9GTRlNQ8+etQHLVlYKWy4v5b7Ucv
         HgniqEfiH6/+uFqmZqVCqgtLAAkd7BKmgdEBEbF02+jVfTg75neJeiVJPWxcvhEjDrPH
         TOWKTalso8Si/uV1snnoeB0UnObF2IGjR1Ba2tisRgny1UcPU5JHxC1q+1HY9jQZAynD
         E0VC4HG/3JPeILM2Wl2UqG8Cp9gCt7jO2cCAcBUWJ4J3ev0CiXpUaCvdooTOVyR8Oov0
         xmPA==
X-Forwarded-Encrypted: i=1; AL+hErGoxh6ZzMGxQaoQ4bB9SayfP5Oybc3bUeMeQqnGq4lSaZqMUOXKPSRGCVW3PesNyn64bnSNy7KEx95W@vger.kernel.org
X-Gm-Message-State: APuU4Z+vCj40YjayM8SK2rprW9t0AD4vWKPlWoenZqMoFXRK6FImR1Ba
	G7pWsUWE4WnmVTVIdoshtL1Vj+TulXkAvn6IK4hRPY7hds7QCGK21vGS
X-Gm-Gg: AZFdTZd8QloPh58V7rSjrvjqES+gAERsegrMKYtf4x8a900sS46T6ad//l+1Sds+be3
	7l/EaFu9/V3YJ97V3gPeuhKPSYoRcT1ZNZAJF5EAdKO4XUq5RiDcbkrmA6f5FLFNQzEehCt9SbU
	er0D+2Qf3Gw2o4x01g996zS4kmpysERFljDcdlyrC+1xC3JAZJ86tbJqrnPRTcp0Gt7wYPoo4w8
	SVf4edmLrqWO+V4wRz/Lg9C4ar3kVUPm2a8wyArMBGCtVNVDFFrMlit7LSEj9zG7tkL+KDg7utt
	qns8KWR3UEEmw2//A31QWZhvfKLtJehnZx0a9ZL48h3r3p5fdZ+ZQNhkRhjTx1XnMkmTveh8AfQ
	hRp3Lyt0Lp+zItq2TAhp7/GUCxrU5VWuREgUdjMN5PmHGZgVtLRjW21C8lgzSlBoi4xtSXppIv8
	aa/ZyUIFr259wfGoGPGeFhiUr1aA6/DpPrrApmAXO9EJoQTDva8hJKc4eOQiMp5APGbztVjdxIN
	tPpL83hhlhmmN3Qpd+6xnVz0fRDooim4a20CYrrmKnO0bOO6nKSXEczlO1wQHhHNUjyW5LC0Euy
	9hLEGbhz5u4L4eZMDkH69IpJ0fLix4yE4VwcACl//VN6VyCTl/efhHOTD6lP7q7bSJ9jMGRU+Ik
	aB8HrMDO43c+uaxguEq6aa2SefCz3OWhnmjtMGzhv2n2ZcKi3IDTEA0BKBue3ecSGMd0UFXDa2s
	8VcBT3ITP/lWir6XDOH+au
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0

