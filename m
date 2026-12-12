Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069958;
	b=K2iADMctAg4y+arp9QbCBV5F/ytCrH9DqfXJ+XstvKEyreu+762cMQi2JmQowRfNf5Jl
	 G+O6UDBCp8xXlL+rO1+iaeXvuGSrhTAtezpnF+i655n/zNd8Yz6Thwx8dHfge35Sz8PQl
	 ylnjzXLR/SM6Gg/zS6b2SRK/gIMf58Bimt5vINtxAw70BahZUhJOZI0dW9ouuI3kpZMFd
	 zKN2s2vN/697gi2E9L4DuoGz+nm+llWbk2wStztWX/Ci+N+nXChYfrVQGD86Wtd8rUz8G
	 0dTynnvDoQ1VEPUFvRo47vqC7LAc7nhXFUJLDv5uSiIUHlgvEMJHWqyhxVDw2VviMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	b=qiSQSM3rffxNsLe8vC0UBlPjN+AV+BFE+/xeCwn+ZB+hSXicBTEevJwN5M3W6B3knvTW
	 X/0LE+7ti4ve39KzScngM8SIXn+hCsn0ll0gB3OJ5rGL7dDEXPSIn7SurUcxPjXwfkmsT
	 sQZ3i7K3D9TyOq4SlCimHLIW1anR9BNsotN/Qq45fd3/SQC4EZ3tzPLC/g394XkPUIy9z
	 PR6lNevpF3BGX4O9L/X0Ovy2XdUY6CMNQupEdBkwJIGZDXW3yZQd9P+W1UO7gdGCVjN7W
	 v1QaWCAWBkGoaTR3hGVC3JIpCrQlgMNXPxkeK2vhyOSqK5aBldT4v+dqwOzan3Uf/jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ACB606A329
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ACB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1609098c88.1
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=bVAH0SppFhamwpwob5UTcD52zi6C9+5ZI8+w/giQdo8zH9RxeMurApquUcxbb3iXcO
         BNtzAp33hJ/biZ6XGF6celAR/k/+2xOSvdzJqbzVrl1W6vZO68gITDhL8rpOeDo5gAYp
         L0Q6Qj4adIHRoeqawoFyuPb5eD0SKkkg2fQTknToysUOEFtfz5pVlCT2j2d65bM/rxcY
         jSkQfjNgkunrcaj4Df3QMygx+b8s8B34r/Mk0Jfc48fOa1dMCimXWOsabhHkQdYFszak
         nKkuYUVZud2kWGl1YIf1S3fsO8EujoPYYmgjbBUkJZzcHdzd6JmyZUwKkM47gpMHVQUN
         Uhcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=EhZ7LjIhwKKxD3GFoTa/oBp1J7/Pzpi8Bfoh0SFiN/iy5fsBUrrS1/AvfwLgjgRZhp
         oDi5/SHljIyVgz2icZE+rkJNMG1Kx6EwUNLy4HTnduex8KElrgj+a8d3nmvNu/29oYIw
         S+UVbGZsxJ3+mLVYhL+975s/Jmsc8mhCDhivdRQBUmC+jCpgkXGXtWysdqOqdMHqdlTA
         ZWWj2pfvDfmwnNyWT0BRsDvyISpqm4Nx4Qo1+7ZUazoiThWg2jEyxah5EbXXe3DHChNu
         yG7dK485bOlRJY2FL4gTXpPtuxWX2jdGNmhSg1WEMPklLOSHlUhnleYFswLcsqyTTD9a
         67RA==
X-Forwarded-Encrypted: i=1; AL+hErEY+wF0ITvgiNJo/e9Ihxvkcnj4Gel72c4NzXJrrKbrNTkrbUbE7DAs58vW/Gm6CY7uTmZZGIp1DYtD@vger.kernel.org
X-Gm-Message-State: APuU4Z8sukYPhb2E4irmPOKm5+xkKnL2+j1qTOs030pVddy3eZTTZCUW
	1ZJCAErUSKryBdqRvtZMgS7JDCCMDLRwLGSviVF+/KDeZp9y9hAQVSHQ
X-Gm-Gg: AZFdTZega41LnNsbNjtxUfWR7xoLyuEG0LV1BUClBjUQsweEhrD86UqVIFQNFBBeERq
	WotYaUccSE+Rleqj7vKBiNkDoWSAihStZGq3bcP1F8v5i7GmhQGlzaZCnBWL5n+MXt1JNdXiMwQ
	BKFzOHgaCPSstxQK0NwiRpJVuYYbyIGtObLigz7O9X4HvicJFpdmjxe/w4y5L5jS0RCH9783ddw
	tZKicBTsypq3cI471QvC4rjQttjIx/c/2Byab5vAAYYR5Ujd1J6Lju959fBv4g8AWSC+lVUxPw9
	hAfhMbinpPIJYou1F5hiLPHnJC5TaHLbPPNdroORwGgLMx4d+v0aSpWkb3GcKXwkgBgdDFqCD9r
	z8SUZsr0Fc/3sqPF9s23awrcM+JOkcb32niTEzuA3r4Rc7Y89XonPRjgzULDfv8E3X6BuIvKfcW
	J2ds1V3X+pAm9XNqQEGEauoHPjhOWuXqKEk8e8iaFtvddTXqnUTyKvryQJV+KHdCulqOgVIIwGv
	RQujlWmimTyyoiIIjS8kjnmrGQr0oE4MLD+K+ouA8C2yp/bMNLN8ATHFqFfTCVfCXl2c+n69fyO
	rFdKyXhIMmlK2QGlCxWFJyuiS+fuvsPhw1mdsrC75GB5s58el2CLORV65sOv40jiVPOvfJczrbf
	O9RSP1JPYe3QjRSbzdwXjXy2XXVy0tq6JOq/wjkYt+E1hWTsnPO9rAMjHN+Os0CJargw+B3DYSm
	KvoPPaLLvn6GtAXL5PU7W+t2uu1aLIyBSwaSCtRvD4Wg==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0

