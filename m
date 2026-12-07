Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658361;
	b=dWvYHRF4Ebj55giH0zDWOEB2eQChiZ6FN1S9cbRg5Y9zeITttA04WLiiTWrsrHXwJvgV
	 3oZKBIxVkYY9kMpKNZbHQJvO18i3wkHTOuCnsd19vvfioazBYz6fCGoqlgKjomswDHaM5
	 W3P3SX19cotJsKAC2fwA/hvIsFOMtlswludEnn3vM36OQ+vlSO/s4Qrgb/9H0Q2FRDsvx
	 cQLo35mIzZItY4LnixQgasT5EtR0Fx10GmQgui7F3oXDzOLXehdvyCeMhBsNtOZMffk+o
	 25h0ZeIPRjtgAIw5/xmiMUqAPElToFeH04C6ZKR8gv0kWIiWKO/jnMv+YjI8dfLSK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658361;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=uf5n61R2F+aChmDLTBLAvDk3rSF6KMoHdRR0CLoGItKk+ag9XW6Hxwwm3Ec+HHoSvjOw
	 5Zp9JP9hiLtSQ8xdODYH4yOb24nB+5+fxB/DkoVpag9gRLQXYG0Tw6iGkpAmr7nzyWqeF
	 QpE7AV7wjNLJ52z3yQPRS0beKnGHYRK9mURdkduUCMLb5BfYesA8FA1Ucx7rq8UmdMqBq
	 U7VPmBRxXwZgZ6x69w/OsAR61nSSofTzM8qoxrshcYm5IiBEz1arMmKZlNYrq7BM5CWpw
	 S3zZHC8FiGXnHd/686X+aD63U1ceZ4jBZ8+Ad6gkzYQBHdHLk82D9uJj2cOU0e+eYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="UR50/F56";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FEF606A6A0
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 15:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FEF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UR50/F56
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 49F04C08C85;
	Mon,  7 Dec 2026 15:46:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 11FA4602E2;
	Mon,  7 Dec 2026 15:46:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B69211EA15C9;
	Mon, 07 Dec 2026 16:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796658359; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=UR50/F56iwpoiVv0OzTPNKlUbDYW/YCFhEtBhO4gDCt9Z5pCzDfQqqZGLAAoFHrE0xVQtr
	DBhYEyKkoh2v1tdzURmBR5tJNgEAn2VTDDZdbU9K8YIefgnIbVt+2GLmNmTTYJ+8Q1NVI0
	4dyfSw8KVtlGXVhiG8/dkvNC15eWbcl6o9ymyF39Lg6yWbqaoyUtmGD1WeG/cPNqi1C5PK
	kTnVc/H5Ja9j0IDHkg/4HQx0sTj0OtPmJUNeq0kUG0ta+xR4BppgxlSCt2luEVxQQKE21C
	Y9oUNxxe+ujEvdGUb7zw9ic2uwr/iys0AL4JQ6Ae0ODIgA/V51yP2Q4XghszTg==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Mon, 07 Dec 2026 16:45:08 +0100
Subject: [PATCH v7 3/5] MIPS: eyeq: select the EyeQ5 MSI controller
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
Message-Id: <20261207-eyeq5_msi-v7-3-aee08bc49c87@bootlin.com>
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

