Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=eK7+5NcjFiSJ7Jvdd8UXnyDLYj20k0lz4nDQfwWebiiRAQocUJSaJmnwdUMJrNwptycV
	 Opt3YLRisJXUUfwYZVvGDUsLmk8OFPHo3PWqykJLpPyS5tyGRSQkFB5pqkKTlcQsn+8d+
	 NrMkBIgyltypBIch41YmIXdoHVKytzlw2hZokBU4QPQGhXfvr20QBoXeOeDDKDM4vDWki
	 FUceNdys0u583FYqS8EM9EvzCEF5o71gOxyRKiOIwkcSFB8SEmthlfCdiYEMnhPTRtnrf
	 o3oE9YEt32jzkmmDQuNn/vHyWe9tSOAcqNE0d9lhJ1v2zNcEg8rLDY5amZKNFAoUcvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R57BKDAnfkrSuKC59nWrMMBPW/3qJaRLz1WmaDgsSXs=;
	b=XC7Gw+GrPmsEYidDpwqAWXKQGX3OgWxWtIPKellnedc7s+VhrnKBsKS9WnyhTCMG/cJ3
	 2KdJYinBv/ePFaQf067IqRC5wfx/jeEUAdlJg4Y+V/R7u+JsPm+UBAvPh3/7VG66nNp8E
	 WV/TxDO0ufcIVhBSXNFbeZyKOkGvESREoo0elhef7kCgF4ChN/IjO2sP3DrTn4RuR6Y+X
	 97at7InG6Llis0OMcCCpsD1OpR5HwjUj4ZWHV6JJdWI93cFsjCMPR/gucgtXV3Wtd7U/D
	 r1nKVozClWloNgCIAHiU5NpgsS6aZ0n73GLsOfNTOxTxQwL+Zox8Ph9X4aOTpk7M2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C08560A2630;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C08560A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 7103710044A; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 7B8CDC0EA5; Fri, 11 Dec 2026 12:52:21 +0100 (CET)
Date: Fri, 11 Dec 2026 12:52:21 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 04/30] MIPS: SGI-IP27: put a Bedrock hub's boot CPU in
 slot 0
Message-ID: <axvj9VGppZNU72X3@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <dba9aeb83ed5bfe6c77f622ed60d41685282af48.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <dba9aeb83ed5bfe6c77f622ed60d41685282af48.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:18PM +0100, Imre Kaloz wrote:
> ip27_smp_setup() takes CPU 0 to be the boot CPU. On a Bedrock hub, swap
> the boot CPU's sn_cpu_info[] entry, found by nasid and PI_CPU_NUM slice,
> into slot 0, and give slot 0 master_nasid. The PROM's virtids run
> densely from 0 in board-list order and so match the table's slots.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-smp.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
