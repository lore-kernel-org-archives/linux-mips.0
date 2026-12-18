Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609965;
	b=B2OJpTN9mZKbQnpP1duR1Gkmse5pud6NymrwusHKNT2DpjQwqZs6IvVP2RJ13SJ4jahX
	 hjwQEnPcd5TMI99bFQNjd4HZvXHYMprg9UTIsqL1ZXOIZXSF8NUaPIt0lUq0Xq8R9x2BC
	 MmXzb00ooAixyEfAKJloxXXcVBPY03Os9i5znIOt2alNERusCduezpEP8obcnwfSsoQ9D
	 2T/DK/Vn0mBd41m9xFXDG47hfUbnKHi+0n3raP4A57bEKAa8fzayT6GJkt19k2ATBnGSH
	 IKpkA6x/5WWzbUf9U7rrTszWJPQImhLB+RoMbGMvTgCVgT52CjSWp2OuF0lusAkd0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609965;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=nHkGQ22o3CIN02l4afuqYWhFevRSZN96v34PsXWaKYXx7Fb0/vbfY0wsZeE5E4ACfFZV
	 Bbv9349dtya6Th9280q33YMIK92Ir4UQ48uIH4NG39I4ksbTeQlESMZGdyx1Xe/0urP8e
	 SgxTLYvqPuzhjb0uLfJBJUIEUeinWrf3muzG3lw5ljlW8I3PMWTLwjqJzn10Cd1D6nU02
	 +89Xvez4U+19iRrWQCFvMCcyFYGWXUgjSdhQEq7zOfKIZ6NSwL5LiCa94Wpj4y4qt2IuG
	 Wv/9uSVUxVossoSflu6nn+DvqaQToMsZYrZxLCeIipajlKlM9Bwys+1sf89PDMN1pjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s6RcQUSu;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D73E606A33E;
	Fri, 18 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D73E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s6RcQUSu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BB3F51A1B2D;
	Fri, 18 Dec 2026 16:06:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 90FF46044E;
	Fri, 18 Dec 2026 16:06:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7AF9F103C144F;
	Fri, 18 Dec 2026 17:06:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797609962; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7f2hzo/dOBTufspJmPFdaPlSMDROy4acygZbmp25eMQ=;
	b=s6RcQUSu3m0ImLJpUxxdCWsI3Wvl2Gnh2tNaXZvyzCAE+BNRYpSd6nUruDWIafc8KBkkxt
	j9wtQ35GkdFbKaqDXchtPz9MWnICaWji5oAMmv6o1/t/5Q6WZS4qVNbe1qddn8F55nambL
	+2SFWl/LQ2xQwvwrSY8wNb/0OeIxfE3hzfxYT3GXspT5n59x6gQF/C7K8o8oqV7P3B4FDB
	u3aTOkFxE44SpcfFzGQTj0Kq3igfTOIYQ9jCGxzrvAVGqpBGwBtnFNJSlItd1LAGPghTgc
	YfXxEZ02QT8Os5gQ/etCc4xGrOMAwPufFbS+MvdOWwfYmJVQuTBiGxni/cae+w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Fri, 18 Dec 2026 17:05:39 +0100
Subject: [PATCH v9 5/5] MAINTAINERS: add EyeQ5 MSI controller entry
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
Message-Id: <20261218-eyeq5_msi-v9-5-d93f214662d9@bootlin.com>
References: <20261218-eyeq5_msi-v9-0-d93f214662d9@bootlin.com>
In-Reply-To: <20261218-eyeq5_msi-v9-0-d93f214662d9@bootlin.com>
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

