Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310620;
	b=RzN8lEId4F1zgWxm7N7bAAXTelZLLB3wldbqJ4UWHQrJqxw/8sn92pDGTerACg3mTYpn
	 sKP6etjZGMxfVmB9Zv/z4rGG1nLZIU3Xs4/L1RI08CXN7QGPc9tVEidgc7RF0Z1e4RBoC
	 AwBbe152c56q8cOJ1Iue4aPzYiCWO6Mn5Lu0bA9/+IaPV9UbOM75b4ywrl5vvS8v5sLlj
	 tWnhrUGx591eplteg5xPLH2+n1pBInDAB8rnB2ETW3aK+L4AufbOMdY3jPDpY2MeuTlmT
	 OrRaWh75dae410MYzck6PzUmQy2WCJz9UVo3qwoU6z+gieAXROCk87kQ7Kfqs8s2Prw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310620;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=jk3stYTNBhGQQdbMQ/yppbCBC2WLlcxb9RNzJvLJymkE6mm1jeCVN36ur1jApEejszjM
	 +uHKRjUyeetV45snbigZO6frgOpvB+VL4dpC4KrUUwJ7sk4oAVpiIaS65AcMdZ+5BZjJS
	 GQbEAAj0hXqvyOrvM3VE3xhWe5KUAzOPd3JU0s5Ep8vFqZ/36K9QfTSQZXx88y4/eCO2J
	 cu3re0pcbdE8I5iaso+CNQft1snwBFi9rpsLPGlN9WUhhXNeeqUYdqzVwN/bEdqUqV7eX
	 HsuluPUG2ZrQkwGsEYUDEdTelUyOtnXEruEmFto28N0ghPKafTE8FAXUBqAdQhfqCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bXV4Hyp0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3BB606A338;
	Thu,  3 Dec 2026 15:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3BB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bXV4Hyp0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EF12E4E4186C;
	Thu,  3 Dec 2026 15:10:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3CBB604ED;
	Thu,  3 Dec 2026 15:10:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CF2911EA18A7;
	Thu, 03 Dec 2026 16:10:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796310617; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=bXV4Hyp0sFS6C9INjBdRhyWWFln9Bk1uGHD8as8RPG6IuRkS3zDoc15mZhQTKiWjfe3fzC
	Wr2qduMKx9wQrBeqntuuivCS2dpLPsUV7jhhEW2h0QAVBvCQ1jcp3AzD5EDp8OAkpSkmVZ
	6Bd21aldOhx0OZ4fASs50ji3YQa8DELSDa/e3DoF5i/U5py4VLzh1Ya+EdfUUOYNSJ4qzP
	mqjpsaDAmNaZn6flZRREwsJNyi6/ct3GAZ6tPERJiJvnHFLeJiXJsEt3gS4POBrOy6LoiA
	IG4wqtMvBKb8EOBGlzgFoQn3dU4MqpbgpYMUk2I9/Ug8izs9Ez7W+bXA36QBbQ==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Thu, 03 Dec 2026 16:09:48 +0100
Subject: [PATCH v6 4/5] MIPS: dts: eyeq5: add MSI controllers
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
Message-Id: <20261203-eyeq5_msi-v6-4-8ffe74494bd2@bootlin.com>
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

