Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992547;
	b=BjQ0fo3V7B/DQ6SHE6fEbL6rc+ul9MkJX3gDo432VVHqaEE24mmAo5kEPf+cM4VtCwrZ
	 uOkNUFyQEpTXRhM+PplHO1wKjv8R771G9/zu1P1fe7ip9f/knf4IsBtUWEUCCQ4dojjq+
	 jM/z7bOyJQkiaU01tO8GxEBoJ9xCN/8qhmJUmi/mNaOCeCyNvoEnx1w/H0msVmF9v5QVm
	 lZu1tW9x8RpkLhtJkeAfQISjOPwPO5p5bQvELkEi0nxlGcElUqVx0QW9ndjSQAT7Lzq6q
	 EEDr7uyhtERrMcUv6Qqghy1FCr26XH3uaeAnZIoDCklkA6o+5ONBjGn9MixDDUwfy1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992547;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=McjPhg6PxC5Yv+oV72oxiGMIIAs1dhxiNDuexgBJ/Wg=;
	b=EkQIBLxQplBFwoRyWZ0PMU1e4Gwet5QMnUSvZNNYwfxPNTAy+mC9c4HMftPxd4dCTto7
	 KN8P03HKXS0/UFJ4NvIexuP2GulsXds7qOzS9wCf7gb7AaEARouF7lgJD5lEzVSwopBw0
	 u8qe9JGkd3QoWxXl8c+9kgsO1rV6LxVKAgsGGURj5NlDre7OhP2s6qaAeGOIZeh3gc+NP
	 QxTEXdbK4xhaWvmC8ohBDwVaPBSwYB24R0N75s0xCQ9kZulB8D+aWG5vEXmFAa46rzT0A
	 KMx0y0r90KXBLowd7WM9zK3zR73W4lVF1h+yc5dtdpX48GhE8FXyddNONhCShusjtQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA92606A327;
	Fri, 11 Dec 2026 12:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA92606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id EF59C100493; Fri, 11 Dec 2026 13:35:43 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 4E52DC11DA; Fri, 11 Dec 2026 13:31:40 +0100 (CET)
Date: Fri, 11 Dec 2026 13:31:40 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Rong Zhang <rongrong@oss.cipunited.com>
Cc: Markos Chandras <markos.chandras@imgtec.com>,
	Paul Burton <paulburton@kernel.org>,
	John Crispin <john@phrozen.org>,
	Leonid Yegoshin <Leonid.Yegoshin@imgtec.com>,
	James Hogan <jhogan@kernel.org>, Rong Zhang <i@rong.moe>,
	Yao Zi <me@ziyao.cc>, Icenowy Zheng <uwu@icenowy.me>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MIPS: tlb-r4k: Only apply 'ntlb' option to VTLB
Message-ID: <axvtLJM_unP4yh96@alpha.franken.de>
References: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>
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
In-Reply-To: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>

On Tue, Nov 10, 2026 at 11:36:01AM +0800, Rong Zhang wrote:
> FTLB entries cannot be wired and thus are inapplicable to the 'ntlb'
> option.
> 
> Print a notice message when FTLB is enabled, and ignore any ntlb value
> larger than the size of VTLB.
> 
> Fixes: 75b5b5e0a262 ("MIPS: Add support for FTLBs")
> Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index 78bafa317fa6..288fcfb8990a 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -839,8 +839,17 @@ void tlb_init(void)
>  	r4k_tlb_configure();
>  
>  	if (ntlb) {
> -		if (ntlb > 1 && ntlb <= current_cpu_data.tlbsize) {
> -			int wired = current_cpu_data.tlbsize - ntlb;
> +		int tlbsize = current_cpu_data.tlbsize;
> +
> +		/* Disabling FTLB will suppress the message. */
> +		if (current_cpu_data.tlbsizeftlbways && current_cpu_data.tlbsizeftlbsets) {
> +			pr_notice("FTLB is enabled. The 'ntlb' option will only apply to VTLB\n");
> +			pr_notice("Consult 'noftlb' to disable FTLB when desired\n");
> +			tlbsize = current_cpu_data.tlbsizevtlb;
> +		}
> +
> +		if (ntlb > 1 && ntlb <= tlbsize) {
> +			int wired = tlbsize - ntlb;
>  			write_c0_wired(wired);
>  			write_c0_index(wired-1);
>  			printk("Restricting TLB to %d entries\n", ntlb);
> 
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: f0ec6aac-mips-ntlb-only-vtlb-e1d248e397f7

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
