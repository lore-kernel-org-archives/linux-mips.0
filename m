Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987956;
	b=FAdEEY62CWR7dNd/785xtFrF/xuboqSaWsbBdToR8l4VO3T4a4t4O08dS4/O6CQEElPL
	 9085qPWAItXHXitifTvNwgk9Q4KwG481/ZbQbX9pCvj6/zyQ2PW4Qn2SEk5c0yeG+Q+84
	 6uaxoLypTEkPhhQ/5NnMkjGnp+RE8ToM8vL0e+0qMrBOU5jlS7LXIXtMFkhEYekAYcLN3
	 MqC5ZwbJEtRyqWHhfereq01iGZBEtDaY3+zPHYQyCiB/esDl/n0ccRXGpwUfQ0j8cO125
	 FGDXAEIBUGL5cFUrx6G0zqEwS7wQ40y0HQEgoERo7BXDfitzhZzqnZQOj9UeDbhO54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987956;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=swZTXEROsaztT/bsiP73TMe3rx+Nc6LFaUam2+/CvhY=;
	b=Fu9p4/9t1iafKzIyY3F3m55MFCt2OkRnvJxjqNn8/fW3Dyo1NxjxVOkSL46k/2JLXAOP
	 UJLySVH6lurRknGWE/MOA/n0Xis7fcLb5G1V52uRrimuNP7lOvtszxnJeSB0HGIbPDYWO
	 UtU7VLku4/ItPKROlOnzxxjfzEpZg+Cyd4kTZBONwyVlU9OvAoG0a0GvODXXeeBDeGuiL
	 q543gffARvrMPh5rAtMOL7mSUfGQd/5RK9CsHBHS7ad0nEzwFVzxeLdT0Wjet6njwgWEH
	 v3ut4axKufmb9869M+c7WwOurPpTPl+E11BocBiyt2w6Ts41c/1hJIEW5dVLjyCrGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DEA606A325
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id C74AD100453; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 94ABFC0E24; Fri, 11 Dec 2026 12:01:11 +0100 (CET)
Date: Fri, 11 Dec 2026 12:01:11 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: Wu Zhangjin <wuzhangjin@gmail.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: decompress: Print full 64-bit addresses in puthex()
Message-ID: <axvX99yM4vW6Cd2O@alpha.franken.de>
References: <20261207104049.349029-2-blum@kernel.org>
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
In-Reply-To: <20261207104049.349029-2-blum@kernel.org>

On Mon, Dec 07, 2026 at 11:40:48AM +0100, Thorsten Blum wrote:
> puthex() only prints 8 hex digits and drops the upper 32 bits of 64-bit
> addresses. Use the width of unsigned long to print 8 digits on MIPS32
> and 16 digits on MIPS64 instead.
> 
> Fixes: 1b93b3c3e94b ("MIPS: Add support for GZIP / BZIP2 / LZMA compressed kernel images")
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  arch/mips/boot/compressed/dbg.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/mips/boot/compressed/dbg.c b/arch/mips/boot/compressed/dbg.c
> index 95405292accd..b49e24bbbdc4 100644
> --- a/arch/mips/boot/compressed/dbg.c
> +++ b/arch/mips/boot/compressed/dbg.c
> @@ -27,13 +27,9 @@ void puts(const char *s)
>  
>  void puthex(unsigned long long val)
>  {
> +	unsigned long addr = val;
> +	int shift;
>  
> -	unsigned char buf[10];
> -	int i;
> -	for (i = 7; i >= 0; i--) {
> -		buf[i] = "0123456789ABCDEF"[val & 0x0F];
> -		val >>= 4;
> -	}
> -	buf[8] = '\0';
> -	puts(buf);
> +	for (shift = sizeof(addr) * 8 - 4; shift >= 0; shift -= 4)
> +		putc("0123456789ABCDEF"[(addr >> shift) & 0xF]);

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
