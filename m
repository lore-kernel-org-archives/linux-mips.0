Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613963;
	b=qmGGUS91Pj7IS1daSd6EEbBeZDKbccSWI/baC2oG4l0+qMPOQPwcJcbRN6SR2/Mxh7LA
	 lD+gRYLR3/RFhES4hhcqM92+ZszroxRH+b2Oh+Nom/9DCsAagkL2s0Z4/xhx5IGvSFB3G
	 RpickubgV2OESI9kdXE747p9H3ZGaLNJE13yFHFFmSS0627MPgWAWu4ypX5QWQkmTxPtJ
	 Y65WeOBlu7h+EePKBW9txU7N+KVaTF1tGe2hvf4ZvwPM8+8vovrYlFILTMO/tpzWsHSRN
	 Gwu4mErqb8u0qcA+H0dul2Cj8fhulEcRTsN+70AY7y6XHLGsJsBUU8Xrd7jVlEy/pSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l3sQwA3XXqojEnhGeH/Rvu+WFOrr8gQWegC47XOL0QY=;
	b=WwDNJFyLc57QYCPzBdyvu7NYdd6ihNx7kAKW7gE2Ysszx5+h9sP5isXHyBy9B7DFOBEn
	 SY2KedqIV2LNTdLMRJg+0SRpQMws8vy29ux9C3B5IR6bBeLhueZ2K8Gph74dlZQ2+K7B9
	 9yNQZWTIi6hruZ9odvQDO3HvdKSca/pFKgZcFO3i5h5A8caU2/CwK0kfCRwImPfYn3OQl
	 3xlNFSvXJk9Jr8U7vANaoJAV3466hc82Nmvl/wBI9Ld+t/wKMjvIb31qNpgvxGg1BBlkf
	 s3Ah3YW4SE3KzTEcFQTI1mqM/QPCrO/7Tn681phYx7JwetIoRjjeQaVmU7nkij2gUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYHPVET;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5F8606A31D
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 03:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYHPVET
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1246750eec.0
        for <linux-mips@vger.kernel.org>; Sun, 06 Dec 2026 19:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613961; x=1797218761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l3sQwA3XXqojEnhGeH/Rvu+WFOrr8gQWegC47XOL0QY=;
        b=LaYHPVETnrvSh/lKH49rlKPVSDvG/Ga/b+q+JyDs7u30XgcVA6l6iEMy59d3zY/zti
         F4TYhyWQQE4OqHf+Gel8LU00OHMDdq3eNYI6F3Ii8vjfv0geVDznsEiljFk9IEBcgh7B
         jqdJPP6ibDOJdcypKc0ZVGOmbayTUQuFDAdtltXyJADi8rZcMbcQR0bSFRj0QXfxnT8Z
         e6aPbvso8enCSGJ51imIjBo2svVaVAaT3atrhPrEOqhRL1ndSE0Yle+vsoV6RoEXChK1
         IWkq8JddTDNIUtDHvfJMToEgUIn8N+43yy0nZl6lPPCJT0CWhyrbBR/6f7V9mwzxSeqK
         sDaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613961; x=1797218761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3sQwA3XXqojEnhGeH/Rvu+WFOrr8gQWegC47XOL0QY=;
        b=GcxBG14XwLPhcs0BTntwNK0xb/SLJoqJ2Za8JL+THde4p35zdSkGJZP/TH1bjqFInH
         vGDaRVOc5VLvsUXSHuqN2CsoDG/4RZftGPMHzQDByjU68+i/sq20v8I+eL4RBJBFfi3r
         A1sjAaNMsY6oNayPOzirooqCQURCh9wfW0pSVG8gT4KmLC0uXAqwcO2d8TTG9HHWa4F8
         To0MXhqedK0rJPfW+udAOvsBXZwohJ1/559ai0rB+tcPiO7PNP50lbcd5aoGbHBhm+b+
         zAu+5E4A9QR1nEcvAIckSUw5Yi3S4j1jIGT3noOl1R/wIAPVJgWraKjpYdbbk8MWgNXA
         /Qeg==
X-Forwarded-Encrypted: i=1; AL+hErFoaq8nOn/PtaZObUHnUggZ2+B8iq8SgpXI4JSQyGHuNWpTlUfqoFfo8ICSYIMqejvAMyJIWTSMnHxM@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Gkmi4ypiDcRUjGbrmWbo8kf0FFQSUhI12rtuqRyYj8rr3gOA
	0XepYblVFCjuiYgpTzk5Yen8u7Zpco7r2O9JF9+0cr2qm1Q5OWm3Hd1l
X-Gm-Gg: AZFdTZe4VICsf9XxKkBgWeLj2fjiZhlR3/28uzyT4UXF0XZGXqPoAk6/W+2JS4dJ0UP
	5/lzBICxqdPVHtpboeGQI38zcVq7Wl0iNPho54SOUvGZiYrkbCe34Jpr3wdf9FivE60fJfCVWzO
	wNWd8PnKVv+SDwjznIR6KANTnKjnpsPEPy1WZ3CpsdnKlBLxsE5KlJpKxQyjUkIEqcWAQUvDLxJ
	IJCh1+zHPoeExmzI4QAajFqpXrKmozdyGcYtzw53RVlg76AfTn6Ui+Riz6efD/FwVfVkFB2ek5k
	vTi7PuJydwjbbzWD3vpWDjsBcM/Ud5LsHAOwF5RNUivNPDJ3tgO/+1SAmaT++/6ZaBqnyxBnuMN
	8DtK/+CTdEVh9O295FasGhgHVsZWsHla7He4F3jRC7RK3XWTid4sEAYbFKY1Klk0XGxIuZXHLrD
	qAUgXy8Il2IiVpqFRigQYx3hG5mMgLJB2jKnGNad5dkMof+uWxdLEvrT3+Q387ejw5kno0JpSN4
	mkU7BMZ9Grw6IR39XFNLOxmdWGACK8izC8qGVq9hQoj7kgbgSAlH8f4E6pd9p6q1F54qhkgqbtW
	ClDhIxT5W/TzSuW3OjOvNgkaJcbBAQRikvNeVGTei8/7r+KOI8NpHUSwMjCTCHq6n66Q9x7LKjQ
	F/LGtCBBXMSEkjEebzUz4GN5qxKgwbF33k3RSzOl1CHC3/j/vy4jBNdu49VMlhsAL2kp2L5Lgvb
	+30By5ivXqMYsk1C/IqbU=
X-Received: by 2002:a05:7300:cf81:b0:361:167c:2364 with SMTP id 5a478bee46e88-387520ee216mr9970766eec.8.1796613961265;
        Sun, 06 Dec 2026 19:26:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm36821656eec.12.2026.12.06.19.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:00 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-mips@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: [PATCH] MIPS: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:25:38 -0800
Message-ID: <20261207032554.17287-1-enelsonmoore@gmail.com>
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

Several files in arch/mips contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few formatting issues
noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/mips/alchemy/common/platform.c         | 5 +----
 arch/mips/include/asm/txx9/smsc_fdc37m81x.h | 6 ++----
 arch/mips/include/asm/txx9/tx4938.h         | 7 +++----
 arch/mips/kernel/kgdb.c                     | 5 +----
 arch/mips/txx9/generic/irq_tx4938.c         | 9 +++------
 arch/mips/txx9/generic/smsc_fdc37m81x.c     | 7 +++----
 6 files changed, 13 insertions(+), 26 deletions(-)

diff --git a/arch/mips/alchemy/common/platform.c b/arch/mips/alchemy/common/platform.c
index 02bf02164752..97fd7389a0cd 100644
--- a/arch/mips/alchemy/common/platform.c
+++ b/arch/mips/alchemy/common/platform.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform device support for Au1x00 SoCs.
  *
@@ -5,10 +6,6 @@
  *
  * (C) Copyright Embedded Alley Solutions, Inc 2005
  * Author: Pantelis Antoniou <pantelis@embeddedalley.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
diff --git a/arch/mips/include/asm/txx9/smsc_fdc37m81x.h b/arch/mips/include/asm/txx9/smsc_fdc37m81x.h
index 926d08f18463..64b1638d8a37 100644
--- a/arch/mips/include/asm/txx9/smsc_fdc37m81x.h
+++ b/arch/mips/include/asm/txx9/smsc_fdc37m81x.h
@@ -1,12 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Interface for smsc fdc48m81x Super IO chip
  *
  * Author: MontaVista Software, Inc. source@mvista.com
  *
- * 2001-2003 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2001-2003 (c) MontaVista Software, Inc.
  *
  * Copyright (C) 2004 MontaVista Software Inc.
  * Manish Lachwani, mlachwani@mvista.com
diff --git a/arch/mips/include/asm/txx9/tx4938.h b/arch/mips/include/asm/txx9/tx4938.h
index 765f7d6a44d3..0d773d8a92c4 100644
--- a/arch/mips/include/asm/txx9/tx4938.h
+++ b/arch/mips/include/asm/txx9/tx4938.h
@@ -1,14 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Definitions for TX4937/TX4938
  * Copyright (C) 2000-2001 Toshiba Corporation
  *
- * 2003-2005 (c) MontaVista Software, Inc. This file is licensed under the
- * terms of the GNU General Public License version 2. This program is
- * licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2003-2005 (c) MontaVista Software, Inc.
  *
  * Support for TX4938 in 2.6 - Manish Lachwani (mlachwani@mvista.com)
  */
+
 #ifndef __ASM_TXX9_TX4938_H
 #define __ASM_TXX9_TX4938_H
 
diff --git a/arch/mips/kernel/kgdb.c b/arch/mips/kernel/kgdb.c
index 09a2d7bb9eef..0ce16eb8df9e 100644
--- a/arch/mips/kernel/kgdb.c
+++ b/arch/mips/kernel/kgdb.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  *  Originally written by Glenn Engel, Lake Stevens Instrument Division
  *
@@ -16,10 +17,6 @@
  *
  *  Copyright (C) 2007-2008 Wind River Systems, Inc.
  *  Author/Maintainer: Jason Wessel, jason.wessel@windriver.com
- *
- *  This file is licensed under the terms of the GNU General Public License
- *  version 2. This program is licensed "as is" without any warranty of any
- *  kind, whether express or implied.
  */
 
 #include <linux/ptrace.h>		/* for linux pt_regs struct */
diff --git a/arch/mips/txx9/generic/irq_tx4938.c b/arch/mips/txx9/generic/irq_tx4938.c
index aace85653329..d2be6ca1d23c 100644
--- a/arch/mips/txx9/generic/irq_tx4938.c
+++ b/arch/mips/txx9/generic/irq_tx4938.c
@@ -1,16 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * linux/arch/mips/tx4938/common/irq.c
- *
  * Common tx4938 irq handler
  * Copyright (C) 2000-2001 Toshiba Corporation
  *
- * 2003-2005 (c) MontaVista Software, Inc. This file is licensed under the
- * terms of the GNU General Public License version 2. This program is
- * licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2003-2005 (c) MontaVista Software, Inc.
  *
  * Support for TX4938 in 2.6 - Manish Lachwani (mlachwani@mvista.com)
  */
+
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/irq.h>
diff --git a/arch/mips/txx9/generic/smsc_fdc37m81x.c b/arch/mips/txx9/generic/smsc_fdc37m81x.c
index 40f4098d3ae1..d71f0e913757 100644
--- a/arch/mips/txx9/generic/smsc_fdc37m81x.c
+++ b/arch/mips/txx9/generic/smsc_fdc37m81x.c
@@ -1,15 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Interface for smsc fdc48m81x Super IO chip
  *
  * Author: MontaVista Software, Inc. source@mvista.com
  *
- * 2001-2003 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2001-2003 (c) MontaVista Software, Inc.
  *
  * Copyright 2004 (c) MontaVista Software, Inc.
  */
+
 #include <linux/init.h>
 #include <linux/types.h>
 #include <asm/io.h>
-- 
2.43.0

