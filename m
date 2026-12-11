Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020903;
	b=O2AfJm4qvsRXk60qNl6u+c78NIWpOOVg9+0oTf+3KNOS9M0r3T2MZPktQjLdT0UnLj48
	 U0I2TW7PXJ5kfH2OgI99azri2hmdp5NGGvV/QYuzh2w+8ygBSrjyjEnZCuKhkMHL6vdFG
	 z+pe7u3CldQpEBnT+Hc4PvHDq8quoViTY6ert5ESaY9uRUpVHRVlsyxTnuSmRrOeujTUY
	 j8WYdoxUDF4Bl5le8BtZ8s+CHa6jqwHrBRv12JvhoZDof3YQfRObVs4HZXv4gRZY2XQo0
	 8iDxx4FRSKvtYubUKLPKEs3J9JBgYLO1bgQTg/hWpaROES6+FpVTdSb28lLf27tv0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t6jlLr4GAerzSBqZc1ZtJCw75/HDiEDF79UXtjOpsc4=;
	b=UmmF5sPlWnwOIq7dqemh/Fo//lPJdlFMsw3vI4/cboXwTFh5KLCYuFBvePC5zrturvOC
	 XiimLoNUVIownxBu1T0MVs0YDnYEc+TDiRfKuP3zVmCVQLbD5zrCnQxBJx3ILB15JPlWk
	 aRsqPcxGVS1Hib/psUZUKTY6Ap/3+iR8f5mdQqvfHoHYB5iJZaUd6CbpEekqW1ybsfnlX
	 59xLAuOoYEoZlKDiAsh5AKszN3/GEqke80z+tEPzJlFUVgTLbblsSagybPX2TMsS8Gx+6
	 KuAW2cdsalMjtQrGqKuQLBavDb4X2hpZrL3mKQSbcwpII38ULmfL0LknbEHc0wYm9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8s3prx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17C8606A31A;
	Fri, 11 Dec 2026 20:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8s3prx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698D11F01564;
	Fri, 11 Dec 2026 20:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020903;
	bh=t6jlLr4GAerzSBqZc1ZtJCw75/HDiEDF79UXtjOpsc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n8s3prx0/DpLWrKyM/QYl34wnpdM0sTy2Ckfo/iLco4W/WixVpvhEr20IUewFnnF4
	 4sc+fSUc40Gli1d5b1CwcQxqg7CP4v76EDzxleDKnKQ1RPamUiWTfBqR586a226gek
	 wSjKGpm6V77JGw9bZ0TTc1Q+RsvFVdM7gUQEmOFwt/+n2YkLwVzwMb2WxwAByaPSSb
	 hp8/jve+ngBV03cv6zh/AxzhAjVMx/lgqxmptqaINRlvcZsTXIlNVJ5PYk1OVLyfAp
	 6xfBPOJSRJIuErS8UQUR8DvUwCTw9Km4zPmSRlBV3rRda4HrfZ1aNaNpvspWOBv9b+
	 jLenMtpL1bxqQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] MIPS: SGI-IP27: find the xbow board by midplane class
Date: Fri, 11 Dec 2026 21:28:19 +0100
Message-ID: <20261211202819.6310-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axwSV8RZ_QdsOyhJ@alpha.franken.de>
References: <axwSV8RZ_QdsOyhJ@alpha.franken.de>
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

An IP35-family chassis records its crossbar board as
KLTYPE_PBRICK_XBOW rather than the KLTYPE_MIDPLANE8 of an Origin
200/2000 midplane, so xbow_probe() found no board record and never set
up the crossbar. Both types are in KLCLASS_MIDPLANE; look the board up
by class.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
Changes in v4:
- Use find_lboard_class(..., KLCLASS_MIDPLANE) as suggested by Thomas,
  drop the fallback and the warning, and retitle the patch to match.

v3: https://lore.kernel.org/r/aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org
v2: https://lore.kernel.org/r/052c08ad27b1b882b27b3ced51f56194ed670637.1791890466.git.kaloz@kernel.org
v1: https://lore.kernel.org/r/ffd72498aac1c0da37e569952ccfb219880d0860.1790857966.git.kaloz@kernel.org

 arch/mips/sgi-ip27/ip27-xtalk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index c215bc7363c3..7d7809c61d07 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -197,7 +197,8 @@ static int xbow_probe(nasid_t nasid)
 	 * found xbow, so may have multiple bridges
 	 * need to probe xbow
 	 */
-	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
+	brd = find_lboard_class((lboard_t *)KL_CONFIG_INFO(nasid),
+				KLCLASS_MIDPLANE);
 	if (!brd)
 		return -ENODEV;
 

base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
-- 
2.47.3

