Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643645;
	b=zHn85JQVspSVbOMaXjviUIHciQBHr3VbfjfBI/QWT45Ww2SxE+32vnTrTvqPWK0ASFIL
	 sALt7uBcaLnMMvSvIjh9F2QlpmjQYXMVwiykX1L7JTMIGvVvKD+5yqYd4hy3vu+4URGbS
	 2NkqL5Ee+3FCn2MbHJBlvUbgI28zJnHXYztGATxnL1QX7sODUWmy+1XUwUor6gV8faG5g
	 DWh60ITO9ErYb1FxiR36k4j0dmkdqFEfyhuEWU9RlASBewKIvTjKD+eIOPqzV3tC+jpsn
	 2fzbI4a92K+UnSVWocJid2eJtfrPv5xPuvh+pGx26xwKNh3U1jtvyR8DpM24SUNH0Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kgJ5Z9JskH64cCVCLXuxoMeSMwCsacbrBmkDfUKgBsM=;
	b=OmNvTajZeI0RNTtxaSkegVQeuY66P5p98hRR886+90yEN2c9OQas4fT1HiMBApdwq80R
	 HJrqEW9gRqKjGcbQeX9UjzWggAvN5MDBkIeyUt5hjl978VEiQTdE9TuyWpKXIpEqBfhtB
	 b6fKZTyD6GN2XNElbGYBiLljSlvZ+oCaVkYkeFh2q7S3jvKNv5nx0eeIVVoVaVQiCbpll
	 aLxk1oWH6WK5X+xjuUGsQMMtl6/HFkxWmhdq8Z9I1f5Y8FXzlYroWRcLCKRWBicFjmvhV
	 BxDXP275MaxmjTjxdaVjdl4lvEURS1O0nb/1z7Wob/creLVCivUvQyWnfzVY4MNLZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ka/dciAH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28D6606A6B0;
	Mon,  7 Dec 2026 11:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka/dciAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCD51F00A07;
	Mon,  7 Dec 2026 11:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643644;
	bh=kgJ5Z9JskH64cCVCLXuxoMeSMwCsacbrBmkDfUKgBsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ka/dciAHvX2MSs9Q92lwL7c7Pb2dIRIc0HPrAHZYUuMdvcIMJEZwPkY6QYvIebNsv
	 CNZtY1UywVcGbeRIYmIJgkRUhuFj6YQaXFwZMi0yLdG9wg0PKFSF329yxrGL+W9OiV
	 xbVEQ98mdKzHC1XFSZIYioeL8OrxWcqqKSVbCNxTlRzhoTcRByVTJEpnLoNxj6IP2c
	 wy8ERhLpNIezt/4hMJJ3tZd0SpyU5QN8pIbjlQA0BMHdZiRWileXsJ5Uk4ltE+AJCT
	 4ZTMQ+KCplm8Z1lkFWaqw1ifDt2RsxpmG7+nsKvypZj5wPRJ9vluOkUSwa4dM2eBEE
	 +QxaKI/LVNsWA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 29/30] MIPS: SGI-IP27: add L1 front-panel LED and display requests
Date: Mon,  7 Dec 2026 12:39:43 +0100
Message-ID: <584937f5d464d7d8b1830167562f89217fb0394c.1796598827.git.kaloz@kernel.org>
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

Add l1_set_leds(), which sets the Fuel and Tezro front-panel LEDs, and
l1_set_display(), which writes line 2 of the Tezro's L1 display. Both
can be called from a panic notifier.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/sn/l1.h | 16 ++++++++++++++
 arch/mips/sgi-ip27/ip27-l1.c  | 39 +++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/arch/mips/include/asm/sn/l1.h b/arch/mips/include/asm/sn/l1.h
index 3f68ab898e2d..b3f1b7350d63 100644
--- a/arch/mips/include/asm/sn/l1.h
+++ b/arch/mips/include/asm/sn/l1.h
@@ -7,10 +7,26 @@
 #ifndef __ASM_SN_L1_H
 #define __ASM_SN_L1_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
 
+/*
+ * Front-panel LEDs of a Fuel or a deskside Tezro. ON and BLINK switch off
+ * every LED outside the mask; OFF switches off only the masked ones.
+ */
+#define L1_LED_RED		BIT(0)
+#define L1_LED_WHITE		BIT(1)
+
+#define L1_LED_ON		0
+#define L1_LED_OFF		1
+#define L1_LED_BLINK		2
+
+#define L1_DISPLAY_WIDTH	16
+
 int l1_exec_command(const char *cmd);
 const char * const *l1_read_board_partnums(void);
 int l1_read_brick_type(void);
+int l1_set_leds(unsigned int mask, unsigned int state);
+int l1_set_display(const char *text);
 
 #endif /* __ASM_SN_L1_H */
diff --git a/arch/mips/sgi-ip27/ip27-l1.c b/arch/mips/sgi-ip27/ip27-l1.c
index d07181b88a44..944fb6a7ac69 100644
--- a/arch/mips/sgi-ip27/ip27-l1.c
+++ b/arch/mips/sgi-ip27/ip27-l1.c
@@ -26,6 +26,7 @@
 #include <linux/kernel.h>
 #include <linux/errno.h>
 #include <linux/etherdevice.h>
+#include <linux/export.h>
 #include <linux/hex.h>
 #include <linux/mutex.h>
 #include <linux/panic.h>
@@ -83,6 +84,8 @@
 /* L1_TASK_GENERAL requests */
 #define L1_REQ_BRICK_ID		0x0003	/* rack, slot and brick type */
 #define L1_REQ_EEPROM		0x0006	/* access eeprom */
+#define L1_REQ_DISP2		0x1005	/* write line 2 of the display */
+#define L1_REQ_LED		0x1009	/* set the front-panel LEDs */
 
 /* L1_REQ_EEPROM additional argument values (non C-brick component) */
 #define L1_EEP_LOGIC		0x01	/* logic board */
@@ -507,6 +510,42 @@ int l1_exec_command(const char *cmd)
 	return rc == 0 ? 0 : -EIO;
 }
 
+int l1_set_leds(unsigned int mask, unsigned int state)
+{
+	u32 address = L1_ADDRESS(L1_TYPE_L1,
+				 L1_ADDRESS_LOCAL | L1_TASK_GENERAL);
+	u8 pkt[64];		/* command and response packet buffer */
+	int rc;
+
+	/* arguments: LED mask, then new state, both INT */
+	rc = l1_transact(get_nasid(), pkt, sizeof(pkt), address, L1_REQ_LED,
+			 NULL, NULL, 2,
+			 L1_ARG_INT, (u32)mask, L1_ARG_INT, (u32)state);
+
+	return rc < 0 ? rc : 0;
+}
+EXPORT_SYMBOL_GPL(l1_set_leds);
+
+/*
+ * Write line 2 of the display; line 1 belongs to the L1. Padding to the
+ * full width leaves nothing of a longer earlier line behind.
+ */
+int l1_set_display(const char *text)
+{
+	u32 address = L1_ADDRESS(L1_TYPE_L1,
+				 L1_ADDRESS_LOCAL | L1_TASK_GENERAL);
+	char line[L1_DISPLAY_WIDTH + 1];
+	u8 pkt[64];		/* command and response packet buffer */
+	int rc;
+
+	snprintf(line, sizeof(line), "%-*s", L1_DISPLAY_WIDTH, text);
+
+	rc = l1_transact(get_nasid(), pkt, sizeof(pkt), address,
+			 L1_REQ_DISP2, NULL, NULL, 1, L1_ARG_ASCII, line);
+
+	return rc < 0 ? rc : 0;
+}
+
 /* Read a component's board IA record from EEPROM. */
 static int l1_read_board_ia(nasid_t nasid, int type, unsigned int component,
 			    u8 **ria, size_t *rialen)
-- 
2.47.3

