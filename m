Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992551;
	b=EikuViUDrUMtxdblPX51G6Rt7DLvLV9UGXVvO020+pZZlI/M/NUjmEqsJssQoEAD3R9B
	 LEcKEPWkVGwWXFK40pCeXbxd9V5uBK2oyFc6nEo5BlIOVmAxe5oaasRlB7dwzrQ6yHEKm
	 hVflQcIrSxaTYA/loBa0kAGTGnAHFRtPiERkCYhDjrgYK9gvrMy1rbepI7qbeEAZeYjBY
	 JF3jn9tvDg8cjVEG1RrYRM6c/ey/1dAIkVa9aiKcePQ6Jy9tzZuLHu7F0TQykdSZcHlPC
	 LrzgmAZ2Healrphe7Zd7eVpT9YCmmSGB94VbBhSBbuZROvyM4Mli1y/jgGToH7bsnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992551;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=heMn3RD+kkYJzU+ezc2zFyiiG1x6bxIRRT+VSYbyzT0=;
	b=oS9Rt8+RsPtH+HoVu8gNhRs2kObPqqj9GNDoCVA8COlmpjBo7Qg+sdwcXdSkTH/Gdphl
	 9WHbTBBZ6UQYvLVxADasyy1w+ctlAOkrZkTQMfOG/vfpbCRtno9imZy/YaYRDTzT2l9+v
	 6Jil5dw3cyOyDCGG+DusxYeqzYw7gov51qbVk1H5MLu5gkF5KUI9s1qif65qZJ1EtFptr
	 lPXj8D1xwrpOF1XJ4BF7scGO8mozqYsVmx0TYHrLUAGY1nJPv0aSMeuuSy1GvkFv2D6IC
	 Mnb+cts015yRYlZ3nmz1ZLlL/Xaj6AzllTJwiGsFiddTJ4mH0NSrPQeDBknPSCiC+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6108860A262B;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6108860A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 6A8AA100453; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 91328C07CF; Fri, 11 Dec 2026 12:51:24 +0100 (CET)
Date: Fri, 11 Dec 2026 12:51:24 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 01/30] MIPS: SGI-IP27: mark system_is_ip35
 __ro_after_init
Message-ID: <axvjvNptVUqpq-XR@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <98f52e5e2f1ff5c4676644dffa75635a2d953890.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <98f52e5e2f1ff5c4676644dffa75635a2d953890.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:15PM +0100, Imre Kaloz wrote:
> prom_init() sets system_is_ip35 once during early boot and nothing
> writes it afterwards.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-init.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
> index 6394c2076041..3cb3e3bc8a81 100644
> --- a/arch/mips/sgi-ip27/ip27-init.c
> +++ b/arch/mips/sgi-ip27/ip27-init.c
> @@ -39,7 +39,7 @@
>  
>  static DECLARE_BITMAP(hub_init_mask, MAX_NUMNODES);
>  nasid_t master_nasid = INVALID_NASID;
> -bool system_is_ip35;
> +bool system_is_ip35 __ro_after_init;
>  
>  struct cpuinfo_ip27 sn_cpu_info[NR_CPUS];
>  EXPORT_SYMBOL_GPL(sn_cpu_info);
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
