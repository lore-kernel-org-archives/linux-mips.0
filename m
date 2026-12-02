Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238963;
	b=3ds1xNsPzfovciVdTqokCk9NNbQPJHRMU4eskr1bmVhwbvXOswCwKNGAgBuFNRqR1ces
	 9mc8vEEDcr4Q3iRYLaKewuYYD489LxJ0PY6PHN3kEFYnKoRdnHeHNT3Q1aOjFPL9xBIlF
	 pYcm9OHdn+zvYMIjjlS8MMvUo4QAwZZtdH0OZp2HxyVnaekcfw/TfEsZ/cBhrHmbUbFEM
	 1vGD/URE/6yGvR9hcr/lNQgelktPEqP8wRBlSgayPLh17BJyCmXVSopw1ETL30OGsDd7g
	 UdEmjg/uMRhp4HRfMo3njQJi+dso7MGkJXfp+tuEvyMyPYfFC4UNb9E37L5+8mrh6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
	b=18GwUapqF9oh6eOUXEknhTCW2MDlgy7TJW/v2nSWBphhLjn+BVkZW/uXI+Wp0jbMKcZV
	 gkbKGHgIqg01p4ZHJgSOyCCLBz9o3flcTl6a/Xdm/sCTcyITjermJdsaGz02yo2zRWAu7
	 x07C7w0K1d66KaGgUrqfLLQ7hvkChS91jWHagvFqvMstePduvMG7KZq5jrz+gr6zPE/TW
	 77sMQo9LpfLhrtkNBDZEvxcA5Mzfq97wRdIxXqMODqkQEMwnx5xk5QKOW/pcbR7Qfwzw9
	 WKgxso+Vqx1UfvLIwcRs0x3DquomhZ0zjIrrOKammOVsQrubFIMHMxzHizqL/X/YYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071C8606A334
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071C8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso123075a91.1
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 11:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238961; x=1796843761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=nwGrvMjnjhqw5d9OsbndPjixo5dobNcgMC4cDskfWxRmiYakhbRo7bmvq8a4I9mxQe
         qI8dRLOZTLWZ235v5xbSLezjNrP6cDIqQo3R+qunha99QLpO2hh37bUtJc8I/4dTP2ZI
         jz4Im8R52SLsqpInhtzbBLgiQ+5r9HheFZ1wugna+qj6C5nDrJfZemP8ageW3RfUETtT
         E9YZdZO18FgP3TpXlSPS6I3vvh+tp7Yi9UPfjD4YeGnEePLE0GRsodm0aWa3aA6G/9cN
         mWV2/PjSvF6xc6dcD6i0k6UENzq5MSCoyIiC9rZ97vukxmBBO3ibOYUUBCuHQzGJfswx
         BS8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238961; x=1796843761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=KzDA/5gos7eAmxWbsbym/eqpgEGwFKUYi2zdTUOTXcnW1OYpE0+1C6tOdgCfxHlTi3
         7rwmV3GSxdZl5hwxqkihue8/5iOC3rClXR9gFco36umoZwYxJd2qQFoAFFRVCpYOAPXm
         jpuN4G4E2qlsL26zptyiO9acLFBpb+0AHHSJ0kyEt0gj81CguVLClTOL/rZAeQOHXYJI
         QpoII2L6KTXgxPCUiKdeSKV1q68S/s5m1gubOATFK/rRtB+SNXOzBVSjNPneZCLB/099
         xD2JLRg18rIJVUg/GB1ktyhDy9/jTX+477msSm0+pwwVqP3VywojY6M0qu++3M+kQa4J
         d94A==
X-Forwarded-Encrypted: i=1; AL+hErErWAx3IgJB48fm3U/Md0X/bF36PGdvvq6nl8mJliiILqWYXuOKUVs6SufNEdxo4ejKt29t8IQUUrWD@vger.kernel.org
X-Gm-Message-State: APuU4Z84C84XT0K8nLk1Oh0V8Ue1OAV6HazLMP3NJJTBSXKxs7N5Oq2W
	3zQSkzHSnbv0t/ulHIBP6RN9FrthX2BesMmMel0f+6B47UlC7XIcvU8=
X-Gm-Gg: AZFdTZdHgJ71Tc4c/yP5uS0hsc46xWmJ4bdKeT8nkdK2ET931pnPGKTAEX/dhawpYzm
	5Gy0Pt5edRNaScbiFUKhWnaiCkJGLUXGGKINgmsS0pG2izCrdF5hfHMV7lXEbCCZAjjHZdGSagm
	ITtoimGRzthGBk4x1B4kDl22g0E5ms0D0ll2b/sqUWI8i2wcJZYLmSTNRCJAivzlEBtCDYw5bwo
	99husr45orahNvTii5nLmfLFlcgMIOoBdic5YWLv1vdivmRVljf3l14ZVAhcmnmYyCzkJDo+q+x
	Aj6aht9yfd+gJZ8wnZ1iln2UKl1QckoNlGGRe5HLB79mIAa0IYMAprOoSg2kTSoXeZg032bTcuv
	P4L/xr1RuRSQF2N6Cbzf2xvVDSR/mZdStraNiwVDp5DAl4lJ7/zJddrdTSMxWQngmv9WGNZKUou
	ptYwhGTf2HMIhxlex03bJGPYZCZcd+30+zwqT/MyOE3S11spYOk565vtuXMySm5B8QxuXWMzo2Y
	2ybdx/eox1pMSr4vRoxHHpCGwTFVQkqvk6mapct3x3pLa1V355E6kppr4k=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr26877500a91.26.1796238961284;
        Wed, 02 Dec 2026 11:16:01 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm496084a91.3.2026.12.02.11.15.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:16:00 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	linux-mips@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/ingenic: Unbind directly when the IPU port is missing
Date: Thu,  3 Dec 2026 03:15:55 +0800
Message-ID: <20261202233911.cc464592b027.ingenic-drm@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With CONFIG_DRM_INGENIC_IPU enabled but no IPU at port 8,
ingenic_drm_probe() calls ingenic_drm_bind() directly. The remove
callback chooses its cleanup using only the Kconfig symbol and calls
component_master_del(). No aggregate device was registered, so this
does not call ingenic_drm_unbind().

The clock notifier and DRM device remain registered while devres
releases the register mapping, clocks and DRM device reference. The
notifier can subsequently refer to freed driver data.

Tear down any aggregate device first. Its unbind callback clears the
driver data, as do failed bind attempts. If driver data remains after
component_master_del(), this was a successful direct bind and needs
to be unbound explicitly. This also handles an aggregate device whose
components have not bound or have already been removed.

Fixes: 3b5b005ef7d9 ("drm/ingenic: Fix driver not probing when IPU port is missing")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_DRM_INGENIC_IPU=y and =n were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d8798d1946249bb3d1305817ff29e..cf7b0f914fc37bf7648d4d35c856911ab3c2e30c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1480,10 +1480,12 @@ static void ingenic_drm_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 
-	if (!IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
-		ingenic_drm_unbind(dev);
-	else
+	if (IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
 		component_master_del(dev, &ingenic_master_ops);
+
+	/* A direct bind is not torn down by the component framework. */
+	if (dev_get_drvdata(dev))
+		ingenic_drm_unbind(dev);
 }
 
 static void ingenic_drm_shutdown(struct platform_device *pdev)

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
