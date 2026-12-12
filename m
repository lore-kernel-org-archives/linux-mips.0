Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069791;
	b=n1dueKiOCSL5HwHhEd/kzQlYWk81gMw7Kv5cmJSRg0pq+thUeDALqSW9/P7QzUi9ZRcw
	 81cSMWFocFQN2SpW+sD0dU0JU4GtRV85pGvcClKVkajCDc3Fjc2xIFUi5wTzgCZEobOfq
	 +j+EAVmbtSj+DSVPxSjXxKTmpQRmopzqTySe2OI63tR9eigIy0oc84bkE+NZQOOT2QMyX
	 T5FecpmFdvQ3/WUMYwvTr+TZ7RlHSbckEyz7xJ4O+zhsdImRgrQwi9VlyMB2EB8ogLTCH
	 lAjAqvm2QNdlOs6eqqLAw3YzLkznPMA9gNpOTeppg4QvABlP6S41C+ge2gIZTDRhnTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	b=hcU26NCQiz0U6scrYZSn3UxdfJxzObRJ6CvvVSn2Wextz0iCe0oyIkpqffOGJPpk8bnQ
	 AQ1A+NeAeImRVCJ81ipcp6An8Ehr/b3Q05UTu7d/QvDHvbAoE4b3Bjr7k9V4vjz/5yy/M
	 lsPp/4jwN7XgxJmaURJssWg5WepZia64O5UzcobJuvHdiZR9RTpkyn7VMzOj1OfLYKvmu
	 E3AzNsPo3Eq5HsXkloun2iTE0m3rAkBMJnCvbAoRLGNEGvBYv4Jq2U6kvsi0NEUetv5XQ
	 w1m+IdxvoF8jQ8BnlB/y5KHagQ4gDipl0cZoKi8XiBXzB4VRRgHhg5+4dE2PJV51Sww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs;
	arc=none smtp.remote-ip=74.125.82.194
Received: from mail-dy1-f194.google.com (mail-dy1-f194.google.com [74.125.82.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC00606A32C
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs
Received: by mail-dy1-f194.google.com with SMTP id 5a478bee46e88-386c336eab8so1468441eec.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=t86tdxVsUDjf3rMxe4p5UISHW6DyDQ0mFv8x6CuNKAXoKK83Jp0g3lGFcSZwihb2kP
         H9nZx3gqzkG5N6i3M1C/QVXvIFdxicU3zp2sLcavpuMYO5h5RXST4EHWTwgk/MW7SLov
         hgldU+51ZHWU/4DZgG+wSgCgqyXkEWel7GAfKEPxdlzpMH9BxV413h+wuYQjwTLYxFt0
         0t6OpdXBsOjjEBOfK5d84vc12PbqeZviU60SAyXzxaPsETiL3i9aj0tFLvlz44NMbWCn
         KfxxqEGF0FOVcJnguLcPJQ4N1CeGQNZSFnZaDgFQcAfu+4dBlD0UIeAZLR+bKVQEw9zI
         8D/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=ySgOgomVe9aPHu14YCWvxwFpR03t4fkjOUkXjo2poDeygQTnfUfqY2b77S7Ue63dbm
         E3FN03E+ao7oVUsLbBQU+g9u8AwERtYSFfEM2DMIkLNV4JztRQpNDGnAb50FhgJHydTQ
         z979YauaIDfHrQCmwrAt8QE1TFkw6M2xq/kjuw2snRZlOApLuRDMlEWgLlv+BTxgUKE7
         rBB9jj+jzPjwhjHOjR3OmBU88EZfcXjd40rkiTZ6mYPn6VqXsUWsJ+v1XmzD4OyV+BMd
         Z1UCaf9uis+D2KN8JE441HI6R6wBi7BOpJfFX0pDwWD5nZsxfbLKeFa0PYhpDdsv7+YQ
         pNeQ==
X-Forwarded-Encrypted: i=1; AL+hErFrPrHa6KnNcVk49y66qt5y2eitvvBrmbQJLpNvNd8hck7YtuiBSZpvilcmv6drLewgWTeYdJjizCd+@vger.kernel.org
X-Gm-Message-State: APuU4Z9WJgvP5oM6tlrNbc9cPBTDVcgMJaHlQW+Dxutbx5kr2RzNSW0v
	JI9tVtfovd0DcLgiriwofFkg+OYFt689i02yqeK7esUYR3HTRS5L4JqP
X-Gm-Gg: AZFdTZd/FLoTXp/6N/jv1FdEt0j4Je8UkcIClz2bkwWsGvWVC+B4TlIrw+ELDurS7m/
	Pb3CcTokXVp+ZMwqCS7Uvbn7lfIkIxRDQLYvvbIMJ67mds530iaeW13L2MJuCulGFU/Zpr6AHvd
	TuHjd7KDyw0RZbKUJOgsoUo1nbIqghwFj9Fm23mwg8Razd1bPSHlIDGDyeoQnvnhxrgXm+CLNVb
	UhILCeIsZwtx/hmqL11zLgJ8uk/0GBcvPxxQUDw5++Qce9ZiBwFnXoSD1dCdvNL2Zd285Q24Pbp
	3aodCjPMigWCNYaaVW7+aW2+NWWfRE8CCKi7XULs4mn2R1AoAjNaFnqzoX97+POOuIaDunShErT
	ZexjyucarncN+DGOy/kgkdJR/HQhcc3Qha+LRgiRAwq4M/rk+jfjFCTS7TZ2Plz1YHv/oiOlM8N
	mwUMJ2gxjsim52iDUBSB/KOosrMmmaRA/J2h2dji8fZk8rIR/z4TXmDoGzqYOJRoKGfvnkGEnkR
	r5fkb7gUEo445JEzs9wulJS+FNWxuVsHobPjKz3spsGPo/G6DzzfKJrf4udzyglRu9klQCHnMNZ
	FwMqETRPTOpL3sZfn7O1FyTRg0oUnA2MkaLc1j2GFUUiFSpXwf0Jf8K7vKy9ERYyRklmgkKNG6H
	8c5kh7yXiceb6LyDFb95rtYG+jDoOmaa/Y9SopenCr9wAsyOBkg+ZvLVjSrzVK3gMSHGaXOJYe9
	NxAoLWqzy2B2/SW1HcMwg=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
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
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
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
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0

