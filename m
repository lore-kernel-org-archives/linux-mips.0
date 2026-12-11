Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=BSUg0LFL6Y9XB/NGI2YGQINDKiksIQbCjVLn3SXiDMMhvTMzYrf4Xt3Sw/1Lmbs9J7YV
	 IswC1bUcJaYL9D5P3iCNlFap1eA+Vp0DFOwIUQm/qT9DGM5PXOK4PU81Kfpilb1TMB816
	 +El2rnkoPvrmgLfmJ4bCiMvttbx65PqCNXaWCn3K1dNX2XdXwAatUEM143UsauFa9nnE8
	 TMhOXgjv+5YZGJmClQQ2OW7ZJvFNxhHWG/Xla13ewZst0ZhZiwS8NG5Py1W6bnb7LDiIz
	 4Be0izVfGWK7zWCRLB4XoSF6GOV2Sq6kyn9JKdnlSxGdPLXy7JxzaMgLMMogGTD0SKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OI8x8iM6aNlOgfFua/X5sTn00McKF49ELbVAeVpyg30=;
	b=XmI/r3hqQj+vfgO2H/Y8ta3WYm1SA7DMo4sfz+GCZd0m0OkFsAdipZNG1sV8auzpa0eF
	 Z+3rVOgmItjuC7GLz6xn0KnpY55jRMOMbYCmdyDSN24XeyA3h448wEwa5t7ajpdOd43d8
	 p06VP0Px6OTLJwaKg2s31fhedhHAA3PZKijp8QAfd2kJ39cNpVLj93BLVp6U8xnET0Wkl
	 ji4RqZeFZWzF1NSddQAiEm7+zxzgNvmlpfZO703fEWBtSoviJkiTb/gF7yt1ouCHRM2DV
	 uuL1xF+ZNMzkiJ+9xVL0L09SmFyXnnh4GrpCLP3kDzOOh5uM1YUOf3AlnCV9lbMvg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C14560A2635;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C14560A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 744E710049B; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 06B60C111B; Fri, 11 Dec 2026 12:54:37 +0100 (CET)
Date: Fri, 11 Dec 2026 12:54:37 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 10/30] MIPS: SGI-IP27: resolve the mapped-kernel node
 shift at runtime
Message-ID: <axvkfbsfsU-Pj3va@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <5636c762f699253b049aea7a1b7b99f76975b84a.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <5636c762f699253b049aea7a1b7b99f76975b84a.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:24PM +0100, Imre Kaloz wrote:
> A Bedrock hub puts the nasid one bit higher in an address than a Hub
> does.  MAPPED_KERNEL_SETUP_TLB builds its wired entry and smp_slave_setup()
> reaches the kernel variables before any C runs, so take the shift from
> the hub's Crosstalk widget ID.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  .../include/asm/mach-ip27/kernel-entry-init.h | 23 ++++++++++++++++---
>  1 file changed, 20 insertions(+), 3 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
