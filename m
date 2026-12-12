Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069799;
	b=4G1qP3NvzUUNqXjfvQvQepA4U9Oj4ysab7dKmz4+L9B3zjwA1gW/kxwZgvBySbpPiCbN
	 xhIb2nQ2OVzY6NIR2O5kVdXs/G5L+s1GiLriM3waPta7lER9wjyf6C3sL23DJadPPRwqJ
	 46nW+tLlqSCaifpkuFeUAtjny7bi8ynjkwjW8MbxS8z0hVNTKp/V+ejfcmIDnMePiIcwl
	 AEp9qwp11t+z+VGe+4PlPb0fPPHMTkv5I69+KlhZ6hVOE4pVff7JxqNZ5MDVygHSYLTym
	 +F8YacfDQQ1+beULih6mZQVBUFruryFnwSW7KQ9DvFYGLdc52cBT9PgEbm2MbMRlPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	b=kKRV2bP53ZbCKLFAkrcRF7hH4D7LLA2XJVtCA6UxK5BQrS1zEvag/aNAcFVY+R7g/ugp
	 yYaxSLMaGwpoqIkcUuxSJa3tMoRM3eXtNFw4tkuKhpyHDosl4KbOQPIDXsAscFFJauBO2
	 X5p4YWXQgCwzoSEHRYE7x50gG4ePUj+GYxL0YIAICkl7Eivj69aeawVQqMCDCb0jr7djx
	 owJx11PXI+EE6W8377FM9O2f9lv+SzAYrdhL0eoGH9BOKL8vXNds/2Tcw2j+tt7C3Z/3G
	 O133N4SG38snE8ORemLs7eobtl7WRLlovag5+0fYfHle3AN5JaS2OMn5PQLLCVXEI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5D6606A31D
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so525267eec.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=wO3dUYfUTBDrmti44shvnGdfoE91i9oNGU1hqKYAwAQ2iXLYtfznJ0i/bH1rGx5oVh
         zpKit5RuZBnfJBY3mpbx0Y0yV5fFiqw7D22teE0YrwgIrl/ZUlxRz/hTmmLxGmX/mVTS
         vRXjiYFvdHWyli+FwG+hrDpnLKLVocnwaAs7Tq2F6chJZefnL5mG/zjeNQLi2Okfwxpd
         uudTwmIsPz1Ys0yqXCWdAdDc1r9gJR9Y+CgRZrkHijt84dN7C4lVgVzMGWfpEeDYWjyD
         ncM/KrWA3iQqIrgzDwna9tiqcsm+1LHCLxpR3yjG3vdYEHopeBVGkCgxHaUG5DL6Jlv1
         xUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=aXdKolt9urZuVuuRxvsMiuS5hyGDGMNe5Br2FRXW3tFe/V5xOoIDlSiEcWXbpGFPXG
         1hPq3OwJD+c7+gRZgbKC4qS+jJaoeB2LqcqgmPYQAJsL/yqS3SpVD7zuyHBG6VoU3DuW
         Hvn8nKjC9ArKAYRFQZZwsAwnrtmMf4sNMf1QEbC6kViU9bLW4CS1LBocEWIhPL4d7m8O
         J9R4BMQ4Y7M8FZagDugwcJtckYygHadwK5+rWD+fyiGoqV/lwxibIuWAHZLG1I6Z8wuC
         oWPtkgIO03yaRs3S5A67wiFweDVOeuSLNmnlg4ELDgtXpLHsAYsTI+EyFdpQqZdi1Nj5
         fNYA==
X-Forwarded-Encrypted: i=1; AL+hErEioDyL5SiFsuNIpgCp4hZ1mcUuGtxcEZnit60YYm7QStRQjRMA8/R6b8AyQvpDvUuSS5jfRzriOSGk@vger.kernel.org
X-Gm-Message-State: AB4q+uHGovS+PI1TPIE+HDjDvY8uofr+4xoiqrlEgetxvtrP6ILT2m5i
	LHBw1mDOEXZriHxhQBlbBb8tKkdgPv0gGDFM2GmlVK49PzoSU43cn5qO
X-Gm-Gg: AZFdTZeYuqEI9DGeKLuN1/cC41r/ay7P26/j7lyuC/OgCq7o5Ds0+uhIKJ2GP77ZbJ/
	QWRTMwTdQ20laHISI/bc463VfT17DKufV29FkCX1O4STtw9b9ZRQVkWPpJmuK+sFELXLIPaGs8o
	fRhj8yKpanwVa/ylGsoh/5EeAMuOQ+8MGoED4T6k2htyX/DUmAo6bDquIzhH4C4tzqIJUitaEH+
	XBOYqCAv5wiQhQG08H1X2Fu0/PQd9kpkYK6y8B0c5EziRu9YErP99ARv3LUPWKIQHbOknvcZHzV
	6DNKDaYiJj8hR6O6gXJyOHKBeJ97dbTHdfPtLc+OspseqbNuJus0QDhQj7YRhs9wf7NDJPMXls5
	a+HQdT1KGXBdMzSg4uynnKPa+51CjhIwiihxvk2c0IC2KLLnXWG3I8zDqB4D4SHTyqUAKgCfc8s
	zQW9uVyhmQNy2q0o2KrZgMFlDAAZOMbyHa8U6x5hhWblWUpxHe706oYOerc0fGE5g/7r4S8wD4z
	/I9jiOn9AyHuTFETj7+7ZwvqXZEq9P/kw/kkdQilG7mjhIaKiOmLjzkMhLRivhLRJmPaf+nc8Qw
	ulXQVYXV4xVehZn85vqwOyAsW6mPp1BmZeSBacZvJVHtP0PCeUyiEPGCWYfSTsjdX581JhED4pv
	tbrnwvaeM8H0yeE6iKrLWRe/fDNo3u+FXp9vH2GIvllDubXXnzNaZI2BQluVQr7WgOBM1gML1ys
	oHHL/7wiaJLjOp8fLGhj4=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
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
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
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
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0

