Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785789;
	b=MX4Td8scHWaIzyAGYsqt1bJ4zK7N3zzqXcVm/GFmjMZ/YeQE5iedIlChGtpKo7n2saj8
	 b81h3J0W/kSm52+yub64VZOeaSPI2a5ZNKim7p1skN10SkdKtO+09wkQa2puzadzf6YYd
	 6fL2f7ngvXkozYypKIRm0EyP7Vx2iN8/ffG+WonV7u4NUB0Oeu4xacVWRrYnjP4aD2rEI
	 WDAip8n6MAu5l8dFhIEfzNrJgkjyjXMdLtgp7rpCDWDIiICjAC8kjJw6t7XBjW1qPDgDu
	 0I+qv3CvAPGMNs+iwajBNmcr59Wl3stHY6WKX3wiWbB6jFYS57G5Ys5NTStPh/Uj2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
	b=Oc10PRsfZ8zdWgYHBUUXqCUf+qArGL7bc1UTzzE7sXT74MwMa1PTLMyyMxAv4T78Q8qM
	 UR77sxpVQVc/6ny0GiIWTgtAaZUF5MWGgQmacJzCqUEqKBoMdNELe3eP+ZGRSzMKgRoYT
	 byDhuPvHRftgrmIquH7jLqHz8Gxjya0gu0Cd3kJZGbiH9HTEn2TFvGIokrt6bLt/U++Cr
	 sTrDmFnhyTJzR7s/rJ0MbllkHqFKpnYa6dCJjcnof1MokXittElEYJJUrxu7a3xxjrTgP
	 kadgxxG1Q+NKIgVFkvuJuAg/sLoXx8Gvi5NJDMSJa7iV7qwsUJgZ+5hbblJqDe0E8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl7uHZYy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325DD606A335
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325DD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl7uHZYy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3375184c88.1
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 08:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785788; x=1798390588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
        b=nl7uHZYyrr6+A7OTNIEjrDlQYfnvLpHeFg5jeVpnEEcHt2DZ2pyg1wNBJX0sG7RYhN
         3BPBUarh+yJksNBs6SDzp1re/gWMjzk1dNenNQb+sc+9BpulJd6mgJ2ojBpFosNEXKkB
         EhlTuCE/QEb/+wmk1Ui4ZhsUubeOaGBhTWAuychMe/W6KFP+0wlMQgaOQVjqB7HFqqKx
         HFrbOBRiBhxRat60OBr8l+3eY2dJCz7DPaW3EBTWE1VPTrPa1BoUAoROKRITOBqpPtNh
         pMNChAbpJXnOSYduyjV/3FiKJyWn+IBg/LniI1ogUl6kDWN57zZwMhXJIlOQ/EssV00b
         vC7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785788; x=1798390588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUqg8bjm/coRchWYRaSBlGRtVa1BjOpznTSZ6wr/04c=;
        b=U7SX+xFZjXRE4a7JMF3pWFOLprhYv2ukuVxPHJm2YYTqIVDXzKjGU06YbeT+zX5nk/
         c+8s0oqudWaNgrEFx1rgujDZNfEvJd/J7QilZ2LUTMj9cB2WOoQDuTvHb0P4jL/eNvCB
         CDdMPnd2tqxmAmTMG1j9GHZaGB+QA44LgLQNeeTVBP7igge2AS+VIOK3SHcfg31+zpyC
         xybhvTS1bCZCRa782XqnOXH+zX3p5mBeU9a0hO1APySwcsgYDEm3/kF5RfxLRO2TfHi/
         +pRzIrkgcOUxhuCvmkdw895SX19k8He6ChQzQ3KifvbT6BOiX5oAHaUysvvE+9QUekmb
         AP9A==
X-Gm-Message-State: AB4q+uFrFHcGSmogCXJMtV0zZlwGBTtn6ovkkpKEoo71vvTumfiR5MB+
	Oys2wETHRaLoDlfBneqTRK5ffTCDsQHJuSimtNRV4gaFSJ00cZUGDZyGq8rxkA==
X-Gm-Gg: AZFdTZcfvg0WvExO6Dz0SAtmtC2bN6Pxzdfcsm5/PPgej8lfGyUdTfIGrzD4qCoyrsB
	fnQfbxhxUZ0bLqU0QpH30W6RizsnQpFqEN2VOtwiysdf1sqBp+Azz6mTQW3WWeAiFDEz5PuaJ9/
	OmnJQId8Q+jKETALJPYWjOKDjtt0ME9Mm30YdFvv5qVVnhDq7TtMce8PdbQaVHO/DScJ4F/zUCe
	9AhIIvH5YFMXAODPNvcYwIO5C1Y8CjE+frHdVyB6b+dFuHMKsgQqJ2uBy7MkKNtkSpMfdR9j41+
	69RQDF1RxXgzHHAKBbAwffFsDKLy1ctfJlgw0cu/hLLscKYRexgAsZFrbgRUlESMOfBw2K6cLMR
	mxdbrZ2rcrfmr9O0Oz1Idbgc04WVotZEaXkPE+YdIljqLLyvQY6axpBQ+F8sGDP+v1cUBS/dehA
	Eg91xzjKE3gj+wecNGn2XGgPp4t/zwpO8q76ZY7yuzJRKAtVZDaIeZ4XbimqWfPSf2NFhxV/Si6
	/5vJJEwiEzEYsJihs4j8V8m+e6+l25VRLHBi+PBcMZtgMgAce/OrH2+cAj/SyN+DY4soWVtXhMg
	ios2K5N+TnxUbXukxx5PMEend1QAnA==
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c1c3519bd8mr4373925c88.19.1797785788178;
        Sun, 20 Dec 2026 08:56:28 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:27 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 3/3] MIPS: Use the generic compat signal set helpers directly
Date: Sun, 20 Dec 2026 08:54:36 -0800
Message-ID: <20261220165444.2601479-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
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

The MIPS signal set conversion wrappers delegate both directions to
get_compat_sigset() and put_compat_sigset(). Call these helpers
directly when saving and restoring o32 and n32 signal frames, passing
the full size of compat_sigset_t when copying to userspace.

Keep the checks on the signal set size and native word count as
static assertions in signal32.c, which is built for both compat ABIs.
Remove the unused asm/compat-signal.h header and its includes.

OpenAI Codex assisted with the conversion, testing and commit message.
---
 arch/mips/include/asm/compat-signal.h | 29 ---------------------------
 arch/mips/kernel/linux32.c            |  1 -
 arch/mips/kernel/signal32.c           |  4 ++--
 arch/mips/kernel/signal_n32.c         |  5 ++---
 arch/mips/kernel/signal_o32.c         | 10 ++++-----
 5 files changed, 9 insertions(+), 40 deletions(-)
 delete mode 100644 arch/mips/include/asm/compat-signal.h

diff --git a/arch/mips/include/asm/compat-signal.h b/arch/mips/include/asm/compat-signal.h
deleted file mode 100644
index c3b7a2550d1d..000000000000
--- a/arch/mips/include/asm/compat-signal.h
+++ /dev/null
@@ -1,29 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef __ASM_COMPAT_SIGNAL_H
-#define __ASM_COMPAT_SIGNAL_H
-
-#include <linux/bug.h>
-#include <linux/compat.h>
-#include <linux/compiler.h>
-
-#include <asm/signal.h>
-#include <asm/siginfo.h>
-
-#include <linux/uaccess.h>
-
-static inline int __copy_conv_sigset_to_user(compat_sigset_t __user *d,
-	const sigset_t *s)
-{
-	BUILD_BUG_ON(sizeof(*d) != sizeof(*s));
-	BUILD_BUG_ON(_NSIG_WORDS != 2);
-
-	return put_compat_sigset(d, s, sizeof(*d));
-}
-
-static inline int __copy_conv_sigset_from_user(sigset_t *d,
-	const compat_sigset_t __user *s)
-{
-	return get_compat_sigset(d, s);
-}
-
-#endif /* __ASM_COMPAT_SIGNAL_H */
diff --git a/arch/mips/kernel/linux32.c b/arch/mips/kernel/linux32.c
index fe9a787db569..6f5892131ac8 100644
--- a/arch/mips/kernel/linux32.c
+++ b/arch/mips/kernel/linux32.c
@@ -37,7 +37,6 @@
 #include <net/sock.h>
 #include <net/scm.h>
 
-#include <asm/compat-signal.h>
 #include <asm/sim.h>
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
diff --git a/arch/mips/kernel/signal32.c b/arch/mips/kernel/signal32.c
index 73081d4ee8c1..566a393e7085 100644
--- a/arch/mips/kernel/signal32.c
+++ b/arch/mips/kernel/signal32.c
@@ -15,14 +15,14 @@
 #include <linux/signal.h>
 #include <linux/syscalls.h>
 
-#include <asm/compat-signal.h>
 #include <linux/uaccess.h>
 #include <asm/unistd.h>
 #include <asm/syscalls.h>
 
 #include "signal-common.h"
 
-/* 32-bit compatibility types */
+static_assert(sizeof(compat_sigset_t) == sizeof(sigset_t));
+static_assert(_NSIG_WORDS == 2);
 
 typedef unsigned int __sighandler32_t;
 typedef void (*vfptr_t)(void);
diff --git a/arch/mips/kernel/signal_n32.c b/arch/mips/kernel/signal_n32.c
index 139d2596b0d4..f8106b663bb5 100644
--- a/arch/mips/kernel/signal_n32.c
+++ b/arch/mips/kernel/signal_n32.c
@@ -18,7 +18,6 @@
 #include <asm/abi.h>
 #include <asm/asm.h>
 #include <asm/cacheflush.h>
-#include <asm/compat-signal.h>
 #include <asm/sim.h>
 #include <linux/uaccess.h>
 #include <asm/ucontext.h>
@@ -59,7 +58,7 @@ asmlinkage void sysn32_rt_sigreturn(void)
 	frame = (struct rt_sigframe_n32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&set, &frame->rs_uc.uc_sigmask))
+	if (get_compat_sigset(&set, &frame->rs_uc.uc_sigmask))
 		goto badframe;
 
 	set_current_blocked(&set);
@@ -105,7 +104,7 @@ static int setup_rt_frame_n32(void *sig_return, struct ksignal *ksig,
 	err |= __put_user(0, &frame->rs_uc.uc_link);
 	err |= __compat_save_altstack(&frame->rs_uc.uc_stack, regs->regs[29]);
 	err |= setup_sigcontext(regs, &frame->rs_uc.uc_mcontext);
-	err |= __copy_conv_sigset_to_user(&frame->rs_uc.uc_sigmask, set);
+	err |= put_compat_sigset(&frame->rs_uc.uc_sigmask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
diff --git a/arch/mips/kernel/signal_o32.c b/arch/mips/kernel/signal_o32.c
index 4f0458459650..a8a9f654d533 100644
--- a/arch/mips/kernel/signal_o32.c
+++ b/arch/mips/kernel/signal_o32.c
@@ -8,6 +8,7 @@
  * Copyright (C) 1999, 2000 Silicon Graphics, Inc.
  * Copyright (C) 2016, Imagination Technologies Ltd.
  */
+#include <linux/compat.h>
 #include <linux/compiler.h>
 #include <linux/errno.h>
 #include <linux/signal.h>
@@ -15,7 +16,6 @@
 #include <linux/uaccess.h>
 
 #include <asm/abi.h>
-#include <asm/compat-signal.h>
 #include <asm/dsp.h>
 #include <asm/sim.h>
 #include <asm/unistd.h>
@@ -123,7 +123,7 @@ static int setup_frame_32(void *sig_return, struct ksignal *ksig,
 		return -EFAULT;
 
 	err |= setup_sigcontext32(regs, &frame->sf_sc);
-	err |= __copy_conv_sigset_to_user(&frame->sf_mask, set);
+	err |= put_compat_sigset(&frame->sf_mask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
@@ -163,7 +163,7 @@ asmlinkage void sys32_rt_sigreturn(void)
 	frame = (struct rt_sigframe32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&set, &frame->rs_uc.uc_sigmask))
+	if (get_compat_sigset(&set, &frame->rs_uc.uc_sigmask))
 		goto badframe;
 
 	set_current_blocked(&set);
@@ -209,7 +209,7 @@ static int setup_rt_frame_32(void *sig_return, struct ksignal *ksig,
 	err |= __put_user(0, &frame->rs_uc.uc_link);
 	err |= __compat_save_altstack(&frame->rs_uc.uc_stack, regs->regs[29]);
 	err |= setup_sigcontext32(regs, &frame->rs_uc.uc_mcontext);
-	err |= __copy_conv_sigset_to_user(&frame->rs_uc.uc_sigmask, set);
+	err |= put_compat_sigset(&frame->rs_uc.uc_sigmask, set, sizeof(compat_sigset_t));
 
 	if (err)
 		return -EFAULT;
@@ -265,7 +265,7 @@ asmlinkage void sys32_sigreturn(void)
 	frame = (struct sigframe32 __user *)regs->regs[29];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
-	if (__copy_conv_sigset_from_user(&blocked, &frame->sf_mask))
+	if (get_compat_sigset(&blocked, &frame->sf_mask))
 		goto badframe;
 
 	set_current_blocked(&blocked);
-- 
2.53.0

