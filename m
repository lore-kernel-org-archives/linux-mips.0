Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158256;
	b=vhwd3pkiwP4SbPO4sxPZc7l9STxBsC1dP+ZmtLiJAk6/n8kSY77VXO4niQmSXWnzxYKO
	 2lHZX4994QytyhdQN8k517+icUxjkZJhREWRQTBbDo8wLnMIah4d8Elq9mChccOnDpLXk
	 awrwrLkLC2aTiO5H7AReijCA/hV1wHfHfiY0c2YM+kbJB6UI6YoimLcWHgywZu/IzCgdX
	 jAsLmXZixuntU0MBbdcdSjbGuVYQv/d85jZ++xKCXxOPWN7y99G9zo3M4+CqbSIS9xVD8
	 2bWaVwt4l0aZuzwI4E0F0IaHxKPihYFhZJJPdxlCruI/8nF9Phmk5KpjIAaez8EknpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158256;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TU3i4v/Hulesmi0us+JNrjIKHMCb3On4fuZ1Y1CSmNI=;
	b=p6MvzCte+9/Cxn0CWVurTD2kHIDeEaBlTmZt97vwm63pv7YJ35Shisfi3WmawX4o4Hfi
	 IFR5dZQ9Bih2AJk5fF6UBWkLONqcHltSte88doFBxF3dwvnZwAlzAFMNHFEYC1dVaLf9J
	 OplDi2xXCw5aR7EWtcP14qVLlpagAoJHqMm7A1V6eDcyKymuUQxZbWCJ5tRvi38NYuBAF
	 szgBZFljlXNgSxcbTTTVfl6hO2dZMP7m5JnZiOv+sX3WpJa3viXejAwv6lNLBFlWAf1Ag
	 fuQtyFCkWhxvZulThxHlt5gDPrTcn0hGRmzp64R7b/qZtq9vrqZvjSVlPhsPjV39GHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQIpSauO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D5D606A31D
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 10:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQIpSauO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9398B1F01562;
	Sun, 13 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158256;
	bh=TU3i4v/Hulesmi0us+JNrjIKHMCb3On4fuZ1Y1CSmNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iQIpSauOm4CjC7Jw1ghtgJPlBtWU+4UdlMfkGqyWvB0jNv2+p35BYS1TdziXnjPtx
	 UblJFQWRxwLSABcrSCMl+azN0FoOxgjUz2OTCOj9LfpHoTGCUtSUsApqWXGR27G+MV
	 /QuXKisuCXPED9zx0tO0GAIXmHIVv3pNoyXIPtcOFC+HqABtdVDMNEA5R0gt56UuhJ
	 ixGUhbs6BavtvCK8APm3ww+sSIssuf645vGcQrivc9+U3oqANJodQaLrvMJJR0bWBs
	 qfJ6TKUWA6RY4gGvHwULwI1u9jwEnDijKA8uAgULTLjaWBpPwYQzDBj4XaaXrxIvn/
	 9Xjgg6KBkyrGA==
Date: Sun, 13 Dec 2026 12:37:30 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Thorsten Blum <blum@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Franck Bui-Huu <vagabon.xyz@gmail.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: setup: Fix early boot crash with bare
 rd_start/rd_size
Message-ID: <ax51ak5x7vNi3a_X@kernel.org>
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

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  arch/mips/kernel/setup.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

-- 
Sincerely yours,
Mike.
