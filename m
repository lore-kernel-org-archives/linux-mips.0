Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643615;
	b=0aYwYyBOZzk6Mg2KbXl42Y/e58ffv8vka2A20n/OWY0/XxHAZdYwA65I2dyiQGRSF0la
	 be4YQ0r08WKwMMcPpSI6hgyIn//iqrz5aKIJm/KlwkygwifB/t5d7m4IUFFyLpIbNnApC
	 8lEEnt+Zld/OT55Ti0yZj5NNoc2uVxnxWypAuRxeseHumY19JH3Q0iQSiYAHoCVkobW9o
	 Resa9CZ3JflTKj2ipOnTHc8ZWZxzhpupCFk68bJEwGqE/rGIXqdHzINKX5IwVtPWC0Wpd
	 PbKDu9x9QV65yn6yyyvu/Hj/Blwx+3kR+QCxZ+c+IGhZg1f5rYLGRT4p67tff0xyNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kaHqoux+oAm1ZuWFoKwNF5t2HdJunJNE8xVooxA6Jnc=;
	b=T24/iWEr2ud98bM1I2nBOqBvcEDPhPOUKL56ySG7HNjrsrqjFsIPy30qkxVyxMi7rFYz
	 RqxqNkF1uYQnI7bXh0SejVKOFcoX80P9mZSMwwNSBsp4UDNe1fUbFmnET63oa0bag3g1j
	 vrXebAlYAq978Ui3izdkOgD228EW6OYNbx9HsQMRPSoVTe41aexiEocAbhe/P6mNb+iP/
	 g9cvp4HhR4BRVvEnEMtxsQMbh+JY+Apqwbr9eWudStYTiQWxD9kLCtJjyAmj3OkhYZIig
	 WyQWbL8aMyZtnKmThbbYsISqaXa/EhmKjR2RsJaMA8f1PiTBelppKEwvlZhIQaXAz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFZF+gwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD462606A6A3;
	Mon,  7 Dec 2026 11:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFZF+gwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE001F00936;
	Mon,  7 Dec 2026 11:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643615;
	bh=kaHqoux+oAm1ZuWFoKwNF5t2HdJunJNE8xVooxA6Jnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFZF+gwrxKyRHxFPZezBy/+WCsIhVkQOt0fHV+EGJmdY/lnDBRz2Jcngh842NEEIF
	 JsSEGlqBRcHrUPFAzy4+w9D5CV/zpaxfRdSuJgoloyN8rJuqKklAQd+G7pjyCLkRlF
	 4BSWAHYu/vBHnPcw+Q1GAssjdwO4Odh43j/57Zr/JDZyGzYeCeVYNYTkd3MO+zKzRn
	 c/e/3/yu26U+7SilRKVubhW/gYw+P8IxNx8JA1I57zWM3ZcP1l5+ISzoPBf4FKI9bO
	 L8eqgj11ZKpzd+fa3tgI0SyVflNmF58F6uSCumgdV73rOv+80SK4zvViuP/vQjRQAM
	 Funb0APw6jAzg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize KLTYPE_PBRICK_XBOW
Date: Mon,  7 Dec 2026 12:39:26 +0100
Message-ID: <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
xbow_probe() found no board record and never set up the crossbar. Fall
back to the brick type when the midplane lookup misses, and warn when
neither matches.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 5519eeb3f339..0d47e361d943 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
 	 * need to probe xbow
 	 */
 	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
-	if (!brd)
-		return -ENODEV;
+	if (!brd) {
+		/*
+		 * An IP35-family chassis records its crossbar as
+		 * KLTYPE_PBRICK_XBOW instead.
+		 */
+		brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid),
+				  KLTYPE_PBRICK_XBOW);
+		if (!brd) {
+			pr_warn("xtalk:n%d no midplane/xbow board found\n",
+				nasid);
+			return -ENODEV;
+		}
+	}
 
 	xbow_p = (klxbow_t *)find_component(brd, NULL, KLSTRUCT_XBOW);
 	if (!xbow_p)
-- 
2.47.3

