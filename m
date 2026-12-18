Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608220;
	b=4QRWuXSQBAZJLxTGMSat86r1Adyu5J3QluP6yah5wKVL0XwQ4eSY+/MXBdF0JOmyd8OS
	 zRw7kX5vbQYRTOD5mcy2bst/20UvLc7r6ECB5HBNnlJzrx2w+Tw0uS9LnURKlA5syS0Hl
	 iUepg/ed1O91azAC2es5xZP95SeSwMCa0tnRRROkbDQ+6mECw+RmzOWKMo/foe7jayiVV
	 xulopGlRQRVuuyVnsVI8ucTVLHUVt+tXvDmxXkAMC9rZBVOjzjXUkEdyr2jeF6qG7ofJp
	 AznkRTY9vkc+lTr52jdCojwgTzyTFMGY4LTHopUdAGz9YtrR0Hx/Ww+ZQC8PzaqlsBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
	b=u62DHxjf9lVeXdfm2YlbqAdDLzCFrFOOnTe0ufuWmrN3PJaO1nTM+1E/312YjTIxHsnD
	 VvUT9UkqZf0iZ9dPLu9/JUHzTErYigr93agVn3FkAR0DrpacNtO1Zy+2sTxJEbVV4xWQ0
	 QeE0IsGhtZD1TI2neq9L2P22OBzMPK4VGtQ+u5XlwCZOrWn/iuiED08FkVvGrDNlbq4Q8
	 AjCeMSfLMhy/9p+dT8bhauPuP1lCHLDmuP6xMvRTNymdLJaacjNKxWTB7ufG8sL5wlBqS
	 94ABN2cu0xXAjwKh0rN+emYKqjV7cOZzaBz4PFcjEtIy1p+YHWJAykd15NZ1w9l+VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iw4WT7YE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB38606A32F
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 15:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iw4WT7YE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso17013135e9.2
        for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 07:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608219; x=1798213019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=iw4WT7YEEowV5+ptvNXkdsxjrO/m4JH7sQfbNtG3JSbT7JtM/CuAbVnPvt9YyfuO9N
         CIVWJSrWymBHEtqS2di5reCWjvprxdGF3HaZsdcgX9IZs4hQM6iSPdPjDHYiFWWJUbTu
         kujWeX8FzJBKTp5FsPQiopqXkeBLrlDBFAsCH1+yKRC+HR0HKzw50gm654XDT2BQ7YWl
         +W60NgbvyS4D88X74mKylRMw4QfS5t+A8vwLhWXCWTBL4W/QX9a62rUnua1lfIKfYL9b
         1eWLEfEKlXHsspEzVxA6EkbB596608RaBQJuaTVqFQDrAYIgy72LMcCjbq8DK8/0HIqi
         xiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608219; x=1798213019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RAEmoKCmox/CG4ZH4ueGFz7vOJrov5PrwxSzEQMBZ7I=;
        b=RauB3QF2j5n6Hy6ib9Lye+N23h5Gx/u4MqueCa2AWgXG4QF8+s/cgBY+mJEzERiEBx
         h5p7gAAPhpnpZSOdgS+lOBFmruos0jj9cKFElNX6G7Circr75rDDyyMKvPJQM77Tf9+4
         Ak99kP7CHDJ295Pe2FIJpyO+jq9m3WaRQq54jfd99Auw+fa+09Hn9jk8RoYc/0RoCU65
         MpVIM3MePigECvX1Z1jM6WcOVTqZJgIuca1YdFGzdZIHubGpdjXMfJyMe9Fz0/pnTaJC
         JmnsuMgYxRNHh4Ob+zAbhNwQT+JuSRqappE2RO3Dz/zMn3TuxeVrCpLzm7wJkUYHjkSc
         E7RQ==
X-Forwarded-Encrypted: i=1; AL+hErGr0WTTsb1XRF0fgXifKdnHFrX36sol5UYR2ixD/tXjDx0qb175tl/wV/9rdO9Bz5+zMiiVS7pIPLcm@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDjU9lvl3qphYXohXfRMQsvEihVsRMkDe68SuQfhio3gHsaLt
	8VJPyg+4IH/0WymU1r9BcjkMdKxfMy5SO3hAAU2oT/JSfZV7+WoBEZMS
X-Gm-Gg: AZFdTZerriNU1o0Fu+9iEsp1QAmrtIAaKwS7RIwKmge1cqoBHr7deY1bq08nOuQK4tU
	YimFTKtVmxb2YBwUYf28H2fInzG/W9a3QUaiZWQ03R/FDLYZg13t9HWyDX/eUjIT0VxfLkDapK0
	SLK+6OZSXhOD65o1YYbnSJvBXds4R9jVXgg8oRowj+biRKV+pelmF5ej5OfZYWw73847fYgOT5D
	IQ/yLNsXPlxMDKpSO8eVNPqOgx7EZOi9M72CnFKRNbEx+N1WQ60ZqeEMRV948XvW9B9chLoEHGz
	c5Xv8FjgqvdX87bMX3RWZMbaRZkwnps3GvwtPxeRWLX92AC2fOZLEiFJUJlkNhDxyRCLelHNtJT
	bqSxJ4J69sZpbQs7yDLU9Iaqjq+yjWfdnXZL/0yAKQoQcJGd3chW+Lv9d87/vIBOnEgAGtAVBSE
	pR+ejkmIgZ1RwNt/O2ktaWLvBoxx7H5tczTpt8YO3+hun41oNAPQRQWUWuZv/fL3zXzJvSuoW2+
	rVGw+H1TUSWGYJW0PzYvg1shflPIkvJ8/7dNDgDaDpWZzuNgWfx9Iry7pK82LK+A600o4LOZc31
	+a7SwEyhA6Oi7T3MC/tIyxbDaFzLTIEvZcto3FwMS2NCIMpVquw1I4Awrq2xaEeE2shBebFTeKJ
	YC+xamfqbUkEp
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id 5b1f17b1804b1-4bda5ee1f50mr48682765e9.4.1797608218606;
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm3558925e9.0.2026.12.18.07.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:36:58 -0800 (PST)
Date: Fri, 18 Dec 2026 15:36:56 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, "Max Filippov" <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, "Chris Zankel"
 <chris@zankel.net>, "Geert Uytterhoeven" <geert@linux-m68k.org>,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, "TAKANO
 Mitsuhiro" <takano32@gmail.com>, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, "Andreas Schwab" <schwab@linux-m68k.org>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261218153656.382f5af9@pumpkin>
In-Reply-To: <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
References: <20261217203946.4540-1-deller@kernel.org>
	<20261217203946.4540-2-deller@kernel.org>
	<20261218132811.70a09a6a@pumpkin>
	<94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
	<9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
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

On Fri, 18 Dec 2026 16:03:50 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

> On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
> > On 12/18/26 14:28, David Laight wrote:  
> >> On Thu, 17 Dec 2026 21:39:40 +0100
> >> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> >> for the msg_time fields.  
> >
> > It might be "clearer", but that would be very wrong.
> > __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> > platform. x32 and MIPS n32 seem to be such platforms.  
> 
> It's only x32, and that is probably going away in the next merge window.
> MIPS n32 has the normal 32-bit __kernel_{u,}long_t.

That means that n32 needs to be excluded from the initial check and
select the correct one of the two 32-bit options.
See bit lower down...

> 
> Please just leave x32 out of the change, to make it easier to remove
> that later along with the other __kernel_ulong_t references, and
> that means you don't have to pretend that these fields can ever
> be accessed together on 32-bit architectures.

Doesn't that also mean that the __kernel_long are always just long?
(which does let you use %lu)

> Note that things are more complicated for shmbuf.h which only has 48-bit
> timestamps on mips32 and sembuf.h, which has 64-bit timestamps but
> has the upper bits out of sequence there.
> 
> >> And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.  
> >
> > Not 100% sure. I kept the __BITS_PER_LONG because it was there before.  
> 
> You cannot use sizeof() checks in preprocessor conditionals, so __BITS_PER_LONG
> is the correct thing to check for.

Brain-slap...

> On new compilers, we could use the
> builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
> userspace toolchains.

Would that be wrong for x32?
Isn't long still 32bits.

> 
> >>> + * Note that
> >>> + * - powerpc uses the high/low layout for both big-endian and little-endian
> >>> + *   userland
> >>> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
> >>> + *   __BITS_PER_LONG == 32  
> 
> It looks like this was the case until 2019, but I broke the uapi header
> with commit caf5e32d4ea7 ("y2038: ipc: remove __kernel_time_t reference
> from headers"), failing to realize that __mips64 was defined on n32.
> 
> I checked glibc and musl, both of which have their own definition for
> msqid64_ds that matches the compat_msqid64_ds layout that is actually
> being used for n32, so neither kernel nor userspace actually used the
> broken definition.
> 
> >>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
> >>> + *   sh-be, and arc-be use the low/high layout
> >>> + * - x32 uses the same binary layout as 64-bit x86_64
> >>>    *
> >>>    * Pad space is left for:
> >>>    * - 2 miscellaneous 32-bit values  
> >> 
> >> That pad is 64-bit values for 64-bit kernels
> >> (and you might be changing it for n32 (which matters) and x32 (which
> >> probably doesn't)  
> >
> > Right. I should change this in a v6...  
> 
> In practice we can only use two 32-bit values for any portable
> extensions. In theory we could use a 'long' or a pointer.

What to glibc and musl have for the pad?
The kernel shouldn't do a RMW that goes beyond the end of the user
structure - if you are really unlucky it might break something. 

> 
> >>> @@ -25,25 +29,34 @@
> >>>   
> >>>   struct msqid64_ds {
> >>>   	struct ipc64_perm msg_perm;
> >>> -#if __BITS_PER_LONG == 64
> >>> -	long		 msg_stime;	/* last msgsnd time */
> >>> -	long		 msg_rtime;	/* last msgrcv time */
> >>> -	long		 msg_ctime;	/* last change time */
> >>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
> >>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
> >>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
> >>> +	__kernel_long_t msg_ctime;	/* last change time */  
> >> 
> >> Any idea why those are signed?  
> >
> > No idea. Seems historic.  
> 
> The reason is that time_t is signed.

I guess it doesn't matter unless you set the system clock to 1960.
Splitting signed values in two is a recipe for bugs.
Especially since the static checkers (and clang?) don't like you
using shifts (in either direction) on signed values.

(I wish they wouldn't, it is only a problem for non 2's compliment
systems (which I think the next C standard requires and I don't think
gcc or clang support), and cpu without a sign replicating right shift
(nothing I know of for the last 50 years). Next they'll be warning
about memset() of structures containing pointers because NULL need
not be the all-zero bit pattern.)

David

> 
>     Arnd

