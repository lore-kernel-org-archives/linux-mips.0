Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604389;
	b=Ti4Uan04se2BYqhVj/HG9P3TE5EEoXRzsSmiTyVK1KUNfuTBfQAzC8qjwiCVaRLEK6rB
	 JL7yaSU9FBdSg3Hg+lXucAQdoH9khOzkKemZZirDgeD1ciaXCLC52sMySJFPE937GAibo
	 U9SUgvju6P+kDOUIwWeCMaO42EiHARZmUTCThRGyOUXp5YiA17kkEu4JNUgmOhpCU2FYZ
	 iDVEg62a5I/TC5uNP41YOq2BsRj6354W010yR1Uv4s0boTZpwqArR2nizWHa4hMHdNA6v
	 l1HRN4rCauMOAtMIRaw3xAx3Z0cgD7cpWm/Tm6xCNjQXL2NmM88iP6TSONT8cACDQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
	b=YtocSrmEVFm9WNhxXZwvpZ7wSmnW/HIEExTxKaWyXwzDUnXVJV1nSQBLuGGgoZ4p5b2E
	 IKZXIdLfrS1t2tJydCVdV7+TNlsqzlHpTkzG5Nu3KRcoxEmrLsymfvgFKrkaSlQQzpmQ3
	 DZSb5xBe/ULrMycve46vr/TvPYAgMUdf+Zx09PM2W7qwPt3NDxfJioG5+5SjDaazbUeCL
	 UXRc3rQ5r1QzWuWTRJ5L4KHmnMOuJZrWFvN0gfiJCKFSuBpMo3PiZ8HPrj50t711hsxQX
	 2BW/Fk8xnolJyzN5YK4O2nz8odlO3BWBoEDzZ2DVPxgBrnEUrlOR5QYjvRsbwyFS+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YftLA8dw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1674E606A32E
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 14:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1674E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YftLA8dw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5140095e9.1
        for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 06:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604387; x=1798209187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=YftLA8dwethr/dyn4dwDKgRPcupZDw7pFqVBe1/awCEwPwCzEQ0Sf14ZMVVh2ayzae
         7mRfPHdm9P8fAM2H/Tl1ClOhnJTGOMbHBbc4SEy//X1hc02VGN0kCtOFQyXlGYB+N1AK
         XkBxGhFVyCz0SUk0f+LgEbS3ZEGGrl8FGf84TGDom6+k02Y5O7cA++zO9FYZ80eRFy5j
         oioJEv1oZUprNmYL5w2fwPFjO02I/BuZ7GzajzUs9m8zX4i2NvmJGFrdvgtQPixnCRYR
         BsBX8H+6n+OwZOVbJgf809Jdm4vta/sZR23brpzAcU/GvfIGY4YISvjb83Dl9HCNhf0s
         Ft5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604387; x=1798209187;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiAzGHBvFAB3jXyHXDXLvNocdDSFgoVgQu8/Xaz7tcs=;
        b=Xp7T5cf92jngxLo+GQ/LIWq9WPHIswN41r4VqnZ2i4PtYE3I+GuOTqLGgoz4haTh5I
         VyBVRwpdKPa7QVq3Gs9jM+jGvekjTzFUhcHx3CWaKfIbHMLiofL3UuyoIPKuwe6n+pwf
         bz4sKtHPvCmEcBCcUp6Rxx//m0A6C3x9Yj3RjV5Qg7xECdsV9cZO2IeEW8u1Tdh9/ZkI
         fwj1+jv0XuxVzRov7OKodBCNOlUtyd/1w/jTVUauYKgWCt9Egp0yNel+g0oPCgkOt1WR
         GUF305Rs5bdCyn2HjpFH5r8knHo1cO27SZsIPGjDhDnomyJI8M+0KSGesZL1FIHQ3RhB
         zPyw==
X-Forwarded-Encrypted: i=1; AL+hErGbjoerGj1iPoPLNbm9MdEkEoGQinx/LPqJBNSKs9ItA+X8ZLANkfVdQ3zTvJnVU1eFZ+hSVz+5Pe0m@vger.kernel.org
X-Gm-Message-State: AB4q+uHtS6wKp6c6fdfnT/MDqwfDhm4ZHL2FudmamraoCE65lJ1KZUuv
	2MQf8KLKypzxzRozeYxNfX133+fWJGeC1Gry7iUfMcFeP5jDPlPZ+j8P
X-Gm-Gg: AZFdTZcNyzXRBaRdw/ajOP1VcNiitCRqqCTzYiviKaACFBRcOr++DxSJilvDmbd7N88
	tU9WIU2LqgOcHX4iewkVjj1uqEWXuBe9yQNQW6wyUQzpoEm0iIGICaJ8Na8fsUZeoB2N0ZhLVlJ
	8T/It1gAPG5IflRlHY476Vg5F97OgxADHwYO7+djTg23Ar+ccA15xIQpNx6kulK511z0oCbYrIV
	zeOewuPowT4r8dDaOEf1u8qVi+LgYn9oQct6CBvQNQjpCFRH5kjLAGCE3OESrAiORDerZApAGmR
	7ZbWJetxkfSuGztnJFUacyDIj1KIc+39+Ez1uTVlQiyQ7w3CLSrAdXmPIwkgU8ARJ5qGc8JjFx6
	Nm7cwG2fBZAC4zircavO00lF6frE8XGCjFB1q4SKtHog/DzPB/DUChCK05jd8JfPrfkXJRXx695
	2BecK4SZn5E3H4+jui06TYVed6OpklcWd9rMQ0tEZguYwFsRIyaws9HIwEoJpw/Dn4svgcuxfFQ
	lyM2fTGOdvftKFzcZIRQg5OLNn+Hlm+rXzNtEDGXkd2poia2gj13rMhyQC+pSrhm1U1CNHmbCfb
	hN0IjPS6Hbx9ZNQwWg8fovAw6tV9Ui9I8PYGkeNBzz7MVOc1FeSUVAizthvCTHF4wAsVkXu1SDQ
	gdU1ZSM1qQ5tle11L3UgJFToZW+6LkvNc
X-Received: by 2002:a05:600c:3b27:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdadde7468mr1780625e9.11.1797604387359;
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm286874965e9.1.2026.12.18.06.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:33:07 -0800 (PST)
Date: Fri, 18 Dec 2026 14:33:05 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: Helge Deller <deller@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, TAKANO
 Mitsuhiro <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, Andreas Schwab <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218143305.7b8d3d8e@pumpkin>
In-Reply-To: <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 14:38:24 +0100
Helge Deller <deller@gmx.de> wrote:

> On 12/18/26 14:28, David Laight wrote:
> > On Thu, 17 Dec 2026 21:39:40 +0100
> > Helge Deller <deller@kernel.org> wrote:
> >   
> >> From: Helge Deller <deller@gmx.de>
> >>
> >> The comment for the msqid64_ds states that:
> >> "On big-endian systems, the lower half [of the 64-bit time entries] is
> >> in the wrong place."
> >>
> >> This is wrong for some big-endian architectures which have an own copy of this
> >> struct and store the 64-bit value at the correct place in high/low layout.
> >>
> >> Drop this statement and add an implementation for 32-bit big-endian targets,
> >> so that upcoming patches can drop the architecture-specific headers and switch
> >> to this generic header instead.  
> > 
> > Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> > for the msg_time fields.  
> 
> It might be "clearer", but that would be very wrong.
> __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> platform. x32 and MIPS n32 seem to be such platforms.

Right, but you have a test that checks for that condition.
So after:
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)

The following are always 64bit

> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)

These are always 32bit

> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else

As are these

> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif

The fields lower down to have to be __kernel_long.

> > And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> 
> Not 100% sure. I kept the __BITS_PER_LONG because it was there before.

If you check sizeof(__kernel_ulong_t) you don't need the architecture checks.
It is also what you actually want to know.
(Since no 64bit arch seems to have a word-swapped time!)

David

>   
> >> Note that this patch does not affect 64-bit architectures since they continue
> >> to use the 64-bit "long" entries.
> >>
> >> Signed-off-by: Helge Deller <deller@gmx.de>
> >> Cc: Arnd Bergmann <arnd@arndb.de>
> >> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> >> Cc: Andreas Schwab <schwab@linux-m68k.org>
> >> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> >> Cc: linux-mips@vger.kernel.org
> >> Cc: linuxppc-dev@lists.ozlabs.org
> >> Cc: linux-parisc@vger.kernel.org
> >> Cc: sparclinux@vger.kernel.org
> >> Cc: Chris Zankel <chris@zankel.net>
> >> Cc: Max Filippov <jcmvbkbc@gmail.com>
> >> ---
> >>   include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
> >>   1 file changed, 35 insertions(+), 22 deletions(-)
> >>
> >> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> >> index 6504d7b741ce..fedbce3e6737 100644
> >> --- a/include/uapi/asm-generic/msgbuf.h
> >> +++ b/include/uapi/asm-generic/msgbuf.h
> >> @@ -11,13 +11,17 @@
> >>    * Note extra padding because this structure is passed back and forth
> >>    * between kernel and user space.
> >>    *
> >> - * msqid64_ds was originally meant to be architecture specific, but
> >> - * everyone just ended up making identical copies without specific
> >> - * optimizations, so we may just as well all use the same one.
> >> - *
> >>    * 64 bit architectures use a 64-bit long time field here, while
> >>    * 32 bit architectures have a pair of unsigned long values.
> >> - * On big-endian systems, the lower half is in the wrong place.
> >> + *
> >> + * Note that
> >> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >> + *   userland
> >> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >> + *   __BITS_PER_LONG == 32
> >> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >> + *   sh-be, and arc-be use the low/high layout
> >> + * - x32 uses the same binary layout as 64-bit x86_64
> >>    *
> >>    * Pad space is left for:
> >>    * - 2 miscellaneous 32-bit values  
> > 
> > That pad is 64-bit values for 64-bit kernels
> > (and you might be changing it for n32 (which matters) and x32 (which
> > probably doesn't)  
> 
> Right. I should change this in a v6...
>   
> >> @@ -25,25 +29,34 @@
> >>   
> >>   struct msqid64_ds {
> >>   	struct ipc64_perm msg_perm;
> >> -#if __BITS_PER_LONG == 64
> >> -	long		 msg_stime;	/* last msgsnd time */
> >> -	long		 msg_rtime;	/* last msgrcv time */
> >> -	long		 msg_ctime;	/* last change time */
> >> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_long_t msg_ctime;	/* last change time */  
> > 
> > Any idea why those are signed?  
> 
> No idea. Seems historic.
> 
> Helge
> 
> 
> 
> 
> >> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> >> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> >> +      defined(__sparc__)    || defined(__hppa__)
> >> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime;
> >> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime;
> >> +	__kernel_ulong_t msg_ctime_high; /* last change time */
> >> +	__kernel_ulong_t msg_ctime;
> >>   #else
> >> -	unsigned long	msg_stime;	/* last msgsnd time */
> >> -	unsigned long	msg_stime_high;
> >> -	unsigned long	msg_rtime;	/* last msgrcv time */
> >> -	unsigned long	msg_rtime_high;
> >> -	unsigned long	msg_ctime;	/* last change time */
> >> -	unsigned long	msg_ctime_high;
> >> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
> >> +	__kernel_ulong_t msg_stime_high;
> >> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
> >> +	__kernel_ulong_t msg_rtime_high;
> >> +	__kernel_ulong_t msg_ctime;	/* last change time */
> >> +	__kernel_ulong_t msg_ctime_high;
> >>   #endif
> >> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
> >> -	unsigned long	msg_qnum;	/* number of messages in queue */
> >> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
> >> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> >> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> >> -	unsigned long	 __unused4;
> >> -	unsigned long	 __unused5;
> >> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> >> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> >> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> >> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
> >> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
> >> +	__kernel_ulong_t __unused4;
> >> +	__kernel_ulong_t __unused5;
> >>   };
> >>   
> >>   #endif /* __ASM_GENERIC_MSGBUF_H */  
> >   
> 

