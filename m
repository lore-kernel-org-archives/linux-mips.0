Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033322;
	b=x9qSvGLSPwbrY9YSy1E+ICUJrG3ezoQ+K5qNsifUvOK7iEU4XzIRpWfnX54APJHeaGpl
	 Dq/8OJj3Z8f2+KL2pBhQUHUA7bjl5/cSGEx4ts7N/1ab6jgbqYJHVDKVstnHltg4gLDS/
	 /1zK5mt0JSpuVm/yG+l9P/wJqGHGLT1PylASR9Dk66GeJ70bVl/lgYg2+JJt7mHKVbHp5
	 KxlpT9Z+m1ith3rhOv9HbaE2nNV/Vcg9FfTNfWnMHww0ZZUx8Nw+fGSziBnKOnSgNVMIt
	 d20vEYsc6wbm+MEWAKc+G8puzDGV6DrcgY0q1G90N5QNgYbYAZvMZ/ajzNWVl+s1z8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/IgL8QC2Oz7P2K2t33INFYwSI3qLNzpVe14JBzRSFEc=;
	b=y4SV3QyphGq5Z2XPnOUnS8Ysyv0DXUVD84+4jndZsI7BqoNtWus7MrtXbQB/MPeZ45zG
	 idazdHGseG9N3dR2J2U7XZ4HrDOhLZaomWGLmSo1Qqttd8giDCeQ7qf/UShGWBuL7mbmq
	 Fts5bAylDDLLdtuhjGCdr06B0n/0MmUEK1sg7Kc8411p3RPG5P0UuwYYynN6bSdyzgk2w
	 w8xUBqrQG4Tb8vZflJ7omPviASAcx1ZSikLIexBniPLN8RbMGH/4uwD7gFMnZwfTFYnhY
	 pYP3KkGPq1scRlc0bLdyvXfSOAsSGrHOfQ0sY1Acrhash15bUthXD12tG19XOZ5/Udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJKwdxjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B713E606A31A;
	Wed, 23 Dec 2026 13:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJKwdxjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CA21F000D9;
	Wed, 23 Dec 2026 13:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033322;
	bh=/IgL8QC2Oz7P2K2t33INFYwSI3qLNzpVe14JBzRSFEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TJKwdxjH75g1QbDvoy5xV0Bd46+XvPxeafB+OUATRZ1y5yUVth3Eebox0vMIkITDs
	 EHbhDEwVL57IfPbRdf+EOuX35XWqHp5edRL8P9jK20hrHkw5nno2wLsj8x+5AFxk48
	 4Cyw0UzA9Bhw4kAQajGauPyOrAKQaqw5wWBrrlKDHDzsgCyTOl2zZx0N971MVrBy8N
	 QVM6jyD5qvQbADW+dUliZATQC6Q7D4URegvk3eaGEHVjWL2GRlHhlETGfwAC+3zXWT
	 6hilMr4eUwXSpcvpBx8nM6DnCQ1X9VlC70UPdoVP5H+QI+Ms8de37eREjlB53080Mq
	 rLb9T2vq0PJfA==
From: Imre Kaloz <kaloz@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev
Cc: linux-mips@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [PATCH 2/2] staging: octeon: set the port device-tree node on the net_device
Date: Wed, 23 Dec 2026 14:41:55 +0100
Message-ID: <20261223134155.26752-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223134155.26752-1-kaloz@kernel.org>
References: <20261223134155.26752-1-kaloz@kernel.org>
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

A DSA switch whose CPU port names an octeon port as its "ethernet"
conduit is matched against the net_device's device node, which the
driver never sets. The switch then defers probing forever. Set it to
the port's node.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/staging/octeon/ethernet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index daf032709286..49de6f4cd1aa 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -854,6 +854,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
 				free_netdev(dev);
 				continue;
 			}
+			/* A DSA switch finds its conduit by the port node */
+			dev->dev.of_node = priv->of_node;
 
 			INIT_DELAYED_WORK(&priv->port_periodic_work,
 					  cvm_oct_periodic_worker);
-- 
2.47.3

