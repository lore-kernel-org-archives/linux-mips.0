Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759587;
	b=VlT2murW5dTwmy+m+cxoDtcbtWWOBzUaxXG6LrvEbvZwUdcbRVEIN40HFYRDjq5TqPUd
	 YHSfpnlnGOr6WHg6wk5g3i0z5a7NKvkTw2yAun+haXqSecZdY1YsiZEL8dAb71iinDjUG
	 boZr5DIICldnavh4kyX+6wpzxKNntg/M0iMJCcE+6qDZi1IGeJA/Qj1x/iF35NIUB4E1k
	 LC98spXqIuI9r/ED5oHQJSEmQZmADE5MJ2qOhEq5AzSJVYvECotxE5TOECmxzTor+cnY8
	 l2DozE++VJTJK0lPKj4TlR6hX+ruVpsAOzVCSkKp4hmkAwTkBKPs8vSEd2RDlh/QNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759587;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GHz3ZkO3/vE5v25dsNe0ffr5/IlDpMTIrlOH4iSUOMQ=;
	b=PsQIdU9jEhnstCQA5IPrvxQIrP4cr0AIXQsaCsqL8OOElY3RnqNJsAKVkARXuNbAxlup
	 6BKDSi1IacK2NfwsBPnhFeMb7JghovExjzvOpo0mtK3jwbk11Yq6HEhs0z7gRPsMPD0yd
	 73yCfE4RFILac6eV57k0cjhK//ZyjoZNZxsd6WK8xVRGPGknNbfn0K+AccZ/iqLr5RUhL
	 rBM/fHHPgh/f8i7cb3rj+Bh8P/pyl2nsIZ7XFnyF9OnI86AhfAAIlUQb1Ktmm6hoQKs70
	 X9ygzK7gfapqLYn1nhcFnULm9+bUENdGRdyCkCDyRKlUIAxkBNpU/pbcLHMCN5C8YtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PpVcpHBU;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA6F606A31A;
	Sun, 20 Dec 2026 09:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PpVcpHBU
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 9E62C1300151;
	Sun, 20 Dec 2026 04:39:45 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 04:39:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797759585; x=
	1797763185; bh=GHz3ZkO3/vE5v25dsNe0ffr5/IlDpMTIrlOH4iSUOMQ=; b=P
	pVcpHBUi9UF15KHCTggxaeuiLuzR/LgN7m1Fv0oA/8r7RJm4cuF0hWB56TZ1nO8A
	RyWySoanHLaeT9dBq8Gw/bxsAhnBbTHORgmO+1nTsTKW4rFb1mjFK1by1M2sy8Sj
	Sgo3kZF85GkP/xfIFrqvyx1KZnA4qZ1JnPlNj9WnCADr70p+F4Gng3ZrfWyAfay0
	tmznPk6gddcuLZ8NOFaQBtpM6bBhysaZvSx3C2oU/GqciJRfPuyMLgLC9jGNndL/
	VveKRV3vwgQ6cq+svR5H9QUwGrR2K5mDNqshdUjQrPJIwKI+3Jj1CAcmTfxPrSfc
	dMaSyEgsRw6ymRGguSljQ==
X-ME-Sender: <xms:XaIna30qz4Sz5E5tVqyQDiJt3Ld3BijSaYl1PfGXYmMXt9h1goJoBA>
    <xme:XaInaw45LBnB_8cW7-1TqRDS0oyfcAgCTquUpE0FyeTEOfgZGNuArTIsnx288066r
    PVxs3Kmxs3o-Pw6WqbiQ940Z5WjpIlnGaytDj-BKABmqa2i0jsM7Fl->
X-ME-Proxy-Cause: dmFkZTEO73bhySZpUk797vbFfaC42VklIKvgEs2BhqijOKildVYO0iKDj2zTH/sshRVyWs
    QMBKUuqnIWqAXTt3LPbC7CSWy27XMSR22AP4HB78EWR685va+8mXJURSEw9mouUv/ZD3Rs
    w2QSUQY9aepYnnkzal/gmN1QjMWCbKUwe3mQp2+hsWSgtBzxDrf/nVO+AniDiUWHEKd1SN
    Ne6FqyuoUlaf+9Qe0feQUxuOPjTfDYrfDAtS/nFO1Z4LBciH6SfSE3B0P+U6iF+y6nMxPR
    Fy4iL4unNDQOtWu2hUhm3h5W0oEDVST7l5/5fQkKbvpMZ7TRfIgJtm4RxnX/MPkgqYConX
    igSdvHSnkwn/fn4eYDLTzu1IA1gIbP6MRzIeYEOTdgTwahVeDgxS3gFb/2XMTmE3c/t6gP
    LFZmNKQR+1WkMheC9TJlAvSyw78gLAuPrfFcds68slNB+JHgdben2MhAkm+bpjhPgtXuX3
    fCxPwdc6QzspP0ICLOTC4DuoWEXyxgFa5Evk5SgjGHinJZ8CVvgKzWVICnrp1k6IJh42LY
    ckPRApsj1j1MRGU+BJ+1HEQlWcBbEd/pH85o0WP1HUK2kOo7e9xqsaIymi95eI6i6zPHqR
    eocNaJQ3q85A7ait4kiiyEyvzD1TmNx6f8Dx3QKG0ycu/L1fz5ZDyjQ2P5Hg
X-ME-Proxy: <xmx:XqIna4kp8o9CIb0FDK2OKQEfrscIsLPu8cjbDQZTbETax_ArPCix0g>
    <xmx:XqIna6albCbRHgzoPPIl61woX1KZhG-jqmOlD_E9sVAgnVrqIbLKVQ>
    <xmx:XqIna6SAOymBEvfBeEDAgoFVX_kZwcsGgeEzoevNrv4OkSH0B4DN6A>
    <xmx:XqIna0vTpeBc2z_B5ICh9Lo-FvPY9oPRqnQHVcs9ZzpfbCQ1UsxcuA>
    <xmx:YKIna0DmrszwmCcq9UhsklA8BFQ8ZFv793QMPrNDEi5Oi2CTlR1Xt8Ud>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 11D2FF8009E; Sun, 20 Dec 2026 04:39:41 -0500 (EST)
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
X-ThreadId: AsVr-CnpTBNw
Date: Sun, 20 Dec 2026 10:39:20 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Florian Fainelli" <f.fainelli@gmail.com>
Cc: kaloz@kernel.org, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 "open list" <linux-kernel@vger.kernel.org>, linux-mips@vger.kernel.org
Message-Id: <0019dc03-1189-4255-97a5-6ae000bc41e9@app.fastmail.com>
In-Reply-To: <20261219201231.1920984-1-f.fainelli@gmail.com>
References: <20261219201231.1920984-1-f.fainelli@gmail.com>
Subject: Re: [PATCH] MIPS: Use the generic exception table header
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026, at 21:12, Florian Fainelli wrote:
> MIPS uses the same pair of unsigned long addresses and the same
> fixup_exception() prototype as asm-generic/extable.h. Only the name
> of the second field differs.
>
> Drop the private header and have Kbuild generate the wrapper. Use
> entry->fixup in fixup_exception() and do_be() for the address at
> which to resume execution. This preserves the layout of both the
> exception and data bus error tables.
>
> With CONFIG_MODVERSIONS and genksyms, the field rename changes the
> module_layout CRC, so versioned modules need to be rebuilt.
>
> Boot tests on 32-bit and 64-bit MIPS hardware and QEMU confirmed that
> faulting user accesses still return -EFAULT. The generated code and
> exception tables were unchanged.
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
