Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689953;
	b=ylLByBLYbPP3U/Ahw3SZkiOmttRpZf76LUtqS8yisx/T6mJDXLDR0GCXGhdMgrKqhWuS
	 XoKFF6bxefV5WV5+HyEfxgXW/VtzcTy5a3t0YiPPnIn0sJMYsz0GuuA/aGp+EBoZiLGZN
	 N92YM+V4/GrZjGbu+rSYyQa2bfrxSklv5sYmMON957+o/5NYI7GtfPCQA4Db71x+1Nom1
	 BP43+S2mJiNETL1Ac5noXBVozI6WmnVboueovExUok/0Cvebp81tV2dU1njAuVviS3Qmv
	 h6CtWCCXs8TC4drflipbOW93mbO1xuHimZJ/rXdlNvG6JnknmIuT9tpZp9jLD1Kt+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689953;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Cf4yTUyrbM1wKP9Ze1aWVPdyqnarx7ySPiASXkpEcc=;
	b=JhUsfpBqqfLwlYFBuRF/V/K9dZR/6yILS8L4z4GvuvuQcJI2GCWsfViqT7e8nh53zwX5
	 QNlQLNgCpH15JTZHi5POEUXkk5VzBjG6mHv+FZmhHBHM2ADuxSa/kCNwcZaMZ6CrOkKZK
	 VrU1eRnCaRYGeTmmohWgDWstI+YAvhaJ5oCJoFqoXhTbXZG3SigECUUZPVyhhH+pDFFxI
	 KWWVpyGeCuMf1CDFsxh4mXTPSIOjSanfUMWdGi95hqaajo1/Y05XaezsmDOHqN4QBQK2f
	 tgLuzTQVty1LDxwR/hqsD2gosYkIByZVyD4TPThhAdH/jeqcHmLkKlKIdaSvGoW1/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FF0606A68A
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FF0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 86D7E100496; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id C7BD2C0FC7; Sat, 19 Dec 2026 15:14:00 +0100 (CET)
Date: Sat, 19 Dec 2026 15:14:00 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: r4k-bugs64: Mark read-only panic strings as
 __initconst
Message-ID: <ayaRKBPsAYL5CUkW@alpha.franken.de>
References: <20261212132831.288410-2-blum@kernel.org>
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
In-Reply-To: <20261212132831.288410-2-blum@kernel.org>

On Sat, Dec 12, 2026 at 02:28:29PM +0100, Thorsten Blum wrote:
> Declare the read-only panic strings as const and mark them as
> __initconst since they are only used during initialization.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  arch/mips/kernel/r4k-bugs64.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/mips/kernel/r4k-bugs64.c b/arch/mips/kernel/r4k-bugs64.c
> index 83970ac7e901..e43095169391 100644
> --- a/arch/mips/kernel/r4k-bugs64.c
> +++ b/arch/mips/kernel/r4k-bugs64.c
> @@ -16,13 +16,13 @@
>  #include <asm/setup.h>
>  #include <asm/traps.h>
>  
> -static char bug64hit[] __initdata =
> +static const char bug64hit[] __initconst =
>  	"reliable operation impossible!\n%s";
> -static char nowar[] __initdata =
> +static const char nowar[] __initconst =
>  	"Please report to <linux-mips@vger.kernel.org>.";
> -static char r4kwar[] __initdata =
> +static const char r4kwar[] __initconst =
>  	"Enable CPU_R4000_WORKAROUNDS to rectify.";
> -static char daddiwar[] __initdata =
> +static const char daddiwar[] __initconst =
>  	"Enable CPU_DADDI_WORKAROUNDS to rectify.";
>  
>  static __always_inline __init

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
