Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=hp1cD0mHdqPsKinTSd9+IBlsgbA7U9EiIRg9Cwu++B5SpomPs6ex8z33vcrqPFWnHp/j
	 XF0w9h4jHsl55lqVHHXcp8WaSV3+0iztr9qlvG5hNBuEGNx6SQ2D9f6bkVA0hw9xr4hHx
	 fCxZq3GW3BGcdBX4OiZzZ6G+mZDieFB8o7VgtDwNYW3i8UODC2sM0+NOKOkPt6upvgoxm
	 xS1KX29hXLpYPKwlhG/OSIC242JyTKegn2qE41mAL/EUP4Lg2fDipPgErcoWAuiTQGqB4
	 EHVL2vy+GDE7uNRHgDhJKOz9jXuZbao6bEjEGDlH9ppCnNjK7QtHrGuOyorvGMtAQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yuoym7lXzAmSQ8SP6cFMkAEkrF/vOo2BBL8cFsjE42E=;
	b=YtJZZj0xhGgcBvcke8hE88cdpLPcZFKAMPlwAhgHLJkOKyYDgjX+KUinXWT/fzLjIwiv
	 kJCY/67hT81FIgtA1HvJ0NDvSoDJyTlYGrWffh7CO0a8uG+NUJptb0wQMj+QSqMVE/Rdv
	 BUNHsrDZrHQ+IGiu+0k9hcduzx35hjgYNbutDXva9vbGSrmXn75T5azsL+7v+4wrRgDwh
	 TiqvKaR7G+KzGZRE39Bp1uSQA2lsi99bQvBeKZGyzA0jjFyrAKJSbvXfLkEe1/gm7Vfjw
	 sQz20C0axkLTyus0nfjAov+/oW3iJIsgJXxX/vrkW2h25zbm93VRfVys3P72uosLI0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1B160A2638;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1B160A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 550B9100451; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B7214C1176; Fri, 11 Dec 2026 12:56:03 +0100 (CET)
Date: Fri, 11 Dec 2026 12:56:03 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 15/30] MIPS: SGI-IP27: recognize the PXBow crossbar
Message-ID: <axvk0xA_t6Fl0snx@alpha.franken.de>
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
