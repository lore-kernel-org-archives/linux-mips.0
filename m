Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689952;
	b=TajcSHdEJfy5k6kraU36h44ektOTShYxsHBMxbp37FP/ys4qXz6FXzwbp1ZSWFKzSbzj
	 WiFUiM7O6zudkDdJa/0m7ypet3vXathD7gNay37Cym7b0n+wd4/pAm04yGIdD2P8REJOR
	 DRXZihr4FTewW1c45eWqQVr5A8vVgX3KjKPp2d0b14zPyQjTmEJEZ67HRKRVitOcvknIx
	 D182osY/iYueSPv/unMFlyNciFfD8qKSOV0vw+hyLBy50WcuZIcFeJM6ynYmKhz7TNU5g
	 LtdIf6px0vTpjEYFFTDNTT6uMrjn8dUiHxWSERc0hXw7BtcNTdLYvpsNvZIZUiqy0Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689952;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l1byv/xxX71m9OcVRsGC7ECJCATewnaqp/OW9w0oBL4=;
	b=vcldgnX/Ew95UpoVGTiW1IaKG07BW3H8Jx5499/dQw3NTCnvl0w9oPkxlytYZmHI1QxW
	 TbS0tBHArS/06R/p7IdJ4gWqNtmei0GOZhN9uh3jp8x//BGxG7DRxpbxBaK6aAEwcoW/6
	 Tv0WmUBxFnxzY99UCJBeq8G3I/3hyXDmp0v3t3pnvI4yoCIogNQi589xJnsPGZRHucoyS
	 KxnB74m0VUdn6J6h2Fqwq3IjZRWINeactpmazqeKV/FReG2eb/lLB/Y1tHgieKgOCjLZO
	 Qf1U8OJwVy77nA+OV2rQt2T5WxIg6yqgnLLiZ/ocYqfbuja2O2TOHqyU+E8X5PrXnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51482606A68C;
	Sat, 19 Dec 2026 14:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51482606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 9E41F10049B; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id E40FCC0275; Sat, 19 Dec 2026 15:07:01 +0100 (CET)
Date: Sat, 19 Dec 2026 15:07:01 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, macro@orcam.me.uk,
	Thomas Gleixner <tglx@kernel.org>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] MIPS: SiByte: Update effective IRQ affinity
Message-ID: <ayaPhTuNCsw8xU9K@alpha.franken.de>
References: <20261109182627.3517986-1-f.fainelli@gmail.com>
 <axPt4e9RWNra0lVr@alpha.franken.de>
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
In-Reply-To: <axPt4e9RWNra0lVr@alpha.franken.de>

On Sat, Dec 05, 2026 at 11:56:33AM +0100, Thomas Bogendoerfer wrote:
> On Mon, Nov 09, 2026 at 10:26:22AM -0800, Florian Fainelli wrote:
> > Booting an SB1250 kernel with CONFIG_GENERIC_IRQ_EFFECTIVE_AFF_MASK
> > enabled reports:
> > 
> >   genirq: irq_chip SB1250-IMR did not update eff. affinity mask of irq 2
> > 
> > The interrupt mapper selects the first online CPU in the requested mask,
> > but sb1250_set_affinity() does not update the effective affinity mask.
> > Returning IRQ_SET_MASK_OK makes the IRQ core copy the requested mask to
> > irq_common_data.affinity, but leaves the separate effective affinity mask
> > empty, triggering irq_validate_effective_affinity().
> > 
> > Update the effective affinity with the single logical CPU selected as
> > the hardware target. Apply the same update to the analogous BCM1480
> > callback, and use IRQ_SET_MASK_OK explicitly in both callbacks.
> > 
> > The IRQ core already rejects masks without an online CPU for normal
> > affinity changes, so no additional mask validation is needed here.
> > 
> > Fixes: 421d1563c662 ("mips: Validate online cpus in irq_set_affinity() callbacks")
> > Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> > ---
> > Changes in v2:
> > 
> > - update commit message
> > - cover bcm1480, remove the check on nr_cpu_ids
> 
> while you removed the nr_cpu_ids check compared to your v1 version,
> you are missing
> 
> +	irq_data_update_effective_affinity(d, cpumask_of(i));
> 
> As I have not reverted the applied v1, I need either a v3 with
> the part the added line above or something which gets mips-next
> fixed correctly. I'm fine with both.

I've resolved it myself. So applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
