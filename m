Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210985;
	b=XzDhxd3/H8ipPJWpTkIFfW833jQcEgHKD4fP2yeTgGpmnmOHVrbDA2yiHMJKf/Nv3rlc
	 YjBZoAR5Dd2zyG/3jM++MWVBbZjYlJQ7IXq/Ii67StwjCgEHHvmVvZkZlrneD3ZufuMI/
	 +l0nnVoXMVNCyd6Vw+Yb/DpYOWHmdhXfkMha59z7cNbz8+jIFmTpA5lWiy2zNsh+6Ei+/
	 qQYv9LYt9lO5t5KwkinocuL6P4Mskv2g7GfD14whorKShMvHO3e0UKPuhVtC/wfhwW1tx
	 c0PLc+sx1uFdbSu0EXQ9C8bEtgtWma7gCtlugMwQ1QF9kL+NWDes4seucHaaVXDpL6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210985;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=XTBD0f9iOC54+RJmXvMLURutRcsRQSvk2LFyT8LGOgE=;
	b=uCmRYh+IHlxCmmBoglfdHCAn84QpzqHiDzbemzf+BMhb5/nI7SXKBqjIfeVt2Yl+Z20J
	 9t1nkidKiHj0dlFStRRaHKw8gh7xyXlqNhYViZM3ZsvbZ2vor3rQMXk7ONC1ZL3ksuDK3
	 eC6gaK+BDU0YFXjhW9/CShPq93Nk9MtolJBgWa69BSrkwjzVUB4mN8ok7JgtjErO1P9nG
	 FJTZZZ3sRtQzy5LfzymVtk4GDxU9/K9nvvhBiIn6yzbmzOwbi8QBp2b4cTgQVOC5f7G60
	 h5x2qY8d9uHx+nG6DUwbzKf8aH2S4yQWkNFbFRVYs+rZWyGZmJtBhtabezMaI5rxZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aW57yOgf;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFAA606A325;
	Wed,  2 Dec 2026 11:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFAA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aW57yOgf
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c0574;
	Wed, 2 Dec 2026 19:29:38 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: florian.fainelli@broadcom.com,
	tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	radu@rendec.net,
	cernekee@gmail.com,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on probe failure
Date: Wed,  2 Dec 2026 19:29:37 +0800
Message-ID: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa236846e3b03a1kunm933d63c957fb2a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSB5LVkNNGEwYSEgdTU5OGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=aW57yOgftKodcfZXfbjHh0k5eVZJpkfMTbikgCTArpC8a8VGUNkmslt8unxfF4ebjXAN79N89RUEGtWIf9Yhion1JmOEL9iHS8qKCsJ34ymqNAeV8WOeGvDu+1u5e2U6DbnKPlSI02nEzS4CSHgpTavsgsrdpt4QjePemIn7mvU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=XTBD0f9iOC54+RJmXvMLURutRcsRQSvk2LFyT8LGOgE=;
	h=date:mime-version:subject:message-id:from;

IRQ-domain creation can fail after the per-CPU parent handlers have been
installed. Freeing the controller without clearing those handlers leaves
them referencing freed storage.

Track each installed parent IRQ and detach its handler before releasing
the controller. Also unwind partially initialized CPU resources.

This issue was found by our static analysis tool under development.

Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-bcm7038-l1.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm7038-l1.c
index 54a8557ef557..5cf1fd8e8b3b 100644
--- a/drivers/irqchip/irq-bcm7038-l1.c
+++ b/drivers/irqchip/irq-bcm7038-l1.c
@@ -48,6 +48,7 @@ struct bcm7038_l1_chip {
 };
 
 struct bcm7038_l1_cpu {
+	unsigned int		parent_irq;
 	void __iomem		*map_base;
 	u32			mask_cache[];
 };
@@ -267,6 +268,7 @@ static int bcm7038_l1_init_one(struct device_node *dn, unsigned int idx,
 	if (of_property_read_bool(dn, "brcm,irq-can-wake"))
 		enable_irq_wake(parent_irq);
 
+	cpu->parent_irq = parent_irq;
 	irq_set_chained_handler_and_data(parent_irq, bcm7038_l1_irq_handle,
 					 intc);
 
@@ -408,7 +410,7 @@ static int bcm7038_l1_probe(struct platform_device *pdev, struct device_node *pa
 			if (idx)
 				break;
 			pr_err("failed to remap intc L1 registers\n");
-			goto out_free;
+			goto out_unmap;
 		}
 	}
 
@@ -440,12 +442,18 @@ static int bcm7038_l1_probe(struct platform_device *pdev, struct device_node *pa
 		struct bcm7038_l1_cpu *cpu = intc->cpus[idx];
 
 		if (cpu) {
+			if (cpu->parent_irq) {
+				irq_set_chained_handler_and_data(cpu->parent_irq, NULL, NULL);
+				synchronize_irq(cpu->parent_irq);
+				if (of_property_read_bool(dn, "brcm,irq-can-wake"))
+					disable_irq_wake(cpu->parent_irq);
+				irq_dispose_mapping(cpu->parent_irq);
+			}
 			if (cpu->map_base)
 				iounmap(cpu->map_base);
 			kfree(cpu);
 		}
 	}
-out_free:
 	kfree(intc);
 	return ret;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
