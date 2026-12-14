Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248455;
	b=cnwdqNtVuS47PW51qRuGpuZAQUcEiR2qfFPTNdZXFkE8V62QrVymFZGaQo5REC2Ip2FH
	 vP5rjCpZH9vwVs8awLqdoEtpSDaUIgBsd8rtph4ciaTS4FIqofSt0k06Emodx2Ltv3IDG
	 /7SJdImKr7hUA84nZxwx4+tc/v/me6LP0Sqo/RUHhAXbdf7znF+CcZA/PDJt4ycrcydG1
	 qoUduM4FInvuIlMMykBE+rR2eeZMqlYib8nI1lJAmsH9y3Dj8SOxDfyrf7aw06tPnBeNR
	 P5Gs929kMbPR6H7BjRnz4hCr9nQmJgoTFEL7gxrhGywqf3ggKhfY+ag96IRnI7Iy6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yon2Z1/qSTE0SYecrb4NkyLrB9mc9h0pGxdpr5g6Z7Y=;
	b=kA3hGmXcaU0PDqDkvWc66Pq5x3YbSvSJUhzQ0SN8TAhVSKHkW5yaGdT7nIBouqgN4Wct
	 5uSu5qeODIEXi1Pp2g2K26ik8FBGWYgdd2ROvlnGCUjUlFlViARJDSxlf5NKV+C4MXp4s
	 JvH3GMbWDPTFFQgkTR5aRDBelrK1XJTnPyNSZ950MEO3cDmzPHjWEkKszHfvLlrhTG/7+
	 M66AXQnbwY4LDx4pFtD1sSeoncFU2aJDUUVESDFrjkRPUolK2KTOHjdT+siCPdE5WReWK
	 9Y6xE3oSJBu02QaBgWIzqAwXlONs2YVvJUmwjF15xycxVLSX0ocQe5ddHmPZOr/ih+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn2PhfVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73E6606A31D;
	Mon, 14 Dec 2026 11:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn2PhfVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06BD1F00936;
	Mon, 14 Dec 2026 11:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248455;
	bh=yon2Z1/qSTE0SYecrb4NkyLrB9mc9h0pGxdpr5g6Z7Y=;
	h=From:To:Cc:Subject:Date;
	b=Pn2PhfVO1VNcaNZcW+SNmdtJ2geb+gAzH6zARG8n8yerNT8Kzd4OZ/dL4CFAX6IET
	 CNycA3tPE9H1QxWEE1DELmbsPqbnAvGPETNMgOgrYq0+JfusK/yPvdztTWnMtO+Sb3
	 Jmi5pclLGunRHq74io92ZGEjwsYulfFC6ZwgcDfGdBCSJo/6+9qWZb/kKQoRxMwz/1
	 E+l+z5k92VAUQZegFk13WPdr0JxCY6BORbAuIsf3GWdQkwG8VQOUtk4UZ/T999epvg
	 4n3DokD+Lhiwc742R3xuC2RCd6CY5p96TQD8v13rS0lX3f+v+eiB3yMq7oMPQQZPUs
	 8xbf83InlZ7KA==
From: Imre Kaloz <kaloz@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Subject: [PATCH] gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX
Date: Mon, 14 Dec 2026 12:40:51 +0100
Message-ID: <20261214114051.3127-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

These chips have 24 GPIO lines: TX_SET, TX_CLR and RX_DAT are 24 bits
wide and lines 16-23 are configured through GPIO_XBIT_CFG, which
bit_cfg_reg() already addresses. Register all 24 on them.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/gpio/gpio-octeon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-octeon.c b/drivers/gpio/gpio-octeon.c
index bfa1eaee5836..f8fede47d943 100644
--- a/drivers/gpio/gpio-octeon.c
+++ b/drivers/gpio/gpio-octeon.c
@@ -104,7 +104,11 @@ static int octeon_gpio_probe(struct platform_device *pdev)
 	chip->owner = THIS_MODULE;
 	chip->base = -1;
 	chip->can_sleep = false;
-	chip->ngpio = 20;
+	if (OCTEON_IS_MODEL(OCTEON_CN30XX) || OCTEON_IS_MODEL(OCTEON_CN31XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CN50XX))
+		chip->ngpio = 24;
+	else
+		chip->ngpio = 20;
 	chip->direction_input = octeon_gpio_dir_in;
 	chip->get = octeon_gpio_get;
 	chip->direction_output = octeon_gpio_dir_out;

base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
-- 
2.47.3

