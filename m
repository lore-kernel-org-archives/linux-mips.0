Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676140;
	b=CeINuKnf3lM/llRrOSwVpGqS+d++qZF0KFxkmBJZ3lnbcmis1hSD86th88qSAv+Y+vw2
	 w5IQgsQAl0l0q8aEStLJn0jANyQUlQfAo1l2S+abyXuzS6gFOg7yxe9p5mMXeXopbi45Y
	 uGMsdNt7kB5CvwNk65G2rtkCdbIKjSFX0VsDSDtWa+kS05qxT7AELQN81wa8/YPzc6jxc
	 4xMmYprMQYW2BBhUdIbijUdMguLR9qO024CaetRFi95omFXVgMXy7O/pnQvpGLbQZ+LYY
	 P60kbo4bHmzO7l3mkQldS8GvFCdo3Z4j+xwJc2gPzxnheAaCuc17czTITaU9kuqyqoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=icRXDDD/ZOKlVK1Q2nwilZ4G7kAcDz2COqemHXP0VP0Ta6jEvSDe5yNhQYiKmYC0eYeF
	 lH6RMe/aKrfLw6PUvG8RzBxoFG/5EhVr7hnT/OsFUnRaLg/yLfnzW+YDdla9x8m1tZ2y2
	 DvKCFAtCtjk5mlPLBvqhFo6E/7AfgNvQiYSlXf7K4ngN7gqebuAEfsgs9wkxmlRBh7/C5
	 n/sEFf+5imYQZPeN/k5/wlW99c5gw60tNwc9kxnMBkt6sV45bqn2GLNNHXcyFG/ePp/WF
	 kBgcuTMSu9Qb2WPu13/9kVBXsgSqlz8w2I2EITAj4W6YN5pDtOCMFbgifDl2trHUxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBFB606A338
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 20:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBFB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to5VSLRl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0426a65e0so22068745ad.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 12:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676136; x=1797280936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=to5VSLRlSIYQcZVDGHT18oLwNvgF5vL2P7U3CtU89t8JK3V7jlaEY+254OZCkCaWp6
         96fydov7bnIszq5DtY94WBMH3VqdCpqhQvysrV9hbKMsqmgm0aIAS9jjJfoSsXGwIiYp
         2F1WvjoLv+M2/70z/fdZ2w2H28ymzG80IONfewv3nrnyQPLdfXckkj/3dJXM5XJbJKzT
         s8CUhUjUWNJbM8N5Pk2uVCUNspO0cev49kOKRDmf7NPun/MfE0N3UEryzfM6Ozo+zcZ2
         quNZ43d7K70xcUC96s+qhsI2ybfUtUbzBO6W1O+LELARaahFuSPPw5l2dmtyFr+cskiy
         1GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676136; x=1797280936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=jg1hqgazxZwmopgWXYYPriu17lPgtAQzDuoAcgjMITCqPj+8dK3pVj/LBuofj68gQD
         6coePfLs5DGUPRvdy9KG5dViRmSVDtRFUnc/Q1suVvWgB5KHJLe/kALJLjaHJsxo9dus
         4YraHjxjLg/TE+amiG8I9lBxm89DBlzu5CzSqCKMQSic62IDMFwx5XRETHoYYZ1UiqWj
         P4iHDl14FfM53cuCb0vryWemxuKdyzESUW5QGSItixEziQWBTYQbY8ekntoxIhUHgPeK
         RsqV9IbjIx4MNbAVgvysl8Y2dGU2jBelVeqdGbnWzOA+dWOh6s7GksYy1MbxjIyadLfR
         am8g==
X-Forwarded-Encrypted: i=1; AL+hErG+FKffJzDhqq4SL/FthJhX2jT3yqY+yHz9ZFwwGW+qtOq5EitlqeceoFBiz/u76sk9dz5+1x7EeJpg@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7zZivPu9tyFBQwlsFUcOn5pirJxOeXExmhDNcCF8nDMHeIw7
	T7FfbVkHUKXTiV6U7uVFJx45uZTeTwGgpJLDnCiJ8dnNFzQoKPtIUavN
X-Gm-Gg: AZFdTZfxw6s4/e5BVHydPqz6Qc3xU2WQb32Mi/BSncRKcvVLnYASjw01ztOQqWqs+N0
	iaKuWcvVJHMuilClXnlIO6MJcH1RmplXv6CaDik5+KuQBVi24X2caHXY9wstpBdkCcjpRhDNhrx
	a0A5B///t6E6KLspxfvsIX+ng1Wlg1X+j4iojtU+UHDsBVbxZRrIC/LVWzTE/CSf8b1Q4RbHDTZ
	JobtZ4iNdvnDnxdCrn243GrIFFr0cCTO4NAzt72OcaiPC1Dnnto28y7yopC+tWDQkcQoQuPb3aR
	6wohy92xAnKM+XYa9z3Q8Ytkn3o6dpJmV+3tNu8gVwLsNxBMWswYq2fMg3fQNG0pTSLzKGBrQQ4
	jkGxoTTlv/ATST+7tkZfQq225H8lq9xLbDyST70Ana6NKUrjXbXTmkW3DTHzUF3aNWJqD9DcPbn
	HoID2v6/ncYZ5a/vCO+oH5UqXSii2kObBISTR8j1UHx2s64GMBF5ELxmsKAGEYRaY3TMU2zOAYv
	7RzwMRnxVCYpm/qXXW/lKoxc97gTuj4pZAaJUHq1i0Z3LOTYpnXCNxPjDRzJdnVilPWQgtn+xmQ
	1Rh21bW6wUbs1t4bxbQ/GHx7OO8GuuFqK4cPXu8Jo2La20OUFVt31VQsVso0uXenOrh52xeOUTy
	8ntd2HgBSrwsILRuZfA27RguVh4rei4ZtvvpE1HuShgUfytFauZYps/nLG/YFFCGWQOyCC6ARRw
	um2A==
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr102631055ad.35.1796676136412;
        Mon, 07 Dec 2026 12:42:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:15 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:03 -0800
Message-ID: <20261207204207.55818-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

