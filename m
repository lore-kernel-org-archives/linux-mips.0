Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265681;
	b=SjZii1QqafFkexlH2NAJbc2LNHWlCXt0dVAp2ELeBLl6cE0ZmtY2RpC7mCsTt7Ls/KL8
	 Xk9Y9TJa8PTkeXghFptG5vqvZpsawXyWS0l/ISSy93mCBFZRqacuPRQvgU/UlTz/0a9lY
	 S2NrYPM/8qRLyCmVcizzSkgDgfaCbSo0Hqtex2Ugx/WwLmBpSXcXL/9YF2/Y4hI7+CImM
	 RFa8Mks2rnpOfrzjNbDyw737jKLadkaaEoEq+3YfWd6D1pM42cS/WlRkjA8ZWY1yi4UKI
	 +Mbm94Dk5SbqswyatPIY0G8UBdWAKleFWueCUJRx31oAJWjYwU5CsiAW/rA5GwHsAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265681;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvLcWgXcq87810kaLRCf4DKBwyqeiBwmT2yvPe3mVtw=;
	b=cOM6ARxIiS3WklYSi3shsw7rx8kmm8mFBnZIzeU5qN0ntuxdrYdzPBCvNIgU+e57TSsf
	 cA1emzyZAMjT0no4HFvYkhwDeT7klKP1wq1ykyq86LzVnkWKm9R0vTQHq6li6vI40gAOm
	 BTB+Mjg721jNeBgp9No8qDadjpGs9gpWRDXfeTsJB9sFcASahO0H48lqLlolZnmPMZ+nm
	 yw+TNi916bptfmap5YxS+sjdU8xKyYeDgzkNz3QRsw7fLQBuOPsyUuQ/i5tSgnDFSFtRA
	 PUnIKSpeitWtdMIM8XDixhaU8Yf69IxWm6JW2/KX517XqJDOnjYwM2rS7f2YcJewHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=qJTc2Sum;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF10606A32E
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF10606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=qJTc2Sum
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797265680; bh=VvLcWgXcq87810kaLRCf4DKBwyqeiBwmT2yvPe3mVtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qJTc2SumvVGTdQlcfgULvqMlklMy50wohjSqBdvyZbmtjUn/Xp5Vo9+opHguwIjpW
	 cyvTH1NCytVScFyvpxtokH6yHo0Sp9TvrCU21ymFPKFZMYiLMen/niJkO/Rm466UHv
	 nB6NbaL3QeuRA0uB30PVpsoffB7QI33xsEYEYFds=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jp5FX3f8Hz9sL8;
	Mon, 14 Dec 2026 16:28:00 +0000 (UTC)
X-Riseup-User-ID: 3E573117309A6B08242107C0C9E7E344FAECE8F57E0BA3CD9DF563D7458020B1
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jp5FT27msz5vh7;
	Mon, 14 Dec 2026 16:27:57 +0000 (UTC)
From: Rany Hany <rany_hany@riseup.net>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: John Crispin <john@phrozen.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Rany Hany <rany_hany@riseup.net>
Subject: [PATCH v2 2/3] MIPS: SMP: Wait for secondary CPUs to stop in smp_send_stop()
Date: Mon, 14 Dec 2026 18:26:47 +0200
Message-ID: <20261214162648.19704-3-rany_hany@riseup.net>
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

smp_send_stop() returns immediately without waiting.

Wait up to one second for secondary CPUs to mark themselves offline
before returning, similar to what ARM and ARM64 already do.

Signed-off-by: Rany Hany <rany_hany@riseup.net>
---
 arch/mips/kernel/smp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/mips/kernel/smp.c b/arch/mips/kernel/smp.c
index c66219d15..68d331d96 100644
--- a/arch/mips/kernel/smp.c
+++ b/arch/mips/kernel/smp.c
@@ -435,7 +435,17 @@ static void stop_this_cpu(void *dummy)
 
 void smp_send_stop(void)
 {
+	unsigned long timeout;
+
 	smp_call_function(stop_this_cpu, NULL, 0);
+
+	/* Wait up to 1s for other CPUs to stop */
+	timeout = USEC_PER_SEC;
+	while (num_online_cpus() > 1 && timeout--)
+		udelay(1);
+
+	if (num_online_cpus() > 1)
+		pr_warn("SMP: failed to stop secondary CPUs\n");
 }
 
 void __init smp_cpus_done(unsigned int max_cpus)
-- 
2.56.1

