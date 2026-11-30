Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014324;
	b=FxfPm0+ODmPDEPzFXlpIWnnxs/BS4nfTmvXECayM7yYk/jQLjfUq7mJtpZWG/b/f+qPz
	 wkm+wQohu8Fbr7+894zpdwU/TBflBRcq3SV1wYqGglzdhm3sZ8EPR5o8JWJGEZhVuxPrK
	 JzespbfXxvYcTJ9Zy9m+lFasZk2t9mjN3gPB8Znd+ZcAuULEeKaV32d+1l9U9JwQR5kow
	 UHGMHqGRaFu6SJNC6uXgKuIJY3NxSaVq6M3xTRXeOb8ztTdLLAf7HDGAu6FwtHWryaDJs
	 4B8LjczvrHtLjicTDmwTpSUdHlgRMW+WzpOUWXETNF/NCDzAzHgJSTZUn0rzq5Wf4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
	b=kCFXSEsRhFf/8nYWbRkJ6KPOgwx/clpI2Ck6qI6NGVlbjcjLO2rtQERCdppgIcuA088d
	 BvSUp8oFNz077PRxozlopBV6L/g1OL915kAMzbZ26sk9CkgDnpQvZshMIMENoM9IQPlEX
	 S2Syv6Z+Kf+goenTk/tftfvsEc7EHPvpyY8cT+h1fO8KgbHU/MOp3Xy9qix53wbTd4Gh/
	 0nlA3UaN32gH4+ks6jdAS0jrNusDP90zdS7OHPPUg/jPaZD5D4CPHLRMYCYcnetrODFLq
	 U1yA9bLDIz23I2tTth6eniHHNkvYkOJcNIeUnpK4wsWEEOROD/CFh/gY98zgtCdyi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z7I5Bi/t";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C80606A325
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 04:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7I5Bi/t
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1084347c88.1
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 20:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014324; x=1796619124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=Z7I5Bi/twji5dUeXSlilmHzvAHMcgGaNCJ9VTDl3C9y7HFRNok6cANtcdHXNAFSmdC
         /urGCGVmT1VstbwRvLPaTiBcvZf+EsNJVhQybBNRxCrdMEP899KynYRF1XdNzwr96x91
         H60Th8BAGu0kr0CCa1MMmcSwPyX7T8HjBTZ/sYBhu52wZlOFZqtd0Tsuw0BXuWQsz+QT
         Fpv1tn4FVfoOKSmvjoIXisfE9sozWwgYLWYNUIsEvkPwRHZcPHdFlBbXOFlqdkv+V+Q3
         4vUofQ+7v0YC847MpnBd71WHEDpOT9TBo7IN0nmY6Dq9OOvNcPmjPxvmFrrES+/FDzoZ
         rl4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014324; x=1796619124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=jFojD+9n9Y0H6P8YdATOpUOY+A/4iZD1ADg+ccaLFpLJIcm4fLqiZaBYVvSjfFla19
         INbKeWtDt+MS+QRE8QiVxPwHT6WGC5kLKM0jpAg3Eqk+aNVPbRXr9cj5dA4rQ9PqL9CG
         rs5hs6GnpTk/hhx/SClRkn/dblRM/zrA3INataqVZ70xIjf9gRjAFLm8NUqKpLm7YbV2
         nkgMjKN/2g9UdOpmNdm/j4BeARqiGGxPgtfxgXuo/lMru4OWQfnnHSlzd/p5Fgcs8Ukr
         5ya+aqWJ6TYiKe8sEOERZoRLzmdcYTJrisNulQyZZoyZY5hm/fsvXYIezZHZV8XYTiRM
         /Zpw==
X-Forwarded-Encrypted: i=1; AL+hErFx5yBHrZ04wnGGisAIoF1B3O0X+eVSJ2D+rTBS1efOG6p0KEFBSzh9rhNpDkvRt3WMle6avsMeJ4KU@vger.kernel.org
X-Gm-Message-State: APuU4Z/t8V0ghEgrEDWGItx972IHQ5FiGjffPQsESv3N2zOnz3eckrNx
	FDZ1dm90T8UIERZA/dxZ62NAjzQ2zyaScvHj8ZQvn/xSO4gVKbkri6EQ
X-Gm-Gg: AZFdTZcuIf0VHiVpx3wuqp5k2GBBfUvOPeTdxQkT4uh1tQ5rypitHPD2v0d9w1J2zBn
	Jl14naKvfAcBxd1wwdlC37Jm5LNagmp3piEPjDxwo3Ajw5G/psEZ2QpXy3KwJ0vSynGuiT6hHmj
	FlafkvQJHXIUh+dJFVm7t3tTXDVVVg1dXo+4Ybxxu8zBmO2vFZYIfjhpacKojamX76Sfd44adzz
	QHFEm1dAfGm+S5mmSJ3t5eHNQZNDWbXCx4pkbsg7c7btrr3gMJurHrrNvS68Yo1kArjYy+IcaHG
	toEEOTDRp7ImRLapJNiogu9FMwhmboOXfElWbakGdMP68jRKTAm0Gje43rL6/QvGZKy3xxC0KSh
	49rexAfCK1fiI8OkAJfGptHSC9mKB01E523TUx4mdpgoq4OZJQWBx8XR14oPWJH8HZ4zrTAzygK
	E/Bo02lMTMic6ft6axEApR8A89szgygWH09V7uuUa/Fsr1T47/XHWCm5n8mR189sjAiYdgICUlf
	qySTmkkkTaeIcspYb74Mvv+Tzuqi1CLE23bcwAAKoctCL2Nt94N2XKwqRQrMDjJyHPFF2dYso6R
	csOPj9AudRWbRzgGxj2hNBBUXuR4MAEJK0Z/M8gGfx1OZeA=
X-Received: by 2002:a05:701b:42d1:20b0:1af:d88f:fc51 with SMTP id a92af1059eb24-1b5568edb1dmr34604897c88.30.1796014323569;
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm83020074c88.13.2026.11.29.20.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe error and remove
Date: Mon, 30 Nov 2026 11:51:57 +0700
Message-Id: <20261130045157.642174-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

loongson_nand_probe() maps the "nand-dma" resource with
dma_map_resource(), but nothing ever unmaps it. Both the probe error
path and loongson_nand_remove() go through
loongson_nand_controller_cleanup(), which only releases the DMA
channel.

Keep the mapped size in the host structure and unmap in
loongson_nand_controller_cleanup().

Fixes: d2d10ede04b1 ("mtd: rawnand: Add Loongson-1 NAND Controller Driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/nand/raw/loongson-nand-controller.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/loongson-nand-controller.c b/drivers/mtd/nand/raw/loongson-nand-controller.c
index 320d009ebf8c..74a3bd384e2f 100644
--- a/drivers/mtd/nand/raw/loongson-nand-controller.c
+++ b/drivers/mtd/nand/raw/loongson-nand-controller.c
@@ -125,6 +125,7 @@ struct loongson_nand_host {
 	struct regmap *regmap;
 	/* DMA Engine stuff */
 	dma_addr_t dma_base;
+	size_t dma_size;
 	struct dma_chan *dma_chan;
 	dma_cookie_t dma_cookie;
 	struct completion dma_complete;
@@ -766,6 +767,9 @@ static void loongson_nand_controller_cleanup(struct loongson_nand_host *host)
 {
 	if (host->dma_chan)
 		dma_release_channel(host->dma_chan);
+
+	dma_unmap_resource(host->dev, host->dma_base, host->dma_size,
+			   DMA_BIDIRECTIONAL, 0);
 }
 
 static int ls2k1000_nand_apbdma_config(struct device *dev)
@@ -907,6 +911,7 @@ static int loongson_nand_probe(struct platform_device *pdev)
 	if (dma_mapping_error(dev, host->dma_base))
 		return -ENXIO;
 
+	host->dma_size = resource_size(res);
 	host->dev = dev;
 	host->data = data;
 	host->controller.ops = &loongson_nand_controller_ops;
-- 
2.25.1

