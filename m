Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380196;
	b=CizPXQDeJtRZc7Sk2HuoLvLFWucX2G1gwpmXDpM8Wn//7Ku3JQLZ836H9SnOLguJpCaK
	 IoRtl0zhvrzf4edWE75+wFwBuSkIhXvRIHNKYvQBEEMITPO5iyZaa9icbw/QXNIZbL2Eo
	 fVbetycCsieK1ZHqu9XSoHMLoh7gqorMnBjMdupKgnlZGPOSHR7hG3WEQ+Lq8k+A99Mge
	 W296ep5zC/rUw+GY6NLRFDkV9zdS5nUWbQK+CfupD3drZDRBQ8LnoX/PL0TiT6w1vautQ
	 lXp1OooxfPJIyyEshULOU5Bsv58WjBCW0OzNwLBkL2zjud0Hr65uhdcDRwGfM/FcdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380196;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=ff11f/afyTkKZvcJW4yVm2kCjKIAxm2ROQZy9smjf+BvmhJQ8U7DWI5BlhJytlq1PC9z
	 BCRV3XfYFVOD5kMgOwoplpVct9LXwa4B7fK+tlcX0XjLRAsWKN1BOtcEKvmWpYci6tHVw
	 BN5uVkX6i3UyPZc7XHUmwIjv9E6R5AUZjKVyPI/OCBIXHKelGAv3TSt8xiPhcZuYjOFDn
	 9DRYxvKfhJY60lHGFYmcC75WZBte+bHkuGlovdb7qfmEkdlT44/8Hj5/iHNnucagn3fr+
	 TGHAxxcm6x87DTUVmVSfqNmIFok0NoV4rGqOpBpZUDac2Kvq04nZo0DQIIoXRY+9n9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Nlct/AfJ";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690D1606A324
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 00:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690D1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rmla99HC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-tcGRPFlIOvu6SZg9Tna7ug-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: tcGRPFlIOvu6SZg9Tna7ug-1
X-Mimecast-MFC-AGG-ID: tcGRPFlIOvu6SZg9Tna7ug_1797380192
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so2340455eec.1
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797380191; x=1797984991; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=Rmla99HCwiuNmN+Lj1+/2j815JXS3dnEDbgIQNiIre9VgzHXk86UcC8CKvRJ8o4SOC
         INKELzMy1XjT/GVJUJYcPTZz3aMCO8aut4bJ/icuZBRQ5UUWzJXJJf79N3E0jXNng7b5
         W2KcXzFkndhTPzaUKR/Zqn9H3bU7155wnPmnVsezhza7pi4SC1++9ZRiXZP/03Td1Hko
         mTMTSlR04ra0gQiGKoEtGjGCt1caPUhrobrsBM98V69yV0/+Ss+LSXtd23ofxG7Ly3e+
         KkPPEmT6M5tOfgGfNp8AJgynHQsg1BzY6TjRg+cQ2idzLTetXFcuBLn22VVt0LikUYwt
         0CsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=PnjcKeIP1uTC8edjT75mYvvM9r+IIHRcF52PdtSvXNXvaHJPb4ZnefXLNZeJcLInCv
         r3h8Vctk9+zDncYKnjeJKRrEMS3IyclcpJRCaoEUD0b8YWZAlVRWzjOt3y5zxS+He9io
         q0f5dspTxVFOZ9Ot8c1M3e45iQ+bsVcOWkDja+atTJEmwIfKltZpXtLaertslSQ3qIAq
         GT0MqikvjW4lSTECf/VctaYa2GXbE0DJcKeHFTOinDiW2RIajx1BnSRqb4gsGPaEpRSb
         Qt+gInnELcyhBO0HKicrQ70hqV+8fmYuPFV7YqqU7WwPd+VlPT8okS1mV91xXfDiR9Bo
         l9dg==
X-Forwarded-Encrypted: i=1; AL+hErE61tJXVKplob35yOMY0CIBQIDS+0Hvuoex+kNIyrvXXmB9ac6yA45t8TdUaUbGaAdjfslwhEYZSv+P@vger.kernel.org
X-Gm-Message-State: AB4q+uE2kYmyMdPbjoEtwMzI+mqr5sUtf5wmZUlf982xO+sFkieiZY6c
	Zm79ZzCD+RWfQzLX37RyzyOEXn1im1VoGQv34YSRjro2Z//caFA36ysNAdRE8z7kgCuWqrIlpQ3
	4bxgvugI/dWjXfwiiXPb8H8vMfHThs9t2XkJ+0rNyxP5dlA8FEhhey8AIlpUqxVE=
X-Gm-Gg: AZFdTZfcv+sM3eGkhIODQ11McrSALcbfO0qg/Mj1CisaiVjrYZnbO/eoAmP2Axw7D3K
	mMiG0bvNXjz2q+AFmvpsxJqV26ojYudfNEPCXD+M0GJN/LeMNdv8ZVHgDphsN54aSLxY9srBgVY
	SV7sI2m7qs7c1aDgX+UKDclblNr6yixY4a8KhtSG/cgZk9kJJNtjztPxKUfXg0froG7JetWx8YK
	3R6l+aesSWrfmTW1kHFQOqPRPUfIDDZAu/r4jAkRCNqRTYXzncAQedAEdtatS2M7CB8cqGbeYPA
	BNFvIgcecSjd0iR23tsuA6BJ3FQaxarXU0AB+tM/BbH/qg1anfRthGjjWF2gj4X6G5ZMJ4KH/vT
	HlA8eTfeJoX5qy9zr43QykN/5kVi2YtkHjy3V55s4bm7qZy9SEZwgyJVdo2tnBSD4VCrun5f60K
	lvjWOEiVCnASjo43lysUMd+v2LqQM=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323429eec.10.1797380191435;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>

