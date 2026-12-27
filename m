Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387464;
	b=rZrAUifpAeJWUaUfMbcpbLQ6kFw61GcUBUm1BiHvmC8XtTYn2CPHRyQU3yjsM/UVLPCT
	 xBggWD9u22nbgDsSWBG6e6wM66iQBqcdAjTSKEMKhForAfDASu1Dhbwk1dbkhkgq2Wmd2
	 ZKEGhd35fuo1EudCWSOR1jGtsuAlRq05NXSvPOocEFS6Q++kzOSeodYmxPENI2aWDpj6v
	 /7MFS6bPTP8HXwhH0T4RnVaZUe0IhA6p6Ow4HEafNjNu683Hr664UefKIobe8HBt4F7bF
	 fqyJKM4OtuXwh68kxR7PQS3DJPAWLWWezmmezaBcf6AY8MOcO9fpFYlnCa8l3LgOhZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
	b=hQl+uQyxFAODrYrTwgExXX78sdrDAy/fdSJV0/yXi41eA1w5vKxXXJHFjnwjOkA8X5rr
	 yGu9q7ssJe702tsIoXE1p/auPCihUiLVtknRgTakCfU0IrzT2P/vEi234ZwvaWk+mf1fe
	 xgjzdfnWkwFPnbIcVFcSbSIBj2csvMQDFE0XYQpJEep4iA2u1yCUjnUZ4pDW5C4ucy1Ot
	 glA5tt6w8wu2dECw3+asze6F315a9/tBCQZv0gk3XbdytZroyhcBXSl0dJZU6WCJoyEI/
	 FW6iFhrQCFOkAVYy08MdTDhwxfGMmEvvBj5LqD0jH6eXET3VG33bifUSfeMVdDxepPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcuBZ56G;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9393606A31A
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcuBZ56G
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so32225845e9.0
        for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387462; x=1798992262; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
        b=JcuBZ56G1PLUey+aIS9xsoenk93HC/9oyVNCEUmH4/FeVN8m2vCnXpu7MjO7AmP2LK
         DnD9RpTZnyc+A/tNtnJNGtyYmdk/rx3BD0NbSgn715ooee2Aaq/GU7AULwsSkkkL+1lK
         EMMYRdzN+fG2OFECvIoDvj6CEkAKQ5RVtJPgRhcfE+lsb6yyHwpM6hFa/b9GRCWaTEOr
         E/mkyzPsVpalYpFmYcNDYVij0wmSWdOE+bqiNSykFU87Yz9t9O8RFxnPAm6lRXBXUhql
         cR5DckK87fcglwiWw8yvMzVFYZ0TljOXoFhxmj3vbCnRJWY5fydCXPvFVVn2itciX5Bg
         ITPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387462; x=1798992262;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
        b=vVX5b7uKES1ijUds3n8VrYeuQHBrucNkqbINrOtwUgeJiClTCM8xL1nVTFImYatP8I
         tceVeuZ7tsLOHGst+mWnVsgMI1bDEEjE1/FdgDr7Caz4MP/svsTbinz5ghIjq+W2J7Wv
         nakSkzGW9BYVGRxxqWY/8T/FlrWaF15WEdwIS9jBeLeMm5Qe+7aQUYtnMuMnx6Y6QSVW
         8RjuxnenmIrsc1zCjtRLrYiWI1zs5KD+sQraXtxqRLd0C4OZCg3GAGxaEQM762TMAjuT
         a1YtX5y69c7gGtGRMqL5S7zz+xjhXWLTFKZE/TSrZ9/lgbZdSDCjduko62PLOwm8D2ap
         fPiA==
X-Gm-Message-State: AB4q+uGaUo9sQTQyF7oV/30AHdkEpTL15rh+UNmMLyNGrpojw1bQr/Tw
	Nwl5erZaFU/wyi5QcEdQCjgUwlTUkBz/JLf3z9F+e1eZGrh7SU/G/UZM
X-Gm-Gg: AZFdTZd6lI55tFTyDHhNsO3PSHzWSzfPSoMRxRNEO4ps+CdhsWhRjX2xd456zDWBc+J
	Wh0Wyn3wo6u5yBv67fDdEdVXufsqLOS3O523a2Fu1I2cYRT6kxan//CUGs90jzls86DUMdkALCm
	K/1BVysoEIv2+Te5gfnQeSZobbCSK0B+d/TieAxo5IC97iNIfuhIXn2NcWpL0NPc63pTxw8n0UQ
	UxdjkTskOaqIWiVykBdbDSIJuQ2v3AkvVuonh2ri0yanogrvan1mF37GeCEFJvHo5lVZRJQo/dY
	/+cefVofYswWcBIm/tAMFsXeFE6P/cvdttKh41hr46hcGEatMDHuajU7kuIGZZZbwJuGFVFBugC
	D6EyKN9XUEPtfRLBoQuPPeaftjxURhVKVrUmktScusA63UyO+PQecItLfYrQPjO5ZxZNV90VXEK
	6fdNzojqQLith+0NtnHxpjygs2zt8elgVlIIYarhwZvhg8VIapL2lEd+OE7xEaJ78Prty0ruw+w
	EudcdFjC6dIXaICgWei9mqnqT6ylpBXEi2pwDYunAPyl0fX8Tr+xWItEwPiBxyO8+d0qVmiUxhK
	pXXEIZy5FkrjyPr03vlBx+hTEkfmEKpCiPf3aRzzcBPQGQ3Pa6O7ETECphQJSUdauqFD7BTwESs
	8E/y3
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr286782805e9.20.1798387462088;
        Sun, 27 Dec 2026 08:04:22 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm352673415e9.10.2026.12.27.08.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:04:20 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sun, 27 Dec 2026 17:04:12 +0100
Subject: [PATCH] MIPS: drop duplicated select of GPIOLIB from Alchemy
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-alchemy-drop-gpiolib-select-v1-1-5b768dc175c8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSwqFMAwAwKtI1gZs8X8VeYsaowaqLe1DFPHuF
 pezmRsiB+EIfXZD4EOiuD1B5RnQavaFUaZk0IWuldYNGksrbxdOwXlcvDgrI0a2TH/s6nE2RGX
 VqgbS4APPcn778HueF5e+cgJtAAAA
X-Change-ID: 20261227-alchemy-drop-gpiolib-select-96bfacc45817
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit 6f25741b7565 ("mips: select legacy gpiolib interfaces
where used"), the MIPS_ALCHEMY config option selects GPIOLIB twice.
For a given symbol, one select is enough, so remove the second one.

Fixes: 6f25741b7565 ("mips: select legacy gpiolib interfaces where used")
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..c5ea96a222aa 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -207,7 +207,6 @@ config MIPS_ALCHEMY
 	select SYS_HAS_CPU_MIPS32_R1
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_APM_EMULATION
-	select GPIOLIB
 	select SYS_SUPPORTS_ZBOOT
 	select COMMON_CLK
 

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261227-alchemy-drop-gpiolib-select-96bfacc45817

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

