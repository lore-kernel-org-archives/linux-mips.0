Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=eCFgMvX6qHY4XTGyosZyRxu7lkpCgAQtsglW7BGPqEeyQuPf3zmR3TIgW219cQEwtFnr
	 OUntL7XpAFjbLpOd41Qz/9O6p8nhJuiTWepcZIznkEztIP7nzEo7QH8E3lw66iJarshbA
	 z8HFQG37qM+XYkVBMs22ca8fyCVTb9mYg7LbW/a7p9Awq8UWStbA9WyE17n9OI9I4EJmF
	 oK25HjDaWZ17PqkPID8l0b9GR+NuLRIfkl7nl/yU1JC/cgqxz4xuv/WiD5wbxDCkCbekQ
	 xjem4aLLCfP9NtMqqIIOY+eM8NvY+QGtG49nKcCAmievV1jy7MoJUwE8pA5J4W1KLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=spy4h9YNH8AGyRitSfogLLTC7cOUQBhF1irKnRlP+F0=;
	b=BqA06Gt+Vt1WVAHye3oZ+A12RmsDbo6UWIiVv0PmYxHCnl6ZhFRFR/0r+V1uFAU48OO/
	 ANvPWoqlAu3VzIE9MhPj7aVbrxPNhIsBChyTT13Cuw5knFg0z0QhVxGk8tjjyUVS3b76E
	 gV9Qu5m5uhSGzL7OwStdwG7Xg3BQHvtQP1NGKb+tqiMXU/p2FVcc/ZKXO8Fh56EB8CFf/
	 SjRPCtWIV8p+j3k2fuBdQAFNTgzTWbnCtimElGdYdI376p1j7amgCFBnCaOex6dCmmsYC
	 LobPIJu5omLNwwRVNjg7bsaF+O8nIXveaDqNaH+fPffXwwo3LuAXSjp6FgwbWHVxpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C11D60A2634;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C11D60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 87D0310049E; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 8C8FEC11DC; Fri, 11 Dec 2026 13:32:02 +0100 (CET)
Date: Fri, 11 Dec 2026 13:32:02 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: hunterlaux@gmail.com
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MIPS: kexec: Fix kexec on 32-bit non-EVA systems with
 HIGHMEM
Message-ID: <axvtQunW2PRufv3Z@alpha.franken.de>
References: <20261110-mips-kexec-highmem-v1-1-a42c73f840f1@gmail.com>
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
In-Reply-To: <20261110-mips-kexec-highmem-v1-1-a42c73f840f1@gmail.com>

On Tue, Nov 10, 2026 at 09:53:47AM -0700, Hunter Laux via B4 Relay wrote:
> From: Hunter Laux <hunterlaux@gmail.com>
> 
> Commit a6da4d6fdf8b ("MIPS: kexec: Relax memory restriction") lifted
> the 512 MiB limit on the pages kexec copies the new image from and to.
> relocate_kernel.S reaches those pages through phys_to_virt(), which
> only covers lowmem. On a 32-bit kernel with HIGHMEM, the source pages
> are allocated with GFP_HIGHUSER, and one in highmem becomes an address
> that isn't that page: physical 0x30060000 becomes 0xb0060000, the
> uncached alias of 0x10060000. The new image is copied from there and
> the jump to it fails with a Reserved Instruction exception.
> 
> Limit the source and destination pages to HIGHMEM_START - 1: the old
> 512 MiB on most 32-bit platforms, and no limit on 64-bit kernels, where
> HIGHMEM_START is beyond any memory.
> 
> Platforms with more than 512 MiB of lowmem, such as 32-bit EVA
> systems, raise HIGHMEM_START and keep the larger limit.
> 
> kimage_alloc_page() keeps the highmem pages it rejects until the image
> is unloaded or executed, so loading an image on a HIGHMEM system now
> holds most of the free highmem in the meantime. kexec -p is not
> affected.
> 
> Fixes: a6da4d6fdf8b ("MIPS: kexec: Relax memory restriction")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Hunter Laux <hunterlaux@gmail.com>
> ---
>  arch/mips/include/asm/kexec.h | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
