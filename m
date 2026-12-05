Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796477620;
	b=uyKhVNZZF55+rDg7ISIbgjOiElHcQBMUo+o2JQ/a3L2mCy3cdwLpGolG07+AKsaYHcIk
	 MPx/yjDTV4BtMvQx9dpsmst8zw2guZMd6gY1jgYo7Ub6ewcET31H/Uz+2XwKhXvJfyTVd
	 Eo1/lfhK2UK50aROeXgC80JW2LeFOfM2vOSai3sNa+u/68j+W1GWdc8tzSxNENiTFfWnp
	 RVxJKGPt5FiSw4vetY6u3Kmy6QUy3Gj3Dxlt2PrYF9Nn1IkPgTYABAaPhxubu3X4C2U3I
	 /PwNchH4fTrKE8LKWD5E25Qa3l3ZSBqrE+XPry/Ke+MbtcF9SbUZvcidQ1EoXPQo0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477620;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XkTWfPZBdHe+rm6sI0BLln5cuUq2ky+Cmij0V81Or/g=;
	b=c5P40k1K44GIuljUfpZZD0QvG35vwkMV09rfuenjuYX/DhvEh+blNmZOT0fl2B3u57Sy
	 c5LlJvzkj14ZRLt+oRqW8L8uZpmASHETcW/qctDMvqX33c3951jV5tLoutX/gkMEkNj9r
	 YbKkDCr+j/lYuIM6fLos6xb3srRxS9iQ7Gp870tOqzAOkO7aIVC68nUU1gOj7+inrDyql
	 n3zQDuDit7ENkj1orUxP6YUq/XJmo9AqWh5c+/UyuHIU7ZPA9KYwHYLNh92F0anBRyhCO
	 G2Ucwzay7mi1dFbCmoVs9hE7RoWXc1xalG1IR+rjI8RS92xx2rOe4CrwHUl5DpbPlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25058606A6BF;
	Sat,  5 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25058606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id E7865100497; Sat,  5 Dec 2026 14:33:33 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id EC0A5C0C0F; Sat,  5 Dec 2026 14:30:53 +0100 (CET)
Date: Sat, 5 Dec 2026 14:30:53 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 07/53] MIPS: SGI-IP27: dump the NMI save areas the CPU
 scan recorded
Message-ID: <axQSDdK1cIpSi518@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <cc49be0da88c393436904b6b6df33527e8965e7e.1791890466.git.kaloz@kernel.org>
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
In-Reply-To: <cc49be0da88c393436904b6b6df33527e8965e7e.1791890466.git.kaloz@kernel.org>

On Tue, Oct 13, 2026 at 03:16:27PM +0200, Imre Kaloz wrote:
> nmi_node_eframe_save() walks a fixed two slices per node, so the crash
> dump can print a register set and a hub interrupt state for a slice the
> node's CPU scan never recorded. Walk the recorded slices instead.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-nmi.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
