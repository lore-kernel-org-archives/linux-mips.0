Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=uv8iqAGuxl9Ysi/nzcMz89HKixMsfxLAFzol+7VBQT1GmDg9mBq8ZL5pqZYO/PtzxoYQ
	 3sfRS/NOBwLyhwY82GOqsyHDUGKtE2Q2XcjQwtgh3lbjZ85Nx5NFW07UTkKa+mvGmRofd
	 qFqh/vscaydOP3/BJg839jx1DYdrG9EiEP287iXqgRz8UvVnxCg6aICQ7crXBI8mEKS4I
	 IpKBOi1Zmw2wX9P1+2vuz77EEZDgUDmuK4zwvn+9Us8ntvRXf06zgk7v2NgzoSK7HkT4y
	 7Uqiwtg82anyJbRmTLsntgSoSPaCeZK1G+DQqlmfNgvqDvW95x98MR39dvaFLk6lA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yuoym7lXzAmSQ8SP6cFMkAEkrF/vOo2BBL8cFsjE42E=;
	b=qUdrngDttyh8OHeZRvjxhFxuOFSZuVdkZXR/Zz0jYyp4JYuM+l1IgbLAmaOGdNico8J4
	 +Lb+iAM5y+7CHCAf7Cn8owwcIQpoGk0RJNneQqoph+r0IiG7669RrlifJ62sTGmabkXz2
	 vmMZGND6GXgDCR+PY/YWYfqiCzASIqEjo6WcWqoOtkWvmCV6tadKmC68dwAiqbAW9z1P9
	 gEjKVES9Zgn2chNq3YlHliWtP5Hq70UykP2Oh46+hghsPJH4afhBfBqP20Ykd5rD3Sp2s
	 e1vpZTPdcrRlruxWQGtbXgjgu1E5Rvtue+JJATLTwn7upysy+h+jZw3NESZ/YKZbFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C18360A2637;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C18360A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 60C69100454; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 6FB10C117D; Fri, 11 Dec 2026 12:56:23 +0100 (CET)
Date: Fri, 11 Dec 2026 12:56:23 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 15/30] MIPS: SGI-IP27: recognize the PXBow crossbar
Message-ID: <axvk57mmrvJj1B7k@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <bfb8316df9ddd59158149673e404790a8fd1b402.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <bfb8316df9ddd59158149673e404790a8fd1b402.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:29PM +0100, Imre Kaloz wrote:
> A Tezro's crossbar is a PXBow, widget part number 0xd100. Without
> recognizing it, xtalk_probe_node() logs the widget as unknown and never
> calls xbow_probe(), leaving every IO widget behind it unenumerated.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/xtalk/xwidget.h | 7 +++++++
>  arch/mips/sgi-ip27/ip27-xtalk.c       | 2 ++
>  2 files changed, 9 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
