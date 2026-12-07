Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648836;
	b=1ZlbPvr/PZbj5GGRM+p+WXa88vAXq4gHMPh6FBSvNYZojyudwfzeiAKtdFBhWbvb2L/z
	 hYk5PkyaB9V6335zFivM0S/rHvDCAcqCieFXk1D45tMk4v7Et3fT65/ZTmE7HfPIzqX8l
	 E4xZvCVr5EXKp3RlEXlptck/fieeI8jiTC4uITPkP8zJqOpyYQ2ge5QbRmk2JKkRrD/p8
	 RlmyQfrHB8fG9VHMJpr2Tjtgbsl/YbKdqE9yRQseKMj+WOkCY0SD1Q9vwA8Hgwo2mGmrk
	 u28xuYLLNw2a5L4t+1cFGf3CYACvhncmGtsA78BzaYuZ8MhYXMiqASrOv64T/cKSIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=hcrgP+9JYw8STKfjBnhS9Q5czmzKNfZzSmfyZA+nGZY=;
	b=TNhUlk4iLoSZqEHMXSC6eZBFPV1yYWi3Da7GNesqwCzNzXlmRLbja3oYzpfmqxtO19QU
	 NwiigCuVXTLSjln34dgfB4C94xeSHSE05nVONYAjbn1zajnMfHbLrFG/m3HD2nqMksKW/
	 ZfQGnv8qSBV2t7OBXm/ZutDk+8snkz6mJU4wtGp1Z9+RSXWZXve/0Q422c3fWqEVQNYsR
	 3CKf0S8tOQZ497PdvnQjYbWgRPONLh2073gHxahUQ1t0snht0PjgjBJt1YH/l7zEyA0l2
	 k/3GPTMUrnUEsm5AG2mmwZ7q0uKqSLRcn/LeQNCS0vdRTA3rpm36Lz7cwzfaCFXEETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI8oOZjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4D2606A31D
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 13:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aI8oOZjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CEA1F0093B;
	Mon,  7 Dec 2026 13:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648835;
	bh=hcrgP+9JYw8STKfjBnhS9Q5czmzKNfZzSmfyZA+nGZY=;
	h=From:To:Cc:Subject:Date;
	b=aI8oOZjbTJq7JhAFGUEo4Fr3JeQhrNkIp2gh888yQtvJ9qosiQ6MkCcmDPstwx1X5
	 dAeIw8VXWwdo9Dd49RlFtAg5ioEsHmg6mRVXltEIJGW+do14NPSc6Vler8Vcph7Rl/
	 QgwFH/hy9RpJHhLAoOuEPxUThl515wGAEyNAeSd7hw8SZuIPqD5ZXFKN8yU1Fq6c8U
	 aVVYZsJj/4aWnHzG6JqndNcnfPi4kAjw7cpxlpMWjKdffrPTjyE3zIQYbBQjHV4D1x
	 HnGogVUnO7qWQscV4RGTd5ri5CioWA0JQH+yPHelSFW/XShAIiLPLOoLVCAeVn4LrE
	 uFcS2m4fM0gag==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn
Date: Mon,  7 Dec 2026 14:06:43 +0100
Message-ID: <20261207130646.357767-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1524; i=blum@kernel.org; h=from:subject; bh=5ZOVvr1MIaqB6QXV3VLGt8WLEydqx9LBrjweqyqkCuk=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNli69M2P56uUfL+sgFb8uknl3hXSb1b/tzKSdN/66Y5d 33St13P7ShlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICJzJ3H8D9i7Rmrf+riZg2R /5pnl0Yc2Hfijsw/+8fzLq0TD/qtY7WMkeGpVfndlRHfeL6tqlngwvyi5HpYVsrKo9VFd/uPHzW 694ELAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Since neither error() nor __stack_chk_fail() return, mark both as
__noreturn to document this behavior and to potentially improve compiler
optimizations.

Also make error() static since all references are in decompress.c and
remove its declaration.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/boot/compressed/decompress.c | 4 ++--
 arch/mips/boot/compressed/decompress.h | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/mips/boot/compressed/decompress.c b/arch/mips/boot/compressed/decompress.c
index 90021c6a8cab..764351a45040 100644
--- a/arch/mips/boot/compressed/decompress.c
+++ b/arch/mips/boot/compressed/decompress.c
@@ -28,7 +28,7 @@
 unsigned long free_mem_ptr;
 unsigned long free_mem_end_ptr;
 
-void error(char *x)
+static void __noreturn error(char *x)
 {
 	puts("\n\n");
 	puts(x);
@@ -71,7 +71,7 @@ void error(char *x)
 
 const unsigned long __stack_chk_guard = 0x000a0dff;
 
-void __stack_chk_fail(void)
+void __noreturn __stack_chk_fail(void)
 {
 	error("stack-protector: Kernel stack is corrupted\n");
 }
diff --git a/arch/mips/boot/compressed/decompress.h b/arch/mips/boot/compressed/decompress.h
index 073b64593b3d..f26da15becc6 100644
--- a/arch/mips/boot/compressed/decompress.h
+++ b/arch/mips/boot/compressed/decompress.h
@@ -18,7 +18,6 @@ extern void puthex(unsigned long long val);
 
 extern char __appended_dtb[];
 
-void error(char *x);
 void decompress_kernel(unsigned long boot_heap_start);
 
 #endif
