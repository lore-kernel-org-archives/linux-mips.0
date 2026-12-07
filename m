Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643640;
	b=W2hv5m81CSlY3ZTo9nXq1TeTGkUTsNGhIZxb38RJ+zC26fPrczWp3HAtADoT7szzsbC1
	 lZzJkvs8rPGg9CE3xhAyQZntKm2EBqTfC3EpNa8BV7DELYxTT2mAbhm9DPWUlVREo2Zux
	 qVJIO91+SQqEylKBxKcAdp8o/OIWmt3tp52pcpWeS4PE3jy5iBWBRc2JYzkT/1gFSRqZO
	 qllmlX9/UzgpO3ssibchPaI6RkjMg/scfwY+0rvRjM9UUg944XjWr0fu+9tVwDCPQLp63
	 b02rXMamE0yD1pbovzg4/cNlwaE7hhuZik1DxaPp3uHA6vMcNRimBkASIkhTsKzoqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BfYxKXkzaZUblnkzg1AS/FPg05iRPYq9GIW6lfgIU+g=;
	b=D9pYchYTMDAvbwxTimwfasHXGHRvycy920ck+mLmF63a7MCEfx6YihQrAsLWGbXiLi18
	 bbWtXjvG+rEDKe+SQWEOUqNcl/aI4OUsQEgNrd5vwnDZpTFVN6u/JgsuoS15B3YlkwQBi
	 boDm2fa214/ZQgFbSnASghlUHU/+6CLQaNf0kmevm23QjRpvQHNZqW0tTlw+CN0ESeiqB
	 ImqSAnY+agwowYo/YotWwxLE04n0I7RJSNK/YfDsQbhga88s8s7JY4YntacyKOudJ+pnC
	 jNwvAppoVZP4nuptrDiR1KXS7qpX20nYLY3SHmc7tlLJ91J+x9+wn+UKXsysHxty6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4ovD9oJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CEC606A6AD;
	Mon,  7 Dec 2026 11:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4ovD9oJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74131F00A11;
	Mon,  7 Dec 2026 11:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643639;
	bh=BfYxKXkzaZUblnkzg1AS/FPg05iRPYq9GIW6lfgIU+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c4ovD9oJNQ5m770KDBskoncP/Ikzc8oPl31wReTf/Z2y68nuBo6cnazImTsp5Z2hX
	 BI7P8vrkBy0yWSvzctRkxr72eLsNtuYHOK//Nk8oNAlEt5StA2wDRmG4KXTs0iwDzF
	 HAwDStqWov0J5bD0cF18PhNqdVVVwPV9nmynEQ5Ggp19AVb7pN5Cxl4mlHL6fRNZ2k
	 PeFPkrbIv0gEIJnz9XDmqfBv9C5K/niTXgwVfA0NiVwK3OXdgeDNdP3bl0kzIyr2nZ
	 pZwMzhO+aYDP5TeVjjm4HjXFFMnEE64fLPJ2I492keYIsAnuEO/oY5T+immXCXyygV
	 ODM+NpKhXF6kw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 26/30] MIPS: SGI-IP27: take the console from the KLCONFIG header on IP35
Date: Mon,  7 Dec 2026 12:39:40 +0100
Message-ID: <2eb3a0961eedae1bab70dd97561f2d655a6a7e77.1796598827.git.kaloz@kernel.org>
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

An IP35 PROM records its console UART and baud rate in the KLCONFIG
header. That UART is ttyS0 on Fuel and Tezro, so when the record is
present and the command line names no console, prefer ttyS0 at that baud
rate.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-init.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index 1f10451793d5..978d995855be 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -6,6 +6,7 @@
  * Copyright (C) 2000 - 2001 by Kanoj Sarcar (kanoj@sgi.com)
  * Copyright (C) 2000 - 2001 by Silicon Graphics, Inc.
  */
+#include <linux/console.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/sched.h>
@@ -164,6 +165,26 @@ static void __init ip27_set_machine_name(void)
 		gfx ? "with" : "without");
 }
 
+/*
+ * Prefer ttyS0 at the baud rate the IP35 PROM recorded for its console
+ * UART in the KLCONFIG header.
+ */
+static void __init ip27_setup_console(void)
+{
+	static char options[8];
+	console_t *cons;
+
+	if (!system_is_ip35 || strstr(arcs_cmdline, "console="))
+		return;
+
+	cons = KL_CONFIG_CH_CONS_INFO(master_nasid);
+	if (!cons->uart_base)
+		return;
+
+	snprintf(options, sizeof(options), "%u", (u16)cons->baud);
+	add_preferred_console("ttyS", 0, options);
+}
+
 void __init plat_mem_setup(void)
 {
 	u64 p, e, n_mode;
@@ -215,6 +236,7 @@ void __init plat_mem_setup(void)
 	set_io_port_base(IO_BASE);
 
 	ip27_set_machine_name();
+	ip27_setup_console();
 }
 
 const char *get_system_type(void)
-- 
2.47.3

