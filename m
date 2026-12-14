Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265677;
	b=D3Zc9iwlKGLtOnPGUi4NFwL25UEOBsDgWZwz1i/m5hVWcc9rpoYAI0tswfLgZ9i8dymX
	 oLS+8tDjJpYcobfpT1rDS9lJ7Xo9Rs/O+FSDEUi5yoy9ObeYN6+W8JhGp6Ux9CSG0LsD4
	 YgcTINFO5gLsgpXGXFmbHJxgV5W31NTzUqV7ozRVVllUgJM9RzD4pNn9hxiQGhwMTYvAc
	 iOrGTgqjKSJQ0fenIBUw9CkFRq/qzTrE7Aml1tLdKkRxXB2AVeZpy4QNFBe5ibQLkMOyz
	 huq5uUCxy8fJN2GXOl0PWXykcjhgtcCb322N4LJJ/mvDQ9ppDA4cndfKzjUrdih52dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265677;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XWNWRKp+T6GCT4wHDy1HBrtXVZVFAf4jjda9XpyoRQs=;
	b=C8Tbg2Z8MUqxBo6XAveQa/YBabRDJfn93mfuxNLYL9TdoUgLdPoxWI+fSpm/sKUADEhY
	 45HznFwu64qS6WtyKrVr7amJmFuJHmLPJiOXsBGtuSpIxJad/5LYihp1r0TrSh3IakHys
	 zTgoV6XEuSBjY2DOJKL/taJzIGUxPBMwzFv9iTPdX0kHiJ9YWj9p72KnRcIQ8MclJxh+O
	 sFTZ84lybg5NOv8J7f1G3X/DJzqdWTvYqg9FRDrpajdeTpK5YOAHmyK5vwxmHmlm897iz
	 kne2sR7axFNuTEOhfZkwp1egCKywyZOxI6hlUEwsd6ayGmH1Sd917TKp9ODcygos8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=OHhWxCrr;
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FC8606A31D
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=OHhWxCrr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797265676; bh=XWNWRKp+T6GCT4wHDy1HBrtXVZVFAf4jjda9XpyoRQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OHhWxCrrZ133YKiMrSumwBLoSTv8rNorO5TJBQTslZEvDjaQ91bw9sZvUecg1Ee3+
	 V2v9VX2laX+HYFHEsdfBx+gnL6gnsqc7JwEwSKgaug7Rx4isKZVi+JlaNPFD/MkFUs
	 geHpEdATEztlUlF8HOCkOuHlSszFPAXDWxYZI2hs=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jp5FS3XxdzDq9d;
	Mon, 14 Dec 2026 16:27:56 +0000 (UTC)
X-Riseup-User-ID: 024EEE933D0B2A1198FAAAEE1E951E36A9ABC2649B09ADCC65D7A79BE4E6963A
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jp5FP4SZmz5vh7;
	Mon, 14 Dec 2026 16:27:53 +0000 (UTC)
From: Rany Hany <rany_hany@riseup.net>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: John Crispin <john@phrozen.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Rany Hany <rany_hany@riseup.net>
Subject: [PATCH v2 1/3] MIPS: Stop secondary CPUs before platform restart/halt/poweroff
Date: Mon, 14 Dec 2026 18:26:46 +0200
Message-ID: <20261214162648.19704-2-rany_hany@riseup.net>
In-Reply-To: <20261214162648.19704-1-rany_hany@riseup.net>
References: <20261214162648.19704-1-rany_hany@riseup.net>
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

smp_send_stop() was placed after the platform restart, halt, and
power-off callbacks. These callbacks never return, so smp_send_stop()
was dead code and secondary CPUs were never stopped before the system
reset. Move smp_send_stop() before the callbacks.

Signed-off-by: Rany Hany <rany_hany@riseup.net>
---
 arch/mips/kernel/reset.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/arch/mips/kernel/reset.c b/arch/mips/kernel/reset.c
index e7ce07b3e..12c54d1b7 100644
--- a/arch/mips/kernel/reset.c
+++ b/arch/mips/kernel/reset.c
@@ -87,13 +87,14 @@ static void machine_hang(void)
 
 void machine_restart(char *command)
 {
-	if (_machine_restart)
-		_machine_restart(command);
-
 #ifdef CONFIG_SMP
 	preempt_disable();
 	smp_send_stop();
 #endif
+
+	if (_machine_restart)
+		_machine_restart(command);
+
 	do_kernel_restart(command);
 	mdelay(1000);
 	pr_emerg("Reboot failed -- System halted\n");
@@ -102,23 +103,25 @@ void machine_restart(char *command)
 
 void machine_halt(void)
 {
-	if (_machine_halt)
-		_machine_halt();
-
 #ifdef CONFIG_SMP
 	preempt_disable();
 	smp_send_stop();
 #endif
+
+	if (_machine_halt)
+		_machine_halt();
+
 	machine_hang();
 }
 
 void machine_power_off(void)
 {
-	do_kernel_power_off();
-
 #ifdef CONFIG_SMP
 	preempt_disable();
 	smp_send_stop();
 #endif
+
+	do_kernel_power_off();
+
 	machine_hang();
 }
-- 
2.56.1

