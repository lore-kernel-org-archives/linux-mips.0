Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375899;
	b=XPCizfLM9PnkFJfzo7m8qBgRHqtLC7hM/uGAai9hNHK+MlY9VnZrG96F4pAPpOXgx+D/
	 q7oAcFuXXQbhGNTYnZx4j1/nN6riu5do6fHuDLg9zLJiuvLJTh6+m8Visc/YjZsV5wjs2
	 rvRnSgqDpWs+DYRyfc99bmK+FggSZ84X1kFi/zY1hSggGsXHm7Iyc5ID9L2GtoWMhVh+D
	 BqmGXFwHXat7OWr9VTiE+aWScdOyK7OcVIyNg43MC27XKgmpIzBai+aD/TLJj7/cuJJNd
	 w9DdxG3RiZNWie3RTIo+uwfuv8KHKN9gzv0c478ZLZG2fHPGq++KChKsRbGanlwolqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	b=xYhc+2Aq/ZThH7366bzApvKXfRj5FmUacppw2Ls28tmlgYKcWSw63kS3uJCDOo/b8kyr
	 4RuZx9ME4Cjxq6NMWdihCIUgP6gSNdrWPVcJExjZ2WRIk2xj+06wO5R7J+tA6YpMAXYyH
	 FWkC1Kv3zI2ByJPGLbHlSM+aUwEqg8SziwfpwSPMOrM3LaG+58k/tQ81tRJcnY1bLYdPn
	 C4o/jHeIYFjDR9/GmuMusDMa3XgvKCwJMfIecUjTwmguxpMYsrUG9/FI7jAicJfgV8Emj
	 tF41xyNRZH05grl5QCYyRS3A0OlLVJc4uvEkowenbKya+hIt7NSyjk+A6qQVqwn7ICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/lzRnsC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A26A606A683;
	Tue, 15 Dec 2026 23:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/lzRnsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DADBF1F01564;
	Tue, 15 Dec 2026 23:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375898;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g/lzRnsCmlE8dHvB/L9VNWy/Sh4pp8h+K6rmFuSI1SPRENfcvesZ7HKQ+nBlVmafo
	 dAa6DfqtWriNAhHNHTRaY487tpP22850APNnidu4UxklWVXpEyvgWtMeyIKnJfaAQR
	 uG+JF4ExIInwU/GaLooEWOtg4VTsToPFvLDmcawigfwaVXUh+gDL8YaOtVEUdUSaY9
	 ItyHjDlWZPYKDjxmiHz+gUwCrsmKAsZ85IWDbPT9ikhiTHtAE3Qkx8ehanR3nuCDvv
	 FWMK+0VH0g0HpuTpMZed7XNR9Td6Q7SsmWXNpAM0eH7BIxkfYC7TDNfav7KyjelcPy
	 JKoe9yh8OhcRw==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	linux-mips@vger.kernel.org
Subject: [PATCH 6/6] mips: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:46 +0100
Message-ID: <20261215230446.22864-7-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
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

From: Helge Deller <deller@gmx.de>

The generic header now handles the big-endian case correctly.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linux-mips@vger.kernel.org
---
 arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------
 1 file changed, 68 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h

diff --git a/arch/mips/include/uapi/asm/msgbuf.h b/arch/mips/include/uapi/asm/msgbuf.h
deleted file mode 100644
index d546642fc67e..000000000000
--- a/arch/mips/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,68 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_MSGBUF_H
-#define _ASM_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the MIPS architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous unsigned long values
- */
-
-#if defined(__mips64)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	long msg_stime;			/* last msgsnd time */
-	long msg_rtime;			/* last msgrcv time */
-	long msg_ctime;			/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEB__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEL__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#else
-#warning no endianness set
-#endif
-
-#endif /* _ASM_MSGBUF_H */
-- 
2.54.0

