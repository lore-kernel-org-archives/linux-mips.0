Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.212.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810436;
	b=TvoaJzLUOrZSd2Ausch8653OaMCrVYoRRZjpyFV4kVWz4nhYSlDcWd9VAa256g6++Tot
	 sblfzjj0Eg0XW2qHXWMb7xtRlnwl0BC5TUOHNIwv36SSO5Ie5IoU8r+eEeHR7o1EmW1m0
	 bPAxvHHFkAdIv+gbCwqWDu5UmWJNXOE3X41vq5fbIiDLM8gM35K1Exl8HvfY569/HQTmZ
	 RrbMG/McfS2Pfo/H+3mXd1yEEug9J/hvZrgmjtWBjFai5sxA8fbRV8C727nIkLBJwPHba
	 bsWUpdFK1ERClrN40t7Ciko+g3Ykf7eHytYiHZ/OyorRlUoK4b5Lah3CNgRsUP4bf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810436;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:Date:
	 From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=r4XCESTZNxgWdSwc3Ex4mPxnCiqOzXM3I1tR9IMd+y0=;
	b=qnVyUtcpVl8TWE0cUt2oJaEVOpswiZIobmKYA48Tu51M5w6uWtJZLvvtI6DYKQU7qaUh
	 l7dRomi+eJkEz+Tmunon3Wn+fur7iovWBKkwhaFpblQmWJIp5QTwXKIVpFWBVZV1EM4Qs
	 juq59kYnRBCrD6FH4NOZAqzxH5cD+bWWs1ECEkR638YChxbdFIRHtqYOdxTDWaXYwaWRn
	 IX+CjxO7vfoPSuXg4yuBdHvtUDFy/Xgd08R7scO/eAAPQ2JrZiwF/bob9weZ2o77v1gFy
	 vRdgW1CrmVA5tShZaoGKMu5lZjfOChfW6oXEn/P646dzc1ox3RB+CFEvOEZ4zXuhhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ravnborg.org;
	spf=none smtp.mailfrom=ravnborg.org;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b=XZx12yR3;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=sKBTtJ4u;
	arc=none smtp.remote-ip=46.30.212.11
Received: from mailrelay-egress18.pub.mailoutpod3-cph3.one.com (mailrelay-egress18.pub.mailoutpod3-cph3.one.com [46.30.212.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A28606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 13:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ravnborg.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ravnborg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ravnborg.org header.i=@ravnborg.org header.a=rsa-sha256 header.s=rsa2 header.b=XZx12yR3;
	dkim=pass header.d=ravnborg.org header.i=@ravnborg.org header.a=ed25519-sha256 header.s=ed2 header.b=sKBTtJ4u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798810424; x=1799415224;
	d=ravnborg.org; s=rsa2;
	h=content-type:mime-version:message-id:subject:cc:to:from:date:from;
	bh=r4XCESTZNxgWdSwc3Ex4mPxnCiqOzXM3I1tR9IMd+y0=;
	b=XZx12yR3YA9J7FiiGKKKhAxK0aQde0A2TJ0jw7KfYsXdrxvCUXEqo2syIveJS0Ywt5XdO7EIYAF/b
	 5WaV2leYNwoqW8NsHGlp0D/i/2nfCWvLUzsu6OeLF/g7JDvXkqmyaQPuDT3gOv07E3QPgxR0+scjFn
	 iuqN+Q4MFVfakiw2gox/ySi/4zwGMgoQJ/Zg5dBKBCJtPXm93/k1P93qm5K1VNvsKBs2F66S79xu/t
	 +4verDQQTH9o7+5kV04NM0wm4v0Ty35aOYAmNDhYQAVTg/XKcZ7Oy2dAd19F0DNXKP4uknETbF66B2
	 Y/mGDx0YiJF6y96uj+ObPODFA9dkbfg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798810424; x=1799415224;
	d=ravnborg.org; s=ed2;
	h=content-type:mime-version:message-id:subject:cc:to:from:date:from;
	bh=r4XCESTZNxgWdSwc3Ex4mPxnCiqOzXM3I1tR9IMd+y0=;
	b=sKBTtJ4u4me7mJHmZ6X+jHxtN/mU3GepYiP/iw8QlIt5ioxPxrkH0ShIUhXYnx/LnS8Tkw1+uk7Wc
	 7LPDI5SBQ==
X-HalOne-ID: f659eed1-05e7-11f2-b8fa-c1882f71a288
Received: from ravnborg.org (unknown [2a00:fd01:81e9:6100:a3f7:4d28:dd8f:5748])
	by mailrelay4.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id f659eed1-05e7-11f2-b8fa-c1882f71a288;
	Fri, 01 Jan 2027 13:33:44 +0000 (UTC)
Date: Fri, 1 Jan 2027 14:33:43 +0100
From: Sam Ravnborg <sam@ravnborg.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Cercueil <paul@crapouillou.net>, linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: Ingenic: Use uncached memory for write-combine on
 JZ4770
Message-ID: <20270101133343.GA380140@ravnborg.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

JZ4770 has an L2 cache, and data written to a write-combine mapping can
stay there, so devices read old data from memory. On an RG350M the GPU
(etnaviv, GC860) gets wrong vertices in 262 of 300 rounds of a test that
updates a vertex buffer. With this change there are none.

Reading from such a mapping is as fast as reading from cached memory
(344 MB/s, uncached memory has 34 MB/s), so it really is cached.

Use uncached memory instead. Writing single words is slower, 83 MB/s
instead of 131 MB/s. There is no difference for memcpy().

JZ4775 shares the code and the L2 cache, but is not tested. The older SoCs
without an L2 cache are not changed.

This is an LLM assisted patch that was done when working on verifying
dEQP fixes for Mesa.

Fixes: 9be5f3e92ed5 ("MIPS: ingenic: Initial JZ4770 support")
Cc: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: linux-mips@vger.kernel.org
Signed-off-by: Sam Ravnborg <sam@ravnborg.org>
---
 arch/mips/mm/sc-mips.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/mips/mm/sc-mips.c b/arch/mips/mm/sc-mips.c
index 06ec304ad4d1..ab34f5cfd0ec 100644
--- a/arch/mips/mm/sc-mips.c
+++ b/arch/mips/mm/sc-mips.c
@@ -230,6 +230,11 @@ static inline int mips_sc_probe(void)
 		case MACH_INGENIC_JZ4770:
 		case MACH_INGENIC_JZ4775:
 			c->scache.ways = 4;
+			/*
+			 * Write-combined writes stay in the L2 cache, and
+			 * devices don't see them.
+			 */
+			c->writecombine = _CACHE_UNCACHED;
 			break;
 
 		/*
-- 
2.53.0

