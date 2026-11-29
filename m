Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962178;
	b=0G0Swej8FAKn6m4No5lUSvE2zj1XYPAKNte6z1Z0f0ytwrJLEfShQO8F2DF4AW80eGwB
	 R6rMJ0uhHKW6CpZlxVczgK0RMRZkL83D1Mk2Zd7UxmbEhXkHqMaA9woOTPmV+jA0VZFaD
	 Ore9V6MmkWvqMEXsI2381iiUhjlY8DIFHpNlLUhvnojYYi7HsKQ8gQC+FnjMgGJsG+MMj
	 CA2kpB3mxw9E2BZpdCYCALczARml089P7HOjM88yQhqwCts7ZloSR3YlVfn1QMJDjNFFW
	 tZ8kDXCEw0U8KJUjWtOuENOxJkWFLEiEPPWWLWyFbdLzhT3ovp8g0B2TtXbblmFYHpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962178;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=KhdppdwW1rSkAKVfo0YwOKAQ7eWQT5y9tbdpC+CeMko=;
	b=n/ww+LuujW4R5gu1JzIeD4DzDWHWOdUxJfJtl1YTbUyB69xRfFXGfbZdHSogKW6nllSB
	 26gOT/AWSnUdWMgfEch9MCVW8LG7KP8ACG7ovALMa+k8zhK3lH8uLpOsxqjh48UidFsFA
	 DRyrlk6CqLyH4DDeIRavpLCzAONw3H03WnqUhFGROlH8JrFVExxQYonivCEsmFjP+d21U
	 14ot5lwSdE5o0cVPMMAxZvq3r4Vaq4uOc6gLXx54Z8ptk1w/oEv/1jdkeBXLr2eY6hEWs
	 gXwPrL6IL7/j0dNQr0bSGiuH7bOwf/evknGUOyVynvqcIqaGgkKTlCTG9P2bwdXcwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="HClDD/6m";
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F58D606A31C;
	Sun, 29 Nov 2026 14:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F58D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=HClDD/6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962172; bh=KhdppdwW1rSkAKVfo0YwOKAQ7eWQT5y9tbdpC+CeMko=;
	h=From:Date:Subject:To:Cc;
	b=HClDD/6mzVDehBdTGG6KpXAymuY65RFySPN9LnkDRe+NP3NrWtPz9fMIEyROXz3RG
	 v2xHtOL9SWE9Vx9ky1Aola+4keOw1obOSBWuv3TjwcNxrW/z+CMgbUSNzQ3cTy5Yl3
	 VFOoxrSDogETKHgTLYJDhO3CLKexFSTQ1LJ330ME=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962110tkibjbx0u
Message-ID: <tencent_FA750B9CEA00B77EDF2A0FEA5F8BBE20B509@qq.com>
X-QQ-XMAILINFO: NCmjBvJFq6XNK5hPUJmMYQnhw//bNoVaNuTIoyTuOPUN3UAP5qR9qBZ+UoDkRd
	 7DWvVBviROXfBalBvUF6WSApZ1Obn7BFXGm6yqTlB2hiKfBsgbhog7CM+95xpb8+hrwBxtsdpr7A
	 NIGYtKMJchs/8Xsw9JJjmVCzffM0+zOilqumFJ8ebUqpgXyqTF/X3VSOZ049tr+47METa/EVjbaE
	 WTzYgl+OAUoEc9KAQH9GOFYvkf1/1MMmtauFGCj15ZsezuMdu1UzJAFA7C4YdO4QKdlnwNXjT8aa
	 UYLBt5FBwv9aVAyK7z0xHHREg7KIj4BxG+eHvAua7RrZ8uVJPK2nGlr4Zq8Chu5J2TQNYJM4cx5T
	 f8WCPstjEj6t6lYJZHReGqoWHaQaKKQQcmjM3sN3H1mV4NQvnz9XXSqU22kqVhx4SgFlwMDPKKqS
	 7O9f1ydip/qI9BulpUfYF8Voozbw9P6yx68FWZsG+M5QTeAk2+N+ncSOnQxRQQemZOTPxiwU791N
	 ZoPD16UPK8bzsnVuoqWvN1fwyTjgekluxcb7Ni0nga0Pilgu64VxELShrv2oe5Ebt/zQFLquxscg
	 8PbmAdn3EwxpQc7NE4eHL/AGD/zhJcwCc/DtfEwZA1VGzfEOdHiE7DHuuTWGyKKtqBgnVLnzeo4q
	 xSDWefCgQkqVovMSFzzNXPXzEqASmitXbT4FyEApoVT7eNYVOmkpN/ZcAQuM8g5gg0satIIk5sWu
	 Sl1fRpthTo7zOcGoJBSexSzlRJUglCLWWjB5DFRFBPIZSlowLbLZz+jSKItej0ft7adjl5VYqKF3
	 OS7PnomA+jobadNBzZhVzgUZTPk7QXKl7Bmg8X2qVz9xc0rZK1YfPsqnGEd8HuUTiM1JJWHua8w6
	 v9HzzRNg2+YnhRbVsQXV0HLjZMFz0jySG6tLxP503/3aGj/j1/NpQeyULgAryDaoVcL8WyQZZMTn
	 xeSIJ07bVa/7+I5hhRzqX7Z+ZR3V2on64jMnQT23/Tfoalq7T/9vHNDtpysMUMP0Geo86g4HE1ws
	 /zsH1Ye7hD3nODym9WSsnZTELutMo6Bei1GHqbwVRYy+HHDPQ3RNo4LowjhMci5nTk7mxO7g==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:53:25 +0400
Subject: [PATCH] dmaengine: jz4780: handle clock enable failures
To: Paul Cercueil <paul@crapouillou.net>, Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-OQ-MSGID: <df6806c347198b6261d6.1.20261129142150075443@1298662399.qq.com>

jz4780_dma_probe() ignores the result of clk_prepare_enable() and
continues to configure controller registers, request resources, and
register the DMA controller. A parent-clock failure can therefore publish
a controller without a successful clock activation. Later probe cleanup
can also attempt to disable a clock that was never enabled.

Propagate the activation error before touching the controller.

Fixes: d894fc6046fe ("dmaengine: jz4780: add driver for the Ingenic JZ4780 DMA controller")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/dma/dma-jz4780.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/dma-jz4780.c b/drivers/dma/dma-jz4780.c
index e610aba094188..c1438bf3336b0 100644
--- a/drivers/dma/dma-jz4780.c
+++ b/drivers/dma/dma-jz4780.c
@@ -902,7 +902,9 @@ static int jz4780_dma_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	clk_prepare_enable(jzdma->clk);
+	ret = clk_prepare_enable(jzdma->clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable clock\n");
 
 	/* Property is optional, if it doesn't exist the value will remain 0. */
 	of_property_read_u32_index(dev->of_node, "ingenic,reserved-channels",
-- 
2.34.1

