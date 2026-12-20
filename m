Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797739085;
	b=KEzUG7AFi2XMJ3B3gjGSt/Wx2G64tqTrvhGsp3Dl2Q468oAKBvJzeezpfHuhe4THpYIr
	 aeZh5c40q+8Oqz/xZdrTsqP2WoZNz2iv4PYW3tTJJ4e2IScTribmJGQGK9T1hWJciDNzD
	 GU/Os172Xq0HqtIrnSqLCNYFeuNE6eEVbQ+oijihGTDFdE38E+Pk+kvqJ2QyKkLybQBTK
	 83EU0zgK1sQx6j6KcfplKw3bjfDuPSM2gO6Lv0jD+qUBu1VqtHaPAAWsSIiLwraeP7HAB
	 +lTzA62402NE28ADxUQGoRBf3MLwRtN5/CQZUbqSdzUjkAUQWY3wnLxkETOq9k6NKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797739085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
	b=R7gck5FhLbt/Qsx1B/VVrfMN+XxLdOJpPkQTm6MBPGFhOcPr1DpbipMjpOakLJDS3d3a
	 qt/nOoUQqH4tdEBcpKuTQ55e5kweYumaCjkFAPx+4jRbx7suS4G6bROgjNstBqqLGiKKb
	 D5HD4egPt90ibe+Rm40Jri+A2LMceRBvvxzdXfWljUYrT+b6K6eUwcIjFnXNlOTrTV95f
	 DwT7ikiVsTO6DLuTyEFdcExUAS4AsV9iU+dMQyku+A132ImifeXDofIuXL/kEt6mwtrUI
	 LMuntNN11RCCIxzZ8ihXjdHzYzxU4H5GryFdw9LUgIXUWCzyBX3nMnfKyNJ2bLL30Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAihGOj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FDC606A31A
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 03:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAihGOj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab585c86aso55060eec.0
        for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 19:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797739083; x=1798343883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
        b=VkAihGOjQBIDb4EJduETiUoQmLd+PA7jgAqWF/W2bi81OhGXhL26BHRzrIgNLsCCft
         jkpnhUrCEVDQGMNSh5Brn1ePDl3FcaXcxCiOf1gBr6yfUj9/x19tUlOysTDlSlQKAyfb
         L92cBaa865wVodwhJSHkvVBnAqAdQuCEPldRhM/yjBS+CCT/3LxG1DpYWtCZQ0cZ3Ior
         n3Xd3oTdEWVU/8Pu3DwdnlaQwjTwbH6u5ZG9AOiyIZ4vrkoknymV9uhhmiI8v07jnBSU
         z+c0ZoiVx6CmwfT0g/BLA43pN4viYnnFx8Ar45mFqoUHiibLDHYKO7OCZdpOWDhtiyt+
         56gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797739083; x=1798343883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8O6VwCAnzVmpBWwQXO3hPd96m0tZU9SRCi1Y4rcnnw=;
        b=Mch2d24Jw4FjhvmKmOmvuWHUeSMMytFNYHaTl4WR7dQr+6xb1Q5G5oL5yH2PaiD2bK
         35iPpGV+MM0Ffp6FnYWx4aVVsrdRuAhqNO14KtzT9JkwbTCtUjQtznPimm/fRfIqM/j6
         wyzCUcUWVRKjKHxDYsUtmJly3uMRFNjjw8deymIn7ol5YCe+TLjVxKhSZoW/EiByimZR
         uRYpd8u16xBDWkZrMW9pEvDNFT3l0BjCYJmH9cRP6vfRYVi7sKSi9R2fKoL9D9Qf82HR
         77NwtS6P/4kgaVFJV4cjD7ECB2ZYzmt6/hHAbLpQpvewePyM3FGOgXchhQytkT5tUudk
         WeLA==
X-Gm-Message-State: AB4q+uHu44pg9GkTWjVNCu9HJ7r44hiIheWzXJyn32om6HPUie3XGeVL
	9b5qHZXwBaDFUg0Embku83avKdk4N4sGQeI2nnnnEJ3AaKLWuiAX6kDP8qm86w==
X-Gm-Gg: AZFdTZcwr9d7R9j951BgMvWGv5d/ZoPvaR1LZmR7bO1FS3UsRdEfrZcEF7x1Pgn8f/j
	IOMKlLjmqwNGHZ/JvNdiLpAv05WtoqZvTGUxgvVn5JGiYJB5seUwsIY7SR4XDg1pawC3GFmqw9u
	M3/WQfqn8lP649oCdMuEhK4IINXIsMH2hLYjlPhzfty6J5jmASq46dJEKmlL28IZPiAeN/OE79F
	gstXs4r8CgLn/aRdVDuY1kOiuVxjLxLaIqQKTuruMytPTaUEVXLNpUus1yE4HAxE71f4zndD0nF
	rvUetJtw0rV7G61ESQxsdLBgjB2j0Xe5ZzdSSy3q1fAiEUdjoV38fHuZp2l9kAVKjXfAvuwXPqj
	vht3cxBJR5X3MOyXOhxYLw9qiti8TOPxXz6QA/5Fwn0RVGHm6E8cLFHtH80eRbw5uX6qX1FeZBG
	Sinkt884pdL9GAkZMXeaFeBPo9/ECopHYQ272JfsCipYYQQ0nRoxSLQePKE3QXpJUbm1IRJcuye
	5oFf3K0kWULYtX5E6w7qglEwbnhDptynhS0fKHena3bGLyQCB2GflGKcAvy/3yWzSuza7x1ijmk
	20Gb/NdDwS8ECyrrpFmge7oRekm3iw==
X-Received: by 2002:a05:7300:3241:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a9a3617edmr4628840eec.12.1797739083330;
        Sat, 19 Dec 2026 19:58:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm12016062eec.9.2026.12.19.19.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:58:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MIPS: Use the generic spinlock types header
Date: Sat, 19 Dec 2026 19:57:51 -0800
Message-ID: <20261220035756.2477788-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The MIPS spinlock_types.h includes the generic queued spinlock and
queued rwlock types in the same order as asm-generic/spinlock_types.h.
Use the Kbuild-generated wrapper and drop the duplicate header.

Keep the MIPS queued_spin_release() implementation in asm/spinlock.h
for its mmiowb() before releasing the lock.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/Kbuild           | 1 +
 arch/mips/include/asm/spinlock_types.h | 8 --------
 2 files changed, 1 insertion(+), 8 deletions(-)
 delete mode 100644 arch/mips/include/asm/spinlock_types.h

diff --git a/arch/mips/include/asm/Kbuild b/arch/mips/include/asm/Kbuild
index bf99fa191eec..1d96ce30b498 100644
--- a/arch/mips/include/asm/Kbuild
+++ b/arch/mips/include/asm/Kbuild
@@ -14,5 +14,6 @@ generic-y += parport.h
 generic-y += qrwlock.h
 generic-y += qspinlock.h
 generic-y += ring_buffer.h
+generic-y += spinlock_types.h
 generic-y += user.h
 generic-y += text-patching.h
diff --git a/arch/mips/include/asm/spinlock_types.h b/arch/mips/include/asm/spinlock_types.h
deleted file mode 100644
index 28fd4b140bea..000000000000
--- a/arch/mips/include/asm/spinlock_types.h
+++ /dev/null
@@ -1,8 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_SPINLOCK_TYPES_H
-#define _ASM_SPINLOCK_TYPES_H
-
-#include <asm-generic/qspinlock_types.h>
-#include <asm-generic/qrwlock_types.h>
-
-#endif
-- 
2.53.0

