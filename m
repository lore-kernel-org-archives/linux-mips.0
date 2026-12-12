Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070043;
	b=4j1qFpWE0oTjKlnmaxp/89ufzjEVLGPVvfe/zTKEr9oCMlY6Q1bBjw7zvlcZjjrBn17h
	 17+QC1EP4RdpHjolUxSq9b/hQjZCqNwxMUlyGRTeRf2fYD+tT32Cx87Cdg1XKdfn4/gE0
	 pt08NxuHQUp9V/7eT/ilEm3SuNC1pcCieu+POrgC77p3e5yqc02ZOLx5utYqUbKIBrJha
	 Ory8ysxat9bA+LTIQxCmLJX/BM85D6aLnbIuJ7CMXJ0PbPDAse/LZP7Fttika5Uj6Ug6S
	 QMCfNZ0Y9I3jWZegks7vfv9FK1w6eefOyxfqGQ2LEUWw1Vvxdn6sR1NExNWwciUW/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	b=cOPDBT5GcUhFBQod252gODbJEief+TIu/KJi8ySvtMptOXGB4MLeWQN5oXYPlPWKXOUh
	 8mQtrvb5sObd+eIXM2VNjR28z01Vtr0S2CgTTbURUPG7JcuxITfiEORJdByG0SG21HYaf
	 BQXBDHpdOlMO6ouDvwINpLeQDoBxy8H/X2ArRwzGCg90fFvetlHSXphKqXBO7mzrTKoyQ
	 MsGl8brc1uffxftcmgLcpOZwVqrdUXmAAZUnUXIvcF5cZaxE5eEV3qpl+srnKwOcb/zJq
	 LEdZi1tmm1n4vRmAHhzSI3VCP65zRuEVJ1q8I5eK5DntQ9u5ELiu48RttG/eT6dpt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91E4606A339
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91E4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2125202eec.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=B7cBdYTq/AQjMGgjt+g2L4lhm7Y3Ji+NS0Qg9+hszz3YpnHvsoZNsaPGOG9B4rgrIv
         DDDyMjxBZZsP6eeEKLPpA8RGweT+CkBz9b8RGaqkRT9kcLZT6mPj+DkHb7HiHXqEz7jy
         COtOCIXa/UGjam711aC7rz+t0pog/iiRd7FPSOCLOgWmJ4xexbUzJNccro4b8Dt2qAis
         E21ZPdSmi97dBlL4iJgU9v45ZcOkPRIMznJ3q1EFB6MVA96cQoT5TGCLdHpf1zF9AImb
         qCZdOWNjuRpCsUb/YvcIn73J+cvbjAxKz3ZUyGr5ChonoNE+DSWu+G1aHqSwgHEnvEdb
         vyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=ktOVEs4T6TYUZeUhFk8k3UbW7Ngnn2eybRr6xf9Qi1UJY4kUKwXdUBobg26FqwvZ4v
         gpBVYp/vPj80crPW38adDKnQrYoD0y97aKXqZj0KY7wUSB3VVg4AHKqD8VJJ9HNueABK
         ERztXywVYiJZfNzMiR8BV2cwmeLOD98f//h8tfTuUr9ZXb0j2sufzyS1wLYvIkGwCfyC
         AUq/PkiG9CCrtZj02t4P2Hce6EGElV5cWuUkCvwvAVxZP12kYpZQ4a4Zb2FkuT6JnbZS
         cR2bcSJYPl4dmVRH/CSy/XQLgFI1rV8Ha/B8/Abn/RTDz73t7yiQeKn0W0lY7ECeb89m
         m7YQ==
X-Forwarded-Encrypted: i=1; AL+hErGkE2csZNWjZEWdeMIpM/G9LeQ74YS2S86T0HzYGaiimyHd1c0VPT+h8y1PRwh9N3/YtvKv6rzvL3TD@vger.kernel.org
X-Gm-Message-State: APuU4Z8qxpN4xMmMNgHutnzIic+wi5OX0susVfjRIM19XKpv//Dk64R5
	aOKaQ8jrCAywyXqhOeFSGhAUPYeanlBFuha+YCdEhX034hAPPwjhYLxh
X-Gm-Gg: AZFdTZeYjYRsa0d7adM5oQtWZO6YmD2YtSkGYARi+6UCM0IRX4ioR6BuqIboXcJ/o6S
	XIdUZ/kX7cshNIUJ56IC1Qq939tescPRe2JMqhWgnI2Tj7opia6c9pZfQV+shiOfFY+lSlTuarW
	CdcPXSs9KJRRlKLFlbYFl2VCQQeKsKdnzm3wrIjUhE1pdps/Qr4jASHkqBw7+NFD5iBzLGFUz3/
	TV7uiKfhazZEcZX+zyMiGSH7pVXRzZVdql1/+fFdPLZEZ9ToHOy67uzAW+23mZzebMxTqKOdAjc
	BuPliSVMq4Gx6565DLbW0T9ohqgfX4R2cgfNDYysrdhXDS01czt63MF2ofDIItgdJDxbNWF5tOP
	am21wlZxlZoFEdzwobhdDNhftgbhz/Olx0XJT/uLlncBvw2hEO7B3oJZauh3DrpC6edrjVDuFWp
	bxJoY4EHQNPD8R/mRjAKqVuLvhXmLUNdnb1y7bAx0xTD69eccZpLbkKKxz4vhrWqiGYzElRavDD
	1ZF3duu/5/8JqGtxAuwSNCesj4BqaNy7EEG74YTXJCAdq3afSOs5rYRATRNrILCIeHVCqrG3/gf
	L79nvIkVAv6riFdqYCZQ4VsgCcUkm2y2RGoykrnthxARvY0Oo/5R9iMQIm6+WFzX347V6MqJwIY
	jYdPSqpfBxuMz/+DI66mqmKkJZoDQcZ8Cj/ZlJO7TKEFH01rbfl46erTFoyf6b1iL1JHzlDmy11
	qaOfB5NQ7I8IO3Cw0D+qs=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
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
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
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

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0

