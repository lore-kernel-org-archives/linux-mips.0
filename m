Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383574;
	b=dwzDKdkpGkzoBTzph/1yerFQCqyWXAFIifcsQPQstZKybF+gJ3lTP8V+xOIWH7MJM6VL
	 oCjaXz55lJXrF5jw37u5gzAscPeGmjK9MvmUicQ67RgV+0CuN36hj7lqXwNjPHku5TXsb
	 ojCrPM8zNQ2x1tnSkn4GeUF6no/4iRnWw0Luru1uBYw7AW7BchLDJ9PfhBmZa9RzLhZjG
	 6/hkyZp3V76e9Ce30y1zSfpxD1VgP8X6H6UNdc7efmvTIouuZ2BcLtUKdrft+ZSndjg/T
	 ZBFpJfwtPnJPjOMMlhfko6g5Qnx500kmK58V8wRmiA9ju/8uq82I20Z6ziAwJ+D++bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=iUZCjzg8gOq3XEUmIOtrKEXJQ592tgL1tuFHiygaZNktEKR2/L7pddnLhahTNHsE2RhI
	 R0nvzzyLOFlple0G/1ZPomZ9vXw9fKcl/ZqlDDzG34APX6ZxAeNg1l8iNHjJNisuDiG+Z
	 0reNZtPxpL0tm5byMkdyDxZvVtfDDR3rRbvE6bsaO5X9lIqMa6JAIcFsrSnVvoDy1J+HZ
	 rO/+XrCteTJQ0Y840efRSpiN0RKOhai3bKGBaSWZZhICvHGX7XLUQFxgadSYPqdI1wTnd
	 5PsMQXsPxWOjDhUv7087ihz8KLZlH9ZNvwby6TmD20PVjnGouY0aqMVrJVemTY87qDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FFD606A332
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 01:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FFD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b28d7c729fso905336b6e.0
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 17:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383573; x=1797988373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=UAKUfAFmCK1jHYr1BanSAfW0l9XsZ9YXgvl8bjWBV9CQir4xBqSkdeJFJHPzC9KMKn
         jhQWK3vwXubbe9yQOszivCCydloQeGaqZAFqTuGmeRjOIY49Z1IImaHYAZDa9UwUABE2
         /rlkUVxDkpeIn0GHI/49JYQM8gnjW+cFZH83+uQD0A8BcRvkS0kEZpI4Bfy1jE/NPnEB
         Vda+FO+gPP3DP6P8TiH2V1m3AY6cf1Lc5C/ZyuI2TLnGZnlETyaf+0X132pzQI5leoFM
         djiavBMxH/zyfbqtI7aOEu25t2DDF/T5pA2dhsiU+7r63cpe8YaswKTwi3tSlEqpV2np
         yNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383573; x=1797988373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=e85bkzkHlNdML+RTS2WHSxPvwyk6TRrFug/yzacFZ0QyuK1VXY2vO1pda2Wo7vwK3a
         te4eYdNB5ELjRlByWfU5ssZyPF089EN/CL3IuLJocLqgBLE1xvtDpw5UEI/Z9WBblxhz
         59d5DbG7BAzlyn4aofQGJBU9VZ3zlzqkJKdgAXH5HXn2lMXH80ygPH83N2V6MQifwbLg
         IRutCYp0xpeJTmFv08yOBqNy5agSybHhjllch5Idroco1LN4uuqx6Bk21AiAzq4ODRaj
         MfzYc9d6MQYOA2Hhao2WMmFk1+ykq+KfisR+3cIuWzvwxhuTwqssT8BYysKR/oah5a8J
         u2UQ==
X-Forwarded-Encrypted: i=1; AL+hErFRO18rAy0NHLcMlc6VNgblRFYD2rTc39Kj3o058h02xPU6JB9o2dfhOZjyTZp2ILzm0UIxkd4XCN7S@vger.kernel.org
X-Gm-Message-State: AB4q+uHS4Juvi06r9eWKBqhxtCZYKliamKQrjAuGmPZGzOLecf/HTFtI
	NPUkp944PJ067YYZg7S/oluWB/ttnnmSUmLcJIh9+BiwBMt5s2qYbZl/ryq1/O4v+7s=
X-Gm-Gg: AZFdTZez9Q0o000puUKhPt9ncZQYQ0HZlQdIm7LGrV8m90JPlLGhyGNgYPvrAY3pXYV
	LiYG/rmi/Ej5Zcs+A2RPLX5t8rmKIzTnsNr4OVwO8qTvXi2wGwAci8qiMvK9IR+YtazD5O1CGjh
	msU3aFh4rzkoZIcJbw1ks/yZ47rLs++/GZ1Ip3eriHfylNco0EjvXT1jXwkRuhGOgVMMN3yO0qh
	+q5H3qBu8JUIKDatYZibhPS09xktX/BX7pPEmkOtGAzcbFBflitAaIeBShsEoe+ZUY9oTYgZj4b
	n6hGCajBOebwpIjiHZTOOaOkdpN1fa7K/p40pOrw5p1qjxFgieq6YkSsOn02bXW4zkNDPR8hEJt
	H4ks6M94BYpKIjzxmhYO5eOTzsXBBSYmj4x40nfAiMAnHzLJCIg+KPVIas3nc65QTIBKw5D8iej
	tccN12sijNlPSKl6POpX6HiGCd/v1CxMIVwQj6k8PMLwemIy//rQe6vE52kwCcx6oI1zkpZGAVJ
	gd8adQTA/rsa4dNrM3nGr/mX2OLT+ExcPaZMGOYL8L742Z6UeCjnLbVPlD0oZDfLzhKp7pJZhQB
	6nWuwVC++zP8Cvss8UsMVR2kP1t0BQVKAsUvBHbCCRu0/6FVGKm+evmWBGQdAYEM4JBbOPNL3OU
	WUuC3L5gmnW0ztgNqMxLTWYtc1IenQJTNiydEWGw9AYm5LxV8q6yfEPgKwN058vnpzqjIaAq0A0
	gQw3vRwOOcRo3wBZrSDijbMR97W96hBO+6zLiYNu2EzbxFo/knfSSs6k7bMi5jMMgOfeuAtS1iF
	9g=
X-Received: by 2002:a05:6808:2389:b0:573:1dfa:f0cf with SMTP id 5614622812f47-582426e0bbfmr602980b6e.51.1797383572962;
        Tue, 15 Dec 2026 17:12:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:25 -0700
Subject: [PATCH v4 14/20] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-14-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

