Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759248;
	b=Sq1bE7wmYWr7wCOYqm5CCe4LpyDCWajsCvOlQ1wOvz4e5DsB4jme8FOxPzWUvkeOS2Av
	 HxQb334YFs1ImuWMQYpuiwTulb41KNOZ7pdEFdQi0kcJGm84CXhvHCttfiIvVMsaGHl09
	 jxT+bxOoL0CY48xeyCZ48AKsK/9gpUyXu2Mpo+l50PDmrJJ9yF7/Pj/orlU1i5MBxgmDT
	 fPB8nkoDclJ6qLVfe72BWcnsJwA7EwRA3pygPGqAo2R5lT6lVzU/kUHSVQBdLncF3rbW4
	 5LVCB7U7Q8hA/g6sP3cwWnFHHuIiLts76ewQut+LwCR4Elsi3yCkzztwukFvPYk1P7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759248;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MHYJFQ+HD4UfO5R/cmJzSNJPJbxxEprRExA+yje+MJM=;
	b=fE2H7rOuiL0BsFdG52BghXdtyPxTZY1EPrkWDr/f/JyhFv/AYjwXP/mtySl7Rcy6mkAL
	 +PEsfcMvHFqhJSWhp6gVnSOre/Tjfx4zpwPv+/YsYLkVFw4s6u4RdHcMzdk872fNCL/2y
	 w82NMJ+Y7rQY43E6EknSMOxvDeA2SXb3UAh10zzMUIGmedgIKVGcoGHd54Tu0VH/DuXkV
	 9ds4HwWYiiafS5Ug2O+fy4rk6ObLwUEY950+Oedgaj42wfyY3qn+auvwuO82jB/9clXTP
	 5AoCzbQLIfyCUd29ynwVzwhD06HspVmuSoicFtMRDnswJdnVb2qfPFm1CZEhyegIXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fR0GX6aN;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE743606A325;
	Sun, 20 Dec 2026 09:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE743606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fR0GX6aN
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 48FB213000EB;
	Sun, 20 Dec 2026 04:34:05 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 04:34:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797759244; x=
	1797762844; bh=MHYJFQ+HD4UfO5R/cmJzSNJPJbxxEprRExA+yje+MJM=; b=f
	R0GX6aNRVSQOQIvkIY++z7M64MnOcIkrI/M48AyN47owCVDxMp+W+wAFVQRGNdtw
	IjDCidkiiEeM2cRN+S31LyI2BaP1EFEMmrukfdG8E7C6llPgtKFExc/kaJFkmm9E
	PXxcghE99kYpF4TE7kcOIQXxsGNxN/pzvH/F2b9wxERElK4p6hoB4kTS+rJQicI9
	eMSHMLdCLAm7EY/DqzQXItjk+klK0znRZjxqyn0RvfXzkXiFhsSATgMQ71pWZE59
	2VBRWTfpnamrv8YGrjChFx00xxWfatI0P/UEEQRqGQQ9cBSjV0PCYWU0/d/5LVoC
	xh5h6a1yMBmfpeWi6UBmQ==
X-ME-Sender: <xms:BqEna1o0GjYeIJheHFiilj9MJCjZCfui_TSgbZh5dt2QcCkZF0uh4w>
    <xme:BqEnayf6t76vtyiHtRuMsdylHh6yCp00EV9UXUtHrvVK166X8AlcCB7fOFDMIvpyy
    BvQeUqVZUa568v1TTb4G4jIXVHC7aDgy4XLu_6F13jThiogxBAJb9LP>
X-ME-Proxy-Cause: dmFkZTFFcbQpdTiJ432VNxY1lYNZ9FEICcI49xxdI1SLUPPj6zqUS/JB0xTwfjNts4k4o5
    IF/aCKO5ze28UIhWposSikkpcKgoMdK2ExzspC+cWXac3sD7ngkrGVQYKkLG8AVdH1jSM8
    sidj+2HuFOwhhJX7+xnGEKN9IJJUDSwaD8DgWqSDLp1rbhvmsicHCQsTIEHvmhUgmOQKi0
    QcaAq2lZtFSrriX06+2eICJAByH+15l6XTJzGVIkQgyYum0jNbd9rfVZ5WwLYdoG/3e/X7
    b4v90anIXbvlMTudPaCVpwoVg7inSXAcH92DMe7195j+4tJnlsI0MjZkZccVrUG6cGh5FW
    UuH/2N5WFVd7/2LIvrtEI4Ep9sY3yAaiRzwZV5lMoKGmHcm6HO/Z6iC+o5LQz5LuIz4rSK
    MdM+vu0EgPQK1NKFMBLxIexOAAS6mUw62KzPiD6tI4nNS342NNprxShx9nmjWGlMFO6uD+
    dwLJAqdZjtw4bOhVpA99xSktXGkBoGW5OcTZQuTPYIwQkMgpVE9XtjYxRfTgvYiwBiYzs0
    L+OyFT47PHEh1wdMwgNrlPglmAJ/nGWU0cowUPiiARcF44lPfJCkf+C4C55xryN0HGUs3t
    NyD2EbuBBripk5ZawTTLDdsSqauJIKTJUl5tEOUP5/FhxvtP5LRcJPjTusVA
X-ME-Proxy: <xmx:CKEna9bOkByid0WPpq2dwBvSbUju1UyLZVQUPx5dVB4LXYvqYFzv1Q>
    <xmx:CKEna4FIiiJirtzT2_-BZDIveDexlOQzuUjZQFZfcCAGomJMd5qkBg>
    <xmx:CKEna4kSaG5EpCfdmBIj5u0AvxPUtpG4ARg-kJETJlL_SKx9WdHWZA>
    <xmx:CKEna9BBw5faqrYWN54GoMa6I_-GIr_Sj7JR-uePqld6SheYFjsQgw>
    <xmx:DKEnay9qHJmvnkcWfOZVgkqhnxr9S-CnKJOkqAxwqRvUwC38fo4oO0Kz>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 904D1F8009E; Sun, 20 Dec 2026 04:33:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjsfC2kl-pZw
Date: Sun, 20 Dec 2026 10:33:38 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Florian Fainelli" <f.fainelli@gmail.com>
Cc: kaloz@kernel.org, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Waiman Long" <longman@redhat.com>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "open list" <linux-kernel@vger.kernel.org>, linux-mips@vger.kernel.org
Message-Id: <4afa04af-90cb-4482-a808-d481afcb064f@app.fastmail.com>
In-Reply-To: <20261220035756.2477788-1-f.fainelli@gmail.com>
References: <20261220035756.2477788-1-f.fainelli@gmail.com>
Subject: Re: [PATCH] MIPS: Use the generic spinlock types header
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Florian,

Thanks for your patch!

On Sun, Dec 20, 2026, at 04:57, Florian Fainelli wrote:
> The MIPS spinlock_types.h includes the generic queued spinlock and
> queued rwlock types in the same order as asm-generic/spinlock_types.h.
> Use the Kbuild-generated wrapper and drop the duplicate header.
>
> Keep the MIPS queued_spin_release() implementation in asm/spinlock.h
> for its mmiowb() before releasing the lock.

That's just a FYI, as it doesn't have any impact on the patch, right?

>
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
