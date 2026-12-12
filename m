Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.133.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071941;
	b=SIZoQlrCdARcrO5oNln+hXzi+GUzsjDMA8uiVpnTtmy+dQKK09f1IPlQyHKBSsaLfJY3
	 eEeZWhjNvBgcK9QtdtC/5UwDimmrAsNPiaxXpzkraj32N2AcjqDevtBe8xjnozoXwJ2ra
	 r5P2n438mK3TOLqE5ZYpC7ZS+Z+BYWLcbwzfJ86RMygb/TCB0ccW2FT9J5IHznWyhrDBL
	 544j7JQF9qDoUd4Ly0mgyIFZLIxaxCAC0Z0ODW9LKKl5/jhByIBiXb/HgDrFHF0XR6B3F
	 YFvIP5saZOjTRDeyaVL4X3fTR5uD6ArGFiC1kXbhj/Gp9VPIdhiFHKIUJaYxAnmUGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071941;
	h=DMARC-Filter:Received:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=3tHaRR434gCby68Iyk4tFOEgAxtUOgfLqFY+DovSbPU=;
	b=qlx6ayuQlOPqlfBUmrFEullMxfPLPIGM/2dqBmmc5Ww+R8ObQP2a3GeZm5nG16ZUHA2r
	 93NCS7w7iH4/TKCpHx56btoo8Vg9KkyxPPAkQatTEHA5YRgpFAs6dtbBvJpFO7BpY8tC1
	 5lKDEQi+eTpUb6M/sWurojsgc13QhmNlwDbD2fUag9GRQlTW2DCR0+SjWYt8RCIMRaajO
	 yBgAqnEcett8m2wEVSEnu0ok48Losw0b/rXM8nLqbVouVfcJAvvpdm5D3cu308LWZwmYv
	 g8AuQhSj2Yt4x5FRXivuGoVyoQOxTciP63uereQbRdtcL1eW2V1LicxotrbrUSaAPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=orcam.me.uk;
	spf=none smtp.mailfrom=orcam.me.uk;
	arc=none smtp.remote-ip=78.133.224.34
Received: from angie.orcam.me.uk (angie.orcam.me.uk [78.133.224.34])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63978606A327
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63978606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=orcam.me.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=orcam.me.uk
Received: by angie.orcam.me.uk (Postfix, from userid 500)
	id 60E2D9200B3; Sat, 12 Dec 2026 11:38:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by angie.orcam.me.uk (Postfix) with ESMTP id 5427692009E;
	Sat, 12 Dec 2026 10:38:52 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:38:52 +0000 (GMT)
From: "Maciej W. Rozycki" <macro@orcam.me.uk>
To: Thorsten Blum <blum@kernel.org>
cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
    Paul Burton <paulburton@kernel.org>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: r4k-bugs64: Restore -mdaddi test
In-Reply-To: <20261212003709.210284-3-blum@kernel.org>
Message-ID: <alpine.DEB.2.21.2612121024470.54073@angie.orcam.me.uk>
References: <20261212003709.210284-3-blum@kernel.org>
User-Agent: Alpine 2.21 (DEB 202 2017-01-01)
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

On Sat, 12 Dec 2026, Thorsten Blum wrote:

> The rename of cpu-bugs64.c to r4k-bugs64.c did not update the
> CFLAGS_cpu-bugs64.o variable in the Makefile, so HAVE_AS_SET_DADDI is
> never defined. Rename the variable so Kbuild runs the -mdaddi test for
> the correct object.
> 
> Fixes: 071d2f0b5419 ("MIPS: r4k-bugs64: Limit R4k bug checks to affected systems")
> Signed-off-by: Thorsten Blum <blum@kernel.org>

 Good catch!  Thanks for getting this fixed.

Acked-by: Maciej W. Rozycki <macro@orcam.me.uk>

> ---
> Compile-tested with a toolchain without -mdaddi support.
> Is a patched toolchain still available/used somewhere?

 Actually I plan to upstream at least partial support (i.e. what the 
kernel needs for `-msym32' as opposed to full n64 userland support) once 
the current stalemate with MIPS GCC port maintenance has been sorted.

> diff --git a/arch/mips/kernel/Makefile b/arch/mips/kernel/Makefile
> index 95a1e674fd67..b7336ca2c443 100644
> --- a/arch/mips/kernel/Makefile
> +++ b/arch/mips/kernel/Makefile
> @@ -97,7 +97,7 @@ obj-$(CONFIG_EARLY_PRINTK_8250)	+= early_printk_8250.o
>  obj-$(CONFIG_SPINLOCK_TEST)	+= spinlock_test.o
>  obj-$(CONFIG_MIPSR2_TO_R6_EMULATOR)	+= mips-r2-to-r6-emul.o
>  
> -CFLAGS_cpu-bugs64.o	= $(shell if $(CC) $(KBUILD_CFLAGS) -Wa,-mdaddi -c -o /dev/null -x c /dev/null >/dev/null 2>&1; then echo "-DHAVE_AS_SET_DADDI"; fi)
> +CFLAGS_r4k-bugs64.o	= $(shell if $(CC) $(KBUILD_CFLAGS) -Wa,-mdaddi -c -o /dev/null -x c /dev/null >/dev/null 2>&1; then echo "-DHAVE_AS_SET_DADDI"; fi)
>  
>  obj-$(CONFIG_PERF_EVENTS)	+= perf_event.o perf_regs.o
>  obj-$(CONFIG_HW_PERF_EVENTS)	+= perf_event_mipsxx.o

 It may make sense to move the variable definition to the bottom of the 
file (where it used to live before people started adding stuff at random 
places) or perhaps better yet, next to:

obj-$(CONFIG_CPU_R4X00_BUGS64)	+= r4k-bugs64.o

-- with a separate cleanup, of course.

  Maciej
