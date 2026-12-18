Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617649;
	b=KMTVU4A8AvnZBmYoZAvQ+Ax/l7wTkBQRSg71sQE9vIQxxmbXRQGijGfPENWyqWrzLeCq
	 uq6nm1rcDTTPGFyVfEGUdoXI4VFMFDlmAH82wK1JnR2tESBIy7jwVyIy70APACfx5vxIY
	 xmn+IgivEPRmrSd9e+7Z7mlXRyz4/JFcbHIjj8dN6kR4pfLSLRHI+Ta2CKwt1/dRdYsZe
	 lwmkC1EgiE48RsdXD03MrQpfAqJf8oXb1CVTE0Na+S5SecD9GzuwzOGac39AlJSNwQbwE
	 LTaov6i/9Ftc4CaeAK7NLJ9V3SpGIBFMjE/znCn5EYumor0XGRBN4WUYp+hid4+BQDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617649;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=WHFwtp9YZPNevjLqE3HXy8o2MIxGDHqyq7R4/52/dN8=;
	b=eXejPJ92g0YSxhCRjETECrklULdYGtta3rHE0ujUlZq5BfYjOhIRYcaExUxUbPf3uPsD
	 vnsSxfB7OV1N/+A2OcKU1n8RBwsLk13mvY05hcXfDmTxS8IaqxUlXwe3ToHoZNaG4SYG1
	 I5PeLYEtUIukHKybV7+u5+5LHrUke6/OUmXtQP7l1ly+65Cw4uPZZKh3mm6CWdEq+Jx0t
	 8lKb+JH8n06uXHqCmM7AbSpT1iNNOP13MBAt0ORmbbPewAnPXebfJtDrKxnJoF/kzbQEz
	 ATOmZndeJiIZewEwADrqvqPlGP0Iht/j78yYateE0iG2JAsdsdAXjX0ppIwONxrkNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPEcw0my;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D502606A684
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D502606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vPEcw0my
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 046C7C072BE
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 18:14:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B097D6044E;
	Fri, 18 Dec 2026 18:14:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D0957103C11E9;
	Fri, 18 Dec 2026 19:13:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617640; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=WHFwtp9YZPNevjLqE3HXy8o2MIxGDHqyq7R4/52/dN8=;
	b=vPEcw0mypqHJl1noIrNb7ajgft+/pF8+qRDFj7QHp0sM726zZzEmNxJs0K4cGJrTPD8vub
	wMPJf4WlIlo6rU5+PhIra81EU0nlr/1twpFaiV2P//xsbf+vh2KAlLs9Jc7AjckYeYXraC
	wBt8uQj9sAVCcfZh/x+4fDcoU+0QhdQcSBAHNPj8LJP0XJ9mnQv0d2YKEfymKCmtcUEr22
	jFy02NEyCMA7LvDh7G5JNtEf4h+OxyzLA/yCah0vaa2yi6339HLFU5EhzI6DkT9yVfQK1x
	zHRnWEJCL8IQVBvJzA85MekqAGurYwAIRa/08X3u27v+laFSSmDUMRPeUoPPsQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 0/2] MIPS: eyeq5_defconfig: cleanup and enable HugeTLB
Date: Fri, 18 Dec 2026 19:13:54 +0100
Message-Id: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAOJ3JWsC/yXMQQ6CMBBG4auQWTsJLYrGqxgW2PkL46JoiwZCu
 DtFlt/ivYUSoiLRvVgo4qdJh5BhTgW5vg0dWCWbbGlrY82V48iY8bmwwLsheO1YHEq5+bNUqCm
 H7wiv03/6aA6n7/MFN+4nWtcN9KMSxHYAAAA=
X-Change-ID: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

First patch is cleanup of two lines that are now useless.

Second patch is to enable CONFIG_HUGETLBFS=y which has been tested
successfully on hardware. Note that Transparent Huge Pages (THP) is
another story and can crash in arch/mips/ generic code.

Have a nice day,
Théo

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Théo Lebrun (2):
      MIPS: eyeq5_defconfig: drop implicit lines
      MIPS: eyeq5_defconfig: enable HugeTLB support

 arch/mips/configs/eyeq5_defconfig | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
base-commit: 94216eff21f294eaabb5bd8fcbc89731e87993aa
change-id: 20261217-rt-eyeq5-defconfig-dce0d8f4d3e6

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

