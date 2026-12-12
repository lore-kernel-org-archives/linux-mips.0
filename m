Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069818;
	b=P/RCXgLHnOeKHOU+GmE3ayd+OvRHsYG7UMYdn8FwTzXtyLvuPa0J1hFVdZezBsO7zmlc
	 uXpP3DaGzLpnn/AgR4GWlQUgVIBi0uaqVznqLwOlIEL6aGUT1JIX3itgOfxxLE+2SHi+u
	 mO6pDrJLlF27B08QDgGa0lMD6SHKITFIvwRoG5WWVtovqx2pmjhqmxRSL3qBMGGOL8Bnf
	 5bdu7KycYhJwyWyYzaW47h/usLgljT3w120pnBtLOC4Ax4VWga42TJzwT23A1B/d6U5Tj
	 BlnirD1wO1/47L+eerIlreF/QF/g3355FYwb7cjc2tcJoSySjxuL5IMux9KBZ/CHsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
	b=MlTA1gn3KNmE0t40HulKXzngYrx0ouYwM+ZagNeDO1uv/fGZShrbiD+tXbIWt+q44UHc
	 A8i/hZiTyA6tMrLzp4JaTpnxBTHkvM2SSloc67UVM4P1trbn9MkSnH+d5dQsYxS90nRwF
	 xspoaGIpxBnrsAuTi+sfL3uFaSr7BtDnsYzil4WMYWDmF3xoPvchtlXFJ3FXgk194Iim+
	 DJgLxTe6gTr3PqcXtOd9vNm+htSEEemK2DH2ZuShDsHTjlyQjwxUZHKS73OTSAsVpz00r
	 E+cCgnMpVj0gwOAXvgXGMlzVGG9IpbRQ5zR+kuCW7L3urdNEkeApET+gzXPYA/T+41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aj96E+7x;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA721606A325
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA721606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aj96E+7x
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso817519c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069817; x=1797674617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
        b=aj96E+7xe+mhLieUqO8UAGNrNOcVQoOdqHc0cInxvTVKt276L5+jtRFI9S9YZF2O7A
         NsBzDqjbBoc+58mcJ2GXefAOm17LQ7ftyGoMS0yJEl9bHeG3ogqctcSLJULhy9cajOJ0
         mshSp7H3SEmk0gLgb+aYgq7SYq50Xwn/Zo3fGL5CcnrOZ9bhKRPqonIKJnUA6NeUocMO
         HVn/kUbGMf6a9NUKynjQRVOHEe3VQVbS2fdDr5PjU+FKo325xdoj360pe78amqDpiU+l
         Ku0UD7vLK+YW8BWwtuvi/+PAnGnTbEmKkp50FdcNZUHwnPSalUxK7jFt2uSYHHHyI6M+
         aDaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069817; x=1797674617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
        b=E1hwN86lZzr2VWyJFwBUl28aMWU8uTkDNLoQtYvRmIyueT5z0xq2/cxgKixAAqrBdy
         TymOkUm2//WZp8NyD0FOSi4rOF4x65wwx66s1PMgQh9rfiE9aaXc3XzG1X2sNJMTmJoe
         dyLGFXZ2G9FqjnyrL9xXuskEgvn0Qc1BedlxuGYtxcKVcWpbOZZUO+RF4+4vf6EaoOiq
         6nXThVbmS8z+c2TBl/z9mN5uyagr/2SS9xuoteWEGFMDQ4srqWUmIzbXvGXaCY5rWkZf
         z//perepYdN1hKBlv/x+v9bvLLhACXFmZG28P5toeUSpFbPBot4InExL8lph5r8owxdI
         WGvA==
X-Forwarded-Encrypted: i=1; AL+hErH6Wy13sY8leGgMvFvgP8bs53XzTJe/VyLsMlnqH3eccPbA4wwgAV8T0BkFDebEjW19ntlv3aX5ZYkK@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ku2THa9nN2peJKjJiQOuGJs2qaGWPl2ikpFKhXRVOP07b8Vuh
	fImwGQ/lYHr9c2gXO6I8rUl4AKC7pTDorXZP/Iq6zyiBH5EvrOwbS+Vv
X-Gm-Gg: AZFdTZcvhle3Xtm9h2mCos2tYweQZ1AQo4r5qgzQOM9LNkgDdX+/r0sCrtsii/JMVN0
	ROJ7OKW1aaBkyHhfewODugpAQXzSEGZYYDkKve3UkOSnfrM9llztQwIuzD96tyDsxkai/dU1Bpc
	Mda6W/rP+va67TX1x1opwtS9j0tBoOsUwoM9OBHvDikh/PPFDjanv4/3lzMhF2wBeq5/Kia3WFt
	HOexD+sE86yc9CkA0ZbekVlsdDkVYtbN2IEG0vxs+P26PjAB8jyeJLJOxdrOC5SQ1vmTXpHasy/
	ewdjnaeWiF93gTMFG0FgPIVkMPGBAGGn5SPja6BSOIkGJ02NOs9fUAvSOyIgKBDu+jhDZ0mDG3w
	zMelJUoV7ocuy4gBQF2dTDPlA9YND65BqI/KiHxStJx9Jsd0sAg7pXvS20ab9W0spmgs2AMrKmu
	oQWHIw+FVjhZclgsnHys5NLcB7AOE7CBClZ0EsI8y7y0dGE5t00sxwzv0dhnqlf5M8Y492ftxG8
	o1gr1mD5C2mDB45y17NsM2Lhsbc4cftSRTAhiG/iT0e2Bu/Rt/op3C6B5DzegkPOD12sP/1EQRp
	uul/GGfwtA16Fd/CC3A9tUb71QFGWCckjm98Pj7ZAkZWmfrACIY7VrgjK0KiFZsgxY/chM/Yvqv
	iYaVFBoHYt1AEvRN8eLZOeI5yu1El76JD59n2Oizr2dW0lRHDch0sn1RjAIGK5Rip5z+Ak3ji/r
	ocu71+KbiBiorEp+7UKfo=
X-Received: by 2002:a05:701b:4515:20b0:1ab:de8b:5f0f with SMTP id a92af1059eb24-1b621c147acmr889782c88.40.1797069816748;
        Sat, 12 Dec 2026 02:03:36 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:36 -0800 (PST)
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
Subject: [PATCH 05/30] ALSA: azt3328: remove gameport support
Date: Sat, 12 Dec 2026 02:02:10 -0800
Message-ID: <20261212100235.42454-6-enelsonmoore@gmail.com>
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
it from the azt3328 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   3 -
 sound/pci/Kconfig                          |   4 +-
 sound/pci/azt3328.c                        | 277 +--------------------
 3 files changed, 4 insertions(+), 280 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 0e00458cff38..e9b2c62157f9 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -442,9 +442,6 @@ Module snd-azt3328
 
 Module for sound cards based on Aztech AZF3328 PCI chip.
 
-joystick
-    Enable joystick (default off)
-
 This module supports multiple cards.
 
 Module snd-bt87x
diff --git a/sound/pci/Kconfig b/sound/pci/Kconfig
index 9c192d51ff44..45a7fdae583e 100644
--- a/sound/pci/Kconfig
+++ b/sound/pci/Kconfig
@@ -169,8 +169,8 @@ config SND_AZT3328
 
 	  Supported features: AC97-"conformant" mixer, MPU401/OPL3, analog I/O
 	  (16bit/8bit, many sample rates [<= 66.2kHz], NO hardware mixing),
-	  Digital Enhanced Game Port, 1.024MHz multimedia sequencer timer,
-	  ext. codec (I2S port), onboard amp (4W/4Ohms/ch), suspend/resume.
+	  1.024MHz multimedia sequencer timer, ext. codec (I2S port),
+	  onboard amp (4W/4Ohms/ch), suspend/resume.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called snd-azt3328.
diff --git a/sound/pci/azt3328.c b/sound/pci/azt3328.c
index 8cf94c41a54c..9dfc7da7a21b 100644
--- a/sound/pci/azt3328.c
+++ b/sound/pci/azt3328.c
@@ -62,7 +62,6 @@
  *  - full duplex 16bit playback/record at independent sampling rate
  *  - MPU401 (+ legacy address support, claimed by one official spec sheet)
  *    FIXME: how to enable legacy addr??
- *  - game port (legacy address support)
  *  - builtin DirectInput support, helps reduce CPU overhead (interrupt-driven
  *    features supported). - See common term "Digital Enhanced Game Port"...
  *    (probably DirectInput 3.0 spec - confirm)
@@ -142,9 +141,6 @@
  *    (e.g. kmix, gamix) - unfortunately several are!!
  *  - locking is not entirely clean, especially the audio stream activity
  *    ints --> may be racy
- *  - an _unconnected_ secondary joystick at the gameport will be reported
- *    to be "active" (floating values, not precisely -1) due to the way we need
- *    to read the Digital Enhanced Game Port. Not sure whether it is fixable.
  *
  * TODO
  *  - use PCI_VDEVICE
@@ -162,7 +158,7 @@
  *  - figure out some cleverly evil scheme to possibly make ALSA AC97 code
  *    fully accept our quite incompatible ""AC97"" mixer and thus save some
  *    code (but I'm not too optimistic that doing this is possible at all)
- *  - use MMIO (memory-mapped I/O)? Slightly faster access, e.g. for gameport.
+ *  - use MMIO (memory-mapped I/O)? Slightly faster access.
  */
 
 #include <linux/io.h>
@@ -171,7 +167,6 @@
 #include <linux/pci.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <sound/core.h>
@@ -197,10 +192,6 @@ MODULE_AUTHOR("Andreas Mohr <andi AT lisas.de>");
 MODULE_DESCRIPTION("Aztech AZF3328 (PCI168)");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_GAMEPORT 1
-#endif
-
 /* === Debug settings ===
   Further diagnostic functionality than the settings below
   does not need to be provided, since one can easily write a POSIX shell script
@@ -281,11 +272,6 @@ struct snd_azf3328 {
 	struct snd_card *card;
 	struct snd_rawmidi *rmidi;
 
-#ifdef SUPPORT_GAMEPORT
-	struct gameport *gameport;
-	u16 axes[4];
-#endif
-
 	struct pci_dev *pci;
 	int irq;
 
@@ -412,30 +398,6 @@ snd_azf3328_ctrl_outl(const struct snd_azf3328 *chip, unsigned reg, u32 value)
 	outl(value, chip->ctrl_io + reg);
 }
 
-static inline void __maybe_unused
-snd_azf3328_game_outb(const struct snd_azf3328 *chip, unsigned reg, u8 value)
-{
-	outb(value, chip->game_io + reg);
-}
-
-static inline void __maybe_unused
-snd_azf3328_game_outw(const struct snd_azf3328 *chip, unsigned reg, u16 value)
-{
-	outw(value, chip->game_io + reg);
-}
-
-static inline u8 __maybe_unused
-snd_azf3328_game_inb(const struct snd_azf3328 *chip, unsigned reg)
-{
-	return inb(chip->game_io + reg);
-}
-
-static inline u16 __maybe_unused
-snd_azf3328_game_inw(const struct snd_azf3328 *chip, unsigned reg)
-{
-	return inw(chip->game_io + reg);
-}
-
 static inline void
 snd_azf3328_mixer_outw(const struct snd_azf3328 *chip, unsigned reg, u16 value)
 {
@@ -1611,224 +1573,6 @@ snd_azf3328_pcm_pointer(struct snd_pcm_substream *substream
 
 /******************************************************************/
 
-#ifdef SUPPORT_GAMEPORT
-static inline void
-snd_azf3328_gameport_irq_enable(struct snd_azf3328 *chip,
-				bool enable
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		GAME_HWCFG_IRQ_ENABLE,
-		enable
-	);
-}
-
-static inline void
-snd_azf3328_gameport_legacy_address_enable(struct snd_azf3328 *chip,
-					   bool enable
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		GAME_HWCFG_LEGACY_ADDRESS_ENABLE,
-		enable
-	);
-}
-
-static void
-snd_azf3328_gameport_set_counter_frequency(struct snd_azf3328 *chip,
-					   unsigned int freq_cfg
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		0x02,
-		(freq_cfg & 1) != 0
-	);
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		0x04,
-		(freq_cfg & 2) != 0
-	);
-}
-
-static inline void
-snd_azf3328_gameport_axis_circuit_enable(struct snd_azf3328 *chip, bool enable)
-{
-	snd_azf3328_ctrl_reg_6AH_update(
-		chip, IO_6A_SOMETHING2_GAMEPORT, enable
-	);
-}
-
-static inline void
-snd_azf3328_gameport_interrupt(struct snd_azf3328 *chip)
-{
-	/*
-	 * skeleton handler only
-	 * (we do not want axis reading in interrupt handler - too much load!)
-	 */
-	dev_dbg(chip->card->dev, "gameport irq\n");
-
-	 /* this should ACK the gameport IRQ properly, hopefully. */
-	snd_azf3328_game_inw(chip, IDX_GAME_AXIS_VALUE);
-}
-
-static int
-snd_azf3328_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-	int res;
-
-	dev_dbg(chip->card->dev, "gameport_open, mode %d\n", mode);
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-	case GAMEPORT_MODE_RAW:
-		res = 0;
-		break;
-	default:
-		res = -1;
-		break;
-	}
-
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_STD);
-	snd_azf3328_gameport_axis_circuit_enable(chip, (res == 0));
-
-	return res;
-}
-
-static void
-snd_azf3328_gameport_close(struct gameport *gameport)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-
-	dev_dbg(chip->card->dev, "gameport_close\n");
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_1_200);
-	snd_azf3328_gameport_axis_circuit_enable(chip, 0);
-}
-
-static int
-snd_azf3328_gameport_cooked_read(struct gameport *gameport,
-				 int *axes,
-				 int *buttons
-)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-	int i;
-	u8 val;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	guard(spinlock_irqsave)(&chip->reg_lock);
-	val = snd_azf3328_game_inb(chip, IDX_GAME_LEGACY_COMPATIBLE);
-	*buttons = (~(val) >> 4) & 0xf;
-
-	/* ok, this one is a bit dirty: cooked_read is being polled by a timer,
-	 * thus we're atomic and cannot actively wait in here
-	 * (which would be useful for us since it probably would be better
-	 * to trigger a measurement in here, then wait a short amount of
-	 * time until it's finished, then read values of _this_ measurement).
-	 *
-	 * Thus we simply resort to reading values if they're available already
-	 * and trigger the next measurement.
-	 */
-
-	val = snd_azf3328_game_inb(chip, IDX_GAME_AXES_CONFIG);
-	if (val & GAME_AXES_SAMPLING_READY) {
-		for (i = 0; i < ARRAY_SIZE(chip->axes); ++i) {
-			/* configure the axis to read */
-			val = (i << 4) | 0x0f;
-			snd_azf3328_game_outb(chip, IDX_GAME_AXES_CONFIG, val);
-
-			chip->axes[i] = snd_azf3328_game_inw(
-						chip, IDX_GAME_AXIS_VALUE
-					);
-		}
-	}
-
-	/* trigger next sampling of axes, to be evaluated the next time we
-	 * enter this function */
-
-	/* for some very, very strange reason we cannot enable
-	 * Measurement Ready monitoring for all axes here,
-	 * at least not when only one joystick connected */
-	val = 0x03; /* we're able to monitor axes 1 and 2 only */
-	snd_azf3328_game_outb(chip, IDX_GAME_AXES_CONFIG, val);
-
-	snd_azf3328_game_outw(chip, IDX_GAME_AXIS_VALUE, 0xffff);
-
-	for (i = 0; i < ARRAY_SIZE(chip->axes); i++) {
-		axes[i] = chip->axes[i];
-		if (axes[i] == 0xffff)
-			axes[i] = -1;
-	}
-
-	dev_dbg(chip->card->dev, "cooked_read: axes %d %d %d %d buttons %d\n",
-		axes[0], axes[1], axes[2], axes[3], *buttons);
-
-	return 0;
-}
-
-static int
-snd_azf3328_gameport(struct snd_azf3328 *chip, int dev)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev, "cannot alloc memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "AZF3328 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_io;
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_azf3328_gameport_open;
-	gp->close = snd_azf3328_gameport_close;
-	gp->fuzz = 16; /* seems ok */
-	gp->cooked_read = snd_azf3328_gameport_cooked_read;
-
-	/* DISABLE legacy address: we don't need it! */
-	snd_azf3328_gameport_legacy_address_enable(chip, 0);
-
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_1_200);
-	snd_azf3328_gameport_axis_circuit_enable(chip, 0);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-static void
-snd_azf3328_gameport_free(struct snd_azf3328 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-	snd_azf3328_gameport_irq_enable(chip, 0);
-}
-#else
-static inline int
-snd_azf3328_gameport(struct snd_azf3328 *chip, int dev) { return -ENOSYS; }
-static inline void
-snd_azf3328_gameport_free(struct snd_azf3328 *chip) { }
-static inline void
-snd_azf3328_gameport_interrupt(struct snd_azf3328 *chip)
-{
-	dev_warn(chip->card->dev, "huh, game port IRQ occurred!?\n");
-}
-#endif /* SUPPORT_GAMEPORT */
-
-/******************************************************************/
-
 static inline void
 snd_azf3328_irq_log_unknown_type(struct snd_azf3328 *chip, u8 which)
 {
@@ -1914,7 +1658,7 @@ snd_azf3328_interrupt(int irq, void *dev_id)
 		snd_azf3328_pcm_interrupt(chip, chip->codecs, status);
 
 	if (status & IRQ_GAMEPORT)
-		snd_azf3328_gameport_interrupt(chip);
+		dev_warn(chip->card->dev, "huh, game port IRQ occurred!?\n");
 
 	/* MPU401 has less critical IRQ requirements
 	 * than timer and playback/recording, right? */
@@ -2229,7 +1973,6 @@ snd_azf3328_free(struct snd_card *card)
 	snd_azf3328_mixer_reset(chip);
 
 	snd_azf3328_timer_stop(chip->timer);
-	snd_azf3328_gameport_free(chip);
 }
 
 #if 0
@@ -2266,24 +2009,10 @@ snd_azf3328_debug_show_ports(const struct snd_azf3328 *chip)
 		chip->ctrl_io, chip->game_io, chip->mpu_io,
 		chip->opl3_io, chip->mixer_io, chip->irq);
 
-	dev_dbg(chip->card->dev,
-		"game %02x %02x %02x %02x %02x %02x\n",
-		snd_azf3328_game_inb(chip, 0),
-		snd_azf3328_game_inb(chip, 1),
-		snd_azf3328_game_inb(chip, 2),
-		snd_azf3328_game_inb(chip, 3),
-		snd_azf3328_game_inb(chip, 4),
-		snd_azf3328_game_inb(chip, 5));
-
 	for (tmp = 0; tmp < 0x07; tmp += 1)
 		dev_dbg(chip->card->dev,
 			"mpu_io 0x%04x\n", inb(chip->mpu_io + tmp));
 
-	for (tmp = 0; tmp <= 0x07; tmp += 1)
-		dev_dbg(chip->card->dev,
-			"0x%02x: game200 0x%04x, game208 0x%04x\n",
-			tmp, inb(0x200 + tmp), inb(0x208 + tmp));
-
 	for (tmp = 0; tmp <= 0x01; tmp += 1)
 		dev_dbg(chip->card->dev,
 			"0x%02x: mpu300 0x%04x, mpu310 0x%04x, mpu320 0x%04x, "
@@ -2489,8 +2218,6 @@ snd_azf3328_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 		 1024000 / seqtimer_scaling, seqtimer_scaling);
 #endif
 
-	snd_azf3328_gameport(chip, dev);
-
 	pci_set_drvdata(pci, card);
 	card = NULL; /* probe succeeded, don't release as error */
 	dev++;
-- 
2.43.0

