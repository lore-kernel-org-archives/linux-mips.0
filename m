Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506115;
	b=YjJ+12LY8HnRjv8wSwGNt18HZCScAU27D1yTqJuvf60l8/kGvX37DcILZ0a9AzHt/iNa
	 vG22g9CizUpNqoI7MV6Cr1v1cNl90ZryhEAnVkQH4ns08bJjh/b6TtQ2Kgdj3ogaeXQ5z
	 Q8IHoUy8FzJ4OCOuU6hMGVTLuruP2INJ9Ch0Q84G0HDitACD+rMEDdSZBbGcyznTsAKiB
	 18l06onFfXqmUjKxQArV9aO/6YsCygjkEbCAyGWfmqrGN3MxRe++CAZQp4c5oWDfBKjcZ
	 JiBNBGqdvL9lkX8xYOocpyaDXlD/y/05179RZyQY/gS6+CaKMDaa5aYNyYnUSGfwPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
	b=ODjv3toH5HpTGIwFhfG5SJWFxxx7tb7AfkS9+LksRdykmz+ZWzerwU3tWc8BN4hB84Oj
	 pMSDD1YXNzHNQYO/sUfMVY/7Y650eyhyZ2zlcJfUdvzOyf3FSIjFIL8b49l+Zh3UKoXHa
	 d2Ong9ENnfqAZRlhaX2k6gV8bHYqcfV1bTlZtN77vO0Wqw5ll0DJlTw8LZaj7AseUAjts
	 nR81zs3WiQqC06tfFF2gEs9lZqY0UVbDEzdVfFXD6WTp5x6A98TJRwh30h9rLsp3HOGdS
	 1hTqxgzVSicwerqw89wPCPhCbYx/upl0yMnq0sprfwp2v+nnG3oc1/2bNBkiaCt4QZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7844C60A380D
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7844C60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLD7r5BB
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702fd86d674so6952336eaf.2
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506113; x=1799110913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=xLD7r5BBpCLSnmN9pH5eA0tJKd0KI+SkwHTNWll9Qs80NPqfuvPsQiVbHut3oO9/RZ
         qP9roVbzXqiJreLGhoM3pl27WsnQdNmVGt/h2jfjBr2oXmh0aWwsKDx6ifxH3nZ3ukF4
         H2KqyUWaDRsEkg7DkmjW/vyKdwWiL8RKxvqxanF2NwDJG1WCxxyecyyyX4eHmZKZdPaP
         9WBU8vg84BeeRF+gCTB9at6gTdQ9aIM7HSmKJ/NzV4m0U0Nf1EP4DjNrIPZfUaBzf3Tt
         SXPyk5YNCRp2+1Ei3LgZBm3i6p6qJNMvfw9KSde4mGlS+g7rNXC689B+hVxFkc+uLRqg
         yy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506113; x=1799110913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
        b=P0eDmIM5/3L6scs4pqhGYJKhFDLAB2vS1OEeMhvlzGvE3XoaV05PrcYy7dU1DI3nUq
         ct1qDSqUaQmvd7Iko0pLbYCTMafDsiwL15DsTHUj9pTg51kxF0Dc505gLlItvbM/esEZ
         SZsoGdUp5vf4SgtswaFK+XrrG4cv+19JlgaFKNXeVBRD8vcreWdrFCylzi+WypF3nAsZ
         ANLQT8UiA8pSWaH7dnvKjbclCPf27anAQMntJl2s88HK2k0ILR6NiPgvU91DvNWwJIKL
         fb0RI0tNlT5T2rgCDpBGM0LGIQhNJzykase34nt1VinNWa21bY1IhR9i8nuVKjSq/NI6
         kCmQ==
X-Forwarded-Encrypted: i=1; AL+hErEj+hs9s2mfHfg+Gzn4O7egEFDCl637jXPnTlNJI4nU7hdnxm9m6HDSIGyVKb3kK+WlfF7iTzOMiqIo@vger.kernel.org
X-Gm-Message-State: AB4q+uHtWrqbOwcUHKCyh8QuS2AIqdeeFISgcGaQxUNb047AMbYkgJ8F
	ihkUe/+okH3EEi3kkKrA1/Uj4J67/TCM2ETCQC/zM3KMCGE8HWKOl6j9
X-Gm-Gg: AZFdTZfyxLH0H7+QnPkIgCSTn1PdloixsoP237OtwLveuaJIrnLEucvpAKEsqNXPK6o
	QBEnjyKpWyHzsereDfPaAMdmbzcWL3bU72NsGeFklHY7UIVHu3TdErwmn3lmQ4n4JM8gi1Q51uq
	KD0dA3jAgMd0nWGHvnqFCtRroXuotoIa1JaTWLqgUt7d5ciZMqEzAPJ8OVqRc9DDnZcCGDXfz7i
	EQDoAJO76KLQ58E9v/8eDy9xX4vmOHo+KQygLkOmzsDUYauvxA+ol/jtndN50xiBEheOzNILqLE
	J9L1cnxWPTqVM3FKKxwIdK8oKDKe34At1lTa9gIW7hmwVaM3Cb3l6v2VpdsdNqKSD8JIzCyYpW0
	93MGWGROIdkHxW2QGlO0V5HuF4WOvXgk0YVhdnq8xp3zCvhmF4Z2RbHaKykRV3VjjZevhmA/ITJ
	9zImSeGTtZNjkjXypQnJz0SiCSsxsYbhwTbxdLC6P6xD+W3phZz0RUJfcF1prvNVP3ilsUlXb8n
	Ep0R28RleStmtZ14KnrASMtKOy4XAqA2M8eWfPIGeZZQ0fu+8+bghKW6ktJBwKO+We/DjrN7yuL
	kQoaB6yMKbR42/o7S5KAw4UvuRyJNO0mkeVqx3nVX/KRbO8FcU0zT8TX80L3FiVthWUH1qOmKWB
	wc1dCFrZFQUjLL0lxbtDRFFaVYT5Ad2XpX+n0uvGczWyhOCIHeNMQD3ifw8z/Cr519giBIzWXIO
	GUYEs7nVo2hoLLbVA5Br/BRi/AKt37y6wNxYvPUlv2hZV3U/l0VZsh48cCi4K7M+97WsO+lp7VL
	ssf
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id 006d021491bc7-73ac78caa26mr17838928eaf.81.1798506113478;
        Mon, 28 Dec 2026 17:01:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:23 -0700
Subject: [PATCH v6 16/25] drm/ingenic: Unlock the pixel clock mutex only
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-16-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

