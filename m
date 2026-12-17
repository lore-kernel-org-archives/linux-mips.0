Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513138;
	b=ZAni+2K6WXCAc1CjIJJZE3GTt0ptIp4URYAqhmp4qOl4r6gYehicuD0SyYCdo5eHeceR
	 JFMUTyy7v4hv6yg4fGSmArAOgmzPDdyuQas55PJVEWcdXicsr/7r1quo+wuyVGJqlhYzX
	 HOF1T6/0zKHIjJ+h2B4InwPmDbMp+PJvkhJLDCc3Z4Ht9mejiIM1eK/wN/AffV15ykY0i
	 doMJF6HIx53iVE4b02Tmp8827lDS4VlpeoQ43+7zs830HVPxsXXyla4ZF1L5EF1g5DtYM
	 LAyaIVl8aHACfAuNfoYlYQnMeAaJWJz/cvHO/5lI2eKEpB6RHu9xjf7k73Nn+mEpjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
	b=nYg0VYPJPNKy9nAN82z0228TV2DbdtoxiYy31ZeHUC2Z88/UPZvURuW1Y1X8RpmhFRhi
	 /bybIY9M5utsR3Sb+Z/y2FAuE52QYhUhda02DB30KcmnJ88gckDwdxGtqEjH75SrxHGef
	 trLDm18ojiqzk554ZG4vWBa2ynAhUG6j2ChnIvKXE3WfJF+mcfOFtyzpnR1GIc8W+vFZ5
	 ELg5zdCzsPrro19PhM+qQ4ufluM082Zm1QAdQUD67SgZGkoDlyAHj+YhY3Jv3S1S/dYmY
	 h7VfHwuhntsZRrIPJNpc5bN3m7cwODQp8EROyeblw6O2u1QWDvRrJVtNIEJ70T5lI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E822E606A329
	for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 13:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E822E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3m7TJT+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4e8cea62795so385137f8f.0
        for <linux-mips@vger.kernel.org>; Thu, 17 Dec 2026 05:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513136; x=1798117936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=g3m7TJT+c88UTZ0q7FVPoxQTg53Bwg+wkPkofPpwMpXY0IYk0ZqgI8aYipRYJ2f2hN
         Vp3nmv5II0LGri48HzHKofXDw0T6WHfqEvESSMsI5nrAy/zLxlQX6jMeZ2NJO6xIWR5d
         l5RJYGO8HB39CHKIP98ID9BWgL0KdO6mBbwmOAhIyLeUF2bVgyWbFU4uWIwI+ubflVy8
         VxBie9Ib0cKcFSZ93gimP/EQbiDXJIazuNt6oBa++mQe3bx1t6vSIXFCsIWD9lA7qF5k
         aiy7kCvzS6IF+6wzPjZFXv3Gf10Z3aqiHrKddP3iN8Y49CqmcpYzsU/Da1PW8CF4t9Kh
         bvVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513136; x=1798117936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiNUua1gJDGf3xCw92bIloia5/NpnOthHUgywLgDKT8=;
        b=yvJJSSSNAB0g00BXy0UhAQWyOeILcNdlFLOIO2ATRQUKGoXxvBtPPAjn37eyZMSJoJ
         AivwFAKgscPGBxXbmwQ923WPLWz0juyYo/mtZzNDV3VP7cYR3qKaxCLlhiFYTwCTdYb0
         5gqoSzj6U2I27IYipqwnmKm1tD2gx74UrYlBJnjOue7lFpF6mk7G0IW6jN+gEw5bUzQx
         +poETRCc5ZDIi8jlIb59jR19baiApk1Og1P2le8Oi232VTIqCcI7+OvwJ60qcy8PHcz8
         w3Hm3/dmw9tW1lULwQGSgKe8ydcUIDPupyvgoolAk5x+jD33YcV+fluPrYMB1RZcSZjo
         XInA==
X-Forwarded-Encrypted: i=1; AL+hErFtbZljOMSw3KxGO9LsrlJvCObYWnsXog0H1XpaeFNpLkLp0X2UpQHuQLVqzfPYK5wCHU7VPP+hVs+h@vger.kernel.org
X-Gm-Message-State: AB4q+uHY7N1BVk7tXwIzn3B0toK0JpyIZn+LnFUhqHRZn9oIYTIvE457
	xCe3TyRmyf6aGrajk2X3WcEyU2HFnt5vKq7VXTjEB/vrzvv5MI1KvxpS
X-Gm-Gg: AZFdTZdkX5WOV5zc5/vIuHeoFAV04iWUo51kvsV0Ed+5+8wtTmi+tQoq1OHl4jUWQm6
	99KJsOimbwMfaQVpfRVDWQDM6/iRSv1+94m78z062FABPx527PrVl00v4Ad86RKIPD+b+pYuR09
	Wg0Pb9KpwtTIjG5Sv707JzTGfFx4LC8Ahom24t5IAtGoJh6ocfabWgXcg+jKgnGvxc3aOp3JZ/Y
	4cq1zQkkP+CXtqNDTn83toisMhEFeM1b52aiy3w7OWFYYa+0NIuSEGIp5du073FpPJos6WAuEhs
	nsniJNs6wp/E9seQJzNXd4pEZEtxbik8CMdmMYdT1usSQ87ItR5Gy8N0/tnIlWWpH1+t2m1kg/M
	T5YyoNTWUoxnBa4lcw4F8JTe9TSWu2FydiQzm8uGd650IUj5ISbyMfhacGzivJhduCNFcrNH8X/
	nAFzwtHVEydWnV7ZL0I5EUEju9/B6MEuwabWYI2h/XyBkX6DxXlFDKPfNjeaHo13ruz7HLpe/RS
	TF0e0/Fn8YfRYKiWj+28mfGaZc2zxk6N0C4VCtufJY2gDFBVMsZZdT/DOOP++zqF7D7bsseYskB
	MR2YTVB7FqcnS4Q1jYKYQqySCAZshrtiI7Fs3TSIPK/z30O2LbLL5OzOrLGnr83mXHUurUzdOV8
	AoQOJWWxL0+I=
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr7030726f8f.6.1797513135945;
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm12576981f8f.24.2026.12.17.05.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 13:12:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: sparclinux@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
 Chris Zankel <chris@zankel.net>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, Max Filippov
 <jcmvbkbc@gmail.com>, linux-parisc@vger.kernel.org, Andreas Schwab
 <schwab@linux-m68k.org>, TAKANO Mitsuhiro <takano32@gmail.com>,
 linux-mips@vger.kernel.org, deller@gmx.de
Subject: Re: [PATCH v2 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
Message-ID: <20261217131210.0c2167de@pumpkin>
In-Reply-To: <20261216213059.23508-2-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
	<20261216213059.23508-2-deller@kernel.org>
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

On Wed, 16 Dec 2026 22:30:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
> 
> This is wrong and does not reflect the reality.
> Most big endian architectures in the tree have an own copy of this struct and
> store the 64-bit value at the correct place (high/low layout).
> 
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so that
> upcoming patches can drop the architecture-specific headers and switch to this
> generic header instead.
> 
> Note that this patch does not affect 64-bit architectures since they continue
> to use the 64-bit "long" entries.

Does that mean there is some 'really horrid (tm)' code for compat calls?

David

> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 17 ++++++++++++-----
>  1 file changed, 12 insertions(+), 5 deletions(-)
> 
> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
> index 6504d7b741ce..8d496ba5423e 100644
> --- a/include/uapi/asm-generic/msgbuf.h
> +++ b/include/uapi/asm-generic/msgbuf.h
> @@ -11,13 +11,11 @@
>   * Note extra padding because this structure is passed back and forth
>   * between kernel and user space.
>   *
> - * msqid64_ds was originally meant to be architecture specific, but
> - * everyone just ended up making identical copies without specific
> - * optimizations, so we may just as well all use the same one.
> - *
>   * 64 bit architectures use a 64-bit long time field here, while
>   * 32 bit architectures have a pair of unsigned long values.
> - * On big-endian systems, the lower half is in the wrong place.
> + *
> + * Note that powerpc uses the high/low layout for both big-endian
> + * and little-endian userland.
>   *
>   * Pad space is left for:
>   * - 2 miscellaneous 32-bit values
> @@ -29,6 +27,15 @@ struct msqid64_ds {
>  	long		 msg_stime;	/* last msgsnd time */
>  	long		 msg_rtime;	/* last msgrcv time */
>  	long		 msg_ctime;	/* last change time */
> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)
> +	unsigned long	msg_stime_high; /* last msgsnd time */
> +	unsigned long	msg_stime;
> +	unsigned long	msg_rtime_high; /* last msgrcv time */
> +	unsigned long	msg_rtime;
> +	unsigned long	msg_ctime_high; /* last change time */
> +	unsigned long	msg_ctime;
>  #else
>  	unsigned long	msg_stime;	/* last msgsnd time */
>  	unsigned long	msg_stime_high;

