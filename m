Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000408;
	b=iXqoGXcXPpWAwbx42HcZZ+izLKZH5gOp7NGI+H1ygB4ZrM1VsOFbNQBe1EHh+jsXaEvi
	 cSlLjfnJ3ITC+xEsbfatO2RREfqYtli8ExfzravJWYVcurh2eXA3imeosYjOl7iWKKxo+
	 wMvhlSvl8qo+iiRi8SjAFCQdZxPOgHaY9N3yHt3bHdukIdj5oYyOSowzs4jrA9t92iAm3
	 NPK4OlqR/ApY1KsjsE8FQrS97cccZ5w9TYYCnBKAPcWhYeP1V41RHtrzNKCVS+s5s0dIF
	 1tqVX6GkcmMEM29iJsOgAhsKaX7NIMDheRpD6UTdtMmmu4MRaItTnhsnF3y6xg6ExNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000408;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kzYcHEPVweoLvu1maG8zu+3K4lOe/IVLoJlwZO+fRiQ=;
	b=pD3L6VWZH6WcQ5uFfu4JeCDBhhWxtiZuxD+YDfY0TZJRsWNZGZHmlzns7DII4rCUn5Ar
	 DZIc9L3ktBntp5Tnz4Gq9UiUG8U8eRr6lvoiNxS1OXcJUQYqqTsd/9BIDMeMN/xPtKsrm
	 mWP9jsKB4tJxKdPUsDSG2WF53Mjl8BVv0Z9b6sS1nCGRQNVg+WrvTi8St4rHq9F19LTed
	 fceOUfOxJv10uGVCefU+BVUlXUH6XS89EZkiOStxgez0+q+9YdNZtn9BdtM7C76m5WkB5
	 F5P7+C3Z+4LtYL1Tw+XIRrtFhwlW8jA9KFadjaTGEMEa13kh0pBAuiHfApgk4DoU3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E953F606A31A;
	Fri, 11 Dec 2026 14:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E953F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 6F71210042C; Fri, 11 Dec 2026 15:46:46 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 95236C08CD; Fri, 11 Dec 2026 15:46:17 +0100 (CET)
Date: Fri, 11 Dec 2026 15:46:17 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Kris Pan <kris.pan@intel.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@bisdn.de>
Subject: Re: [PATCH] MIPS: bcm63xx: Do not consult IRQD_AFFINITY_SET when
 unmasking
Message-ID: <axwMub3mOjISWoJi@alpha.franken.de>
References: <20261211110640.3338948-1-kris.pan@intel.com>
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
In-Reply-To: <20261211110640.3338948-1-kris.pan@intel.com>

On Fri, Dec 11, 2026 at 07:06:40PM +0800, Kris Pan wrote:
> When m is NULL, enable_irq_for_cpu() only applies the recorded affinity
> mask if irqd_affinity_was_set() is true and enables the interrupt on all
> online CPUs otherwise. Because irq_setup_affinity() records the initial
> mask without setting IRQD_AFFINITY_SET, a subsequent plain unmask
> clobbers the default affinity.
> 
> Always fall back to irq_data_get_affinity_mask(d) when m is NULL, which
> also drops the only user of irqd_affinity_was_set().
> 
> Fixes: b37f0f691e69 ("MIPS: BCM63xx: Allow setting affinity for IPIC")
> Signed-off-by: Kris Pan <kris.pan@intel.com>
> ---
> Build-tested on MIPS bcm63xx (UP and SMP).
> 
> Note: Routing this via tip/irq/core with a MIPS maintainer Ack would be
> appreciated, as a follow-up genirq series removes irqd_affinity_was_set()
> and IRQD_AFFINITY_SET.
> 
>  arch/mips/bcm63xx/irq.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/arch/mips/bcm63xx/irq.c b/arch/mips/bcm63xx/irq.c
> index 6240a8f88ea36..cb568301fddf8 100644
> --- a/arch/mips/bcm63xx/irq.c
> +++ b/arch/mips/bcm63xx/irq.c
> @@ -56,10 +56,7 @@ static inline int enable_irq_for_cpu(int cpu, struct irq_data *d,
>  	bool enable = cpu_online(cpu);
>  
>  #ifdef CONFIG_SMP
> -	if (m)
> -		enable &= cpumask_test_cpu(cpu, m);
> -	else if (irqd_affinity_was_set(d))
> -		enable &= cpumask_test_cpu(cpu, irq_data_get_affinity_mask(d));
> +	enable &= cpumask_test_cpu(cpu, m ?: irq_data_get_affinity_mask(d));
>  #endif
>  	return enable;
>  }
> -- 
> 2.43.0

Acked-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
