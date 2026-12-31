Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739335;
	b=pZj1PcHZ1zAKvRA+x2VUPcMN27I94JdenxQWxpjQAfJneoNGPo7gpAIwoGQTmtBPv5p9
	 LeBghe0m4UHUGPNeL3c/tRT3yoBTzTBWqy/Ok3kxkCE/6IO73KjwuGEx/bE/5vqhrihEo
	 whBnGasaOIl/Z3Ay3sh356D86G6ysY9ZjaXXXUtldfUml0ZsJNXP58mL7g+K5uIbxvRgb
	 Ry6j+BFVZYNpNNxM+fFudUmy8s80HEql4eJNk5tBVUAGdaiyo7W/MGeGMwYnFuTqTltVQ
	 +5gmSOBGkBnNRb59mophycey7yHdTl86y8nurNCs/1Os8AVho8E5js8OcbKUP9Wjtsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4U8GV6mrT2X9XzvvjA/j4GPKMVI5ewkAVxy8tv/hSz0=;
	b=nr+LKT6AxqVlGp00sPWIDkqnD14fl8HZN2MahXXdvFYrDIN1AfqS7QtI76KmEPGvLjlQ
	 9U8R6AK0gCa5QplDS71WZoe8nVcsNR4/cYoWHak6EeMs+L48mfxpW55PNFgaewqAMpv9X
	 T2qGkiYi+kRoM03JHyuornybg1+Px++UWzYww+NI8J42v/+4CCzUFkPxY2LIJxQYC/Ne7
	 nSvBhCfotIunnMH3dabNW3aVGuGEkcy3PTCAwLA5mzbsYawcWJEZZCxxP8vJJkw974toE
	 HsSIOt3Qv3Ubxmurg8433zuink8ualLkDab/iaQ4hP8E5Csdb/ryzDBCmbnVDqoowlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzw0gNaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA57606A686;
	Thu, 31 Dec 2026 17:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzw0gNaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C8C1F000CA;
	Thu, 31 Dec 2026 17:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739335;
	bh=4U8GV6mrT2X9XzvvjA/j4GPKMVI5ewkAVxy8tv/hSz0=;
	h=From:To:Cc:Subject:Date;
	b=mzw0gNaq5qv8tX2waGWI/wxEkLl4RDeDx0VsZxmcEJ4h//YIsSFX0bVW88FGpOTEr
	 APA0DrI+5c359guOOAKrn8lB1b+W6v+QrG2VhkSKxglrdKmJ86cE9+gpghMldQE/gq
	 SsDRMlmyVKpztM5je9H+cRMjEG297UaoSCju/7pzykE9wykZEYAPJJofgtA0jUwN0S
	 PrYd4gIm8RtvKyZj3Mxagy0OJnP+Mv8nZ2W+kRldlqk90B7nyuUPLAvz/8Ff2FN57v
	 1De8IS5BqxGb7axpSgdrXlF3zi0kP9vD2x1NYLX5NgS8ptVd4cHfSNWLnd7DT3Foa8
	 v145zGQd6vmng==
From: Imre Kaloz <kaloz@kernel.org>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Subject: [PATCH wireless-next] ssb: allow PCI hosts on MIPS with generic PCI drivers
Date: Thu, 31 Dec 2026 18:48:50 +0100
Message-ID: <20261231174850.6362-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Only hostmode, and the Gigabit core driver depending on it, needs struct
pci_controller, which requires PCI_DRIVERS_LEGACY. Move the dependency to
SSB_PCICORE_HOSTMODE, so the SSB PCI host drivers can be built with generic
PCI drivers again. ip27_defconfig asks for b43, b43legacy and b44, but lost
their PCI support when IP27 moved to generic PCI.

Fixes: 58eae1416b80 ("ssb: Disable PCI host for PCI_DRIVERS_GENERIC")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/ssb/Kconfig | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ssb/Kconfig b/drivers/ssb/Kconfig
index 1cf1a98952fa..b53114391b7a 100644
--- a/drivers/ssb/Kconfig
+++ b/drivers/ssb/Kconfig
@@ -32,7 +32,7 @@ config SSB_BLOCKIO
 
 config SSB_PCIHOST_POSSIBLE
 	bool
-	depends on SSB && (PCI = y || PCI = SSB) && (PCI_DRIVERS_LEGACY || !MIPS)
+	depends on SSB && (PCI = y || PCI = SSB)
 	default y
 
 config SSB_PCIHOST
@@ -112,6 +112,7 @@ config SSB_DRIVER_PCICORE
 config SSB_PCICORE_HOSTMODE
 	bool "Hostmode support for SSB PCI core"
 	depends on SSB_DRIVER_PCICORE && SSB_DRIVER_MIPS && SSB = y
+	depends on PCI_DRIVERS_LEGACY
 	help
 	  PCIcore hostmode operation (external PCI bus).
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

