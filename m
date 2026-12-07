Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643626;
	b=y9yeRCGXlbU/kzneGISax2w8pXNXP3duysLCQYPVCNap+iCDmQGLtXy701dLIzPd675w
	 O6/hnGyu6r8OWc0k712ohEKJliJHQOXktPwCjJ6u3l+LsOkQ7vCXJK11H4mzYHAnuECbR
	 g6G3S++i8QbOvI+7iTzTXnYnEEk7Yxb/lLihAPT8g1qcy+ZNLyZlnFkS0hl/H50Hqz0OQ
	 YnZ7O14qFsXVAYQSxeVfwexW9Tic2M0MFxyB7onDUjXDTuKSiOnjbpCTfvRhJD4NfqE4Z
	 Tl09SsxwdHBFRmV5eK5T5kjTEMiU34uvai/UKtihmro3klBKH/bCQIGTGUtZv3d43JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lTePdQeH8V3Pc7KzaDJEB9ZyCCR4/HafTqkGKhGAMM4=;
	b=3N/4KzThMY2oIGm1+rLEojSlJJ7OIPy5qaJlODfPqEzKx1zFQ4Z73M+ckiysMU6msTwq
	 QmVQkph5P3UwGgOs27eOixraLZDK0/PRXd0ev3lpj4A6npOONr6F8f5NTkhRPU74Y5+83
	 uQ/fYkwMQS8w9YUq89q2ANkG2zchlBT3t+7+YVkfjenf8Osmwlzy1Ec/1lsMfkGlAAvHl
	 rNtRzrh60pgopHEcPACkjxABcaC7w4udn6AI8NDLgaiVl44vmTB6GkBGoaRNkkPtJ05zJ
	 Hxjg6cqqgFcbA3U3NIW9t1P/cQyggftPG9/3jUzpsas1xObFSdrq06seSULXNeEPK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mG2F4j0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AC460A2601;
	Mon,  7 Dec 2026 11:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mG2F4j0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDC61F0093B;
	Mon,  7 Dec 2026 11:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643626;
	bh=lTePdQeH8V3Pc7KzaDJEB9ZyCCR4/HafTqkGKhGAMM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mG2F4j0vED7u5k3JNXLHWcq1NLWj8aEt3Obb5P5D9ZXxvee5wp49KbgXJYMjpyQ2b
	 oPw7CA8/2zR1YuuUPVxngivHqeLK7/Vcrn75BI7lIBDYWb53XQ68MhOp5ewNo//8jO
	 JPCbbDmkO7pcqD5BI8HtgOzbDRQcwvWlCldHiejDdqqqcyBQq1DSFNsafX3dFyY1YR
	 gP9IfR5wauYNWqIZPN+E6JosPRb82uT0oQ3F7afyrXNjxQROANGwQWZjcO/gGJ+IeE
	 0pWgN4jkSU5Q0MJnr7tCdnq3PHOP/+p5k7xTXbsS2N5H/L5V/lxW+KIBsUd8xv40Mn
	 EujdqkTuA+lgg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 18/30] MIPS: SGI-IP27: take the IP35 early console UART from uart_base
Date: Mon,  7 Dec 2026 12:39:32 +0100
Message-ID: <4c1fac453a87b911dcd249278b805c5ebec6453e.1796598827.git.kaloz@kernel.org>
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

ip27-console.c finds the console UART through memory_base as an IOC3
one, wrong for a Tezro's IOC4, whose UARTs sit at other offsets. An
IP35 PROM points uart_base at the console UART on either chip, so use
it when set. A Hub keeps the memory_base path.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-console.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/mips/sgi-ip27/ip27-console.c b/arch/mips/sgi-ip27/ip27-console.c
index 7737a88c6569..af443b7de392 100644
--- a/arch/mips/sgi-ip27/ip27-console.c
+++ b/arch/mips/sgi-ip27/ip27-console.c
@@ -23,11 +23,18 @@
 
 static inline struct ioc3_uartregs *console_uart(void)
 {
+	console_t *cons;
 	struct ioc3 *ioc3;
 	nasid_t nasid;
 
 	nasid = (master_nasid == INVALID_NASID) ? get_nasid() : master_nasid;
-	ioc3 = (struct ioc3 *)KL_CONFIG_CH_CONS_INFO(nasid)->memory_base;
+	cons = KL_CONFIG_CH_CONS_INFO(nasid);
+
+	/* An IOC4 UART has the same byte registers as an IOC3 one. */
+	if (system_is_ip35 && cons->uart_base)
+		return (struct ioc3_uartregs *)cons->uart_base;
+
+	ioc3 = (struct ioc3 *)cons->memory_base;
 
 	return &ioc3->sregs.uarta;
 }
-- 
2.47.3

