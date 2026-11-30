Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079281;
	b=mvJcjSgBBRUbsadIl68XfRYSt/C4NwjerMxxv/L7MxJjW1gNPxXJP1uXQx0FU9cGsiy9
	 lAUX9JB+GhSWU+eoJn28tf4qh/2IdKhikvqh/vWkov9uzH31f3c9o7PxuLzgPpr0K45Ld
	 Eap8K5p3WmvUQYCN9FDiYynyMtISS1/qGxl23waooN8GNnsUambxuQH0/poCOoKFnjdyq
	 p1uQC3bT8ivLzFE62ehsdb6oBBWEujrhyKqAYp/u02XqaR3HExPt+LEa00Zm5sAJPgW9l
	 /8fqWovHuXN2GNFu8DlgXvpA+FGcF+QWxIVIig/mWzRoghiMvJGA9bslIF6+ygN2NbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
	b=bMO61vjMRh1cK64ZzEKJoDJZb3q+XCW/9S/FCZjlL+lyn+skxNb47ffFvmQi4BjmyJ5V
	 LFvODz2RddMV19cEXKSfAS59gGwiJ4NL8a8XOb6ViZ/MFVBeG/YAm3IXT69MJnoffYcX9
	 fbZ2dlc0CBLhIh5ornQJBDCNcX0gvrSGbhSy+zdPpQtzMeIc6tuO+pU212KWcBSJoto76
	 hwwPs3owDjxfZUbD8uzaqBEuJyFobXSd55f/5vE9VQR4uRiWvdVqXZuS9MnOaRjOSC5VE
	 o5iCmOrcc4WmasdRYPbHRNQtIncfbXL5Hdu91GA78VBwNoLmjCN7Ud5ywjQmPuWT2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn6lQ7BJ;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5EF606A31A
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 22:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn6lQ7BJ
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so14209992eec.1
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 14:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079280; x=1796684080; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
        b=Tn6lQ7BJnT9ejAhjj1aHMWrRkGZGHo+o8JR/mFfm9Jtb2Zg9YpP3xn3tTMOmC98eA6
         mTTpQwu2p8VkpVp89dEX2A2zI95HB+XZNq4MaFUX0EJ++nG4V5ahBY4fsEIttHPtwRz0
         ro7c/Y3nm3VAik+Sr8eSyJF8OG98TcH4pTRM3roawiXuzglXSs4cT4gA+IGtfcydQ4lb
         D8hqesMgCVnfZL8H2vuHuivQdqvOsAVO5uxlXmTqwZOHxtKRBny2+yUFSJ+86Ijk3Oum
         ckn7BuYholRCOLUHevr/edFuzs7bpjWAJMLimUr7AWZP4bbSwsc1nlEo0zjYjaBq86b2
         2wbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079280; x=1796684080;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
        b=hzUjP8O6NsUgRXl9CG0t98IG88nvHSroWX9bxH6eQU8+vwl1QeRGmgqR+DKOmNwcnI
         sfrdrQ/SeIF15HfcBAf8n2oEkKIheglIPoyu4pLyZNlhLjoYuxEh9PRNn0liP5xWQTNw
         e4TVIjtDByPD+H75lqoSlJeIMTxiLVVzTT4RJ5jL9QcLpOQ4jZ1hN4zt9+KHNxc+OupS
         5LIcbrt20FRqZ4ZS9A/09fXEv6YpzRTuIOM12J/3yQU1zLEooqRXPF7xGLwkotMCzcA2
         E02UnnU2TR1kNC/LCVMOQJCp/hmu0D7b/bdnr4TlS0mgqW6OrjRE12RAjSAHG8286uLz
         06/w==
X-Forwarded-Encrypted: i=1; AL+hErFpxUpPLJx6IqlrY2W1CY6zLE6qFXOod13lyS7t766FBF+66oq1dYZEF+u7TbGKKwzT+DfRddaob02j@vger.kernel.org
X-Gm-Message-State: APuU4Z/2UBGa5+EN1M3m6DFcE3QkA22o2dz8EkZDqrsnotb24ZuZaKo+
	vXWSdPMFxP/vFf2cJL1Tmd4znTeyPwFwyMqHaKl6/E4JrdBQe3v0gmGQWIDWKbztogyEOKgZLOS
	rx+LbwMqXWQ==
X-Received: from dybkz3.prod.google.com ([2002:a05:7301:1a03:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:880e:20b0:386:b26b:d67a
 with SMTP id 5a478bee46e88-386b26be80fmr24697614eec.12.1796079280113; Mon, 30
 Nov 2026 14:54:40 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:20 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-5-irogers@google.com>
Subject: [PATCH 04/10] phy: eyeq5-eth: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	"=?UTF-8?q?Beno=C3=AEt=20Monin?=" <benoit.monin@bootlin.com>, Gregory CLEMENT <gregory.clement@bootlin.com>, 
	"=?UTF-8?q?Th=C3=A9o=20Lebrun?=" <theo.lebrun@bootlin.com>, Vladimir Oltean <olteanv@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in eq5_phy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: b6e33443876d ("phy: Add driver for EyeQ5 Ethernet PHY wrapper")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/phy-eyeq5-eth.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/phy-eyeq5-eth.c b/drivers/phy/phy-eyeq5-eth.c
index fae147268f5f..69c428a867c8 100644
--- a/drivers/phy/phy-eyeq5-eth.c
+++ b/drivers/phy/phy-eyeq5-eth.c
@@ -182,6 +182,7 @@ static const struct phy_ops eq5_phy_ops = {
 	.power_off	= eq5_phy_power_off,
 	.set_mode	= eq5_phy_set_mode,
 	.validate	= eq5_phy_validate,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *eq5_phy_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog

