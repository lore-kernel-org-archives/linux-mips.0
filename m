Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546721;
	b=r0dsZuLXHuYDIgclAxWJ4AAwZXYp8RjK/eDBgmIj3jJ26XcNrlBpTWMcuD6uJVX9lfYh
	 TEYEKacuAciZOQrjA9ktU+5y5zQObteLIOo0WVX73kDknDJrlIw01dxxh4U1lr1ezMddM
	 cfHTGZmrCdCI7wyYA2fJAgHB9Rcsi0thvjNAVN+SHMeyO3A0NU8mw2N4Ffmp6axhYUldG
	 +/57EGanm94QyL+rBI1Q/ylCYWLz15OCL6hEmvkamZgxlShbGk2i8mVtEbZSmp6uPa+pl
	 DgiiT3KMYCj4UZlQKbetYCOUlgX09VJpJVtts6dY0S5DxTsebF6MTYwiATxCRfmmQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546721;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=srtGyKpP45BGOzLqkjks+GqOvrWMDLPwGYtQNyXyblA=;
	b=5D7qIg3FsLUa7JKXlPi5N4O2Nm90vIMoDjl518IHumR8Y1XWYdRrVnfyvywvqKTUYc+I
	 ovliAqfvxRD1mEhQQfFzv3GwpFBdmvu0BQOvloCKUctz+gv3iwtYskq0UeJ1rs4cII+Jh
	 sLB2jETBoTyf5Z4yyRcdzokUzfOb0NWB9c19WPn1jPmzGK5SYst9eoo+sXMV2WLtOnKdH
	 jg3rnl/q6LH7uNKUAf57YlspVVVwPoe21RCam5GmglV1YGvn2AEiI02BlGOAaO2ZfjQB5
	 ij3JP8RlhFZSNp9/eVj4GaADSzjZI1lzHteWHE0UG1FLfAx2wz7FRpv4zssk62FS6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=DYqnBZEa;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF801606A682;
	Tue, 29 Dec 2026 12:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF801606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=DYqnBZEa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798546713; bh=7OpR/BsSJ0Pb3eK16CRlDUt9yccUQcv+TXjHTEY+Gq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DYqnBZEavmtakAd5gZ6kZCAZAPA/ppUgjbMCZNyU8p0KghdYXMx1gn0P4Z4Aa7OsE
	 +0WMnJ/0IVC9OiXykRM633BpRUN3s7FZsvBMBUlGvGEu/2cEGFQnKhFHvdmBf600kH
	 jWVnZSTm7KWbkKj8sHaKXawcQ/3akM0ACDVn1hShenSYfFLoivjbJPncVubGpu16Pg
	 03Ag66eXLJJe+5ShkfpHVvvJW/1aqYd1U6fFDlQERwQ0zbGjaA3iYS9EM+FmF1qCoZ
	 F7TelhfvuKvT45QRDnozKdkiT6R32EtwtRaNXheIFBhvIJGtgaE+uS6j0NMDJyOseH
	 83wmU9+t07caw==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id 11458120172; Tue, 29 Dec 2026 13:18:33 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 28308500089; Tue, 29 Dec 2026 13:18:30 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Lohoff <f@zz.de>
Subject: [PATCH 1/3] MIPS: octeon: skip PCIe setup on CN73xx, CN78xx and CNF75xx
Date: Tue, 29 Dec 2026 13:18:28 +0100
Message-ID: <20261229121830.542208-2-f@zz.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229121830.542208-1-f@zz.de>
References: <20261229121830.542208-1-f@zz.de>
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

There is no root complex support for these chips. The Octeon II path
reads MIO_RST_CTL, which does not exist on them, and panics in
cvmx_pcie_rc_initialize().

Signed-off-by: Florian Lohoff <f@zz.de>
---
 arch/mips/pci/pcie-octeon.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/mips/pci/pcie-octeon.c b/arch/mips/pci/pcie-octeon.c
index 9d4aef1cd629..8fd4a924ef6d 100644
--- a/arch/mips/pci/pcie-octeon.c
+++ b/arch/mips/pci/pcie-octeon.c
@@ -1883,6 +1883,13 @@ static int __init octeon_pcie_setup(void)
 	if (pcie_disable)
 		return 0;
 
+	/* no root complex support; MIO_RST_CTL does not exist here */
+	if (OCTEON_IS_MODEL(OCTEON_CN73XX) || OCTEON_IS_MODEL(OCTEON_CN78XX) ||
+	    OCTEON_IS_MODEL(OCTEON_CNF75XX)) {
+		pr_notice("PCIe: not supported on this chip, skipping\n");
+		return 0;
+	}
+
 	/* Point pcibios_map_irq() to the PCIe version of it */
 	octeon_pcibios_map_irq = octeon_pcie_pcibios_map_irq;
 
-- 
2.47.3

