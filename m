Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380206;
	b=Skg6Fxk8HzP2uc3sBA5U+xwB+vSunsx6S59+iDqIK7Z7gtB9m+LglzapfmG/ZLAjqVV1
	 1/gHUxAI/8CQ4m3hfldk23UXZOmFO1h8jhYLHozYDBA86O4LFJGereY6RyBKMCFb2dKdP
	 jw0USyU8ex8QzWxcG2fyHKkOUcrS5F+7cm0Id+ip2Zyy3N68ZhKvvyec48fPi63Xjnx0k
	 FXTZSJyPLt3m4yz+tbiiLzqPeZidXf+B+QR1EMdaPDaxXxpGrKEebUVCIckhVAE4tIgK4
	 8SJlofSewIv85eXnje2ZuVa3l4JO5aaEsYbAQh1wUFYs93keI0UZcEjbs2ekUhsN5hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380206;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=rJ8qax/BoLuQRjLndyExmDndHV/FlU3ippCZKyMKSMBUFGTu0hdI1i/zrnRJOh3tLGc1
	 vOVInTbEpawZ6s2mzvmjjzJ/XqYuw3UDD0xZvcntXs+nhqhUiJwyJh5VUnGIrlShyqEkp
	 F9fbCdJ9mnXOXchjj66qvI+JvA7k1bs54859e5K+sLYz2pyv7ZxY0EjKkCIU4P2PJswYp
	 Fz83SCjSNEw1uC7GHB52BD4PWXphiqo0O/wepOTeaciKBz1fmqP6Nv9+Coo//9CgWfwmo
	 URhiwCHXRFE96FCv0kzeESGnxtjn+Kg64NE8TKv8E0rbCKjUFoEYgZ18HkNGLEiJsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DZ6E96OM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9F0606A326
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 00:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9F0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DZ6E96OM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-155-MZZP0ZX_PrSO8NoVpUfR7Q-1; Wed, 16 Dec 2026 00:16:42 +0000
X-MC-Unique: MZZP0ZX_PrSO8NoVpUfR7Q-1
X-Mimecast-MFC-AGG-ID: MZZP0ZX_PrSO8NoVpUfR7Q_1797380201
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so1399624eec.0
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 16:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380201; x=1797985001; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=DZ6E96OMzX5/bJ9Gn8cj7P05Dz9N20sgCOuVo7KE6qL2phvO/EU9Xbv6yysiZQM9x1
         bef1z4rsbmtQs5I73J0s/lLv9jhT+KI6LKjdKBNJ9U0a4DwT15OH4Esv2sssMFG4VDcQ
         h27i3SkH6duX8gea3DEf+Gre7iNHHHn42gidsg0XZ/LognBRMzJxqU/MSLyMFZcDCTiX
         9RVlrcGXt30BjHyArdpwKSHjcDEno7AYw+W8hEgYPWF0910ygj7sp/6c5oGrH6dBckGh
         kO3ft4g2San9MrfPGGTF5q1gXKZWaYbL34R8toUf0EzlQv7A+v3rWvWVyuPGMt34Kv0x
         GSPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380201; x=1797985001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=r3/g9sHxqQ2UpmLcio4aGa1Sl8LhvCBcrUVBw1tBGmlt5ta8OnKER8q7C6fsnV4R2w
         cUZm4gLQxK7IcBfjdZzc/AnRtuyOjY84tEJ2KpyfD5MErts2Qg26Lpf7R780vjaAYF9G
         b6+kme0eKv2WxTzzfjihYVdluqXEIXQp5DspwV09c8hNkBm8v/Yq+qEfDWWr//eatblP
         aG/TDZYAkr5f/ChKt0+RAipEW+V9D4P3eAJPyyqHPovC7211iy1zh9CFCxrXTUncCvgD
         jwMquXHPImPBcaY0i8fC89xen7DkvxqmJaVQ1RgIJqoCJD+6HzW6HGm9vUXBZ/UJBpQL
         A9TA==
X-Forwarded-Encrypted: i=1; AL+hErE+ixwcIYhRsVTqVeHTgL36F2V5lXh0kxP8Snla+sCY4jAuDjMGEge+Dh/yLDdjqs3KJ/mLTuuhdaW5@vger.kernel.org
X-Gm-Message-State: AB4q+uHf2o+O7rg+lpTasG2SbSOMMwimWi8Ci5yhCgitskS60D4owt26
	nwOhGDyQCEBroalJ+PK4Fpd5fCxL842esGaC3PL9MoSN5ULob+ZeoKkriEZY8ZbLbicEWGDsVBB
	IyRMCfPX2SLDG6TaSsxrD0AmCZVUdKd4lmOMOJ43Fa7gVDPsFlw150qFMyZT12tQ=
X-Gm-Gg: AZFdTZev1WprbRC84yYKAPcEMjwaN5pdWnShEUBeeoE9TU0B7eDfUt7ib8XrXJ1xROn
	KnJlJKBWuEbIN86xVWKNV/N7MHFhTiBs7/5v9PrWGUFvnLhckOt7+Gh3caVKfS/6hvLMl+WN0pv
	aSRCEFWpKf8tXGMvN7u2307eahvbnRluIYEbA3YP7zzctccc0N3zXxXHgc6SuQhzhYKmJeGloZg
	fkFKGGI62YRSlZieZOhjp8qxmDy/+o1IfKREVDdNZL33pSiSvDT069OPQeN7CzIe8IQuScGNc4r
	inKk6lN8U5Ug5xAW1EJ8aiIMMbwWRbhsdrILia6c9Ym5xIsMB4feiTWkaYpyxj9xVVk6hsl0dyX
	oMYoq+6G9jgQ3UymTA2vR2WkiIhyNawLGTkbcZCRIxVq+LjTGnKL4YJXocO9qYZZcPe3DPLntTX
	WeTU0amxCX/7SIGKIeiBAoeBhYEWI=
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448671eec.1.1797380201090;
        Tue, 15 Dec 2026 16:16:41 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448611eec.1.1797380200425;
        Tue, 15 Dec 2026 16:16:40 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:39 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:59 -0500
Subject: [PATCH v2 3/3] dmaengine: fsldma: convert to
 subsys_platform_driver()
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
Message-Id: <20261215-dmaengine-subsys-v2-3-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=4Tmbu8lGeQaZL/DXr9wvzNR0+qaGHWPJMjK4TlBKq70=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb4QG5r66VrA5f96L1WGf/Z6sk9E6U//xR8Syp5Hfp
 2/gWFNW0lHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBELt1m+Gdr3rh2BVfQyl+Z
 JxtP/OW6G6+itnFD7H5jmfiSswVed7YwMsyze5x917hou7f5i7erNnU13fY/v3DS0WWhT3dMVfy
 b+JIRAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in this driver and convert it over to use
the macro subsys_platform_driver().

Note that this driver previously displayed a log message during init
time, and this change drops that message.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/fsldma.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed1444..fd3dca7616a8 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1431,19 +1431,7 @@ static struct platform_driver fsldma_of_driver = {
 /* Module Init / Exit                                                         */
 /*----------------------------------------------------------------------------*/
 
-static __init int fsldma_init(void)
-{
-	pr_info("Freescale Elo series DMA driver\n");
-	return platform_driver_register(&fsldma_of_driver);
-}
-
-static void __exit fsldma_exit(void)
-{
-	platform_driver_unregister(&fsldma_of_driver);
-}
-
-subsys_initcall(fsldma_init);
-module_exit(fsldma_exit);
+subsys_platform_driver(fsldma_of_driver);
 
 MODULE_DESCRIPTION("Freescale Elo series DMA driver");
 MODULE_LICENSE("GPL");

-- 
2.56.1

