Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=D7Z1mDyHTpfKZXP3g0oZxBzVmE+KIg6JhMSxFHGDgMIWu6uIWqP/X4uBMQhM/73nmqwn
	 6Sg5kqQcQnU2mcCJBvvS/Yp9b5HcOIeTVaePcD9GJc1TvDzJxE+FAlW9aNaA/I5o69O9q
	 SjtGdze6RF2OUPNIxn56RcC5psPuLCW90KlplpOwsL3Leuh4l9/9RWdSbdE67R62QJDxG
	 9K6OXAYmHchhKQTbmPvt3GSWULYE+AX24xvwi7iv5pbM9bkGTTs/GuczYseKoGNCE46Hp
	 aXRl26uCLPCK5fRnQY107lM5W8pjdWJl59MEe8OdQ+GOPZgxKkuImoyriEi9ECtToSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+jV2PRjk85s87JEi2JsZwvKvxd2Koyv9cK+XnVaaKpM=;
	b=Ms99/tsQFEkaA8VC3DlcGnQVsmYruP93qRmKPg71GGRLJiOc/bCGVo7RCaQdIGcNXpsW
	 suInVi9zblTwcVHVO1cyoN14cJLucpAZK3agZnXGWUji/1l1m7D66QaeaIXmitFr8yR6r
	 iIjEZKncp6dyEYdR6/SJ5SE0R9FSNPcFNWaxLyGaNe5t/R0fBVXEnI0CfXHrAnVHSbFWn
	 bnSb8ZdIzARq+WJFRxCS7zErAf6ACqLfzLbXchqtkjgQyINhss3YEYSuirYiEPtgMi6j0
	 /tTCweRmWO0VQ0a5koeKAeF3uOfxLI9fvENuMBLSVsPeNQb1vcUZZEqIkulAFfuUILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AD7606A6AD;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AD7606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 262A010048E; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 2592CC118D; Fri, 11 Dec 2026 13:00:07 +0100 (CET)
Date: Fri, 11 Dec 2026 13:00:07 +0100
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
Message-ID: <axvlx0_i8xO7j9MV@alpha.franken.de>
References: <cover.1795886445.git.hns@goldelico.com>
 <axvUl8mtnPGQoc4n@alpha.franken.de>
 <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>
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
In-Reply-To: <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>

On Fri, Dec 11, 2026 at 12:38:54PM +0100, H. Nikolaus Schaller wrote:
> [...] 
> I have reviewed the conflict resolutions against the submitted v3
> series, in particular the CI20 defconfig, the XBurst CPU wait
> handling and the JZ4780 Kconfig changes (we may revisit if we
> add support and have tested SMP for x2000 and x2600).
> 
> The resolutions look correct to me and preserve both the previously
> applied SMP support and the intended platform changes.

perfect :-)

> Thanks for taking care of this.

there are still a few ingenic patches pending, can you qualify, which
are now obsolete and which are still needed ?

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
