Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035869;
	b=zYnYjPUzmbYtm2Y81Ar4rSiYGfc5wefBFS8TsHzQ+vHD+O277elIDEx87ECr12DfCHyu
	 RLh/1+FMC7xXvpRkuqxDNYoSC3CVbN6sHw8vw+NTh8nkKccnZO+E5lvi49QyQ4zkh+9jA
	 llTOweVMlmsuVv7JgRLGnPnZMolHa7m6Qc75loIpRA9f9Fv1VBIcKqHj0Lczl2/WL7A+i
	 x1TOoqr8zbTYD1Xd3xh4bMIYgtgWOiOG+59xV2Vc1umVl92dMMxvGCRCUG36/qo/+WJXZ
	 C4dg2l+WzUJLzOqCXp0CWt7ta7s6aj6zfcKfzZsPRESsoK4Cpsi4ErVvTWV/vfesKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=6bMO1NKKPPEDDUq2zYY4y5n9v/EtV5tXwTGd7VXISyg=;
	b=vAlmMG7q7s1s/hWPVJ/g+tF7dBZm2Hv1mRMXE3C3mpHsRNulBPMEip6IsZUbMa1CdRpz
	 DquEHp9eIRc0t36ebvn2RlbEY9TpTxv2K34UIo0wTXuInhYO5qqmAlSb0On6/9V5KlosM
	 DeHtMzFZipOWg9eyI26iMR47mVq3zYdUgvB4CBP1XdAWYS163X79LNBnK3niEwEWsaK+b
	 KK49/3UHVHSVIZQ9+8lPJJX9KPkYW8Bxg+0IKtUY/7TqvszEHJgpWWs7YIZ0DfKhMWRoK
	 2X8XUizhrn3ambl0h3ag+bHYKGCSItz5oNsf8Kn9icxKf4G/LMPHwnkDBslenypBQwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGpr0QFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A50606A31A
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 00:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGpr0QFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54041F00936;
	Sat, 12 Dec 2026 00:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035869;
	bh=6bMO1NKKPPEDDUq2zYY4y5n9v/EtV5tXwTGd7VXISyg=;
	h=From:To:Cc:Subject:Date;
	b=IGpr0QFR2ejF7uFTAraR0ZIIkMQnR8xabb7fRDLQ63A0GXPaHdQav7+lCuTWZsNB5
	 C4VpD9GCX4rcNhTzsG33kcwPcIy7YrKgmp80pQvrr3sf8yXrx86nWkN2krJtFX34Eo
	 ddqCFR4h7fFEzQxpK6L04MBl1DiHh/EV3bWxH565+KgJOcuVmeO2zNnOZD9tAmjam0
	 Hkc3lH+T+ZKbrT6a7ZXWgK9c0LxLVT2LT1IX9aK9mHQ8f4p8e9NTGUIvxf1SfhNYdA
	 V9JlbqCFMcmFvKZDxBtJ/oxowWijeHslMmNZLz3eda6Fc4lNTuhLgf3Q9R6/Sqjqpo
	 FV/R2O/YRQioQ==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Paul Burton <paulburton@kernel.org>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: r4k-bugs64: Restore -mdaddi test
Date: Sat, 12 Dec 2026 01:37:09 +0100
Message-ID: <20261212003709.210284-3-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1353; i=blum@kernel.org; h=from:subject; bh=19mZT3rSHweXpQZdmEXElpjxIkH1BwXrKNTi4InYizM=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNky0013/Elev02yQtOp7nSPkOcOFTXRKycWXctVa/hTH vd1qdvsjlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZjIBQFGhsmLvSxP311s5RLI KlZg2bnnx6Tp07qUn6oYP5a5u8AjfBsjw0qWyZ031Dd+jL5w4c9sj28HdHsWd0c2vIlaJNkg9ne rMgMA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The rename of cpu-bugs64.c to r4k-bugs64.c did not update the
CFLAGS_cpu-bugs64.o variable in the Makefile, so HAVE_AS_SET_DADDI is
never defined. Rename the variable so Kbuild runs the -mdaddi test for
the correct object.

Fixes: 071d2f0b5419 ("MIPS: r4k-bugs64: Limit R4k bug checks to affected systems")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Compile-tested with a toolchain without -mdaddi support.
Is a patched toolchain still available/used somewhere?

 arch/mips/kernel/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/kernel/Makefile b/arch/mips/kernel/Makefile
index 95a1e674fd67..b7336ca2c443 100644
--- a/arch/mips/kernel/Makefile
+++ b/arch/mips/kernel/Makefile
@@ -97,7 +97,7 @@ obj-$(CONFIG_EARLY_PRINTK_8250)	+= early_printk_8250.o
 obj-$(CONFIG_SPINLOCK_TEST)	+= spinlock_test.o
 obj-$(CONFIG_MIPSR2_TO_R6_EMULATOR)	+= mips-r2-to-r6-emul.o
 
-CFLAGS_cpu-bugs64.o	= $(shell if $(CC) $(KBUILD_CFLAGS) -Wa,-mdaddi -c -o /dev/null -x c /dev/null >/dev/null 2>&1; then echo "-DHAVE_AS_SET_DADDI"; fi)
+CFLAGS_r4k-bugs64.o	= $(shell if $(CC) $(KBUILD_CFLAGS) -Wa,-mdaddi -c -o /dev/null -x c /dev/null >/dev/null 2>&1; then echo "-DHAVE_AS_SET_DADDI"; fi)
 
 obj-$(CONFIG_PERF_EVENTS)	+= perf_event.o perf_regs.o
 obj-$(CONFIG_HW_PERF_EVENTS)	+= perf_event_mipsxx.o
