Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310625;
	b=C1KI6uxBTNwzX1qbENDMlDKKvhdpB9rJnBz7/MVUVGYA889+z1S8H8JQyUKfKxVvkOBD
	 AokYECFi3pjvGElpPEb2l1UY0JrrCoDftncza6KuVBW2RTDah4y6bpH2Hqjm9EVo0MsCK
	 PSv33QEaI+8OSSPfS/0/rd+Umhg0JixE6LoXOTqYiPF5ouilMPBKnIOPvKwflmrQkiKzb
	 84cTO5KOkEb3Kx2wtUMAEaRv4tqBzhNaCUQWviWNkIHVHoHxxIJYLWuFNaUkaoTNV3kbK
	 shPcQYU/5hKhbXa4E0GPqq+RoKTktnZuIosNgBSL9ktElgtD0M+2uq+gA0TVWSESjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310625;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=VhoZ7FcbUZ+ijOiT1XbwtAX+TALzSElwOQiJiuPAwRXbfdTnQqko4V5wzcZcf6gNUsKM
	 suGZjezhvWFQ3uIReFdw6qe3C5VtVYXTwXIpKAj92eDfV1VWx+EnE2QA43FAoQBYOWN6v
	 E9YitUN/kbIGUnfO7+ywhPMVxLYE0UW9sqoVSNGG1W+v+ABe4CzKGTvEY3oxHAy54OAhi
	 of11iYFTnRPz7Y+N3U4kdCSlYJHjmyX4v0c6RLDbIS6uiUSx54CTdG/gtne4Tww6xavvx
	 s/ZqKVCw6wG073RBcopSmNYK1+xC3QYqP6FbAsOLaQo5N9yq90txwUbeR1HoAVs2HDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OJ+THJIl;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC18D606A32F;
	Thu,  3 Dec 2026 15:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC18D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OJ+THJIl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 98EE64E4186E;
	Thu,  3 Dec 2026 15:10:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 65EDB604ED;
	Thu,  3 Dec 2026 15:10:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8011611EA1873;
	Thu, 03 Dec 2026 16:10:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796310622; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=OJ+THJIlfHkWLEjxq5o9fbq4g7rkI3PpEYh/bYPoqWFA83ILAEmXjHar5bfcCcp5qYL6UR
	NX6t2reDhSk8ArxAYbrfMG+oVmq4aiHq7z9Ct+t3IGHPTLBNHVlR7baqAlfyxumm3fLZ+y
	spiEl6alJA6JjgDFGUr8KMiyoHYMbe21/CYNIfMj3jSjZU8rwyjfwpRnmRVKVsPw2U8G4V
	FWYwB2i9xV/na48WDCWo+W9LZuQYpU+fhfljirzb1vFNDBO8w5aftsahcUS0mLYZAr3Jfl
	h+Uu802f6OqwgoQR6cMkH8DDPNpulFK5BDl+1qILBlLkKVL7Xb1kGinXrcoypw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Thu, 03 Dec 2026 16:09:49 +0100
Subject: [PATCH v6 5/5] MAINTAINERS: add EyeQ5 MSI controller entry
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
Message-Id: <20261203-eyeq5_msi-v6-5-8ffe74494bd2@bootlin.com>
References: <20261203-eyeq5_msi-v6-0-8ffe74494bd2@bootlin.com>
In-Reply-To: <20261203-eyeq5_msi-v6-0-8ffe74494bd2@bootlin.com>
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

