Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125466;
	b=qbSHIRUekquB4PTp9mSjd7G7pDuFKkbqeFDGp14d+Rswa89wBxn/+t+theIAnT41msPB
	 jyPr2f/oZBhKNaSPy2P4yoeJiXjV2QAOJMxUhjHHjeSHeVBPzXnzfH/7/QxuUEIKzPg5z
	 faoTQ6Qy5cqLCqCOCEV6zaOtHn7srK68jhPb9QATCqwrZn9p8HFdNpuhvn737gINO791g
	 3szrMkGvCMRhautrbLwVW3qxm/D+bFpe8dTqhocIkPImjrkVhsywQi6cLnIfhor9Bt7VV
	 dJ34oUFiUl6XLYe/J9gEndKzkF4MrSGKNea+cMmPCq2w2nzJNpgHQPEG/rt+47AF3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
	b=XumT25I+Bzhya8sBrMW4WHfAissJLyI0/ZmGnZirOjCunE0m6x46iFtoicnOYHXtjSv7
	 wgoVJnmkjUck3Ix0dWiCrc3+7OMJ7WkXS4hOOyiTS3cr+7Ul3bYtNcqSPcuxadv9+Illr
	 bAxZiStaUo8gYlR9BAQlf0XnoiSk6KaweeVpOxaXpNLreKuDK9PJA+Yo5jKKMKlM6i9hV
	 H0N0PKc0GpXT04n+jv9hqmfOzxuMN6SLCJed4wjq4+5Ze1j2R/W97guWF0aHhhigs4hnw
	 ooElPtCIyfxUfDzi2ww05n1ILEMq+0LlVjkXw+csDDtK3Sq8KElUKlks/XrLnAjUAcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORpSNIEp;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B8D606A321
	for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 15:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORpSNIEp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so173588a91.1
        for <linux-mips@vger.kernel.org>; Thu, 24 Dec 2026 07:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125466; x=1798730266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
        b=ORpSNIEpMvD7vl18u3B7YLgIoUXgPR5dvM5CzFhMifgxFztA+osC/EgiRFj6Q5Vf0y
         gjeTD62PHwYpUxgwi+ancl033hFTMmPuxVyFTS2cwzrZTxuxqJBZ4jQqyXdwZrSXnKXm
         Yb4XAy9FNYkUXoehsqGjBy9+briad/9xf3mEPipJ5t4G5j2P6qRuyLJGz6it27OjLjAv
         jX/zi+ykS52iZ8OkwBdRNOJAPTmIpYy9RWYGR2VWAQpPcrQwEdHNXBJUHtmAkhA7dBaE
         QF6+0YR+f/mRoApHv49BYEWyyiLVPCKYDYEGUlQl/PcS2B8JKvAGtkzo3FBerxyI9f81
         LMRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125466; x=1798730266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpfz145/Qbhqy4ypaWuJSSRpElsZbXqnVcAPhhNj3rA=;
        b=XeTZ69voWWF+QuLQZwj+Ym4MHIWCtzja0C8SJfsK3eJ3fNr23lN6zGrk4w+URf/o49
         YmbEa22Hh1zasowP00xXIBqz742IH6dhUWQhTAiCn1lMOiEjA4ewfPBYgq1GKEOWOXQV
         nQ2Id1rTliVNGIKMXwrJK0Asev/wamVFpXZSIgAl8bhsAMS1snuZy7YdhxtRKnewmw9l
         KQ5IKLlZ1uycrMK/C45UnPUlM5lij28QKyg0mgAVZlGqUUL59pYMu2l/D6IG6StSljza
         TIFZ1cfFdW1rT3ouiPLAopvOLk5lktrylPqr43vwVshNvcv/sdBgR+6flcEVu9Z4GGZ/
         wfvA==
X-Forwarded-Encrypted: i=1; AL+hErHTop67pREVFma2dQB91WmF8M552mzLAXSl5co07FhgabPj4vJpphOd+dxYMm4Gslda0I+H5Ew6NswS@vger.kernel.org
X-Gm-Message-State: AB4q+uGKufBabwqr9NyjLAAcaiB1Z5Y9zImA+LpWH0n0FtA4H4clT2H1
	Bv1dFOu8bva79jVsTw8WRdeC64noez1N1OT0tGqrkAsqw47Tz2CZs6Gl
X-Gm-Gg: AZFdTZcGMREtixCm9zC/qWu+m5eFY48f4ZuvwQkG65SD6Yn8KlNiPPLwMyPheIR/n0Q
	MtqIVNE9tomZCJ+gqc5AFywPILuERbTaBKAckSFIYr0TXQ+LhKFI0VI63zcR388B1EeGqkfh+KC
	lhf7KybUGQXT7Bo5I3dgeZKZYAvd0L3WzR1dWmQLlIJWaywkKsX9wNbMXe7/Z6XuJMh4NKJ1eHQ
	8SQxiXsrmm1YIGwbpFIFFTZfs3bGxQqriftR6O9jszOpnsoK9Lv38qyUXDMHlB9YMvT0zIHl3qx
	uROioVm3avLRT6DsxqPZbtIOHUmjFAby0WOrIjkIwXCkAUxpnYUcKyJI0WwiT2lrtsFzFOcx9By
	+1NrsR6LZgQunanWXBwiLs+eLyDZikFImhO7ImADXQFirkc7AMawA2+/wEWaIW3dljOSQydHnA2
	80lgqiBUcQh3nsJQTPt03QTj25dXgmKJvmH/XLPWKZHWmHRTV6R56EWy+Ifgcgb+S9aBe/MNS+Y
	t18+rOkzD0nMdxPJn1FXmzsGvEGVgo9k/fuweKP+9KOl142YOSTMCEfp2j3Is87kdaECZTYTgiE
	sRZ1qIb57qQUhb/0rPnP0d/2dg9RF4SNDR4qWr2iMe6lXUJC7g8HfRQUdrEHNO7Ee8h4AD5KyVL
	ITh3RN84cj2LhLNx4hYwfRhGXe1ugQ2VmZyrOgEUeGpbMuZkz
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3bbbb7bcb26mr7209403a91.52.1798125465657;
        Thu, 24 Dec 2026 07:17:45 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm26350179a91.10.2026.12.24.07.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:17:45 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Zhou Yanjie <zhouyanjie@wanyeetech.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH] clocksource/drivers/ingenic-sysost: Check of_irq_get() for errors
Date: Thu, 24 Dec 2026 20:46:50 +0530
Message-ID: <20261224151737.33927-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

of_irq_get() function returns 0 or a negative error code on failure. 
The result is kept in an unsigned int and only checked for 0, so on a negative
error the driver calls request_irq() with a bogus irq number and the
real error is lost.

Hence, to fix this, we make timer_virq signed and handle both cases.

Fixes: 5ecafc120bbe ("clocksource/drivers/ingenic: Add support for the Ingenic X1000 OST.")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/clocksource/ingenic-sysost.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/ingenic-sysost.c b/drivers/clocksource/ingenic-sysost.c
index 026615bbe..24f5e5755 100644
--- a/drivers/clocksource/ingenic-sysost.c
+++ b/drivers/clocksource/ingenic-sysost.c
@@ -318,9 +318,9 @@ static struct clk * __init ingenic_ost_get_clock(struct device_node *np, int id)
 static int __init ingenic_ost_percpu_timer_init(struct device_node *np,
 					 struct ingenic_ost *ost)
 {
-	unsigned int timer_virq, channel = OST_CLK_PERCPU_TIMER;
+	unsigned int channel = OST_CLK_PERCPU_TIMER;
 	unsigned long rate;
-	int err;
+	int timer_virq, err;
 
 	ost->percpu_timer_clk = ingenic_ost_get_clock(np, channel);
 	if (IS_ERR(ost->percpu_timer_clk))
@@ -337,8 +337,8 @@ static int __init ingenic_ost_percpu_timer_init(struct device_node *np,
 	}
 
 	timer_virq = of_irq_get(np, 0);
-	if (!timer_virq) {
-		err = -EINVAL;
+	if (timer_virq <= 0) {
+		err = timer_virq ?: -EINVAL;
 		goto err_clk_disable;
 	}
 

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0

