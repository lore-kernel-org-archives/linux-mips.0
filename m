Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689952;
	b=q/CTUhgPwPVGSH127fZBGx7NBWuZBUHf7kQyB44CG09g18mvMSBBkSO9ihJ6plenlTJK
	 GqNVCF6nzo8VW57tAja6LGxJSQCKSujz6B3b4QTHt/rlYD/sOzv9a9JJtSe9i7Z49feGI
	 pf75I71tzsqAsu4c8t+gbZxFaVusFLRgd+9jAmIdY5tHwTZnDGWcFgVwA2dIErUZW0YQe
	 cz4nJCzUPodWNAm2/QIqbT9dmEKoFcvRxSwAGpGZkr4ciZtqb541tvJ6fGq9STY/TgcMI
	 WMd2+TXgigejNQ023TXQQCguBMg1DuLfoqJK0fVJFuNOfqXHEWm0KqLVJF8TzE+p73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689952;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vR2ti/qRGFvx2DwR0jDHms9216HD6KaxaMndkUl/PMQ=;
	b=OV+6hQ5YP+SIm9KnGdQOF1DN3F4LMxFF470NmY2frh7a2qaUdsr9mk1oRwXS4DGHkvfG
	 syRd06QVj/lzrcliGImaUCEn+/vNWnzJq1Cpyl7OM+V8eCW15LojUKGaNYP2OlpefNDV+
	 ttZi/yh4W+yde+JAbzx3uf+akc9wWo/wcrU4sqcFX9+P+5dJDl4YQnKXMEmknOYPNF5az
	 cS7oK4HLq1x5CYtPl98ttNw7DRwMxXYvx1aResIt6W9j/GDmSdAlCy91ByITQUS5d2j0V
	 QFH8EEGCx0iBhxF+0hIak2dajmiwN9Vzl98EkjzPBXUcG2iX8RTLlzTPVcOnUYlJSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FF4606A68B
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FF4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 967A110049C; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 3D972C0F68; Sat, 19 Dec 2026 15:13:44 +0100 (CET)
Date: Sat, 19 Dec 2026 15:13:44 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: Paul Burton <paulburton@kernel.org>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: r4k-bugs64: Restore -mdaddi test
Message-ID: <ayaRGHw4FqB_r8z7@alpha.franken.de>
References: <20261212003709.210284-3-blum@kernel.org>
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
In-Reply-To: <20261212003709.210284-3-blum@kernel.org>

On Sat, Dec 12, 2026 at 01:37:09AM +0100, Thorsten Blum wrote:
> The rename of cpu-bugs64.c to r4k-bugs64.c did not update the
> CFLAGS_cpu-bugs64.o variable in the Makefile, so HAVE_AS_SET_DADDI is
> never defined. Rename the variable so Kbuild runs the -mdaddi test for
> the correct object.
> 
> Fixes: 071d2f0b5419 ("MIPS: r4k-bugs64: Limit R4k bug checks to affected systems")
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Compile-tested with a toolchain without -mdaddi support.
> Is a patched toolchain still available/used somewhere?
> 
>  arch/mips/kernel/Makefile | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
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

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
