Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822190;
	b=LaQV2R8ZTWSZoARNgI8UkQt7/A5mgaDJBUDswU1EIB7YSJmvhRfigExrqH1U27SWjT4k
	 dy1Z2iKOOxWkEfmDx6uTM+8INrYzgeshRIc7O6jUf8dHe1DkelRFXa512QSL8Fo09X74l
	 6Dx8nNarhy2NajKCl9kyZVPW0J/8L6hi7MzkScwEQmuizm34w+Hn4eAlrSMQIjojFL4Q4
	 7ZqlG5Hssdw8agvNhJfw4p692qEPvV8f0blA7EhnUpl7akQg1/w/GepOKryRP2ADHe8qL
	 1Im/z26rUvaZEwySPBTp9MC8lY2ZvwPUKkxUH2u3ggaQWzk02+t5GlWOX3gsLUVkb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822190;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+qR1nIFUie9wD+nOlJ1BQos9wj9iUaRCy3AP82e8q8=;
	b=GHg6xOWjTBPQ+JxlBPbi5ceadTYzXfbBpth/4nF64emX/23tlDxE0YNAS1T6vWG9ATT9
	 wSYpH1bimW4V7H62yyi3rnh8SuL9upz7YIkJHv5ru8yoHyUGOcnuAhhU+Li0IEc0pmQ7p
	 ieEyw+FyoNEYCwsSjPFOexNr6QCoCm3aJFzXbrWire4OztU748UIuEuEFi/d+kMRq5e8W
	 4xa3We7CN49T3Au0Pplp1CrFp28snixhiVCeaGfmbSe666Zu9D4jOYuA3b7TQSSRUM63z
	 MnqsqpSnJvGt94/tOi1/xRGd/RNjXYFShl5fuBj7HMh7hDa0ZWAmTf3LN9EA2m9mr7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=0POKCyX6;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F32C606A31F;
	Fri,  1 Jan 2027 16:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F32C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=0POKCyX6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798822181; bh=nLfhcyKxJsZn9akXmxScFliJrOZCQ0v77+6vtyFtKuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=0POKCyX6vC3s0XoKsgaEnNprz0iN5FXfKcSd48gpEtel/3LJEYB7ri/xEl/6aWIZM
	 hNsHGMno+7Tnz5MwEHMMkm4TIk3oYeOEz4q5owDv3SQJZleJqXJAkt5Jdh6qJsV6To
	 58LXxTSVWhRaab4nIAYbZkHx9BzrJue06dxB9JGZ56DFl2F7jVMn3KJeKW50nxQ1S4
	 rQ3sQVjXIoJgPAeIev++s5UD54PvWS5sVpAW6I9nqv1KorPQfovOnMcvZyO1xDaXX1
	 oWYre1sLjAC/D8c3Q1eUdWuXLKK7cCjLRxTpn9uxH+JXvI6on75XiMMnRFSl3D+EdJ
	 r4pIh60wA1HcQ==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 7A220120183; Fri, 01 Jan 2027 17:49:41 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id DD078500218; Fri, 01 Jan 2027 17:49:38 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/1] MIPS: Octeon: fix core number mask of CN68XX CIU registers
Date: Fri,  1 Jan 2027 17:49:38 +0100
Message-ID: <20270101164938.2354283-2-f@zz.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101164938.2354283-1-f@zz.de>
References: <20270101164938.2354283-1-f@zz.de>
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

CN68XX has up to 32 cores, but CVMX_CIU_MBOX_SETX(),
CVMX_CIU_MBOX_CLRX(), CVMX_CIU_PP_POKEX() and CVMX_CIU_WDOGX() mask the
core number with 0x0f. Cores 16 and up alias cores 0 to 15.

IPIs for those cores go to the wrong core, and cross-CPU calls never
complete:

  watchdog: BUG: soft lockup - CPU#7 stuck for 22s! [systemd-tmpfile:348]
  epc : smp_call_function_many_cond+0x2f4/0x5a8
  ra  : flush_tlb_page+0x78/0x190

On a CN6870 with 24 cores, numbered up to 25, systemd does not get
through boot. Use 0x1f on CN68XX.

Fixes: cfe1824411ad ("MIPS: Octeon: Simplify CIU register functions.")
Signed-off-by: Florian Lohoff <f@zz.de>
---
 arch/mips/include/asm/octeon/cvmx-ciu-defs.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/mips/include/asm/octeon/cvmx-ciu-defs.h b/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
index 1d18be8cdddc..049ab1510926 100644
--- a/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
+++ b/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
@@ -45,7 +45,7 @@
 static inline uint64_t CVMX_CIU_MBOX_CLRX(unsigned int coreid)
 {
 	if (cvmx_get_octeon_family() == (OCTEON_CN68XX & OCTEON_FAMILY_MASK))
-		return CVMX_CIU_ADDR(0x100100600, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100600, coreid, 0x1F, 8);
 	else
 		return CVMX_CIU_ADDR(0x000000680, coreid, 0x0F, 8);
 }
@@ -53,7 +53,7 @@ static inline uint64_t CVMX_CIU_MBOX_CLRX(unsigned int coreid)
 static inline uint64_t CVMX_CIU_MBOX_SETX(unsigned int coreid)
 {
 	if (cvmx_get_octeon_family() == (OCTEON_CN68XX & OCTEON_FAMILY_MASK))
-		return CVMX_CIU_ADDR(0x100100400, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100400, coreid, 0x1F, 8);
 	else
 		return CVMX_CIU_ADDR(0x000000600, coreid, 0x0F, 8);
 }
@@ -62,7 +62,7 @@ static inline uint64_t CVMX_CIU_PP_POKEX(unsigned int coreid)
 {
 	switch (cvmx_get_octeon_family()) {
 	case OCTEON_CN68XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x100100200, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100200, coreid, 0x1F, 8);
 	case OCTEON_CNF75XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN73XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN78XX & OCTEON_FAMILY_MASK:
@@ -77,7 +77,7 @@ static inline uint64_t CVMX_CIU_WDOGX(unsigned int coreid)
 {
 	switch (cvmx_get_octeon_family()) {
 	case OCTEON_CN68XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x100100000, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100000, coreid, 0x1F, 8);
 	case OCTEON_CNF75XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN73XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN78XX & OCTEON_FAMILY_MASK:
-- 
2.47.3

