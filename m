Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689950;
	b=D8RABRWCiVsAL7Y7qzDpPCnm2A6z2DyoEv4beKkglTnWiCl1brlBgEjhJyOD32PtobDN
	 tE41XPKv9NrRm2XB3Zo4uSyBXxa5U/OGvw8USymtYSRix8HOsaim0vCCOy+Qw00IWogCU
	 ZhEWasUNvtxoj9bkEjulx+wmo+1phrAjlZhJ4jOckY074GiAYIwmDD/xnFpC4H5DOeFYN
	 rClBkgzo/ogRye018eNBy3MeWXm4fAvmcQz5/kEh0Nsc+p7swbMW6+m+wTryeYIIy/e9s
	 rcSJ3iYAvEtqB/0++DKQ09qHjAvJUDetNGYZZSUki+zGu9wL9tJuzRiqOkC2hHsJPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689950;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xikigeh8v8XStjzUTiHZjYYSKuDgWDhkgupSduYaWvY=;
	b=FEEuP1L7KcZRkWHheqMcK7nQw9C+zowYoEwdN5/RSXPX29krKnsiAn5v9WWvxcSRpSCC
	 i3cRvMqkW9a2FI5Qtyi3866kwvyAGV1rP5S7OYJFHoHw/faXYCBsM+BeZL1B8aFlcx5bZ
	 tXGcJAjd2Wi/PHUgQs54LGBkHiZByYZCK9bvZfNUg4NFHg4Uq+CPzbWjn9uTrEsgVbRaa
	 n0UivbBLosXWOfYihrZd0tVMZ/r56LPPI0Gdwz4cr7+uyKoWB46H2z0CLeE9EeZvYYkTi
	 9TmLesobWq5ACOhS5GlhR+GuTOvMccmTarFc15SGbMQngnZzF6j5HYSXaJRvlOwGOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74ABB606A332
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74ABB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 62BD1100453; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id BA399C0EAE; Sat, 19 Dec 2026 15:13:13 +0100 (CET)
Date: Sat, 19 Dec 2026 15:13:13 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Thorsten Blum <blum@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Franck Bui-Huu <vagabon.xyz@gmail.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: setup: Fix early boot crash with bare
 rd_start/rd_size
Message-ID: <ayaQ-fHKvTv3iDPX@alpha.franken.de>
References: <20261211210409.159880-2-blum@kernel.org>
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
In-Reply-To: <20261211210409.159880-2-blum@kernel.org>

On Fri, Dec 11, 2026 at 10:04:08PM +0100, Thorsten Blum wrote:
> When a bare rd_start or rd_size parameter is specified on the kernel
> command line without the '=' separator, early parameter parsing passes
> NULL to the corresponding handler, which forwards it to memparse() and
> can crash the system during early boot.
> 
> Reject a NULL argument in rd_start_early() and rd_size_early() by
> returning -EINVAL so early parameter parsing reports the malformed
> option instead.
> 
> Fixes: a09fc446fb6d ("[MIPS] setup.c: use early_param() for early command line parsing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
>  arch/mips/kernel/setup.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
