Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217324;
	b=FdMPhMElQElWNRnAj4XSHG+FR1PQT7iVtbrykVbupBoV8fvJIiCGKqr0bM+kqSdII0Ka
	 zDsHSGtySfCVH259oPEkIzfOwIG4f7Oejq71BqeSDdKmW2sB7pNeLn37UzIziq4rOwTXG
	 ZaQP7gWZy5WXZxvfRqt3aRuRv9wezaXEWCkFkqDX58ryZDnj3OQI90ZAQFNhY1TkKKW7y
	 N+9jTXyh02u0rBqHRcURJlXDlzjQsyOlidcEHhPUUDp9ynsDjuIKAB00q4Clg4coyBYXY
	 pZB7mitYbsjpWau7RHqdApeoWdc8ijQonO1rna+xhbXYkxurJrzNLMDDgfkc0IOxTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
	b=mhZsS3kdd8alAKXgfqfMLx4HiLVu5SveD/8oQySdLaRtWT0/c/ZUjw0bF/QYhuwHeNcP
	 Zh7pVX8gr9qowogrJDamfyT1AS8DPSnKNDyOdStjQo8ZXmhO0LPTLJ5kCa+ZXW5gVttZs
	 FZO0AbcCrMadcNJYtlgDXxcL0r+frrai3tdQ+pVsVxCCilJ4m/ZnR5Es9lAFDOHTXTV4P
	 zP19chr4S9Vtup0DdLmQlp312aEn0zAbCN9RTWN0lHd+7+2L7M/qmkaTiO+ZGLMyJ1rvw
	 IGA8uv6RVpg/yOgA+e/0IzJH13ls19LeBLR3fBalsOwxg2ZqeJez1cEq6zdk03ikr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGm7QUj6;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E068E606A327
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 13:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E068E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGm7QUj6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so101325395e9.2
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 05:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217322; x=1796822122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
        b=KGm7QUj61TTbZ7+wba/NcSOoNr3SqKqIYm/QhoYGctV+O/w+10WGPiwhuL7xDMjeBe
         FPIL88sL11Z/FX7Se37JAswGy0nxxdaFGRa7o8Jyeitz/1gLqg2VqS7VlbGhtOttYwYG
         ZV4aLEBuTCKAp7/nC4V66fbl3Zp1xwgi2t+DTTWnLO9fIKKevsOwGF/dkVxbxqeQnMck
         D4PGunl2FqOE0e4LMDkfpeU1PSVmzVAQgsXmx2Gz2dvml20jqp1nR3Bg+jL+1weI5Mmu
         VRztMv+eNrN8hKO7vtDbaxih9o7y/2csmT/md72MkSo9xF/BCS+jX8jWE/UpojbabKmX
         EQmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217322; x=1796822122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGXUEV63m6jz/W1mvuQQXqUKJZkEtzCTXaYlmedWIgU=;
        b=l3Gwtie8a2sCmLBFQyS9XtqmDSm4W1Eo1K4zEsOJUimmeTZVfCD55I8aJx34OaAWco
         hrbcNfQBiUTTmf+9O5/BOGyIE/Fas+ZjAX4ZMdcT8I5vhV7KliloOHvUU9IevbvLEXOf
         rhHgXVHgR7PdsM0XIHKEfOoILe0c3gITKigyOg3s6M+FxeMrO5FByrR6OOuFgbd+VgDF
         bsvujCgU+6Lc9Lw7qj1MM5NUK05VlfwShIDeXXUezl3LrmgXhZuZfL2GbaOZ6jk2S2yp
         rV/7KNCq0GZE4n/yhn1mjQOuk6nUzPSw8SB6OM84R44qQ7P/QkfzkmKXddRx+cF0i5aX
         GxQQ==
X-Gm-Message-State: APuU4Z+iOeJbXAL+Z3iT9vl00Pr5Gkzl15HpNaqfa6sYSpMpSLzsf7p9
	lq2df8fQpi7dSeDd6Ni5BrRnz6bEnLYyLAnxabH1ID4VzxYO76hwkR+0
X-Gm-Gg: AZFdTZd8e/gDeJNHtKQeVyoOz3CbFd6/2/t0TIAq+51Vkawpj6TrTxeFrmbVrLRiMNj
	5ixfe7a8pCDFrwpEBYCKhbGnu2J4uSXO5R2DslwgATdcbwr6MXPhFTxX+i2YpGfLVvZsmpHvOk/
	I1aN4EZSmvUkkM5JweIBCUcXDY1lB1/pKquTirmwLImZgjKqvCjIqSqfFe6JiZBl6NZcW5dBoiP
	yL4Kzh1kuU6dsXOfjKDwgwNZOaqAgfrCGi7Lv8lUhLi5+4svXiIMqqtRFP34UGFd64H20Iixwln
	MqNcSY3G7dzAPJItXvbSKmWXe3S/x9iX+pG5lXC9TdyQtg7dFljpt8FQeNXQhGpFnjD7ZTleGlH
	FhkP9pblmPuRKmlbmVgI8ElMcsXKxSDM4C2EbTKZI38olQplrKEv7uulv6abhOvd+/g04khw6KB
	dgdch8143TxarFnFfzG4vr1nn1k4sni9wLY+5DTynAKzivLyJonNNRL4lwEtyoaU76QPCqqwJcy
	f6GZnJow4B6SAXX9qfBUV0kB3NTuT2HhRcL/JpPtrTx4Si/TlbeUNpZor5bFMH+CAdqCWXIZx6+
	Vb21K7zpOr63aQf/wYhUNU7Lnq7t5ID3G3jtcw5sicttAumV+S+3Zg==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr746134275e9.27.1796217322076;
        Wed, 02 Dec 2026 05:15:22 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm1025596225e9.6.2026.12.02.05.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:15:21 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] MIPS: OCTEON: keep the second MIX, TWSI and SMI on CN66XX
Date: Wed,  2 Dec 2026 13:15:20 +0000
Message-ID: <20261202131520.3630987-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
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

octeon_prune_device_tree() keeps two management ports (MIX), I2C buses
(TWSI) and MDIO buses (SMI) on CN63XX, but not on CN66XX, which has two
of each as well. There the prune deletes mix0, mix1, twsi1 and smi1: no
management port is probed, and /dev/i2c-1 and the second MDIO bus are
gone.

Add CN66XX to the three lists.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2:
- No code change. The commit message is shorter and no longer cites
  the vendor SDK kernel, whose lists are the same as mainline's.
- Sent on its own; v1 was 2/2 of a series with an unrelated PKO fix:
  https://lore.kernel.org/r/20261201042313.3010724-3-orgads@gmail.com

Tested on a CN6635 (CN66XX) board with a 7.3.7 kernel: both TWSI and
both SMI buses probe, /dev/i2c-1 is back, and mgmt0 and mgmt1 exist.
A CN6335 (CN63XX) board is unchanged.

Applies to torvalds/master and mips-next, where this file is the same.
An LLM helped write this patch.

 arch/mips/cavium-octeon/octeon-platform.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/octeon-platform.c b/arch/mips/cavium-octeon/octeon-platform.c
index f53c983..37313dd 100644
--- a/arch/mips/cavium-octeon/octeon-platform.c
+++ b/arch/mips/cavium-octeon/octeon-platform.c
@@ -785,7 +785,8 @@ int __init octeon_prune_device_tree(void)
 		return -EINVAL;
 	}
 
-	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX))
+	if (OCTEON_IS_MODEL(OCTEON_CN52XX) || OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX))
 		max_port = 2;
 	else if (OCTEON_IS_MODEL(OCTEON_CN56XX) || OCTEON_IS_MODEL(OCTEON_CN68XX))
 		max_port = 1;
@@ -831,6 +832,7 @@ int __init octeon_prune_device_tree(void)
 	/* I2C */
 	if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN68XX) ||
 	    OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
@@ -863,6 +865,7 @@ int __init octeon_prune_device_tree(void)
 		max_port = 4;
 	else if (OCTEON_IS_MODEL(OCTEON_CN52XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN63XX) ||
+		 OCTEON_IS_MODEL(OCTEON_CN66XX) ||
 		 OCTEON_IS_MODEL(OCTEON_CN56XX))
 		max_port = 2;
 	else
-- 
2.47.0

