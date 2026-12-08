Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711756;
	b=AW85XUV9WOXCOwmJ20uTSaawwBtzSZJw8GwX44fy/ZCFn91uud7NZliX/xEk6KEVv1Ft
	 N6ibs6mzg/POiVt8MNFk1sfPcXh+RJiGURWQWjqbG80LIaRTphIDsbhP9U8SuaRbrKyB3
	 lpQZAmVIOSFYkK6cX+IQsENVhb573bjeWMtcKafnXb7wZDopQIF2nhJBtXtzEtQFCpEWS
	 phggjspX3WE+jzGFfQLCt3aWEcAuisEIRpVMDN4Px9StMo+SoeVonSTURGWb/tWa0PIzq
	 hfhKmYhdzwWQb5llP4rq38CoAffQVft+IlWRZZJNj63TwFBFmiCTi89+QVrNJTej3/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711756;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iDzCZ4iy0jPT1Y5qfTpm0bKFp+iZHT1+ylHUD1BfIqs=;
	b=4IWVJZHCtMWD+Lhpp6Finft63W80DAthqfXNgtX7PdGOyjcnrBMw/hpVi1x4uk2PnwIo
	 YGEpaxV51ehMjjorCa/7GKXMO/YozvLNQNCCQl0YYt9OBzop3U4C7ql9LYpo71s0CK7jY
	 Fj3uSV/pq/WCW+OHglEy/WsoPIm6/Atb4I8EnKRN2h/6IQRfcjbOKqu8hwhHZ58zm4/uf
	 Upx1SsyeuT/BksuHZo8+n6BVkHWFnkuhY6Kk9i+/VVQW7+K/R328qsZ87lrsfqYA5Qux5
	 NcO1XSGYpylfM3vIkWiW8bu5wwo9l4zoDtMNlYV1Ab3LU0F7ybdwfKnnGxbG+NLqHsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyU7iiTo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ADF606A31D;
	Tue,  8 Dec 2026 06:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IyU7iiTo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711755;
	b=espEYaawuDMOyIaieB3SltiBi5fuGD/mAdlEJlaMwSxYLzrOKK5P2ruOQ03Tc0sJoUEt
	 asAsD4TXgUUVCoIEWRTG+UTYzIcPwzKG2ojheF47Knad+vNakkCEeJnPBR8k2UXWPpPD8
	 cjoRhg4it8r7pKpPLM6JU9leEmXUsfAGtmcwgAOeDgAm3+UWvw4HN25iV8ivw/seVuDlD
	 lRPGAAEXFHFGIeZP/96h9YG2FG55XrEaGxMSNvonDIDKOsFTmexMyldm+Ie9sPER5oo/A
	 nMC84CJrRICI4TSrzd+Ir1EUMdfdh7LdzIYZsBnrO+zq6WdiYak26Wamiy04q6yHA1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iDzCZ4iy0jPT1Y5qfTpm0bKFp+iZHT1+ylHUD1BfIqs=;
	b=ZoQj8u78yfaZQTiPdgF0VXerhTB4/zjoFBTxrL8HMwY5hh3sA9Vn7EUdAnMrM3ONoiK/
	 jqm9azpThJp8/YMeZTvNwwlv4wrZEv9bewTOFQcYlHNkgSrXfGJLLWjjCPjTWdjt2Sy9j
	 uSJkEgidD+PfitMzH+RhucB097NLInbPsq/4uiQlLri/lgEbvevfRCyXypTVpDHDsEjyU
	 nQu4P/umDf6WRud432vO0Y0fVqceSqFUQLGHLtiqMEIeOqlsosVAg4gUzjBS3E0+lpVRy
	 CLD+hy7Bh03asOAt1djj+0qgms6eEI8CziulAWJ7LBjDcRYRZYRKp6Y5cl4Vl7Avt6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 683DB1F00936;
	Tue,  8 Dec 2026 06:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711755;
	bh=iDzCZ4iy0jPT1Y5qfTpm0bKFp+iZHT1+ylHUD1BfIqs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IyU7iiTog5bUTxr0oco5q8FKqPSGSTd3km3lASiBmbzDgDMrGBBnt8XM85ATUepKd
	 DpRpRUKkw9loaj2AbUjiEHuyp1Hp5sU79V3xI06AS5Yzkqsy+Rn4bGxuVqUqdib+ej
	 KK8rbrYY3AQ1f7p4anVoHYSQ6AZFZK9zAMmhFvdpdZxpbSt5Hq6Ss+EEtghDtzoE3e
	 xgyr0aG1tPXPen9eruLNNQ2UkN792fhWMszUz2JkRITsLTYli75uaBlGTaBRIseNjM
	 JIMOJJ8wtLSdjYHPwsU8+J5aGpPZTSHwUvlmgEsP8O6fH9+OtbMB2SMdhsOM/yOSrK
	 CcYSf3V1dPPYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD51951187;
	Tue,  8 Dec 2026 06:35:54 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Date: Tue, 08 Dec 2026 01:35:41 -0500
Subject: [PATCH] MIPS: OCTEON: irq: Use %pOFn for the CIB node name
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
Message-Id: <20261208-octeon-irq-pofn-v1-1-ce1ef7ad6c20@purdue.edu>
X-B4-Tracking: v=1; b=H4sIADylF2sC/yXMTQ5AMBBA4avIrE3Slvi7ilhQg7FoaRGJuLti+
 S3eu8CTY/JQRRc4OtizNQEyjkBPrRkJuQ8GJVQmlSjQ6o2sQXYrLnYwmCupqczTIhElhGpxNPD
 5Hevmt9+7mfT2buC+H3J8qAVzAAAA
X-Change-ID: 20261208-octeon-irq-pofn-721ce9748309
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711754; l=1215;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=xrXy/zWzjFFQ98EytxZd7l/sq9Ahl2RTo4YLGgOKUYk=;
 b=oYb70WsheWMJZeB/heW24MU8DChPLaqgJkxlPGjhdyBOZYHs0ZocOQn/aO1OfO/mGNJG7C1Re
 5Dd0ScIrD4iC14G1xrti5bYDjuM/yfkZVpeBjRT6j2jpYcFX+Z4y2oV
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu
Content-Transfer-Encoding: 7bit

From: Mingjie Shen <shen497@purdue.edu>

Commit 9475e90f024a ("MIPS: Convert to using %pOFn instead of
device_node.name") converted the messages in this file that print a
node name to %pOFn, but missed the one in octeon_irq_cib_map(), which
still prints irq_domain_get_of_node(d)->name with %s. Convert it too.

Signed-off-by: Mingjie Shen <shen497@purdue.edu>
---
 arch/mips/cavium-octeon/octeon-irq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/cavium-octeon/octeon-irq.c b/arch/mips/cavium-octeon/octeon-irq.c
index 900cda918a9a..edd2277d6f25 100644
--- a/arch/mips/cavium-octeon/octeon-irq.c
+++ b/arch/mips/cavium-octeon/octeon-irq.c
@@ -2218,8 +2218,8 @@ static int octeon_irq_cib_map(struct irq_domain *d,
 	struct octeon_irq_cib_chip_data *cd;
 
 	if (hw >= host_data->max_bits) {
-		pr_err("ERROR: %s mapping %u is too big!\n",
-		       irq_domain_get_of_node(d)->name, (unsigned)hw);
+		pr_err("ERROR: %pOFn mapping %u is too big!\n",
+		       irq_domain_get_of_node(d), (unsigned)hw);
 		return -EINVAL;
 	}
 

---
base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
change-id: 20261208-octeon-irq-pofn-721ce9748309

Best regards,
--  
Mingjie Shen <shen497@purdue.edu>


