Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975401;
	b=TCH9uV9DH/fcsM3nD6iH/s6Uy/CoWlXfgbmzae6B4+6pgjauReC71RQFLSWG5l8c8QpW
	 S+NBG3AaMHxYt4wwDL1wSDXi/JD5P84gqYQ5OrDFSqTn4Eu7Hmhl+6H2nN0MfsjmPN7U8
	 WhhBmmWCocawNM50AjxR1edbb7oVgX3TPj/LFTcqnaPALJgqYg+SDXZ9P9PqP9Vao8HY/
	 F60XNGyq8VH+UNcTkkTX52KT/afyj7WOS4VF+YJ5CXH5mlUu5KAeH0/2TiDybJ8mquCAv
	 HUMAd6a/f4RnwUSAN11ll5Nle5dcjr45nlHrcgaUEG5ZHWgKwaBS8oSYqzIrtvsmeIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
	b=J/w8Y2u8YaQ1p+MvXkSU/L5MLOABth46i9PrGsDcsi6ITY4qdmkzz7DyxKAzti9pmQG9
	 sPxfb0x/5+QBNFHNFT3MGWRni81lJCHxeBT5Narrxon2UJdj9kffm2Cc3GjU67yJIzNU+
	 9D5MGJKkHizUUADgnOUu1acPSlmVn4dMOvqvTNT+DxikdBqwf4EkpKCa7ndKcEKU229Ac
	 So/QkvxGI42V+8y6nO5g2Zs0xfVKnD2WlD6xcDSi1ttNI1IrbjxhujOHFlxpB8TRYDz95
	 4zOGlShDdYZAU06DMoCbdBQvtWO6kBEbcZd5MAuyau7EN9mV7SB+mL0aUh4cvoVJ7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A457606A31A
	for <linux-mips@vger.kernel.org>; Tue, 22 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A457606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nw0ivLiY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efb90d8790so784838f8f.0
        for <linux-mips@vger.kernel.org>; Tue, 22 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975398; x=1798580198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=Nw0ivLiYtxZXjSS9uzVxclG0GC/oexQ9mgU6qfmLrpQ6rKxOMhK9Xfm7fBdLGJ1nAv
         TltBLXyqDBLSzCokKoajmCVxIoyuaMXhrly9DB49a4G7BsPr/oFa0ZKFBrM4XvYjfIL3
         enTr+PfZ17OPigZNOVkH3CLUVl+1fv5JtPvBhE7GsQ0WFaTnrRvuxDoZSm8hYMV5tqjm
         0S7cGA/NogIfkMWaDU6XdM+2EZHHgzLjkMpODUBxH2SY1XdY83bj7sa2zc9yWKDBoXSu
         6xi+57G76fDJjTt1bjflx/pIcqDNUZWqRtIHdxbhmHYCU1z6ouqRTOsPstooJV88vKxA
         nCGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975398; x=1798580198;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdxzvIfnFG7HwZmFRDoj1105kh+UKHxrTZA1+MM4ZGY=;
        b=cVvv9JNimyVnZ4OR+oI4qR1ua0iMOQcjthWAB1D1F5eLuQNKNbYVuvijjOWhNobXEa
         3iQB5POdvhb42r6Qlvzu3C2NY0MjKwqSWYM+aVsOyOdwjh3qqz51t5WIvMC5lO3kogZP
         KW0Vb0mxB1FKVR29vQaNDgsZj7/98G1w3vLjfgjs/bGD6eSM2+mv/y5PYx7C7fKQ97qJ
         STC7iu7jcS++19GzqOqcA28m1g29yO3FYUA+84ibgOMhHqWXnLXBwJbOzXoQSDSye6eh
         NUgtW3tTQcMrO/CY7dyrZ8bu5lWzsJwEQ/txeOgQ+i37jnAjL6PDI70odsS9FHf5C3tu
         98Gw==
X-Forwarded-Encrypted: i=1; AL+hErGqKq8GDXE63hLunwQapLEaiPMDo/n9+wFexQPXGLMtB+DLpoOlEzeXPdzFR6/n2Bqu+M4LZeRiqB7z@vger.kernel.org
X-Gm-Message-State: AB4q+uGtaMkKqwJp/2ZDoQHYrGikJM5msuXFy5LTlU6BtRWf3kPVIfFa
	SMicj36uoKJ+xeisqTwoGin/4cm13BWUQxAMKo6Ht3DZVteZnvmTaSIK
X-Gm-Gg: AZFdTZdyheJg88UFJdX4HGs6GQHVkYCGZjhTJlyr77uliBHEOoqY/Lw4koaglQ4pqCu
	YVzSOySbgue/lXa9Fucx0gqNGtLvIAhzjfaCJDZIOrp2gN9f07gEgzyM35Gk5MAeJG41mEDQIuu
	aYd139MvtupL1wetTcG9pZ3gq3KuvhSZ9DHPBW19p9UfyHiNJzjSDbgR8g63lQkpApPnCK25ULz
	d70cLi1nVHkkKtDnRLOi+dqZWrg6RuRQK057UkxSxd+dQ7x+5mpUiFRRFPQREfbIfOnRON2GrTt
	CL1t4IbY+T2kXtwoKK/xdaJazEq8EvS6GOSNxsqKu9SOtUQduD39lF10tRuzuPgxbrFhZhCdbn3
	Qud1CWQ41WVpKeyXxBks1SMMZDAJKF/q0xfdokwPtTQZFwOW3MUoXaglqCrGH5jtLfZ2qQKYTzk
	zOaSIlQQnHAS1Xj3yr12sj88CrD+h5fGEsQ3kzm5Irm2UGwWBtWJnlLO8WyQTf2T8SmgZPTeyeh
	qSujwW+IreMHYh5ADm7IrfUfT8euGgkcG0romKfk3dg7Wgc2vEeURBGCSU+Q0E1N0ESBMdMxMC4
	gRDftEZ5l35CARE0BAe8jxEkV+JQoovoyh56JXSmJZBruMN36jIc7FQtOt2gN5m9l/o+B9wmCQ4
	lepINuA==
X-Received: by 2002:a05:6000:43d7:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4f00ccb5279mr5802820f8f.13.1797975398354;
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm10595394f8f.34.2026.12.22.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:36:38 -0800 (PST)
Date: Tue, 22 Dec 2026 21:36:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Helge Deller <deller@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?=
 <linux@weissschuh.net>, TAKANO Mitsuhiro <takano32@gmail.com>, Chris Zankel
 <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org, Max Filippov
 <jcmvbkbc@gmail.com>, Helge Deller <deller@gmx.de>
Subject: Re: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Message-ID: <20261222213636.10762774@pumpkin>
In-Reply-To: <20261218130054.3105-8-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
	<20261218130054.3105-8-deller@kernel.org>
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

On Fri, 18 Dec 2026 14:00:54 +0100
Helge Deller <deller@kernel.org> wrote:

> From: Helge Deller <deller@gmx.de>
> 
> The generic header can handle x86-32, x86-64 and x32 targets now.

I thought the idea was to leave x32 using its private header until it is
removed.
Then the common header doesn't have to worry about userspace 'long'
being the wrong size?

David


> 
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
>  arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
>  1 file changed, 35 deletions(-)
>  delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h
> 
> diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
> deleted file mode 100644
> index ac83e25bbf37..000000000000
> --- a/arch/x86/include/uapi/asm/msgbuf.h
> +++ /dev/null
> @@ -1,35 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> -#ifndef __ASM_X64_MSGBUF_H
> -#define __ASM_X64_MSGBUF_H
> -
> -#if !defined(__x86_64__) || !defined(__ILP32__)
> -#include <asm-generic/msgbuf.h>
> -#else
> -
> -#include <asm/ipcbuf.h>
> -
> -/*
> - * The msqid64_ds structure for x86 architecture with x32 ABI.
> - *
> - * On x86-32 and x86-64 we can just use the generic definition, but
> - * x32 uses the same binary layout as x86_64, which is different
> - * from other 32-bit architectures.
> - */
> -
> -struct msqid64_ds {
> -	struct ipc64_perm msg_perm;
> -	__kernel_long_t msg_stime;	/* last msgsnd time */
> -	__kernel_long_t msg_rtime;	/* last msgrcv time */
> -	__kernel_long_t msg_ctime;	/* last change time */
> -	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
> -	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
> -	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
> -	__kernel_ulong_t __unused4;
> -	__kernel_ulong_t __unused5;
> -};
> -
> -#endif
> -
> -#endif /* __ASM_GENERIC_MSGBUF_H */

