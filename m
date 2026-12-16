Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436168;
	b=GL5CGN9K4qtdJUSxSfcNiCaZMnNzkLA6/MY5b8w1g3gTwABDUk5nojUCzhtP1/lPS2FC
	 402DEyqF+iM2Fmlh12MrSpba1AfFvgoPdIhPihIBhy89Wnii+VMw36GqQhvi1qv5Q2e0Y
	 nQREi0QZC1EbZcYwgHBrMcS9kBc8Q5hZG8QNx+VGztPz6039yQ0TYtGYNn7ADFdron6yn
	 yDop9JBLsfEoL4VOAalMS3X2Vq9yuDaVBDjoLxulirNbWL/nJlapqDr+yOPM55xBD0RvW
	 uyxhKSlDVQsxwanq2pcAsFQq38fqe8/pSE6+NjAHMGjIq+9Sp4jjC8Q6AeqiF70QVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436168;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=dhF7wpJx+CxSCH34qG7KfZhFqfqt88lmF/Bmq7HXXoWULUjxuIdhDwbX9F0m1cpO5cyS
	 Xv0yCUel/KMSAXjyCoSZip9b1r+eShgK55VNzOyeBI0oZ33SJf+OiopCQC4LHsX7I04ta
	 ZMy3ghrYdhREb0B3w0HELYoOYo4v6jV3tqdCUBPo9jArJK4wzGdBn+AXHrIIBGxGEd4Ls
	 XErVi5j5lilK83XsE9p/AOGkBbiWCkpM7TWLeed0ZZPNsdq6opBTGnnNOophql6RDthGQ
	 4rD0uKByfisDS4cBqIIEhvEs19vFYBa87FSBj92ULZFmJntwt5y64pkFwFBClcJXoXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B0kROaKx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF637606A336;
	Wed, 16 Dec 2026 15:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF637606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B0kROaKx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 735CFC07293;
	Wed, 16 Dec 2026 15:49:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3BF5860887;
	Wed, 16 Dec 2026 15:49:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6176E103C1F79;
	Wed, 16 Dec 2026 16:49:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436165; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=B0kROaKx3im2RyhyrOap2kE/ZmSDItk8vpdhc9ik2Gl8fMWEfd7v5aTYLMuOvnsCz2JATB
	DgGOsxS0Qxu2zhxNf1v5aTeKsNdCWVFRPu7m8l6UEts/drNTDfbYYFI+rLyLsesdQhvqY+
	+c6pQvT9mPCxmmgevZ07PFQmudN224h14oOicWi27mfYFRmK45alt/ac6oMctucyXmAPeq
	/YKm+7Jo9On7K6MSnePqb3ZMpio0dJkU6X8/o9ZEGbBzmgueRSRuHXUBtVvvm/Q6i111PK
	1X83uzaACOyM9a+C3NGX6b7zv3JBIJmZQ+2OG19wyNwYfGU13FIeu6ah9dFZ2w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Wed, 16 Dec 2026 16:46:27 +0100
Subject: [PATCH v8 4/5] MIPS: dts: eyeq5: add MSI controllers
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
Message-Id: <20261216-eyeq5_msi-v8-4-16d09bfd72e9@bootlin.com>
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

