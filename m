Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617658;
	b=u30seWcFXViSoPg1IwxXXZy9TZod5l69epUhc+l7sj4eXLRLT8lChVx7tEL/2vhAwTM5
	 +yq+m3ZTN1yG5C/Vz9YGMcn6IgbLFKU92k4qgkjHkovhYi22aZOqf8MzHlXgpczAeKiJL
	 cyFz6jWqqj/Zp8E2fEu/o7yQyVOriyABs/lDzQeMdBpVYFClgSJmWne2zHldNPjfprfIF
	 nlewuEmG2oTssGGaMiyJuIi2a3nmCGh2+tG36DdxfeTa/1L/CjJekYajnbRcShKdgcGDP
	 f3Z/A7nFQ5U2nV3teuxWf0JWSfBSdCAk+04QzGwHrK9QtXQL9Bqdw8hRIoIQy8JX2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617658;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=es0JR39mTF2hL7hnI0gFkdfAIh6kdZwhiVjZrtRcRZo=;
	b=Ba16ic4QuYK9RJJBcZvuZxPaHUhZLUyqiiIcoIikdepBxFvIdhk8+yygXj2NBKmfP456
	 0a2Ubw7n43BpplzZQ+uGS9lxu3Z+8EvckFTSkEaTvTEk3ylzKULaqOQ23IytsyktXLvsQ
	 fXyQrwJ9e9MKqwRo5ywdfwq8lwzjRDbQqP4QZrGvK4hl5xiyPKhzU3kXCU13abBt8swK0
	 2Yt8gxv0pqb7G9F/s903bmdOzoEHqAeKksy4Er4BjvAjnvdDNaZ3vzHlhd95Qmn8qy1i7
	 q7I2WTzUNSZ8MOPoUdGhV+YX+chJJ7PxzZXHQIcLq2ltDLyZMPRj5nG9FKUl1wFU5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2m3jAQE4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99FE606A32E
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 18:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99FE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2m3jAQE4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3CB134E41A25;
	Fri, 18 Dec 2026 18:14:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0B0746044E;
	Fri, 18 Dec 2026 18:14:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5EB3E103C144F;
	Fri, 18 Dec 2026 19:14:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617651; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=es0JR39mTF2hL7hnI0gFkdfAIh6kdZwhiVjZrtRcRZo=;
	b=2m3jAQE4K4QEzy97h0PhUk9t1Df4+1/km+9aprs8OUVdQtWlP4jclJcG5gU6ATE7qiqI9q
	/iENlwI+M1YRWfWOanuIU7TWj/TPG5s9jIXAp3pyV4KgXa2y2gX0RnZ/uGf+KIZhbB2GZX
	rY3xDKwJ/SuadABxZdkmet5FxVCeJ7TND1CiPEhjgsUNVhBvfxl/iFHSYh2GZ5f9y3T/PG
	iPbWKO6xCHWtj/ZQnCs8gaOmNZX51xAtar7kPAIC2ZzVvJLkxgp9IgmGOrZMdgPF3jTzX6
	GRToAdKzYWvHSNBg6BrjKucEyib7tizPVqjeBfYAA+beGPt1Brvxco62ZwwsEw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 19:13:56 +0100
Subject: [PATCH 2/2] MIPS: eyeq5_defconfig: enable HugeTLB support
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
Message-Id: <20261218-rt-eyeq5-defconfig-v1-2-fa76b5d6f1b9@bootlin.com>
References: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
In-Reply-To: <20261218-rt-eyeq5-defconfig-v1-0-fa76b5d6f1b9@bootlin.com>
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

Enable CONFIG_HUGETLBFS. EyeQ5 uses 16 KiB pages, so the huge page size
is 32 MiB (HUGETLB_PAGE_ORDER = 11).

With this change, CONFIG_ARCH_FORCE_MAX_ORDER defaults to 11.

Tested on hardware; boot dmesg contained:

   HugeTLB: allocation took 0ms with hugepage_allocation_threads=2
   HugeTLB: registered 32.0 MiB page size, pre-allocated 4 pages

However, keep CONFIG_TRANSPARENT_HUGEPAGE=n which causes crashes on THP
faults. We'll see that later (next year).

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/configs/eyeq5_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/configs/eyeq5_defconfig b/arch/mips/configs/eyeq5_defconfig
index cfb838079d59..d939fa2ec973 100644
--- a/arch/mips/configs/eyeq5_defconfig
+++ b/arch/mips/configs/eyeq5_defconfig
@@ -97,6 +97,7 @@ CONFIG_MSDOS_FS=y
 CONFIG_VFAT_FS=y
 CONFIG_TMPFS=y
 CONFIG_TMPFS_POSIX_ACL=y
+CONFIG_HUGETLBFS=y
 CONFIG_UBIFS_FS=y
 CONFIG_NFS_FS=y
 CONFIG_NFS_V3_ACL=y

-- 
2.56.1

