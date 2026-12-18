Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610512;
	b=ahCF7bXSK27i/YBKl5qxYayb5tAED4itJ49Tx8Wyh7bwawYbJVtsG98B/Uxkn+xGEv0J
	 ouLC0SRjv3bN+zEOg7cmMpUerjqEYld9oE+wAKnAGqhEKByxBEK6F90EKg6YVBd4YP3cr
	 uW1bMMti9+4vBPh47eu9jna3evvMsDcWLgoS8Lyh3qZy313pCTrn6ylwXBVMcMSvi1uBd
	 GegoHLluvgVann/eSslHC6LdhGRVtsKDTJhNCRR/AYbFnM5ffZmvSNbTqfNzXeUoNM3MJ
	 NjxnWuMoS7EIteDuYCOYvlqCv+s7kE2fdWYKnPxRyAI5gXVpmS5lXprC9fLZHHhl1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610512;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=;
	b=f/mkuck+UV1yyw1Ndb4irhtDM4hu2uUkEZgf+3vRFqZwIjjOJ8iaN0JdCK1+GDuDLftN
	 Gx/awnA447C5FGGrchMUXdnWXtiXsN7hcQ7PCyftP8TxTCAHTTZkWCXFqs27DEWFW4Lf2
	 VyQMavQBrFreW0Vsc6luDY91zJfBtkCc9u1FLsB+HTxMTVzBa18F+ndKx/SPavqQzsDaz
	 XdJQAS2jUSFerZha8GGAHBJLD6jpAsBmdfN/nWA4L53YUHYDStSjVjF7/WbrsFfj140Dp
	 Kw6nD+VJ1fLYL5hREViYBqFNrPlizsc+IsBhkX7JqRG7u/PykUoRB0jphKvjgrYm+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GZLUNVbz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TeNktOv+;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3C3606A331
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 16:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3C3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GZLUNVbz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TeNktOv+
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 0874EEC025F
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 11:15:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:15:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797610505;
	 x=1797696905; bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=; b=
	GZLUNVbzn5U15Mgu/BGWIj313EOqmR86JCbEgzt4VgwnpR7h92EZx236Wddb3ofk
	gRxSZvJOcMi4UU23X8fSaMz84kwFL3XIAwl9TUtPsIha64EUfpM6TPJjQZZWvcp5
	uQEDSzhimVkuzVVv+v3XQrFzGVS0fXlPGLpVAg7DvgXlXeYKTcDS56+15Gkg6wlc
	vzfmACKOr2uiMetN8BTegYcHWeiStrTjVrRtuPUg0hWJKfsO37cO8snsYDW/sQ40
	tXnMgAcN8ZD/C2ZffSU2uO3Cq42Hr0b/S7l4jMQP8AkVc+HTP9hSE9mWBZ6Pq4cQ
	MyygWSqz9ABA37+HHft3mQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797610505; x=
	1797696905; bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=; b=T
	eNktOv+P6fNEa29r8mRpgxYrDzkn+bmlwkNPzxMr8cl0kv8GfdsrrzDRmjjuYNRj
	y0UMzQrqM/zQQmPSOZZy8okakbyhgblUH2pqP5cxClW1FnKZmFYSII5kWRfdCT6h
	OYCpYxCTiVerWzynUd1dqfBMauMab/8gu6iiKqabJJJpDnB+JFStyTmzjdz3jFY8
	99eeHo2go+4VkRScq9MNmfNyIyiTLc7JvKUZ0HGFQxNURq7yCSZiej9gobs2AYyz
	yj1KKEzeFfOCSWMX9HtofhN0xVUryYNnpBLXfYYIdK/F34dPD+Jv8qZJ2UtLNYDS
	aj4QRwWwPo1K9vKDV8ryQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797610505; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LW1pcHNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:cIobgGEAkLtpMJkMGb6O/kZYqglQSGpRTQa9eNjPc04aHRw
	jkyMNMfXIrKzUSpbMn1LjN9Z02L17tnrvdMoIqruPscIhFLaDhRUqs8+4Hzfx6gd
	9A85GXeqNm9jPjbwfQHmCXqGWfuFSvuPGJ11nhRYuhJcTl0/gGx+3bxPXbsyB6GE
	nitXiFnRsttglcCKsrPYrOlHp0kc+trrs88TfKpOqns0JcEAyVtL3xaHKFvQksNK
	W5NuskvAJeQfc9HFJdVLRyyCyfYHQxCPa8yP2XLmPjWkJ6MifCE0a4Q/PWk1wLYN
	g+watAwn3aCovd5ZXYaMe1ggekrt+5p0ecoIg4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kBc3QIM3ykmTkzKmOH9DzSMlIGbe7YKFv3cU+4I6+3I=:S59Q78XzF+JgD6op+xdjeNxCKFfkyF506gfWonNxq60=;
X-ME-Sender: <xms:A1wla42uAli3vuPRT3PgppBYtY0_lWf_XMo5m1gLqDmS-2s-0vepiw>
    <xme:A1wla97Tge28B7hxTojQsjrBP9dSQsn98qPCC8os20mOyUZE7gGvWdUfZ_HN40I-W
    AlJIMhTgKA7urIoDq-eY0q2AB8GyLWFzQ_Tn0Pa3UJ4WGFz1SZhplC0>
X-ME-Proxy-Cause: dmFkZTEiCeilTM0J26Zoo3z53Zsq7nDGUGI8org2FHFRUGxfrRi7YjjFpb1Rq40LT8WerC
    wSj/YJ45Ddz315pTgoQqbBlvXKbmi+1ZAbWOIdnxOjEdqPdFmkyAjOK9JyYsuVgajqXTen
    PlkZBKZPsDISBjeeappLwNh8xZH9hUleYHtuvf0P/MhsxgQfksmRHxsvjIYsqdm0SZ8o15
    Uv6lHyy97yooKD5vT7KbG89UT6MDSLFuEV+6FMBONJTGOVbq1T4LZMIiY0MaYxGmgG156m
    +vBkpFj25W6WrQUIkGtyaOm6bJoTMuJGAi325XhT7ATdY8jIZki3ul4/fXFoRmtFXe4SMG
    KB7v0OvGXCWZekxmpgBIUGFn74+mlYwJ+aRkD3XE8FqYwCMgUsVP9QZJrE8kKpd0zTOQyn
    vUYBmiRu5oZtfIcVnJwhp4FRVOQyOUrkO+WGNYKSnFf3pOCxNpnB0VFdg7TS4o4DP7X2EF
    gD9lba9unJLkGURhzuXaloBlR7s/cQIYfSsQmm3K7ZBZAHugtoi0Jq/XrY/EfGNYwEkv6A
    ivj95BdreKbJU0ZZDkM0lbtm59rbWRmzbTAGPpwHbgtwuIRptbQuLT0R5XMFNzaUN0qvQk
    jp+fw9512L9FBakIr7hvEwAa4pzlGziGP5zCgxtOUzRa8vD+/mvZwiKHMW5Q
X-ME-Proxy: <xmx:Blwla_hZR-FKMc5iBS61FkzKzr1F2iGfCbhoyK-7aeIhaWwa8i9O0A>
    <xmx:Blwla2460nzlHxPDQFp4meb0EcblJ7ARK5nf8H3w08mJoVgNuPtbvg>
    <xmx:Blwla5QA0Bj4mg2SeCL_OrGtm97rq_6AOwrC_L5ocCR3CB42p_n4ng>
    <xmx:Blwla990hCHAgMk07jFal0IobmOQw1Lc0XQ7GIbcvB6lA_a2OkDJ1A>
    <xmx:CVwla6OXvsehH87NjPr43usySZAt66HL8c8oPKBZD9pEx2UFhWJ2o-Zv>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 634BF32A00A0; Fri, 18 Dec 2026 11:14:59 -0500 (EST)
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
X-ThreadId: AYZaIUTNiTkk
Date: Fri, 18 Dec 2026 17:14:39 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, "Max Filippov" <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org,
 "Chris Zankel" <chris@zankel.net>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linuxppc-dev@lists.ozlabs.org,
 linux-parisc@vger.kernel.org, "TAKANO Mitsuhiro" <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "Andreas Schwab" <schwab@linux-m68k.org>
Message-Id: <615d8080-4dd9-4daa-83ef-2a50ccb87506@app.fastmail.com>
In-Reply-To: <20261218153656.382f5af9@pumpkin>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
 <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
 <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
 <20261218153656.382f5af9@pumpkin>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026, at 16:36, David Laight wrote:
> On Fri, 18 Dec 2026 16:03:50 +0100 "Arnd Bergmann" <arnd@arndb.de> wrote:
>> On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
>> Please just leave x32 out of the change, to make it easier to remove
>> that later along with the other __kernel_ulong_t references, and
>> that means you don't have to pretend that these fields can ever
>> be accessed together on 32-bit architectures.
>
> Doesn't that also mean that the __kernel_long are always just long?
> (which does let you use %lu)

Correct.

>> On new compilers, we could use the
>> builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
>> userspace toolchains.
>
> Would that be wrong for x32?
> Isn't long still 32bits.

Once x32 is gone from the uapi headers, it won't matter any more.

>> >>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
>> >>> + *   sh-be, and arc-be use the low/high layout
>> >>> + * - x32 uses the same binary layout as 64-bit x86_64
>> >>>    *
>> >>>    * Pad space is left for:
>> >>>    * - 2 miscellaneous 32-bit values  
>> >> 
>> >> That pad is 64-bit values for 64-bit kernels
>> >> (and you might be changing it for n32 (which matters) and x32 (which
>> >> probably doesn't)  
>> >
>> > Right. I should change this in a v6...  
>> 
>> In practice we can only use two 32-bit values for any portable
>> extensions. In theory we could use a 'long' or a pointer.
>
> What to glibc and musl have for the pad?

unsigned long int __unused1; __unused2;

> The kernel shouldn't do a RMW that goes beyond the end of the user
> structure - if you are really unlucky it might break something. 

That is obviously true for all userspace access from the kernel.

In this case, musl does put 64-bit copies of the time_t members
at the end:

struct msqid_ds {
        struct ipc_perm msg_perm;
#if _MIPSEL || __MIPSEL || __MIPSEL__
        unsigned long __msg_stime_lo;
        unsigned long __msg_stime_hi;
        unsigned long __msg_rtime_lo;
        unsigned long __msg_rtime_hi;
        unsigned long __msg_ctime_lo;
        unsigned long __msg_ctime_hi;
#else
        unsigned long __msg_stime_hi;
        unsigned long __msg_stime_lo;
        unsigned long __msg_rtime_hi;
        unsigned long __msg_rtime_lo;
        unsigned long __msg_ctime_hi;
        unsigned long __msg_ctime_lo;
#endif
        unsigned long msg_cbytes;
        msgqnum_t msg_qnum;
        msglen_t msg_qbytes;
        pid_t msg_lspid;
        pid_t msg_lrpid;
        unsigned long __unused[2];
        time_t msg_stime;
        time_t msg_rtime;
        time_t msg_ctime;
};

>> >>> @@ -25,25 +29,34 @@
>> >>>   
>> >>>   struct msqid64_ds {
>> >>>   	struct ipc64_perm msg_perm;
>> >>> -#if __BITS_PER_LONG == 64
>> >>> -	long		 msg_stime;	/* last msgsnd time */
>> >>> -	long		 msg_rtime;	/* last msgrcv time */
>> >>> -	long		 msg_ctime;	/* last change time */
>> >>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
>> >>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
>> >>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
>> >>> +	__kernel_long_t msg_ctime;	/* last change time */  
>> >> 
>> >> Any idea why those are signed?  
>> >
>> > No idea. Seems historic.  
>> 
>> The reason is that time_t is signed.
>
> I guess it doesn't matter unless you set the system clock to 1960.
> Splitting signed values in two is a recipe for bugs.
> Especially since the static checkers (and clang?) don't like you
> using shifts (in either direction) on signed values.

This is mostly about code that relies on the type being compatible
in some way, e.g. you may get a warning for incorrect signedness if
you take a pointer of the member and build userspace with -Wextra.

      Arnd
