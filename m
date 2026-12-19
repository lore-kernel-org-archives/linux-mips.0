Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720127;
	b=XTEsJGifEQQ6fusnv6MYg3Ezu2m53I1iYQcNeCk+ORNjVBHxwdoKfV2Nb+WskHxw+Yyc
	 LwlxVZKL4lXhYKGWO0pUAHrgS3URuo3+VF2FzRzGB1x18Aw1LeopRwOez2xEaYQG61BLJ
	 1Ii8prG2WQrRPU90o5KwxxzfVsIxv0toTXzyA8IXhfvaFPGxEb2/lRABF6SgMqSMguBBY
	 WyFauQUrRQgQo0jLysu0lTfCXuSq2dB11qVuI2DLNmO9/eW1aCVHfZXeHMt9EM/bcD0c2
	 tnXhkFgIIlylj5n5U7I4fKWAQEvVwil+Pjr9mqKgK6x3Fz51vxLvJB82DaAiMkB5Ylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=LnowEiUXXLBRqkvKz1gSgIOej4eHKQHwy9FtsKi3/WXfTv/5kSndtP6cQDG5u8mPSmtw
	 pB4BPCkHhoI55rlKo/eVU14EiwU+tX4G8aSPADsx+neKcn5S1oGLZR4/W+nInHB1SkPhC
	 gqY96E9OwkbUcdd6Lzdgn1f8Bve1RVxRWHiJpXz201D8mR6OCqPjMRtbU0JrZS8SBB6y+
	 rXOlvq5QZX6S0hHcN+vHcemZO27cMw3t8wXiSAF3vcOs5w8Fkn4PX8VjvJ8AaR+VDWymX
	 pbXDC3A+OrC7mxnZvLPC3btp9y87wRmRqAvuXbKvEqR3tHnDrlJQF4dJkrndREj7NDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3B2606A336
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 22:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3B2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQZ0Me41
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4932b13c4ccso2049301fac.3
        for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720126; x=1798324926; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=kQZ0Me413ubQd6IJoNQJivkw3FFNvmNjp5q5I5XUQpGRcfZ+FzXMtDV+EvUioU5WU/
         JfVBjimq1GJ7N8XGbAAMypEQi9Xvle/2VxfW+uK5PpPIBV+BR8XleIb90JcW44H2GkTM
         Qxuhk58fvu8Gdoa80rUKPf2VXqFC7Nm+87tMs4cDYN058gHY8ZH3dvK76WAwQ19Vx437
         HQo2uVJ0IwgSVXXBYUKGV2rGwL7h6Pkf0hZBGBPuJwdoc4HNYhiSu4Dtuoc+Grqwuccn
         2Renl26FycsQa5K6mdiVtlKHaRMbCRk6ob8at8Fcqti1vJYxbcDvp4SrmKXdMPsg+Swa
         wdUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720126; x=1798324926;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=tfzZRkWghGZb+oFGY4N2FNkjrr2YQ1wzgAh1LV5xsDmqS+18Y+DTL2P90YkmUl89eL
         dsB84dncWoo9f2ulCkkOtXSGL2xIvjcxW8ku8WVIb0PJFrUdUpCMlOXDYc/LcRFLRIEO
         xloK+O9XqPUOCRYGNDOyoWCFIQzHYDwizYU4r2NkA3YEgUyznclZbP5K8VLvTUpWnhnA
         N/lL6rzuVdT6j9wJ46w+p0S64t+JD8Y/cHF/8UTjaIr3seC2V6v9luXI1w/o+W+EfR6M
         jETFbCUoGejbp7VXlVLIyNbM1Xiju8ZufTOo/1LF5o+KfEw0pPQe5yjxSUovBXRb+Yu2
         sV6Q==
X-Forwarded-Encrypted: i=1; AL+hErEKdSUs56g/a+IYYhCUEItMGzdzJCHGkiXxdSNcusmzgXC9yx7vuBYjB5OdKj8Wc3uyWGo4ZE8RAfs8@vger.kernel.org
X-Gm-Message-State: AB4q+uF/uiO4vwllFWCJj13r5053tJiUeMdKMmCO/hDWWr7d2XhEpuh0
	QmXUCpn0ky2dHlir6pOxcrX+nCoKshq/MOrPxD3VXyTXQ+NslwIXlJc1
X-Gm-Gg: AZFdTZe8c4KsXeoqfQjplYLDqQeejTIkE38E2hG0QdIqij70m0AgVEaOwb4Ur+AX+6m
	gRp6N/2hS9x90lhTXTcwT8sPn/qhReFoYc6UAncxlL7iCMssS2VIpa9wtWvJwlFLz/sGwFhtMK4
	RUx6LN1iv+aUEoEYyKvzCESzkq0pVsUfoC0uW296yuk7jlhzdq10rzDUoh9aAPFbEEUWzRSMnFJ
	2nychZcDPo3EDK6CXYUFH0tNA5amgEI4AfY6QZRUhtvTve3PwwBdyOsZgt7mWBSVUYVujCES8Y6
	puUgtJl+qB0QmEOd6srIOL8oMdowX0oQUtyp++yn9pLjYvNVNDyea11gLwS1mkI4uAS/g8h+sko
	mYlbXA7LvvihbSDRhgvo8XPRL+Z8k/VRlvwTq/XblrOu+jkVo6ABt7bFmNOCnELbB5OFJ0nCWhr
	+GHBXWzCnP0MLepZ71zTnbgXNiA//Jz4kfXOSz9bRtOI2a1UCa6a+2N5K9hR4xEHir1z3bLjQ8c
	v4gt6T9qhU39DV7Ufv6LcCLH6FuwmVYE7ZOoWRRaDlrIZrjUzb6ETPMeYdC6BkHkvbebqZsaLSw
	0sNMdw7cKbYJf50VkBkIMpISFl0kE6MuC8f45vkStcRWgYD+P1todeVYAr+FCs4ZFJCzx6E7b9k
	c5/QsYSeiONMdL96iw5FPzEnUws87iUskcfkazVmlJcW3hKaMksHLtUXbqMCSNT97Sfd3A39msV
	2an88gKgvrvSgNUk1iSwRq7LMupxSFQZ1xsWAcDfsQus6+rQwUNdSXya6KJmpJkedlmk07tjYJZ
	/Ht
X-Received: by 2002:a05:6871:c8cd:b0:475:e235:8fc with SMTP id 586e51a60fabf-5121b877bc6mr2074794fac.26.1797720125997;
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:47 -0700
Subject: [PATCH v5 16/25] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-16-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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

