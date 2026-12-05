Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470557;
	b=pqh7ywgGxGa6ZmcJO953wFHUw51PexyV+ZZTROPzbIdNk+YSyjqZUj/+9vt8Ct+3E06s
	 KKvQ63BELG+jTj4fQ3c+NgSqm5tnW+YR656rT4y7gMjI20L9HyTwn8OPVl2b6fqvYi8m1
	 oGfjls2xi4ihGYQViaimS+3+LVa70hQ94n1a6actCLvMT5AHKQaHAW21GHnw7W7L94b/Y
	 t/mXsmU+UtTn0vtUV5si7+Hb5H+cVadYq4Z7j94Egg1y2j+Jw4Lr6b8TCKAY6yAvwcp6z
	 4L+QIgRVPzpLuxtTd7XsDKOd0tDpggA0ahD1lQaA7Bxpn2unDNup4FoNxF+0bQtkjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470557;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Hy5jnOdPPRiodcnGEwZ1HbpO6FI8bPc/WMA9nsQiY5o=;
	b=T9ni+PhwGNkRbeEoGf6x0KsKsUi6NbO6A05wPtt2r26uTo7IpFNU4H/vSWQeOE/xxs3q
	 YP5L90oOxmYKMp8ijHm9sLQH6BDUhXzPDugWvtLpO7QGtTfg8nos6BcqGqThjeXtvO9Pt
	 04V3fwaKs4J5gWgGbVhIk5Tek2xHeO0wfUABhsK7vtUCvYFADJaK+xW3uGnzlVm+HT/TK
	 1LGInuYwOuibyfJoltglifalgw4q6DOP5gAxE3kUZTkmQrqNfA7r5JYKWsEAM1p/tf7Tb
	 TPaSzV+VRfiV/ndX6Fp7+ushTnfaf9SCDJxBZuw+2vlHwH6tWkccyIlNaNpKDXwmTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF519606A69B;
	Sat,  5 Dec 2026 11:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF519606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 32DD010045A; Sat,  5 Dec 2026 12:35:51 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B4BEAC0B3A; Sat,  5 Dec 2026 12:34:07 +0100 (CET)
Date: Sat, 5 Dec 2026 12:34:07 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, "Maciej W. Rozycki" <macro@orcam.me.uk>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] fixup! MIPS: SiByte: Fix missing function prototypes
Message-ID: <axP2r0gdS28NBvt0@alpha.franken.de>
References: <20261119174327.220291-1-f.fainelli@gmail.com>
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
In-Reply-To: <20261119174327.220291-1-f.fainelli@gmail.com>

On Thu, Nov 19, 2026 at 09:43:18AM -0800, Florian Fainelli wrote:
> Adopt Maciej's suggestion of moving sb1250_m3_workaround_needed() to
> asm/bugs.h and have that file be included to provide the definition for
> that function. The previous style of using IS_ENABLED() for
> bcm1250_m3_war() is also restored.
> 
> Suggested-by: Maciej W. Rozycki <macro@orcam.me.uk>
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> ---
>  arch/mips/include/asm/bugs.h          |  1 +
>  arch/mips/include/asm/sibyte/sb1250.h |  1 -
>  arch/mips/mm/tlbex.c                  | 10 +++-------
>  arch/mips/sibyte/sb1250/setup.c       |  1 +
>  4 files changed, 5 insertions(+), 8 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
