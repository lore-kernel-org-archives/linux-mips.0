Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069937;
	b=Gtw3UpyzCL7qGiL+oVdG4Am0BFKN/yFXuGUNd7vkUl624vCsbX7IF5u9+pBtBWKCkOfU
	 zZ0ft9swTOPoGmOJ+Ayz4bAvVyzsAmyvBQusso7Hop4HJDzkvcLVpjQXn1GeiJu4aGjBL
	 J4Ye3o3gqy0A83FhFobvHuKw1cOEIj0RqW0xCTt26/KUv6O9LVuXk1xNQ9SykMs1nBTc8
	 eZmLT+a5+r3CVIDcGbr8/IiJmyNJKu8xyWTVmw6cQRFuuDVR5a/IIGh7YR1Pbd0zuTyXF
	 Xbwh9GUeqbNazYKt/3q6StLq7gfebRyWhS4H86HDt2pn9MxR4maZ3MuZhoL6IfRD+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	b=jRl4lHjk/tD4s6O05rI0+LO2FKcchBpmsoe8ZXC4gV5Isjsic/UQzeFcz6Bef+cP5Bel
	 IfD9/R2XMBZtC+PbjoSDPJNYAwMTrcIMRlHhgGK7KfZbyBv1poHRa6twEC8vmkX/E8eN3
	 vGHe4h6+BXB31ZayCFZzukt0TfKwt+WJ3J7ceJQywDOyH5znwoktDNUiTp4vptfkBD9DW
	 D3tA4Y0YZrGXz2nf3A5w6C0ApoUH8WZAk89arFnOPZqRHa0vFhNz+Vedyzmy8jjlwqg8+
	 iir9nMOKl4HwSafUf9aU+C5fyqeTQBaWh3IfC79LJVc7GyE8pfYJEYkA+9JkrBCkTTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv;
	arc=none smtp.remote-ip=74.125.82.66
Received: from mail-dl1-f66.google.com (mail-dl1-f66.google.com [74.125.82.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8AC606A327
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8AC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv
Received: by mail-dl1-f66.google.com with SMTP id a92af1059eb24-18818daa3e7so527054c88.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=yL1y9zxvhrUKHtrrnBTAyQa6Xjo1UvhP8uxIObTbH8ZqJl+s6sSjSpo015CljHNHMc
         RuI7tw9VcXTM9jy5tUsjLVaf9QlQfXGDYlmbNvi97SzfxSi66JhkFqvj9DC7rfIDt/5T
         hQj3XcIrdr7BM0u/vMSaR7EEzWh84Nib2fwlIyL6SQjiDVWsJUbSp1psH8cXqpDqY9Bl
         iRH0p6MmwgW3g5bODQ0i7oe56xbTbrn95bmHfufPOCfY4XrzkGQGUFM1FoafpmO3CO7a
         ycskFAayQUBFuMUCtEeYFO2n5MOz3Pvfl49P+3l6P7kte+bhEVv7yXOWcGPF8VDpPTNZ
         aFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=qtcjGizz9bNaQPjSVxLoxDISmQLeQRsYXndbDmDe3bhzvUjz334vqJabXBR+WpY6fM
         7IZ4pchWp+380hRzML1b6YXz8GrsRKHFT4MVwIWpb+OjI2r1yHjq61l7u5nqOjFw2cdU
         trpeDZl5pbac1B+EkdMLtoN6TEmR4U7t0Wcm7ZiL2YlhXRptYgj9dZlnNno2GdNY1o/b
         uz2tQ3CahqGtp+ZoAt/rDcDTi695Kf1bA9eNG3AwveurInn0Hgysmpn6HXXHDS75z7Ct
         6ukxu7y6IItlUivkRSxS6SIE+t0yi72jc5knUon2etUsYs9N/auYhvRurjgprqaatb4F
         tskA==
X-Forwarded-Encrypted: i=1; AL+hErFei+xiqES2u9yUxgXNQBMEDjY0qe5OrEhrVNlY4xTa3uziV36xt3IUqhhGUqJG2682zEqtbc4j7Kxi@vger.kernel.org
X-Gm-Message-State: APuU4Z9s9N+UTddJTJtzOC1Yf+3t8nsIEm6bn/LazYsBb6lZ8NVtkDZK
	W47y0wEntNgHhzICHE9p3uSkgiQpv6EH8vnfllTPHBjoIXfVKyoi1e2Q
X-Gm-Gg: AZFdTZe8T6sSQJd1TtIpDyXIgD+TJJcyaGPXwum4xwQxZdspjCRkAt8san61H6vAz7P
	DRun97mlgcDsTPOeUPMHxo7mMT+5t4gIPfVd0eR1YORZNPUB/wgAHcg/AK8QQZD2Hn544S/dAr7
	aUpE1VIEMyKztTHfDSeyYc1uGrT8jLvAwgtpbcu7czjs8cSG2Bb6SfuduvXbl5Wqf5O0zcMHfzH
	Lzl0dkyEHcbRfitu37TmPQoIFpRCJY/X8caOjaJBpNONK4SxgL2MwMcgn+ZPnKwvg8BxgfEklh+
	Y7IWVFgsiK1YpXzvJUgy+vTGBuKrITfCbDNPD419NypVhnoy4XMTiOFeOsOF5PaH7cllFZI3HpK
	bfJN9km5X99RXh0MQDW9nk1rqfW+eLdn5LBXoIbT4c1F+XhRiqyO8cbKJqQMz0fKiBtOO5xtwUS
	88mRd5xv1xemvWD1YBPdL2reN68Wu9ThEuoSU4DluHRsVG7Qkhxvz6ocyW2pnjdfsSl35C5aB2G
	Z+aPKh//qbKSeGwSe7Mf2vMY8ejkvX4dI4wS7OFkVGoexmb2bhOcKenBz45Na9FxmKl9BOC4rD/
	qRyKpHy8EIfDfxh52vHEI0wHnresl3XS5a03qTYq6YbgNpop8x++dZVUbt5Qu7rax38ZtPdPq5/
	OdbPSs4NxTB1plR/czNuPTVMQ3N9SzbCfe4Wdtc1r6pTFqy+/RE3iO2yQzVKTnguhKPucO9fpX2
	SGLXyZwy1CkbWY/CtFPJc=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0

