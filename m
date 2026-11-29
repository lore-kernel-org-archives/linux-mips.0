Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969792;
	b=GKUivg8+9OzGyQ70lUnZqr1l1mzbm+y4NQks9RKlvheub4Yunu6L5Xtwgvv0MaHL2HdY
	 XmZ5he9qhvzVxsDwoLZT2XVJQDsl4WVnVhXsAdJcDOT9gP6sh22fzi3eETtTQy+5nSG8V
	 4KocULP2wGZ1agWD1DHwZrK/0qndFJfOhVNJ0QdvD1IK9KuXftlM8quvdJNI5n5JRXbgS
	 JLCDAOZjQhXCJS8WXzzm51Hbiy+KjZ91hshKXAqHlW+oAwhN3mpCD3m0CSzVkVxkfcNG7
	 MiSdr+P8M8rzsqka2SwriNNSpYOUA68LmRM2DuQa/Wsn0l0p+NytA/oVgbEo07G14Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969792;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KqwCwNIxGpne8sDO3rQdDAFVZ1460tBBmxONfcz/Mwc=;
	b=AZwNlvX+22sB/PvBe8PM8iYaxx6Y0qRbvVx67UoeR4Y6KkZ3DLS9zJn78QZITb5jTH6Z
	 Me4FepDQyFI37BT+uVZCvbv/b/bthmLkHI6i2BJI4gyjZFGeALFt675jZBZhvtkUASg9a
	 8cm9mKs+CWj0COOAzt/qd449unBUbW5KuKlYTEaFR0bUOQplb9P5X1iFa7D1u8w4vTJoT
	 kKCbH2D/NNOFL06XyodYR5ohCRYl7NsCzIEPPXNUQdIWH11KdTv6GAOh4YZ0N4LTr3cBY
	 kpDGlJ190SgL5bUnMAOxgQe5Ryn8zX4BXkeTzkPwilcAbP7T4IAeXUWmTssL80pxQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HUybBH6N;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03088606A31C
	for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 16:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03088606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HUybBH6N
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566456074;
	Mon, 30 Nov 2026 00:29:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tsbogend@alpha.franken.de,
	john@phrozen.org,
	juhosg@openwrt.org
Cc: linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: pci-rt3883: Keep the legacy PCI host bound
Date: Mon, 30 Nov 2026 00:29:46 +0800
Message-ID: <20261130-7242f82796-u43-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa22824253a03a1kunm960ef3664a2cde
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGkxLVkpOTEpCSRlLGU9KHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HUybBH6NrqycNwcA6BKWs8gcvaFU+hs2HQf5KAe6vOF4LfKLSu20eS7uv5yLm+aK5ccIAT/wD6Qu3M8wq7f5REfugGXoUrqiuxemygTClLhfgUMwb+b3dQgwSDsFWCrrVXASIwsC3bLqtuM7r6p+/145JdxxRgVzKbMGYSFXTq0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=KqwCwNIxGpne8sDO3rQdDAFVZ1460tBBmxONfcz/Mwc=;
	h=date:mime-version:subject:message-id:from;

The PCI controller list and chained IRQ handler retain the RT3883 host
after a manual unbind. Keep the built-in host bound for the lifetime of
its PCI controller. Drop the parent interrupt mapping if the PCI IRQ
domain cannot be created.

This issue was found by our static analysis tool under development.

Fixes: 12d14e0edd4e ("MIPS: Add driver for the built-in PCI controller of the RT3883 SoC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 arch/mips/pci/pci-rt3883.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/pci/pci-rt3883.c b/arch/mips/pci/pci-rt3883.c
index 7327d3768904..4393f27aaaf7 100644
--- a/arch/mips/pci/pci-rt3883.c
+++ b/arch/mips/pci/pci-rt3883.c
@@ -214,6 +214,7 @@ static int rt3883_pci_irq_init(struct device *dev,
 					 rpc);
 	if (!rpc->irq_domain) {
 		dev_err(dev, "unable to add IRQ domain\n");
+		irq_dispose_mapping(irq);
 		return -ENODEV;
 	}
 
@@ -569,6 +570,7 @@ static struct platform_driver rt3883_pci_driver = {
 	.probe = rt3883_pci_probe,
 	.driver = {
 		.name = "rt3883-pci",
+		.suppress_bind_attrs = true,
 		.of_match_table = of_match_ptr(rt3883_pci_ids),
 	},
 };

base-commit: dfe3ece66313fbfebc41a491f0f58b9b51fd8c14
-- 
2.43.0

