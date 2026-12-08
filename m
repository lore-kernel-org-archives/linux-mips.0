Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738585;
	b=eSBOAz1tN/LVlWULVcz4fJI7iOSb8NImXyb+raO6t8+RTR+SRb0djXg6x/TZD+pKBFHw
	 H0quKdataQEsZ6sNWZtXv49u82wWDyPHRdzd44UDYI8qFGXq6ezp4ClU2CPftoICcm9XE
	 fa1n5y9aatKajaHw/cA7ykimtyvhcvFFGMVuXZlxlUWsvAhIeHKsY8+6G8h9r6Hy7UkZ6
	 ZbI2ZZJWDjAP/OqDtLNpQmJdjUnlHmb/UxW+mMbVY8bgzcBiDwDM86h9h6xLeyXXWakkh
	 zv55b3KUwJfEwU9c0+p26qxzu/8TnsqFkwVAx5f8XIonYRLYidH6CFV+27cRrjMeLTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738585;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
	b=xVNPDE2QMjZaiwCJohVuCcsLBXMEP9DZEYRB822WbDB7Tf6hZlY+jS0U5jsPXdkFBDy8
	 Ql+fcixQpo7uWzBGI+7+TO4V2Eak2wbuRy4Q0o+KNaJGOcbuScSf/+6usC07VtZ43OLU9
	 mhUiLf1YF+zSjkHLH9s/8SNPAHwlPeQc+PWzM0DZJr5gAWt9oh5YPhfg/5c551sbHvFdc
	 koCYSdJI7PXDoGrDiZpY//aCIjeC+E3xecErxljLym/yX4Mcut1kqzbbwE4N0T80gXqys
	 ffAQquwPtDOoNzR5TuMD5/60c7mEIgXhCABSKHS8sK6AUP2daY6ke/1DtZ+6SfbZtOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fGYWu8ag;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=8IFqXgJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4B6606A31D
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 14:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fGYWu8ag;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=8IFqXgJp
ARC-Seal: i=1; a=rsa-sha256; t=1796738559; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=i9RCEZPjH/ocFU0BrLWDb4WfRSknjZsJu1oYVJlWoBynooHPLt6HNbhLvZlz/raD6O
    p+E1cLHw2PJlEQU+VZQyUdtXaDKraT02j1JJdnc6+jQs8apt4Q9QJ/SjgLU1V/jNTUac
    psETJCPjR7+lDMVBXoxxR+/uZPGDY8dIFDUfIiFCnG+OohcqaxYG3N9XQr8FFFvF39WD
    JyZrr8CLrHaNKOW1Fnyia59AcW/K2058+f6AEyp64OXDngzEb9wI6a4L55L6Cm2NBRQo
    UyU4Xr7mtoCdgAGw1wIXS6mpOkAQVLyu5zx4W+zNqjn4f8LvJWtpro84UQW3Zc99WUyu
    Bi/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738559;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
    b=hZlMAxBbc2F4DxbarIgdGHGoFO0ZjYtTNJTjygqkKX5kPPUaEyKD6CeYhcnDNpCnp8
    g67NUsLbCTpvXd805C5mY1u6Qdi7eQjL3HbX7Mqahg16k/aEYlVGrG3/S34fQfKahriN
    WaWka14f7WSTRPTAg/aE9vo90IJM9fzEU0N6ZaVp8fXakSdYr3MQn6Yh6DVQRyHyb4v3
    HsnPLK/1HSXCgBJmRvICbIqPeJ/S3qbhfyewIVHS4c5mejZrhdxPz5RRc+DLoDT0N55C
    D0ew2KVrky2KAqHmXtvVlxvh8ohAZl5eBGXiZDDvhz7hNav4m/ZvoNRZibMfGE0pmTGQ
    QHsA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738559;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
    b=fGYWu8agc4TI+Ni9jcwG6HdHa7cfmHSmFmM/cEnI30UmAHQKUcVPbz2ls1BjGnV4ss
    /LUJZyDqwgmfZzIjpW9bVhHihnAEF36pEKW+C2g/HpAImlUPKJ/+xuJx+kFHnYs6JGhl
    4KplQxQ+tRrK5eA+9ZJVw8PkFoiP+oRisMiQQ9bBN7iV1jh0dP6TlqrDSUTQQULB7u41
    xHqT3NM1CO51BPKYdnB2Xx8ibyMGj7IlRGqjZOjrRI14Z/b4pA5x5di+q90EkWqq7UkQ
    LDiu9rTbjeLmfEaVZmlYXhalsyiO3dXZseOI+2lAAX2l1+ggkj4M7j8JWzUbHx3PT03R
    riKw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796738559;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
    b=8IFqXgJpgxmgPhbClzwp4+cL6GGYy+Rz/MY5oiz7emnynEClWFmTvv/FBA7nTCX2iE
    Nuf+JTjy1ZT940odtRDg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8E2c3O9
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 15:02:38 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH] drm/ingenic: Initialize connector polling helpers
Date: Tue,  8 Dec 2026 15:02:37 +0100
Message-ID: <f3c6133246f6889bb186dec980ff8497d4c79f41.1796738557.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset="us-ascii"

The DW HDMI bridge reports hotplug changes through the DRM HPD
helper. Without polling helper initialization, the helper returns
without updating connector status.

Initialize the polling infrastructure before registering the DRM
device and clean it up on registration failure and unbind. This
also enables polling for connectors that explicitly request it.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index b222e7f50e429..2f82c2f45e8fe 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1427,16 +1427,20 @@ static int ingenic_drm_bind(struct device *dev, bool has_components)
 	if (ret)
 		goto err_clk_notifier_unregister;
 
+	drm_kms_helper_poll_init(drm);
+
 	ret = drm_dev_register(drm, 0);
 	if (ret) {
 		dev_err(dev, "Failed to register DRM driver\n");
-		goto err_clk_notifier_unregister;
+		goto err_poll_fini;
 	}
 
 	drm_client_setup(drm, NULL);
 
 	return 0;
 
+err_poll_fini:
+	drm_kms_helper_poll_fini(drm);
 err_clk_notifier_unregister:
 	clk_notifier_unregister(parent_clk, &priv->clock_nb);
 err_devclk_disable:
@@ -1459,6 +1463,7 @@ static void ingenic_drm_unbind(struct device *dev)
 	struct ingenic_drm *priv = dev_get_drvdata(dev);
 	struct clk *parent_clk = clk_get_parent(priv->pix_clk);
 
+	drm_kms_helper_poll_fini(&priv->drm);
 	drm_dev_unregister(&priv->drm);
 	drm_atomic_helper_shutdown(&priv->drm);
 
-- 
2.56.0

