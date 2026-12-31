Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678462;
	b=zSmQqP39hMO+CRPj4tXBaWNZvvsjBIVy44cL0EDUTGrWBciIEJwg+Pbk7OlFW7UPTVtP
	 8kMUrYdjeiQ9aLqVKg6Y0nMq0yub3GLaO2+9J2/rqJ3h/t5t1ShkmUVJOyy8PWLYE4jVw
	 Oaf0YjoE9fIKA/ukOB5IRDve1JlHmNnzLTc8FZYFpMpEq3MUMvz4bSIBwTYsV4eWCSLwn
	 mVr+rDMQ+96+RX5nqehAqbF4BkE5ry4CXHJR6jFhofKevWaqDdtfAFkG1DzUYqvrKra+G
	 dKfCwdSeFYpUV7trmhNm9v0vGTpguBk9dfqcnbw0NBdEA3M3hXB7/utJmoL5vA1b7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=e1JkVKk7n6Fhc/FjLKS71ALN+AyQqVH4ZC8W5uNW8SpeEUBKojBnLV80KVPkqXw+uHrh
	 irQimgTtGmF8ZdwNbsEjf1Natwx1rqivRWw1zo1vwXEnR3qrA7QbWDDk+n4K25l7WtFJT
	 ePVKAm3opJZCDOWll3EPMP8ocR0tk0AsH91AWRtKWJnRmHLxirMkZo28Mxi8w5R+h1IVd
	 XVkU65AzZejSBi9Yx1giU012j9luW0n3TODmZcKKfqWr95eb//1RRCHX4dQlxqnvaO2zw
	 mMlX3TUZTdg9ahkgABeqSHhudEQcNJqvKiQnfZp4VbdvLTrAoR8ADriKl30X9iVGvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EF060A260D
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 00:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EF060A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hui5jD0Q
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b190cdc9feso4457547b6e.0
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 16:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678461; x=1799283261; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=hui5jD0QzP8qArEMSuC0WhpFOrzN+kecjx4BsyRjgkJsp0f3dQZOE12VJuZjCkoPPc
         l4ntBIG38WqphoN/BHFAGBx5ftFKc2j4TzcPonvcjBf2DPWgo5vJzLyJJMvK7yrbSJOu
         X258xh3pHH4E5eYSylgoIsutKrkboqg9Gok/+r0h7YJ8uSGX4bGHuZfv1xhIcKy81WVg
         KCpMj/ZeqJqLEXoJVTIumLJy34RTKndf9Sgqmk4tFi5MdJKn97xzORS0cMHW2t9StAmv
         /J79WbeQ2uM36kn5caJmkpxXK7s8DB3u06vOBbfDv/5lMHrHxxdEgARXeSdnpAECWf+o
         lLZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678461; x=1799283261;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=JuFU8rPtPSKp8CytBzlsy0a7D65U7IRYx3zf3VIVUC1csW/mEKiJ4OxA/axdNqCC56
         nocOremRcq9sb7f5IlEJj90QkzoQo2zHEqlZRcr5V3T6J3GiByCdHdOJIaA7cBKwh9z9
         yQcuMAzzG2+630V6TxPG5QvDyr0EDvmvg4CCOWE0sdbjZwBliX9q8Vu+GV6+PXr880oA
         FkfGHcrGZRN18d3NhwWNx/KwlT61xacurjv+lVoQdY093bq1DE0BUGLMkZWKLh2T5e8a
         gFd1AgaJkEdZOCz1c5lc5IXtV31KbSwZND/P6ts2IzblJ7YfsmIBsHLk5FFgCG5/DRIt
         UT5w==
X-Forwarded-Encrypted: i=1; AL+hErEA/6+qgW5XYzpFOsz/YDuhFkJmqqXkTPTqYPunSRy6vy3yYIO6DuMo98/j3owXo8u/sg9U3rLTRFOX@vger.kernel.org
X-Gm-Message-State: AB4q+uEiGoMSG3MAM3kY9tZgMgKNmUVr5tKZzJ+oTzlKnlLwljBs61Uo
	BngqPmdAfOZYNb02FUrBqYur5rrbT3A4j6GCvlGkrJ3kbv8qhB0Rp72R
X-Gm-Gg: AZFdTZe8Ge/98R6ZncTGSu6ifya8qJGrCmb8Chi6yFRZ8Cjq1mep0F+ldqlKFEz+585
	iTUawh+54kAZvVQuVZa02cnokqvJbYUOj+9JDyApytTaDQPjEpzG0tsnLMEYpwyVblBf4ztxqgD
	nqX4CmBX0qMxl3+/98w7Z2883kZpKoZNz5LaTRXSl0l6RLLw8cY9zImBsbpDwE7Ap58VsUst5YR
	4uBMuvn6jC+XAKI9MykI6E9uM3Bl1nqPW+8BLI1cwutccdIyAEwKwQTylwc96qSombWmbg+8K74
	ec75Tfns4clCp5CP/cdwG1FCG0CWPv6XDHuycB6eyDMtIdJpv8VJUuS5Pu9+qfWEMFUSZAhU+Ra
	VIHGlWVA5KWg2Ml2g9DV+HqKN2sB36Vq1X/ea0VRFlguUGDbfcsqf4RyF4Q53ky2zzHJlmjrif+
	r5MasrK2nJ3AVO+Qss91iNuiaPgwmvUPYsthr5AeyEo1JyBkbOUE8ibntYqarSI6AEpA4f/a5rl
	fK5HYGVHlUuJABbYn2zjuY4m2N9IxWSVt5s+uE+5F5xe4whQDtYGKNnlnNuUvfq1U18hNtZsM5Y
	RHjxAqscUuN4fMfTO4U2jHTLlMVCIFgbQun/lpZ2J0Nq1ZefLKu06jTJZwW6p8WVf/IJVZlpBUt
	K9T6YjAUET0p08zsKekjIfPocvrmrrzBXay5GnYDn7psODrL00DgGucx6qrllRQ60Cmzme8Ffhw
	53qJLuW1UtMXyofxZnpYPIKOSJlSu2mLEWGywgOe8q/qrWxIrJecdDHgnzHu7E1gZc2DK2N6nAO
	SY=
X-Received: by 2002:a05:6808:6401:b0:4d6:9113:25ad with SMTP id 5614622812f47-589a376b90bmr22165855b6e.48.1798678461390;
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:43 -0700
Subject: [PATCH v7 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-16-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

