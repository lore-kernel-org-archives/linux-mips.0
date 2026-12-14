Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265674;
	b=JfNfmMdLfkR0IAMNPnd1IYdKnXQzB7GUFBRABmSz56V8+PpFTRmMWFDYPMKZBpjRemSY
	 R0ndcyN/pjanrc7a8wWErwVXwRuKaJttN1geZpXLp+ToPBgsEqrBL8hyg8g1WxBx0Rr66
	 qBQz69lzSKBgcxxBnO0VSSVV/S8VXS1iGv1HLCxTyIDoN96Nb38MHGYqd5TnFyFbwKoti
	 UC7RAzXQsrdhnhy0T97HgeFLXJa8AOSeTUI7Bc661CJ0E1dTAi5HZoQ5oRmvZ6wzoLouz
	 0x0T6H5Wr3Bdmu3j3lwsUvHdGcg2WEEgulNAapOI/0Z2VOHlmpPLOA014DnOdd73NCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265674;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=9aEQ5VGFyrKFlCTTJ3oLDxOP526Eaa/X8b6376bun1o=;
	b=qH+/QV14qOB40RpU6O4RF298qiyesLTgK6i74uC36xiZtcA+ZICDMj1A3KYO9OqMhAp/
	 uzy/NmHohsDjR4zsyQIweZm9QLLKKxad85JVXPBY4FYAWaH1ivzVN1HxLaQeyPqJ8LFvk
	 Uf5MaaRtCF80oc93ocTLUTWiQ0SolZ/rAAQPdNrnHB7p0Tvz8bc/zzlf0GDDFuu8j7Bwu
	 i/4rINYDcebe6WuY2YnN3di0gjUJdqjERAxFOBSHJM83H6bgsn++YP++xjj/3QC32PEd4
	 GsdEDrhydWObIdBvdJAQQN5mUGyMmAXFw5d70QkLWr17c1b8VQ3DL1Yrolrf/pC9SYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=NEjzeRqN;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D743A606A31D
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D743A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=NEjzeRqN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797265673; bh=9aEQ5VGFyrKFlCTTJ3oLDxOP526Eaa/X8b6376bun1o=;
	h=From:To:Cc:Subject:Date:From;
	b=NEjzeRqN+NuJU9UUG3SHhDkaZzRFLedxf7mCrHZgXFOqISi0Joz4pUPX3MsX0zz7H
	 plhzrrfapyq92k15Ws1MRJ7TGtW5puZmdY121Xi7/rPXu1YBoKquFFzAFqX8TEKNOa
	 U5/PmaNMZr3WcEBv+l9O6AcyxPPQA+bdqjRZrn+M=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jp5FP17g2z9sQN;
	Mon, 14 Dec 2026 16:27:53 +0000 (UTC)
X-Riseup-User-ID: 8C0C89D8B65F0EB956AC9A4C08129BC7779584031448012A836963A535F22429
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jp5FL37lnz5vh7;
	Mon, 14 Dec 2026 16:27:49 +0000 (UTC)
From: Rany Hany <rany_hany@riseup.net>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: John Crispin <john@phrozen.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Rany Hany <rany_hany@riseup.net>
Subject: [PATCH v2 0/3] Fix MT7621 restart deadlock
Date: Mon, 14 Dec 2026 18:26:45 +0200
Message-ID: <20261214162648.19704-1-rany_hany@riseup.net>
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

These patches fix a reboot hang on some MT7621 devices. Tested on
ASUS RT-AX53U.

Changes in v2:
- Move the core clock gating from stop_this_cpu() to the ralink
  restart handler, as suggested by Thomas [1].

v1: https://lore.kernel.org/linux-mips/20260405235956.79535-1-rany_hany@riseup.net/
[1] https://lore.kernel.org/linux-mips/afmSpLBEb2OemYRY@alpha.franken.de/

Rany Hany (3):
  MIPS: Stop secondary CPUs before platform restart/halt/poweroff
  MIPS: SMP: Wait for secondary CPUs to stop in smp_send_stop()
  MIPS: ralink: Gate other cores before restart

 arch/mips/kernel/reset.c | 19 +++++++++++--------
 arch/mips/kernel/smp.c   | 10 ++++++++++
 arch/mips/ralink/reset.c | 23 +++++++++++++++++++++++
 3 files changed, 44 insertions(+), 8 deletions(-)

-- 
2.56.1

