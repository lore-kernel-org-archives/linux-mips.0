Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537417;
	b=e3tL+QwYYI9rGbhgsF6X7pFDgEwZjmPcI+3p51hED+ZqD48xo8rcfUo+xeBE3D/M+x1i
	 /hTl34CCBadIwPsrgyZBsDKbl7w8rPKcEHzgQndS5rnxZx6QtzWrIdrth6qF9AD7ySRTC
	 /08Qz6uT4HIe8QFHTJVEsksifm45qk/kXT9+Mur62d1CTOdFLxll4esqR6fjqPJawKxJJ
	 +rTbro4AraWxke9Ob/9/A/OAH/579VrDzRZ+4+w0NEW6HpSKonko2AICqwcLoXSez83lH
	 UTqubkaSGPdzzrawD/yXXlGvjrZqrYrG1SlImK6pYh2j+8iyegdhgl74lqeceziYOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537417;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GhQy8qw55IOoZlRGFnWMpoU2lE5ibbtRJFKZ9uXSCyU=;
	b=itdqGEeBXYfJvtc8lpUOwEFvOMe/NkvSrffHOyXQbfw8wp2cn9EABy30Y7lKSB5O6xFM
	 Tw/LUW3OyZF56gEPmqYCutM7Z7R0Zh35oxeaP9D58nN1FHJBN/I211VrfbWZODAgW3hC/
	 mtQQkqyLiRAOA5lq4Hza+wC1JC+Dg6bzworLA1o+uAP2Gao5ke/ehBshZmxs34FPNIsHA
	 ngQs8fvkmEq1MgiI4zJdRFaK7oRY9vJ9h/vkw22sGXt4ESfzwFkcAUvG8Y+4MkDcCsEmO
	 XmvuDKcaFqU7Y1ey+EMYJP7Jfhl2b5s4p2gSF/w4pG9ZcQG8vFri1VmIzT2i/R06QKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D931606A31F;
	Tue, 29 Dec 2026 09:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D931606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 040A210041D; Tue, 29 Dec 2026 10:43:27 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 6FE80C04CF; Tue, 29 Dec 2026 10:01:03 +0100 (CET)
Date: Tue, 29 Dec 2026 10:01:03 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v5 0/5] bcma: support the BCM6362 integrated WLAN
 backplane
Message-ID: <azN2z2OWuGPx70aw@alpha.franken.de>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
 <20261227191443.6a81f0c8@fedora>
 <b242de95-fa46-4878-8379-f8fd0dde3473@broadcom.com>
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
In-Reply-To: <b242de95-fa46-4878-8379-f8fd0dde3473@broadcom.com>

On Mon, Dec 28, 2026 at 07:50:40PM -0800, Florian Fainelli wrote:
> 
> 
> On 12/27/2026 10:14 AM, Alessio Ferri wrote:
> > Il giorno Sun, 27 Dec 2026 19:10:04 +0100
> > Alessio Ferri <alessio.ferri@mythread.it> ha scritto:
> > 
> > > Changes in v5:
> > > - Rebased on v7.5-rc1, no changes in practice
> > > - Collected an Acked-by sent in v3 from Conor
> > > - Link to v4:
> > > https://lore.kernel.org/r/20261104-bcm6362-wlan-v4-0-f001f6d75dc3@mythread.it
> > > 
> > 
> > Obviously I meant "Rebased on v7.5 pre-rc1", I still cannot travel in
> > time.
> 
> Thomas, if you are OK with me taking patch #5 as well I can route this
> through the Broadcom SoC tree(s). Thanks!

sure, I've send an acked-by for it.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
