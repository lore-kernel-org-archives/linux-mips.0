Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=A8V4F/jBb/30navt5tmOunnHVpjOl1GeVBeIgXcL7bdOz7QNqaJQF8AueIpAHmD53m28
	 ZhGXfYMlb62rU33bYpyKtOvrIw/8Xl97YirHLCN6pH0VdpxFQ3tG4mU7V2bzv9f7MD2a7
	 GOy5kXc6RWfamMSZniazgCZu2uuY8mVvKKwK+8ksidlBnGH/QU3Vn3pHekam1+B/lFfKT
	 fqpel/vcj8e6A1HoVc3nIPsUAStzq59SHn4IgkS3rFktaJE+z0garN3FTLJ6/pCbTl/6a
	 AxHn840CI7u+IossaKdbEVJV1zASRVXFnSlatDSxv2BNybS3kNdSbFR8BsfXzCVWATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LA0vsMtk1bYpFYva4GKmHEU0ZBPHrOpvef3NiHsfO34=;
	b=uf3T76Ea9zDGp7eGAui1jdnPUjHHCK8tTetJoq+47VSn008ykfRYrI8qeHrXNgACyJ+t
	 Q6LTt8z7nvcGPH61ycN0F8FRlhz4tWGf3eo6ra1BflFx/iZq55IrAZIKw+uBezck6HdMq
	 WBeOWmmKA574Zau7ZRG386zymOCBFSBFCzox7m1wP9gkrEs7JgYbQZCjrBYSEZ7SfI1LB
	 WIIh080bkB1VvcNbwhW8Ld9L6dThdOMDRwqTTPlIJ6+KZ9WcXkyoPDvziOicMMNJbzF4f
	 UedOg7kR3Msk/IG9M/UWsG+QKMqx/Mt6uNM2BcyiV0LCjNqIkKsFLyHVchQBFLmlGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C04560A262F;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C04560A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 5CE4B100499; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 0E9CEC0F31; Fri, 11 Dec 2026 12:53:39 +0100 (CET)
Date: Fri, 11 Dec 2026 12:53:39 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 07/30] MIPS: SGI-IP27: route interrupt masks and
 slices through both PIs
Message-ID: <axvkQ-MqDuCfvIzh@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <a26aec53c9918246e662e340a528e67e9063915b.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <a26aec53c9918246e662e340a528e67e9063915b.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:21PM +0100, Imre Kaloz wrote:
> cputoslice() and PI_CPU_NUM return a physid, 0-3 across a Bedrock hub's
> two PIs, where a Hub has a plain A/B bit. Add helpers splitting it into
> A/B slot and PI block, and give every remote access the slice's PI
> block. Local accesses already reach the running CPU's own PI.
> 
> A Bridge pin cannot choose the PI, so tell the bridge driver each CPU's
> interrupt address offset and keep such pins on PI0.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/pci/bridge.h         |  1 +
>  arch/mips/include/asm/sn/arch.h            |  8 ++++
>  arch/mips/include/asm/sn/intr.h            | 10 +++--
>  arch/mips/pci/pci-xtalk-bridge.c           | 15 +++++++-
>  arch/mips/sgi-ip27/ip27-berr.c             |  4 +-
>  arch/mips/sgi-ip27/ip27-irq.c              | 44 ++++++++++++++++------
>  arch/mips/sgi-ip27/ip27-smp.c              | 16 ++++----
>  arch/mips/sgi-ip27/ip27-timer.c            |  4 +-
>  arch/mips/sgi-ip27/ip27-xtalk.c            |  7 ++++
>  include/linux/platform_data/xtalk-bridge.h |  2 +
>  10 files changed, 82 insertions(+), 29 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
