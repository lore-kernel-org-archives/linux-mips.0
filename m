Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208429;
	b=WPEv43cqKbvMEauNdEzaFFv8H+usNsTo4+QXt82IzXUNH1FFO+FEphYRtrTb1E4mjkF5
	 FUwgwPH9mioGf2MIwHltlh1bFLI+GyeziM1a8Vjg3rk/JJ6gv4iSmZOZh37e5xux0YeBv
	 lWi2+xfC83fS9TXVumLkW3lunAFo5Y3ZZufNZWQZuIsoqHSf5OWNj9ZmYAUwWJEc/P5oZ
	 hCobq/Gz/lgFv3jNZrF0NSrYFPxELWuHKqFL1/IH3ATq3TvPqffowuEchwy3CWWs15Kks
	 1r+gzq4L37Rqf9hSYmHH33kG95qkQ8GO6VDmOaCuHDyqmupmhlGF8UmxBNsAQzq973g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=TZ7GtQd7Xxu/CSfheg0OOaR440n7M6dHFULkrDYXZAg=;
	b=EXv3XgVgDf9I48plXURaEwVVBOBJRJyMUokCkP/gVpCxu/OPWPb75zzauVVmpT+JJg5Q
	 /UCUrujLXnmDLZ9Ky1AEHLcv9euN6DkZvzCuyoXweaiVqNovfeHvqY6uN7+U+Nln+2oL6
	 wS4Va0USK9vrDhhwHWh98shqxaAoQ1ZOm9o4dXXI8K1aSkEnNu+DyXT8Rmnz430dZ13z5
	 dSyWNoyBiJ9qW9gy/MkBZ4oO408mLFql9ksjXj+qYHHmKkdZxb9pVyo/Py2v++jMuLFcY
	 yMYGFuG9utCUGaL/OhNSoAuqM/9HN5bl8bEhYERK6kW1MdRrBcmgERIzKi7urrYfwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zm+pCaQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19F0606A31A
	for <linux-mips@vger.kernel.org>; Fri, 25 Dec 2026 14:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zm+pCaQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69241F000DB;
	Fri, 25 Dec 2026 14:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208429;
	bh=TZ7GtQd7Xxu/CSfheg0OOaR440n7M6dHFULkrDYXZAg=;
	h=From:To:Cc:Subject:Date;
	b=Zm+pCaQ4ScsAaWDZYDns6ycIPIq5GkNL807LFd1ebPk7V3msIXqIKr+7KZz5afp1p
	 vM2hAbnS78yawv2b83ADeOKtobHHBq/RtcATNJjY1NlpgSgPMRDS11RdqzLD7cBUGU
	 4L4C/ILmynNm0neXyGI9n6UWaYsU4kOlENNxWcMlPeXbZMKd1KkJfzFUG6JSlBTPWk
	 7oJ55ud5gHzryDn9W9xHE6/QUN4kw3NNfJIhottxPMgy4BEOZ+Z59gpcHYuGoivu+0
	 AsRHnQg7Cxe9shhvEE47S2aCY79YVVPXxhQoyc8lfvG30myevtV17FJaLcMs74hUU4
	 DfXrihZOa1SGw==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Thomas Huth <thuth@redhat.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Nicolas Schier <n.schier@fritz.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Rosen Penev <rosenp@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Josh Law <objecting@objecting.org>
Cc: Thorsten Blum <blum@kernel.org>,
	kernel test robot <lkp@intel.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: compressed: Fix BZIP2 link failure
Date: Fri, 25 Dec 2026 15:20:16 +0100
Message-ID: <20261225142017.510560-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=blum@kernel.org; h=from:subject; bh=73b/YCcHXYpH92DY6b/D5KCPWumdyfgvYxQkeHJUsi8=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNl61QsLXp+4M+Hwu9u1UpnLXqq9yprR7mH2zv5FwzmXU pFDqXZTO0pZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAiJ98wMvxaZb8k8uqk2SFr Z526Inw4/2axnVcGx85fRz8/jXrzzvgMw//YnE+zct+E+mbfZnuTopE4rdCktks45PKBHX6Z+b1 s2QwA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

On 32-bit MIPS, GCC can emit calls to __ashldi3 for the 64-bit left
shifts in get_bits() in lib/decompress_bunzip2.c. However, the
decompressor only links ashldi3.o for XZ and ZSTD.

Link ashldi3.o for BZIP2 to fix the undefined reference to __ashldi3.

Fixes: d4dba3b9c03a ("lib: decompress_bunzip2: fix 32-bit shift undefined behavior")
Cc: stable@vger.kernel.org
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261225034402.UtVcIBZy-lkp@intel.com/
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/boot/compressed/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/boot/compressed/Makefile b/arch/mips/boot/compressed/Makefile
index a892aa1e1b31..57ff96845d30 100644
--- a/arch/mips/boot/compressed/Makefile
+++ b/arch/mips/boot/compressed/Makefile
@@ -46,6 +46,7 @@ vmlinuzobjs-$(CONFIG_ATH79)			   += $(obj)/uart-ath79.o
 endif
 
 vmlinuzobjs-$(CONFIG_KERNEL_XZ) += $(obj)/ashldi3.o
+vmlinuzobjs-$(CONFIG_KERNEL_BZIP2) += $(obj)/ashldi3.o
 
 vmlinuzobjs-$(CONFIG_KERNEL_ZSTD) += $(obj)/bswapdi.o $(obj)/ashldi3.o $(obj)/clz_ctz.o
 
