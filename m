Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023058;
	b=ExlefbfwwLAZyv4RpLEqcWDJE05A28cEI2cLVJs2Pq7Nwac3ORkxUvRdVCH+668qzQOt
	 MdSGgifzh5Y8nQ/ayY2C9ZcwjARx/Y0f6VxsTnAmoT/SNJ40KLjuaPH+kArjoWrcIPA5O
	 +kzstypUQmWi77BjAxjpJLOET0C3uuzjkfAjGtwLT2LlWbFnwbaNZRuSDgweNDVErXWaj
	 1Sm19FjmC1OGnUNXajA3SPzlYe/u3fcxTCSUvmX9fHaBhf01Oi7tTsqBWBBxPlig7S6a/
	 gGRYyDxA9Q36s3XWxvyIOpBiR+UCLYZN18jHBOiuuZaCeez2OtJa38quPRBkmWvmlaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=+kgbD25yZZIx6IW6Djbo75ovr+61TxrWWVtGZhXS+sw=;
	b=pYSlUpeZpH3PV5I0100xg+3m12QmgjuO7btyZI+GWSgiPrvhV1oHnz4sJ30KrDTs0pK1
	 m5ihfnguyaBFfQ3J6IE8MaoR6EIug8mxEYnxPcx7vRFr9p7VvITUNoBxRZEskvfzyN9ub
	 XeSkts0iWlxgj+wYvI0kLSRAt2JXXAGYZe7UyJgLFTgOlPmwCmrPfIqXN64b2+1wvFnyl
	 xX1icwRzXCcd0ERNBVe20Q0qmo644oCL9QpJKvhQL0RqexCfslYPNdCRY2PTasApHO3zr
	 G38txD2F+P06VgjrHYPM7SCfOhMLFDkMBpbcDBRrujV2rMh1e18alu845uYcObrfOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFANG8jT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B2F606A31A
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 21:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFANG8jT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0BB1F01562;
	Fri, 11 Dec 2026 21:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023058;
	bh=+kgbD25yZZIx6IW6Djbo75ovr+61TxrWWVtGZhXS+sw=;
	h=From:To:Cc:Subject:Date;
	b=KFANG8jTaT4KgMQ+ppAUaRi8Y/zkfHaK0lL/ToHH/ukVU4+ZFOCm81M736ZH6S7uW
	 XfTzWwZB5j4a4BIBodxqED9cYMxHr29rmTcmocxEbzUcI5KeOenU3gcjZYHbpw6MMz
	 2ovYykJNIxGLqa0JGVxfl5hCvBE0b5nkBwrvvj6LlK9tRn5GI8jKFpLzZravLjcbgy
	 JY609VsC9VAL6FIA2maU0xigmbpfxL3qH4L6ZSxc8PSJ+vX2/efBXeeMsFJH9BisMs
	 knGUWnLpLVtHn67YCmMgcCllKhvhUp/MbQvfvqdpNRenyLH9gVOm3u65izKhArT72a
	 dvV0pHr86NttA==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Franck Bui-Huu <vagabon.xyz@gmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: setup: Fix early boot crash with bare rd_start/rd_size
Date: Fri, 11 Dec 2026 22:04:08 +0100
Message-ID: <20261211210409.159880-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1437; i=blum@kernel.org; h=from:subject; bh=klOKgKGBw9bYk1RLZEwjYQVasvF4mm3ZkWV41mCp+VM=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNkyqZ6+ddEF7xdpvos5wVmbLL9AyGMGf+kT6SiFh9bHl uWl+Zl2lLIwiHExyIopsjyY9WOGb2lN5SaTiJ0wc1iZQIYwcHEKwESSjBkZ5u2c8Sz4i8r+RmW2 W2ZG6g92cgYnBIRYzus4tIbjiWXnHoY/HG1/Enp6dh05PndtuPIBv0s103pP/5Ob0ng8ZPWNJsF +TgA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

When a bare rd_start or rd_size parameter is specified on the kernel
command line without the '=' separator, early parameter parsing passes
NULL to the corresponding handler, which forwards it to memparse() and
can crash the system during early boot.

Reject a NULL argument in rd_start_early() and rd_size_early() by
returning -EINVAL so early parameter parsing reports the malformed
option instead.

Fixes: a09fc446fb6d ("[MIPS] setup.c: use early_param() for early command line parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/kernel/setup.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/mips/kernel/setup.c b/arch/mips/kernel/setup.c
index 1ae6d0c0e1d6..4ade558ee0b4 100644
--- a/arch/mips/kernel/setup.c
+++ b/arch/mips/kernel/setup.c
@@ -121,8 +121,12 @@ void __init detect_memory_region(phys_addr_t start, phys_addr_t sz_min, phys_add
 
 static int __init rd_start_early(char *p)
 {
-	unsigned long start = memparse(p, &p);
+	unsigned long start;
 
+	if (!p)
+		return -EINVAL;
+
+	start = memparse(p, &p);
 #ifdef CONFIG_64BIT
 	/* Guess if the sign extension was forgotten by bootloader */
 	if (start < XKPHYS)
@@ -136,6 +140,9 @@ early_param("rd_start", rd_start_early);
 
 static int __init rd_size_early(char *p)
 {
+	if (!p)
+		return -EINVAL;
+
 	initrd_end += memparse(p, &p);
 	return 0;
 }
