Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806859;
	b=NzSO79iOMtVSxh/QVxK7LyV+Et1zRbrHoIpDaCDoGkHsHvbz8SGj46WzUoSMGo2h6gIB
	 w2nEZfKhk55x2vLZEMGGNTUjIK7HG/RfgQEO9MVWcrHB4Yazf2tnnDWkXsXT4MqE/fj3i
	 RsoP0kA67wL99iHtV7GJChKIdE503BUszpA18zBvDXFg5BNt1wtsArsxcdEo47ykBvNoW
	 JJaaf/8tWXxjnpm5gcaH8Jp4ntRu5Zrxakmk1oA7f02f4S0Nupbq5RattWz2OrjO2Pus4
	 nx+lOn+/hprbGBOw19YsDT5bv8PByN9Ix5BeQUFkqbEcaGxzcshowMy2VgSKVFN0YDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806859;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:Content-Transfer-Encoding:
	 Cc:Subject:X-Original-From:In-Reply-To:X-Lms-Return-Path:Mime-Version:
	 Received:User-Agent:From:Date:Content-Type:References;
	bh=Z2xJL87YECWaHU0/bV5KhMn5QxJyfs1pTqqUPRy+xe4=;
	b=rbdKYFfDzXCtP7utrkSWbqaRyx2WBW9HLOIcKTnqXECdXi4pBa1Iug91TaxJhb5x9FGb
	 /DSzd7TTEIf2+X/E5t/mOGLrwDKIWDkLHxK7xl1+wzvnm3F6sz+EoBixeEgmduCvjS48k
	 G1YoroolFL7XDIu+MumOCG8rBpQWoSr0V18b/9h69sr2APtRKj92CGFB2jYEN+0S/CxTN
	 TWcDuQdk70AEbuQ/ecK7hufuTBHJKEc9sSddRsmiZKjChvdnG75YHkj7tq5WEu9K1lNpi
	 Iq3N4EiA4JYiOEpGBWGDfKYPZubN12fWqQFJstFjlxRd6Oheb7gN/yjS/I7O17YPwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=PnOOImxR;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30359606A335
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 09:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30359606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=PnOOImxR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796806854;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=Z2xJL87YECWaHU0/bV5KhMn5QxJyfs1pTqqUPRy+xe4=;
 b=PnOOImxRuuvagAGYRIF2EW7GoFPzzcuAMvKXaW8AkCNOldveBIx3jboOqo9CPmUX74w2Y9
 6m8co7Y0RpqorhLfqBO5BaTgRX9SSuRKE9ou/vqD9I7l0fWu1f4A37K9C/yXKalBR3ZdIA
 Ij4XKfn19Rk/6XRW/Ffs7urgeMxMlA24DfyAehfxaORY7pJlLdRA9Q6XEW2HlkwgDWlPfb
 R0k0yCMBZu3JjrGSaIPXlv4fPu0xL2Z0NHCvOX7IRKx8e4G+QhDCCrQ4H1PnAUhMBzvSeO
 OFHGg6JH466VbnDErtWF2jkOCczUn7vPeUr5Eh8wNJdF3LMejht1RVHDV7hdzA==
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Paul Burton" <paulburton@kernel.org>, "John Crispin" <john@phrozen.org>, 
	"James Hogan" <jhogan@kernel.org>
Message-Id: <5461ae4e4fe677af5351c9d4581af77fab26e0d7.camel@oss.cipunited.com>
Content-Transfer-Encoding: 7bit
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>, <linux-mips@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MIPS: tlb-r4k: Only apply 'ntlb' option to VTLB
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
In-Reply-To: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>
X-Lms-Return-Path: <lba+26b1918be+7484a8+vger.kernel.org+rongrong@oss.cipunited.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [192.168.8.156] ([123.161.203.225]) by smtp.feishu.cn with ESMTPS; Wed, 09 Dec 2026 17:00:44 +0800
User-Agent: Evolution 3.62.2-1
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Date: Wed, 09 Dec 2026 16:55:19 +0800
Content-Type: text/plain; charset=UTF-8
References: <20261110-mips-ntlb-only-vtlb-v1-1-41a40980f072@oss.cipunited.com>

Hi All,

Gentle ping.

Thanks,
Rong

On Tue, 2026-11-10 at 11:36 +0800, Rong Zhang wrote:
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
> 
> Thanks,
> Rong
