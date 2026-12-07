Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658365;
	b=FaIO9mXgQ/VpGc6WtNbdPklkkC+X7nGoW1zLF6WrDeKHLDN5FJx3uAF6YixH+H0XTrQF
	 t3/NgncXVzhnPteaH5eaAKmIZRtU5gdOdo65d7CRUOPuRZDP0yrG0lxqHPBZDvsfsRiqu
	 qODZ7u7AYXCQQd3ZQPk7VGjd3Wj1xzpPiHO6Pq+y5HMA2LbsyAi8lqxs/zlNi/ZWhs8O9
	 6IJp+AHTT2+oNBPSspgzhiFc6ewAAxz3Y5ty1W4Jn7xqeT8IlKwhJgEVLV2Wwcz/HQ4UI
	 dSDpWFfhEO10EtLgBcTdfDk9aEUJ+g2qJGS3/ACIp8gbU5wAYdQ/wKVydqUtFrQSdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658365;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=pOTkPzo9T+RmWscP5rxKWfHtHOa873SoJ0nLewvrr0NOMm+u5cpBRVdGT64Y4w27/jFw
	 rb76gXuVQatww3Y+JUi3h6arHO/K0laodbreWgTiIDGj3VJQZ6GoB0knhXSj65nJRgXA4
	 8hCL4nz8vpNWYWHEIrBHyU2SCcxpYrtY920Dn5I+BQO7kIWdrzOnMFU+3Vr9PLkGMuyfz
	 DHIzFk4bOJa+nKGeBkNjIO+qhW0ZIvhEhbnexJKcLZPx25XvS0AVbynfBj+fuqW8nOeEl
	 z7kh6mEmJNbH8N572ytxwnchrpWoaAipjGZKzKFA/t0WQ8XV7uyK3z9d8vHjaw1W9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GgMW8aYZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54B4606A68C;
	Mon,  7 Dec 2026 15:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54B4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GgMW8aYZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D1515C08C85;
	Mon,  7 Dec 2026 15:46:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 96B4C602E2;
	Mon,  7 Dec 2026 15:46:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42ABC11EA15F7;
	Mon, 07 Dec 2026 16:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796658362; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=GgMW8aYZ364GEYKTbf1oISLeVjEOtjqVH7+GeuzSbu5QTqVkncM2hHMBlXVhjO8wmS3mGC
	8wF/+UsvLWAQl5V6NQ7RAkMFndsBM7yBKZ5vm5cgY8KR0HPnf7YUrBh11UM3AL8WDQsNxc
	J+7k3OU0xYycbE7/v9VFlLaEobNRXuiBhueDxijC44/On4itqzeI8EsVGKILN5HwBp5weB
	8SrV6JKo5qOtKOOXJ06jWX7kvWnsHao53Iv6DNOnCNSp1X9x5rfb3nmOUfQcZNa7311lBn
	iPp47awLzuqaA4WPOgLXL8Rq6FIXXernxvg3W7dx4CZzwZ345wrUvcjWiOs37w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Mon, 07 Dec 2026 16:45:10 +0100
Subject: [PATCH v7 5/5] MAINTAINERS: add EyeQ5 MSI controller entry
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-eyeq5_msi-v7-5-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
In-Reply-To: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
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

Add the EyeQ5 MSI controller binding document and driver.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065d..ca3a32790261d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18769,12 +18769,14 @@ M:	Gregory CLEMENT <gregory.clement@bootlin.com>
 M:	Théo Lebrun <theo.lebrun@bootlin.com>
 L:	linux-mips@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/mobileye,eyeq5-msi.yaml
 F:	Documentation/devicetree/bindings/mips/mobileye.yaml
 F:	Documentation/devicetree/bindings/soc/mobileye/
 F:	arch/mips/boot/dts/mobileye/
 F:	arch/mips/configs/eyeq*_defconfig
 F:	arch/mips/mobileye/board-epm5.its.S
 F:	drivers/clk/clk-eyeq.c
+F:	drivers/irqchip/irq-eyeq5-msi.c
 F:	drivers/phy/phy-eyeq5-eth.c
 F:	drivers/pinctrl/pinctrl-eyeq5.c
 F:	drivers/reset/reset-eyeq.c

-- 
2.53.0

