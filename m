Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876080;
	b=fV9ZxwCmzH2L3Fd2YZikzhr6acT8sW6LyK4y95/f+pzXXx3aXSO+SpMvgO/vPNAwEmhg
	 oJZ2TA4B9buwYcbU+CREepRVEXZBc/vBzsuAuZGaDeKHAJZImI8fqZkgy4mUFgqpXJNVV
	 b3HGOVoHWbfnuAe1sF9icBzUvBqRA7KGBv7q5yiFEITvz2lcL9fs4kQHPMWd/h5qegvFI
	 Q92ozARPxyi7DoQKwTYwyrMiKdOC1vgoRiwze4I3G7eEc2KT/CCI3Fh7Sg2Ets0GZu5Wi
	 FTnQg2YToZpCy9IOlyMVoJJMeVsklo6Ci2iqOE6jM8nOOShIdhlGpxd/Efu+ldclEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
	b=XQVCHxMiPFVobl35g0LDqBIutgiCXxRkUYKYQWScrFBpc5VAwzGVZ5I8oQtluWn501Dx
	 87cHrHBVZ0jXqT9krF8+dj+Lle3Ek767jVRenDl3uAgkItg5DNr5cxgLdHI+qzo75n92K
	 zfNU3MfJM0i02MUV8D8+mYonQRaOG/v+9APppSfcVtxDsNZT4ni6zii5VCDtI/5oI5WS7
	 mzwwHWQ/fq0n5AvYlKTDsZNOpV3DNNnf4xNpqiUumZz+DPLG7DWKMkh++yq5SmokqjM3I
	 0o6Ku5vtsnnHQsJgxUcq35ldbenY3qoKTKkQh375pqfA5jhP4AF7HcDZRHZmGjOKQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT14u4+1;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A0D6097B1C
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 18:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A0D6097B1C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FT14u4+1
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1c00498b961so5012548c88.0
        for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 10:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876079; x=1798480879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
        b=FT14u4+1h65XgRTei5DXSJ7EsvLhy36xcllRGPHz2O/7nHTCNs6INvSnpGzBA4bwae
         bTuDZUfmYULH7sD4T4JLC+lIWLKkH/9JubZGC+biM1D/h2mjMEIy1Aec6Es+cgFxztc2
         gyPMBzi7T7HUTZpAHyFwvKIsUzBzFAo1REPpKfZ9d3CXjFCA0+PqB9rroyTe58WBl7Un
         5dltH6CGmu70q9pVv/p+B8MXcZbrHgEMisBTp9xQ+qr0THr6yIRWrMYYeLtnSH8xvBVE
         kcEiCXGVOxIo/kGHbY0zhGpnvx6Zg2bBaB/13mRvcLvRgnaYGNYJTb6RRDKshX3rJBhI
         KpIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876079; x=1798480879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjge7lxI5bbCd5fml4nCqW71xGbz+2G/IuVer+tVLec=;
        b=TEkjKLbr2lkljDxBui9Swlt+gtuiRuo6Gthrg4OO4L9COhh37HI82/HS6kESTU6B3C
         44ijFWRIViga57KjZOVCP4SluIZubQ3kR1wJz9KYZSVutZNhwi1sHzpU7gqNWfs/Zbl7
         jrD1Gzmz6ZvDmcmpxOXXYXYKutiiUV0tZSI4dtXIQ0YPLSnnzaAPkD8gz2AbTQvOHpAp
         4ahyA/tgtCiJ7kGF8mJiTq16ppZjtj36EUX2fVL3ZnlsRrn5Bex5NWQ7XCtCAdp9UEhh
         e00a5netWujOqiIsdJMIkyEvtng1PtqtHuKrAvD+OEk8dUpjcvMoC78+ojFV1bgG7ZLV
         uErA==
X-Gm-Message-State: AB4q+uFTb5cO+y2jZkY6JUXG3F3vq3GJ2ua/V6RbxTl0R2J/IUNijtJr
	EbBL9iN259Gx9NAWhl54YrH/toUuoFQnZYRezhlga15pC4HE4jzbHaL8+mbDiQ==
X-Gm-Gg: AZFdTZfHkx+rnLXdnjK72LocYReijd/Tu149DVSzjHpKugGZotIC2UcIIsM5QOYlUaB
	ULmjyFXFcOA9CXQyzBdF3+UqrG8KjBYD9+7ItxU/W9Dn+7xMLpESq7cq6Oj1d8aSnBL1k8mMq6R
	aHiSzacAq2i7NHb2FsXZCiydKY00yi1dZoH6G8qdRD0/FeYHhdOPko9UmXa2krEAYMuYaDuyWeI
	HRsVcC4VrqANwC2BfgKZido30xZO10gty+aamsIUPCqJwtwYl487r3O1O3VKBOBww6KDWolMxK4
	LFxZbXxcQLpUXbO3RuIkLsSyi6o3cLki0MXwl+iqvQ6kJcd4dPBIiK8nC4kc+9ynArO5akvxExH
	cuuJg4BVfvxUjn5lcRXc1Z8dqhamueYcQzhAqOzoM4lr6SA2SvjWwm/Rmnk12ny1tZMSgDLI0+j
	o240d7P5vzlNL+ePwBTpcgWv80mKPiZZbBTK7d983COvlXVDPIqLdsPdN3Bxf5pCoNWcUjEu/nH
	crTaVKh1sHDs4K9BJk2SwXoVQddNUAuXxekhK52z111MsLHGDRBPbwKMaJr1+5hktVVq1jPbDwG
	TMSWm2nMXpbUKPcINj39kHxzIqTMC9hLNj/oC4D0Url9Dks8KKo=
X-Received: by 2002:a05:701a:cc81:10b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c4cf999162mr3721392c88.11.1797876078945;
        Mon, 21 Dec 2026 10:01:18 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:17 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 3/3] MIPS: Use the generic compat signal set helpers directly
Date: Mon, 21 Dec 2026 10:00:59 -0800
Message-ID: <20261221180103.2650564-4-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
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

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added missing Signed-off-by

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

