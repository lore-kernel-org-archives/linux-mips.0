Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642510;
	b=Wl0ORvUprTNw0TEJTc488gLzyjQl5wuBwbwfo1ti2Hm7lqtm9FCD8J95anMp2NbxnjGi
	 RCpkdqFNE9Q+b/Vl/0kvcz9Ol1qDgBEBAw1LaiCULL7wey2yLC2gHvGYh2CQQJLFRTdsy
	 OvoNwi9aaoPNWiRovjMeXaLMzpnCZoTcPSM+dzReotXhw1uxHnxNfE3XWUUSaWU6+67hJ
	 763zDdau2HSqAgXgKYffPYKW4w6b6mscCxwRa+iG2Ajz8icLV/07sJNCueuivpcUbETno
	 Sa0dMZv9DdcLFhJgaQTp97p1+7I8ZQijxllbTbwsS7rRSjnX+BH2FOSIbcMA9kju1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
	b=qI/FwrxQvm8blyKFdu5CTc8RuwAA/ktrdzVkA6/DTO1X0adNINiPqIg1x5Erldr7A/cC
	 4Jh0z7AXKPFzm1cxGfeYkHW/wueYi6wAHBVtpkZ4PAKjRlQFZ/2XXwDc4vwWj64w1g3EB
	 vgQlr3NWk3CPy/kOrH7e0YoVomzhnJ4tCK3sGKVa+v8OnZtDfzpK9F+sFxfDEsJHNz1DV
	 Hmh5pmYYeqvpkEUqhv5aUhctsIw0O5+avyPaWBImqNLWTn3asZyO5HFCNLhwzP4011cyP
	 hRSbb1m/tO9ivq3ZO0ccW9IPKIX5qFsqVvB3cW1ND14TkYBQWoJKdpVWNC72xde95Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D9C606A322
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 11:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1419692b3a.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 03:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796642509; x=1797247309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=gKmhZLGVbvLiMXkPG70kEyDbh6t1wutp41roxINFR+xiCeCQZgrJRCLWFCeqWyd1SL
         jX6vpeOEJsS7dPIHfbFbvC72Htq5kqwlVBOfzoTUEeXv4Y4eP3r4PvTH1jcvvZt3iobi
         pyFamWdsjiGpeUKBWvelyTW+ci0ACpRgbFmFMOK81fKkcd+xyF+NELPjNKguPEusBMdJ
         ODiuZ1rCrZQyfgbmrvX2McixJfRCI1jeqoHL9F7bIW9Veqsz46sN3cFn25zV/AVqQmr0
         y608XWQ35Ydg4c4qmEt9UIuRbo/dWip6SGXxAbXH/+3ew7RZpe+sYqyQXu9E7lFtmm0Y
         +uDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642509; x=1797247309;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=tq2chjIqWjnlmM7OQUypNUARGgeSOHDnSRcsrurrnC8niTm+U0k0MTsjV96CaieZOf
         FlOR2lzTYVy7OiNCN0SR88laELWYXaMR/lSP34cqpxcjq+HEa3gKCoqDaU1J2MPvduTR
         YoxPhS3Xe2iWGSNm1aYwHDLfhgLpQ++Bnwk9jQEXUa7/sLGTTToUTYwPywL808a3AaSP
         YTjZLUXNjD2qQKGDAoA7INsy9DQ/LFAW2q0Lj9LJu/vCbGQNT1YrNdzYukvKVsv7dfB+
         VLrPmqghnPjQQTw/Q0RX1Ee09xL1UIg4+gYM5QacCgcKCmXwa3bEUzURAe76JzpJ46/s
         C9QQ==
X-Forwarded-Encrypted: i=1; AL+hErHPch/x8IIVhH2ZoAe2LhX6eskMVDh4gKCR3g4gAh9Pu0vaMv1T01h4sYvyvxUF+Ah465oXSjPDEVRm@vger.kernel.org
X-Gm-Message-State: APuU4Z98E/XQMndQvqq4cmtQ+nDPMBn+Mss287w7f0QMatUMzlr2AKRz
	XuZPFsvJGd73gJR7GSqqdSiBpK1pJsvmUz0gqSxlgl4Qo4elJqFJnYs6
X-Gm-Gg: AZFdTZd/mP8TsRNhmkAj7bqwD+grUUiU1ZMv29kWJG2fEFHKmo5VQa1AHSTPETnwJEz
	le11GD3IbLC4AB1oOCgjGSp7A7yC9J7vYXeJcYQX8aB66VmocPg+orLHevC6bED8fVHMz6AKE/+
	f2Ya/AQIzJgginxki7vpvjmycGieo2fH2LLglPgrKe39w4a21PTleoGL7VLk0ba8JPwcVzEBu28
	ta+2e22iS1NGegx6WSHLqXp1ecKX01lqD4OahDEmZ+2g7ZGwGf1V/eVNwGd3xm7U46ZKcPOf22p
	OZVxJwiBaBd4UyT4z5REiic1UfMTIZcRzORKdIltYfnNtRlXT2N/vWZa/Sdy7TbY+GPZqG89QEa
	UybSVdgqVf0PEH9SAlhLvSmmmL6AceyRjpHELlik1GX/OtUvTbiSw6z5GLmhVLJBjdXx6t2yKYm
	QceRo0p4Eaeh+ZatzDU3qIUsxsZaQSewGoNV/3QMUyMJCtpQaVRjFF/Px6eN5lFddYY4nhOJ+lK
	JcLu2bf2bZSfkn83TLT5xmkci1xx3nQ/edtBGekcF8MWtl3WoA3O+gvKdgQuf15BUNcxSZHgMot
	njk5ayj1yBc8Wok8SUsTxPWmVl64dafhXia2zms7r/t+8EbDCPo9E492CfPcmBXVx40N7P/6924
	=
X-Received: by 2002:a05:6a00:3e1a:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8de2d4266fdmr9068612b3a.28.1796642509110;
        Mon, 07 Dec 2026 03:21:49 -0800 (PST)
Received: from loongson1_single_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm5643635b3a.52.2026.12.07.03.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:21:48 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests in prep_slave_sg
Date: Mon, 07 Dec 2026 19:21:41 +0800
Message-ID: <179664250136.7144.6299811304789215638@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
never executes) yet still returns success, producing a descriptor with
an empty lli_list that is queued as a valid transfer.

Reject sg_len == 0 requests early. A zero-length transfer is meaningless
anyway.

This issue was found by static analysis.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
  rejecting zero-length requests here already makes the empty lli_list
  unreachable, and that the guard's early return would wedge the channel
  by skipping ls1x_dma_start() without completing the descriptor.

 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
