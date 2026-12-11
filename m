Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997255;
	b=ComtVwJZeKPj7g9UuJPhowvzHd0jhKfbzgQJO5sVrImOtGnKl+fH5jTeOceTizjH3bck
	 mYm4aOdcX8WMdMaqMGNyuPCmd27Mu0IaCIwRxyuTl2GTYfGGqY07KbTN7wTeulq3sVWl+
	 lEkaiMtScX0iRmwXNEpPO30iF+SCMJMc3mijMsgxOFIW3+Tgb0URyIUOlwizIB4UB7ds5
	 NcYBEMhwCv6glg6KArpvuiTvOzswV2+01u8KBKhSKIBd0X3Jsxnia7jinVeVBY7ZHYTFS
	 qqK7F2Mzm5L+5h+lH9LOO9fZC5r238qOcxU3wKMMqxRk2YfyB2rP2yznKMm0bASd+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997255;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SKgAvXEdQitDGL5SKtIu+00UJOSktpStw6kl443IFH4=;
	b=zNmZ9LZlYtWBd4ZQqPGzTMtT833dwd5Hs/qqTMqOURTxoBQCh30nadVVEtmh46hUCJPq
	 8YtTQXM0kp8Bc+70jhytse5mj14Od/2dZghaAmNdf6xs8jt8iwhZceVYJCUOyNp1pSJZS
	 DzuAzBmBrqH6kUCl4pU16adLJ96MPa3sOmT1q0TXqioVIav/h0vRC9nMKl6FwLXR2H2T2
	 8qtmbrX/BrJ1kxPoyeWmzRyggLxOUCP5Zq4uaAqBZLMY4sqYDLakOLIS8UmZrg8SKLyLi
	 GKbIcA4XPZlXpoYFVx9CsqnkqHlmJEpKjhjqiUMmXI3tQjQ9x7MseWIRXQqVEmbNM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E4A606A31D;
	Fri, 11 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 09DB1100452; Fri, 11 Dec 2026 14:54:11 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 93793C07CF; Fri, 11 Dec 2026 14:53:52 +0100 (CET)
Date: Fri, 11 Dec 2026 14:53:52 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Paul Burton <paulburton@kernel.org>,
	=?utf-8?B?IuWRqOeQsOadsCwgUGVuZ3BlbmcgSG91Ig==?= <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	David Heidelberg <david@ixit.cz>, Paul Boddie <paul@boddie.org.uk>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 0/8] MIPS: Ingenic: Add XBurst / XBurst II
 infrastructure and improve overall Ingenic SoC support
Message-ID: <axwAcAotHqFFakZF@alpha.franken.de>
References: <cover.1795886445.git.hns@goldelico.com>
 <axvUl8mtnPGQoc4n@alpha.franken.de>
 <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>
 <axvlx0_i8xO7j9MV@alpha.franken.de>
 <37F076F6-14B9-4E45-A47C-F857125CE80D@goldelico.com>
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
In-Reply-To: <37F076F6-14B9-4E45-A47C-F857125CE80D@goldelico.com>

On Fri, Dec 11, 2026 at 01:43:58PM +0100, H. Nikolaus Schaller wrote:
> 
> 
> > Am 11.12.2026 um 13:00 schrieb Thomas Bogendoerfer <tsbogend@alpha.franken.de>:
> > 
> > On Fri, Dec 11, 2026 at 12:38:54PM +0100, H. Nikolaus Schaller wrote:
> >> [...] 
> >> I have reviewed the conflict resolutions against the submitted v3
> >> series, in particular the CI20 defconfig, the XBurst CPU wait
> >> handling and the JZ4780 Kconfig changes (we may revisit if we
> >> add support and have tested SMP for x2000 and x2600).
> >> 
> >> The resolutions look correct to me and preserve both the previously
> >> applied SMP support and the intended platform changes.
> > 
> > perfect :-)
> > 
> >> Thanks for taking care of this.
> > 
> > there are still a few ingenic patches pending, can you qualify, which
> > are now obsolete and which are still needed ?
> 
> Is it possible to get a list what you consider pending on your side?

https://lore.kernel.org/r/20261110-mips-xburst-icache-vi-v1-1-efba689606dd@gmail.com
https://lore.kernel.org/r/20261111-mips-ingenic-l2-war-v1-1-0d9dec232a7a@gmail.com

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
