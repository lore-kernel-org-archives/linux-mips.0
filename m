Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609962;
	b=lJATej9xXsd/l4zr/1V0JpRJDKQ6z01HcU+13LnSOoXRo4BHj4qcffxT7u5D9nJLKEpV
	 BCnLoZOs4uLN3QQOa4yDiKLzJdLFrjhRC9IHVlfWqHqS3wHmiWaiTLfEpItamk7U8XKvq
	 0VK5QhPuWnMJBolR1xWGFRhkgQY0hO3Hu7fhJY2sr6MurzK/AQ0NOVJUK66AbnyjN+adh
	 vmrYFRPXc1MfxaENNS3U9DDevDUXXrQ7WFr2Fn4si/+JTI9zW92eU1MCmBVTyTZ2uxpOq
	 EofQTqlatqZWIqBxsovSKmj/xiBidJPCTowd1S3C//yVrxpXzVMaiinykhNcEz8e5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609962;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=RrrgNhpjaNqowNAk0Iy4Pgmlgt7oZR8hNKD6r23b9X7XxFmOKLLiEQgSFfKZCrt2rsk+
	 PtbcH2xK4wnhTFlURuYXjNPjKzKI8iY6ejxVUlrTT+mx47eQpA/iHpFERCltcUGvZR3KK
	 tvBhmq9JEYsYLOT+rmm6xIB0LIKgsVPkafjNb4QkHzTiB3pu/O3onc9ORz/uz5qqXXHxS
	 t+ioQd2CCaixxcfh5ab+02rM109OfUd4uAPhemgkbY3vjyzrARC07FntlHQtCxhmJAVcO
	 OU7KMJIo3nCceKTpOlwIWslX7s8lWOtCQYqOE0xfL1Ofh3QAnuiu1Z3wab3VtATyzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3+cDsyo;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495DA606A33C
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495DA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3+cDsyo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id DAD85C072BB;
	Fri, 18 Dec 2026 16:06:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C69216044E;
	Fri, 18 Dec 2026 16:06:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60B4A103C1006;
	Fri, 18 Dec 2026 17:05:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797609959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=x3+cDsyorojnZvqvO3o29d1AyvxwsbziZlltB3/Fl5iY+DpHbQdz8V6EEsVr57bPYMFV6P
	T8HroOvzWTk7vP2KZx0Lc41Nh2z6sCcOa/7GSmAUDk02Nv1Qnz9rQmHW11dZYKmJSXpGUi
	zeJQlrNx+Br9X8qqR8qLigpsJHTZJCyjG6D/sDLBrM0Vkt1hQrYfbI3VpEunYYu3SrOQ+k
	lsSzm9Vigycgcexr8hJaECp3tE5Wb1KaEIBPXCX5ADW4lNz2udA3mBTiUua1QUZPG7e0aG
	saY0zJo19z7nuzIJVaxx1po5LdVs1QNEtJDQ2cbBK/yrFTwRINmoBMXdHPp7sw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Fri, 18 Dec 2026 17:05:38 +0100
Subject: [PATCH v9 4/5] MIPS: dts: eyeq5: add MSI controllers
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
Message-Id: <20261218-eyeq5_msi-v9-4-d93f214662d9@bootlin.com>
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

Add the two EyeQ5 MSI controllers. They use reserved-memory regions as
their doorbell windows.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/mips/boot/dts/mobileye/eyeq5.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/mips/boot/dts/mobileye/eyeq5.dtsi b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
index cec5ad8752285..ab63a90ed3e92 100644
--- a/arch/mips/boot/dts/mobileye/eyeq5.dtsi
+++ b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
@@ -309,6 +309,28 @@ gpio1: gpio@1500000 {
 			resets = <&olb 0 26>;
 		};
 
+		msi0: msi-controller@5840000 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840000 0x0 0x10>,
+			      <0x0 0x05840040 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 7 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci0_msi_reserved>;
+		};
+
+		msi1: msi-controller@5840010 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840010 0x0 0x10>,
+			      <0x0 0x05840060 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 48 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci1_msi_reserved>;
+		};
+
 		iocu-bus {
 			compatible = "simple-bus";
 			#address-cells = <2>;

-- 
2.53.0

