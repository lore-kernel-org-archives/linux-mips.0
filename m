Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609959;
	b=iDRo7tzpbA4we/Pjad+/l/Oiej723I2x/SVjneKqzEz2g18Y17qwOZwCGbJIzG4hdyxS
	 N+g8+aib+DqT/gnh3M8QpqSntFgNWt8xx8jXCHdTeN4j814BFKiF/PBefOSF6lYG6h4xj
	 jcDO9HGnjBxWYuGbC3Z9Raqq2WkCnre3EG7zXn82oxlumTX1lM21a0bFnYqbHQ/KDBTTM
	 WT0TDXiTrulNXDEiK+sSrgJJThnlOXRuDfSDiBz9PHMwxMObvbbkl2Xtc9oSoKzkPWPYd
	 0acoA6PeQnCKzGYVE76Svv4r/LQn6gayUR1OzpWJDq25dlwlhYAszOhm0ybO17GnUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609959;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=YQ2QfGRaV9ErhRxea7m/7witfJ0fumu2Gv9QcXn8Sj6XgmwnYUddNhKrVPuwq6ZHh+Ks
	 q+0bsI+EjuAVU8scIwbS+RmwWXYFp3VqqAj8kfWWefmA3R1O8Z/8rBF2keDFXa/PLCtHK
	 /5j5VFhT9d5CwjqcpZFgPt+w/pO56WQz9NDc1Gszqr4bANV8ubudfgvZu6h11VT31atAU
	 P2ZOj/ffqW2RNXrei5gTS3IDNRRC7l54IzP5sEVSwU7JxCtRBq1N4IJZwQSLcSKTqfEnG
	 ois6D4MBWR7t2rha7jyo6rhT+47RaP6Hid34mHwcso4OW1+6fHcH8Z9K05l9UtoEJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wABetSfz;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E15D606A339
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 16:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E15D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wABetSfz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7765C072BB;
	Fri, 18 Dec 2026 16:06:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D04FA6044E;
	Fri, 18 Dec 2026 16:05:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8CA6A103C195C;
	Fri, 18 Dec 2026 17:05:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797609956; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=wABetSfzWy3M8kmywUcKhSINNGKabWi16yTbc3I8BBDLjGFWA9bgRDAFMhSxeji7Y9GKOW
	YZzuvJK/vNkRYzMOp4d5yQUSpFMBT7A0nx4EYZo1cSOx9j2EF0fxcik9+KypocdPqvLD3S
	DCZCgyv1u+BNCb0WPX1yRUF+D6lmBkT98ShXK8auIfXLBQsjLIHyK/2UmAKpgY1dpA8rln
	2yGE/HmHCrJh94MtRhYeOwUKZE3nDbVerMIaJM5adHCiKCswvL5xsC0lmiyETbzmobsXNN
	vRU2NkpfQSFdSYU4Ku7Tnsr2Bnu0fD3/BRr6NVd4sL/nN0AREbgYWzKLDBLRzw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Fri, 18 Dec 2026 17:05:37 +0100
Subject: [PATCH v9 3/5] MIPS: eyeq: select the EyeQ5 MSI controller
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
Message-Id: <20261218-eyeq5_msi-v9-3-d93f214662d9@bootlin.com>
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

