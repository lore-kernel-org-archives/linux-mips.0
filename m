Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477619;
	b=qL7HYd/xcTDWeItuzUgTbSC5zovXN+2vMDGTBkW8Vd4SPmd0wKojy2aDi1NVAUhpsGl/
	 kz4iAdebPE7abOy4jp3lP7UGWQKqJqTJl/8ZkoCUlQjNrPvFu8WOQ+jeYNP+8ihJwJI9G
	 SvP8X86acZNV7n/oKqIOcNTCUdkNMQPeDTHcHewAO1Z2YZRIO+X2m09P+2qNc19aZAhBc
	 UfYCESy1a78gY66Lvcu64iz3OteHhl+4rx4FA5kKaAwtU1EoTKWoOwIYudETOtSLITgcv
	 /f/S3DDx22QtYGHUTxxmfzviD8SXKQCefap8a9/WI1nhCyPeIsrSAVJX1XlTgu/BW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477619;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XGIMuzTBSuuXC5vdl5/mjfCjBHWq2OpvKWf4DnA+lDE=;
	b=ygAmlEfZZiIjJp+EbHFo3WePKfcYYrE5NWMe3oCsn9tt0AAP2+2vp5ImkKoMxtCNaHJq
	 7Dwu0NP1MVAgHXMd2eGfKR6gK4w+zhEdjwttt7XbD+YLEEpk4Z7neM0Ym81xIcz4sZnrS
	 0nCFZ4wEO9AwBWrhjqVgs5mGERlk6AThmVTZvvSWJnXKAdTSMvVQ64r31h9KJJrmPC1bE
	 AQILuMFnLvqyObSWwm1YfJkVCiWXKVS1GpimhDxTtMJeUzi9H0tcM282qYn0DyMW4ql5P
	 mNFO+SNxczp4ms9q7RiWhdoDZhbZQG4swsckyhS/WunP0Q7jrErsdGk+3cvYeFz03/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250D360A2601;
	Sat,  5 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250D360A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id EF543100499; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id A6B44C0CCA; Sat,  5 Dec 2026 14:31:39 +0100 (CET)
Date: Sat, 5 Dec 2026 14:31:39 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 09/53] MIPS: SGI-IP27: detect Bedrock hubs at boot
Message-ID: <axQSO-AfEOyA99CL@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <7db0e3062520e09076e896abda10d581b79fcb1c.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <7db0e3062520e09076e896abda10d581b79fcb1c.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:29PM +0200, Imre Kaloz wrote:
> Read a hub's widget-ID register as the first thing prom_init() does
> and record whether it is a Bedrock ASIC, so later code can branch on
> that instead of a compile-time select. A local alias read needs no
> nasid, so this runs first.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/sn/addrs.h | 6 ++++++
>  arch/mips/sgi-ip27/ip27-init.c   | 9 +++++++++
>  2 files changed, 15 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
