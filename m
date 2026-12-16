Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436165;
	b=SmvvuNPsdXC0+Rxt5Bm1vCKWzOIFgJd8rtK4J/n852/t0sWHcZqLNtUbxePpQx7HbszX
	 gq6RMZ2B97RiSN9p/valZb2alcjUcJ+jOKIFwDK6wL7f6H/G7JeOKksV3VKH+tSjO1fyI
	 9CLXUgODsYtnR6//0w971ugwpMX8XkuMtS2ZLaQoRCZvUGoCqBMiwVpwv2X6p5uV6bCV0
	 gNLqO5Xgy42XAFg42N76uGpJ7eDlen7fh49JSysqTbPno4hr7pMfFVWm2XaAcQ8SSbOdz
	 9iAxq3B5+/s+jWqXfYfMwezzQWhOhanDyCtgee5j8s8LSB5IbZmXnM0tX8IiEsw6brg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436165;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=SYZlbW64n4JmuRHLaJzQDtKzFwKocGhfIU0bRMp7waTDcreImdO7VBueE/o02ilpp7Ze
	 vVdEhBCWMHmoH4yyQALksjkDJfB3Z/tu30gr5tCU+rgfj8bn6k365tIALFgx06i36F7R0
	 mhUWNe7jvRYRwkV7TPKGOd9chz3PE7kqUjsXfZdVvWh30VTz41wGeThihCHXX9h13M8i+
	 EraECKIOHL4BabaHv0axBIxgza6//tCXZWbelqmskWg5aTig4Jtk8++TpVaA1ALM6NYHK
	 B4XnsGhD1xzN4Bwyp5Y+mjfaZu5ulcv8W9Dh5RkWoIiJRoCQhGg8f5Axq2VmIewvHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="TEzgQ/tT";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5529D606A324
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 15:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5529D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TEzgQ/tT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 082B11A1AE1;
	Wed, 16 Dec 2026 15:49:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D15FB60887;
	Wed, 16 Dec 2026 15:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3739D103C1F8B;
	Wed, 16 Dec 2026 16:49:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436158; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=TEzgQ/tToXYz0tZDpogTtpT0EW15BofMNSMt+ZqglpPG86x1wHGIAx4o/0pRneXjDjGdSJ
	WNaNvBVtdk6LJM88LUjQrazMsweiwYkKdbdTf5HImPUgFtRfJqmq9z89hCGt7Us9zQxdoH
	Y9lGJ77DD/AnIEf/8tmjnqH2h6BvvqPbmGq5a74rrkVy+DYQ2ouTqnaPbzalzzknREq9Uz
	8it6oXoOJfzh2jdjSNaeh5Vn/Y+km194q6F9fRrDwkXGEZD0/jq7hxsFGzxjyjnPpbxzI0
	HXTHRgcpYz+Rp7NOMNn+ZUCMSclkCfR3XLXu48cHYr26ujXk5t8USBW8Mjp61g==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Wed, 16 Dec 2026 16:46:26 +0100
Subject: [PATCH v8 3/5] MIPS: eyeq: select the EyeQ5 MSI controller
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
Message-Id: <20261216-eyeq5_msi-v8-3-16d09bfd72e9@bootlin.com>
References: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
In-Reply-To: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The MSI controller is part of the EyeQ SoC. This change selects it by
default.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index ed17c9b1624ca..19dbf24684b23 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -632,6 +632,7 @@ config EYEQ
 	select CPU_MIPSR2_IRQ_VI
 	select CSRC_R4K
 	select DMA_NONCOHERENT
+	select EYEQ5_MSI
 	select HAVE_PCI
 	select IRQ_MIPS_CPU
 	select MIPS_AUTO_PFN_OFFSET

-- 
2.53.0

