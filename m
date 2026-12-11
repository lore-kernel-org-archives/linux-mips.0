Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992547;
	b=oU52Udv8srzWfXdcUa1HasVaOLrciDK6xMFG9DPqi6zVjzgNQ50viUpomNr81fS/XIOI
	 IY/yYMa20l+yXcPpkxyDN0rI01hQ/oDkhgpOzB04qn5eqEEYai61JX6/xidj23npvev0o
	 XtKzeaPITcf+AfEc14ytExOW8444okVfPyazVBXGQDnYSmx2Lia9poheghAwUyPrkE3eO
	 sFRSGTz2rQEXQNZjJvKIY0DibkCf9xbB48TUHHP7nRMJI8ONdAGGA5PC5n7pIAsqzvO4W
	 dh3jSlcVeAIBichbUr+mRk6PcIsVrEPuHOv7eMdV8H6W2V7U9aYFERNxLh/P2PcySaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992547;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XYf1x/YJGzdxPP7jRMF/Vykua/aGENd8IvPHMmGmp8A=;
	b=fqR+IdteoD8zLfbNS+U1i/XvpoopAomcja8QvvEevHpu3X7/k9igt422ilp0ARJWMuMC
	 QJ+t4abgsgqpOY9vNwehvVWvtxSOVV/a5fIQ9PIDO7a5iYlb+W1EKChgBBqmZeJGFYoqa
	 h22+gsHQwKPz0DIctVsssICFwmBUCPAN6MbPMVZ8hu7IbmE15IJMzJBgOoWNfHSGJsBmc
	 eVIE+TnCtvKSsOzchIGyGO2sQe/wKYQNS7A+Q50ynZ8AoO7u3IyP/fsvO38oOFcsfSu5k
	 0PNApZtz5AMafn+RsV59gLDD/Yq0rwQF53ownRzraJnLC+gjOTULxM+62xfgv97wfMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB21606A32D;
	Fri, 11 Dec 2026 12:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 0EBA6100495; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id E9DC5C1128; Fri, 11 Dec 2026 12:54:56 +0100 (CET)
Date: Fri, 11 Dec 2026 12:54:56 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/30] MIPS: SGI-IP27: load the kernel at node offset
 0x40000
Message-ID: <axvkkCdG8aHDLNm1@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <807636b99ec77395ef63f849d91d0aa8111c430f.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <807636b99ec77395ef63f849d91d0aa8111c430f.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:25PM +0100, Imre Kaloz wrote:
> A Bedrock machine's PROM owns node memory below offset 0x40000. Link
> both the mapped and the unmapped kernel there instead of at 0x1c000.
> On an Origin 200/2000 the kernel moves up by 144KB, and the 144KB
> below it stays reserved and unused.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/mach-ip27/kernel-entry-init.h |  2 +-
>  arch/mips/include/asm/sn/mapped_kernel.h            |  6 +++---
>  arch/mips/sgi-ip27/Platform                         | 11 ++++++-----
>  3 files changed, 10 insertions(+), 9 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
