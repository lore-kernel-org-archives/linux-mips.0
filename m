Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281652;
	b=YSOE6yofVXk710IBbk93N1HRVC7d90QWityc4x3aJcZyQqxLZ7Vu6UOidjKo5Cxehj4C
	 SPhl+nXw5vczQLHBBCZVNijeL+agVmkV7j5TO1ySKVgiw67RSi7UKhMTvH1+xvb6f/DNP
	 9gCbUDlqxNNT2hRkZHUBnq7n+w4itm9zRopexBJ5INskc9b4hHIQDub7ctjg40gwb6Cyn
	 440rAF7KaohMrYXOqeTyOSn5Y5tSn4TsbSlgROAkWsb6tsn840X586aWJ4QXN07TVDByT
	 kcnfPkFY6mw0KMH68ueQPRht4QOd9KHEzLIlgXu4HOqsbaeQEZOIiCiw1LFfMNIe1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281652;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=XZSg78lBO4ti4+lfp65UJzDpddIYiFDEQ41Lg5+CwA8=;
	b=sr/tUm+TbG2YOMRqjZB8W2tAHSHrhylbfwNK2ERkY3viXrLnzAffscI19XwujhC+mP7X
	 vixwjF7lHbwWCFAqiv0CoSJ23hsPg9lmK7/BuZmIc4UqbDuRwkXcHjNWssvuY8LJiW4F3
	 ZiapaOqtER3agnsqAZFOMHReVzrrb7HhzvOi4Jw/lek/+umfSKMpiQBKX98f3FaKmJ60d
	 mdXiToif6+P6h3oaTf8Ko5pFp6HLVWv+23raMbMZUxzWdCWkTjfeIu26h+483+SJxSFrE
	 uGGV7U91xjvNOQZ5ayvfyrRewMpWEz3X59XaCQZ1cLylzFEnL134yX4XXitP0iSIo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f6qfADce;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/7xkeSB4";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F2606A32C;
	Thu,  3 Dec 2026 07:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f6qfADce;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/7xkeSB4
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796281649;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XZSg78lBO4ti4+lfp65UJzDpddIYiFDEQ41Lg5+CwA8=;
	b=f6qfADcekjI3cFG5KmWvSTTbbUbfFAaBDsJLeWyaLbEmVMXS3qTqrvbmemw0k/as3HFEay
	kp6U6R0tKbcUDknWGJwq2Kyw5DJ/jI2gc/qRAK1s0Q+tneeYgGpSKO6shhf+C1tuNXwQBy
	hGqmR3vScGOdTldyk6DRETtW52/3xByCOAmzTHlxh3OGEmOu4UloO1ai5WuwkGTXbQL3hS
	Jm3HqNNNqVHow6F22I2SmoxFEzo+E/Z0OQPspjRYYWygPWpB8xuZzCkTFZ7GLojXg7gUqU
	O2arn1pzi/NDdMgiIxXX4wU+judVnjU7GnCGplSx+ma2LcHVQSGXHVnnPrxNVw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796281649;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XZSg78lBO4ti4+lfp65UJzDpddIYiFDEQ41Lg5+CwA8=;
	b=/7xkeSB4mm0DRc/IEnCKaZLGzL5WH95i0bv2S+JgnpCXNs7C30zEJHWbkAMN/mAnfnTuCh
	/5EM/kfPE0vpRBCA==
Date: Thu, 03 Dec 2026 08:06:18 +0100
Subject: [PATCH] clocksource/drivers/mips-gic-timer: Remove remaining
 CONFIG_GENERIC_GETTIMEOFDAY ifdeffery
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-vdso-generic-gettimeofday-mips-v1-1-bdb73a8655e3@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NQQqEMAxFryJZG2gryDhXEReliZqFrTQiinj3C
 bN6vMX7/wHlKqzwbR6ofIpKySa+bSCtMS+MQuYQXOh9cB2epAUXzpYl43HIxmWmeOMmu6J3n46
 J0sBxABvZK89y/Q/G6X1/J8uvEXAAAAA=
X-Change-ID: 20261203-vdso-generic-gettimeofday-mips-1083eddc9ea9
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281647; l=1220;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tDa0MeqsdAjZabjsaRe+v3KDePQUcd2/sidaWvEv2aU=;
 b=hPCIlzJ9xB2vdRa0LGsZz23OeqlVHhAD2mFeE34v4kvGNwbxPgzG0Ds8Cb+ZgIrn4qHc8Zxr4
 9TjQqvWM7xQD48Me6CMbSuWTrKVd/TzVXvFv1fRvEPTpYkoyeHBiCh3
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Since commit 1bafc1f65972 ("vDSO: Make clockmode constants available
without CONFIG_GENERIC_GETTIMEOFDAY") the clockmode constants are always
available.

Setting the member won't have any impact if no vDSO is available,
but the code is simpler.

Drop the ifdeffery.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 drivers/clocksource/mips-gic-timer.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/clocksource/mips-gic-timer.c b/drivers/clocksource/mips-gic-timer.c
index fc97b31f0adb..f3e9f55effff 100644
--- a/drivers/clocksource/mips-gic-timer.c
+++ b/drivers/clocksource/mips-gic-timer.c
@@ -283,10 +283,7 @@ static void gic_clocksource_promote(struct work_struct *work)
 		return;
 
 	WRITE_ONCE(gic_use_local_counter, true);
-
-#ifdef CONFIG_GENERIC_GETTIMEOFDAY
 	gic_clocksource.vdso_clock_mode = VDSO_CLOCKMODE_GIC;
-#endif
 
 	if (mips_cm_revision() >= CM_REV_CM3 || !IS_ENABLED(CONFIG_CPU_FREQ)) {
 		sched_clock_register(mips_cm_is64 ?

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261203-vdso-generic-gettimeofday-mips-1083eddc9ea9

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

