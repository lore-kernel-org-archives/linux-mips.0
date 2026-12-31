Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750567;
	b=K/OvO/2rn8tF/K7R9//eA7C07PG/cBE2gsfWAKbMidtxnY2juy82Wnl5yHnyQMwc1Foo
	 kA4dCOqyEVlhIfjupDlKSwjRkvIRtxDxr3WvjQeFBqe2sIUnmfJsza3eAcyueM3qR5r3i
	 VKcoZGTUvbGek0EYn8aeyYUDDwxA1RzbqbtsqtUrIhNsTz6o8zEz5d2nsH0cP/3NLxSrz
	 hhAovgfKWfVd9Pziewsy4j/Y412qrygBeGXv/y1SjTjE49xa85UQBmkYA1X0SXOy2K/ht
	 zwb9+nHwBDhVajaRVSCC1dRuxXgrcmqPJ/n2UFxXJLVi2i2CYdk+U1RVtNPBJCvebbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
	b=jI7P6Nb1A0n/yMKg5Ub8bVwRu6aUWU54L5/ZcU8yNyZrq3Wy7kDFphttm5bzAIfpG3kE
	 D+9aNjaYBVTY8n2cQfI7H50EMR8sfjqbHAVyq4WSkzJOGmLfZizPF0p7XqJXGh+XE8xdr
	 vzphen0jox9E4guDKDuKdTalnxDOEsfjmsHgXFQiGOHTxTPkVlDzOCrwLwODCcGfGCFBx
	 vVvomLPVXjWYkVm9XzutAarp/SDmUt2KQ5p+Sk7C93LJlzdGNGEzfkJbWfs2kxVLungwO
	 FpLQm2Q46J69Y7m8TPW0gDiNkWD2NIxxr+ImyJncXAyGy+gF1Z0UpSd8j7RUkszRCBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ut383T/c";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CDA606A691
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CDA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut383T/c
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1c00498b978so4860785c88.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750566; x=1799355366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=ut383T/chPzInNkxwh0RD5IrhoROPkdytQ1XzoeeA7adiZ3Ud7eSABqFSXnG02PWOg
         VZ0VW5NrDe+xN8PRjWgBlYY9FYs7m3eeM5zuZS7XizStty9LmauA1LtaQyXLe8vhBErz
         RAgSHMdQnyAwc1fq5zsRUJybK3xQBQ8hJUOOlKYiqA0tUKrv63IKIfyDyHox04lTY4YK
         cqELRJmo4zMrseNBV1CeA620u78l87S1hmAhoTR/uTpv0CryGe2/8gnvlNI6fKFqrtjR
         5QR8Rq05u1Sz+4UTNau0rdZ19okh7qX56Pq6iJ/vxfO4fvOwrwx0BqMLqomKqPh3F25C
         YO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750566; x=1799355366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=oANcYpD2evr/wpBgftVvZEn1DVi+tkxOrHWgxlXHhLW83TIfNqHHjF9J0zOIhwdn/V
         NC98zqlO7q4xkZtzb6CGbTnM+uQ9AYRupkfkenIXQzebdpxrhxyeC6YyzbPcNeLHGRQv
         DJdi+MuwM4CTvPcrtICrsk/lGkctjmbSqj3PxfQkFlYp5I2wonpA7lgw36Ct5PK4aOtX
         oUCi4MyJ8CsF8EcUXcyGdUE9OZHQeP0/DacY8DpsMb56AP8XdqrR8VpK1HQgJOtqCnEt
         +F9HH9O6rLb8qZdYPzrBsJe9ZvcUKWsmAv0sBUeLYgKe5yCzw3uHlBuKom1KqIaf8fq+
         mxHQ==
X-Forwarded-Encrypted: i=1; AL+hErEwnuQuYUS2OO89NXdi0FOyC+SaqeaFioclVqTyCF0QbjubTjjwn20qSgaE8UScGXpTBvowKp7L0Inv@vger.kernel.org
X-Gm-Message-State: AB4q+uFPzaY6Fy+9HCvm76uva8jIUQYjmgouhc89q1On4ezYlHPOWI+K
	5RTTBHuO/0PMKP334jKmtnkmcSFWWovXfBfrMcG+/lx2ZXcDY1KuEwSE
X-Gm-Gg: AZFdTZc3zhBh9g+uvzTApOU5+mQb6WhlAKNqnYJ6qZinrH54Hk7E+TizpBzIKA86OWS
	TaK2YTefgDS/vWlM5Iad860aHgy5n1ZaYdcHHFX7Cs5PHTdqERBPj9jt6uQOEBd84HxRCw6e21O
	68CgNEMI7kvbkU1qMdH0wZIIH9SYzDfvlBELaMNhBQYrlCVbDYVuX7DBiR3PvTSwI6X3FhkohzZ
	7ZdMJstBqOwDpYaADRQp/Xi6Xfee94ibbIpLhb4VYmglRyDLWjBSCKGkfyDHUIJVjDr4tvecxGj
	hgL8oe7Loye6BGX8N7F9JnbFbmrxBvBzRCxpr8SSqe+M9VnhGUx0aS054JTDablHuh6fVBtd89b
	NWP2yGrnc6mw6D6J476RwBtb+lwjdvFLiMI4F4MZCg6yiUyMlbnAig4Re4v0OejkCIwG/CeukNS
	LKuvAJXU3NJiAK0j5m4ddAlsLcwYHGEuQy0Asu96M1tvPJkGE7794408UWFmCa1dSnYVH4cQDAh
	bwdhjeo1nBKx4BHGvBycJsCUXlkERcej8eA5KoeOL1Q4plhaK0MXnUrOO8vLyyg5PZR1GxSc/HW
	PgTBrDHuVmBGAbVuZNP2M33FF37S5g==
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr32987529eec.14.1798750565847;
        Thu, 31 Dec 2026 12:56:05 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 12/15] net: phy: preserve the link state on a failed status read
Date: Thu, 31 Dec 2026 12:55:16 -0800
Message-ID: <20261231205519.1376908-13-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

A PHY driver can update phydev->link before it has finished reading
the link parameters. For example, genphy_update_link() can clear it
before genphy_read_status_fixed() fails to read BMCR. The state
machine then enters PHY_ERROR without reporting the link change.

Both PHY_ERROR and PHY_HALTED test phydev->link to decide whether
to notify the MAC before suspending the PHY. If a failed read has
already cleared the bit, the carrier stays up and a MAC such as the
Au1000 can lose its MII clocks with RX and TX still enabled.

Save the link bit across phy_read_status() and restore it on error.
This lets the existing error or stop path report the transition
once, even when phy_stop() runs before the error worker. It also
avoids a spurious down event after a failed read on a down link.

Sashiko AI review identified this sequence. A host test with simulated
MDIO timeouts on MII_LPA and MII_BMCR reproduced the missing callback
and verified the fix. OpenAI Codex assisted with the change and test.

Fixes: 74a992b3598a ("net: phy: add phy_check_link_status")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/phy.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index ae5cb367badd..86e778548b76 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1005,6 +1005,7 @@ EXPORT_SYMBOL(phy_config_aneg);
  */
 static int phy_check_link_status(struct phy_device *phydev)
 {
+	bool old_link = phydev->link;
 	int err;
 
 	lockdep_assert_held(&phydev->lock);
@@ -1016,8 +1017,13 @@ static int phy_check_link_status(struct phy_device *phydev)
 		return 0;
 
 	err = phy_read_status(phydev);
-	if (err)
+	if (err) {
+		/* A partial read must not hide a pending link-down event
+		 * from PHY_ERROR or PHY_HALTED.
+		 */
+		phydev->link = old_link;
 		return err;
+	}
 
 	if (phydev->link && phydev->state != PHY_RUNNING) {
 		phy_check_downshift(phydev);
-- 
2.53.0

