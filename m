Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987956;
	b=gX1wUva7yLJ5hKjbTWa2G6A9ILKvOHS7PWo5scakgWvcVonKNN9sJyWywByI3ugDdqwv
	 pfD5aYE40kYFq0CvweFSbvQVnq/IgXKRt64JsEDHzcQ0u0jgdrQFNVR4EjlxMNTPRgtlX
	 k4en80aqNLbo1/yQGYcsgbokL33RPulyLa5oQOkN2ZwxByCVCeZ+sVKyvx+QonGWEf1mJ
	 aNny+S2iwC3qZbbhBDpAsywzU6K8IKGbre0d0SNwimMQn3sxWi7D5b/ft4fq810ZSGgdS
	 OKgfFeR5WvuaeYTig2Q2MB8Pi4TBe8yTHyfig2manrptnDEECRktTSy8Ix/AdlhD7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987956;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iVXQ6YK8L4o8G52boDzz2pdt/rmkbxbEKjYKRokQ1H4=;
	b=q7QXa2ln7JikbpDkpC6h5zsqaSQF+GaAbe42Z8hJ2udCvZpUb8yhgCn9BKJxl/lAnGIu
	 W3i8LEzigyGsXlr+ofNh9y9N872WBu6d9tQfkuU5sNXnCLMY/lArRo0oWdq2qr0BYfEco
	 W+USLvItaDY4YnXATKWWM4C9MOQ5tirVX8QVfZJurZ0p1+foXHRG1ucYL8cUVNMT21KY0
	 9nucB/quAo+3tPN8oEoyxlcUszeIUKWo9z0QTaPjmUYMdeSeQM/sE75/kQRrjOpksw0v7
	 bkFPTfwaDbQetN95INxJau8CYD0p7JIfvtadYlybZOxvTeSuRUO2cB3LW5BJUhmg6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EE5606A327;
	Fri, 11 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EE5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id BB914100451; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id AC14EC0E24; Fri, 11 Dec 2026 12:05:04 +0100 (CET)
Date: Fri, 11 Dec 2026 12:05:04 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: shyckless@gmail.com
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] MIPS: rtlx: Fix two error paths in rtlx_open()
Message-ID: <axvY4ELtL6ofs_ws@alpha.franken.de>
References: <20261121-rtlx-v1-0-bc05d6763ec1@gmail.com>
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
In-Reply-To: <20261121-rtlx-v1-0-bc05d6763ec1@gmail.com>

On Sat, Nov 21, 2026 at 03:33:00PM +0000, Suyuan Wang via B4 Relay wrote:
> Two error paths in rtlx_open() leave state behind: a failed
> rtlx_init() skips the in_open decrement, so the channel stays busy for
> good, and a signal while waiting for the SP program leaves the stack
> wait entry on the queue.
> 
> Found with a static analysis tool and checked by hand. Compile tested
> on mips (maltaaprp_defconfig, W=1); I don't have the hardware.
> 
> ---
> Suyuan Wang (2):
>       MIPS: rtlx: Drop in_open count when rtlx_init() fails
>       MIPS: rtlx: Call finish_wait() when rtlx_open() is interrupted
> 
>  arch/mips/kernel/rtlx.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

series applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
