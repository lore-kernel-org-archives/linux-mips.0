Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395293;
	b=wjwNAbPz8HovtBPb3HJIJ0nLKx0B1z3WWp2o7rx9fivbT8M2DWJ4Rzho8ssPrPUjdmgk
	 99WUjnrwkuhHO+5ZRL0CwYDO5SdM/2c5A7V/q2Ntydc6YAofznHsCrFzBn8oHniS9+MEc
	 Gg9nciiGEjr+EIUzU9z52cWzRg9qur0CL5YHB6yn6yzhJqCrfPS2m4ewjE52YTbhunZH5
	 RnsKJjAT5cPlTXVlhfst5tiJU20Y1SywYwdYf3uzSMm+iaYavCex9S+tJb18CNnaEjrPX
	 cP48jcaBBHzZ80UNBkj4GplaF3WRVbKeA6frXb8B2K4afeAOrRd9x0bwfwXmkPi7BHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395293;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=dw4PUOxE6Y5WR2PIdeAW/8HyThdqid1e6b2izBV6fvM=;
	b=JPTUtvy7CAK0ss/6K6IJ1+oHlsCisfwrpTmXVLuXJrOMxScyeHgGb06lGV/kD2OtmXqz
	 B75BfDZG7gaSZCK9qC1O4zLZyg5pH3O1pRgfoPyBPMKhhIoc3fG+mY1Amf7je9YkTEsSN
	 L502mE4IXUO4RX/niyZcD/y0EQC3O5bLbS3Lrq7cN+NqIjiS9Q+u/GoQRnMcY6Or4hFmI
	 w6EieHBD+SNkvKalIPb02GRt+LyfaPopr02VdnoD/CiWkNwMo5YRivZFe/8xUd0CIgr4/
	 vuHtxgZqWzHDxGH4nxjhL9zZqTI29Qot9dlezaI2EHi2gdCMBFZylBD1T3/MNXHQT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=TMohA3TN;
	arc=none smtp.remote-ip=62.149.156.136
Received: from smtpcmd12136.aruba.it (smtpcmd12136.aruba.it [62.149.156.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F9D606A31A
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 18:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=TMohA3TN
Received: from fedora ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hslYxtgPfV5J9hslYx0EUW; Sun, 27 Dec 2026 19:14:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395284; bh=r4NvQzMzxyn3zer7SssAC2FUxqvPdyFJKzl4VNXKv3M=;
	h=Date:From:To:Subject:MIME-Version:Content-Type;
	b=TMohA3TNtmxbn+Z8rZQFbSy6UcNNvVi6r3LF7rD9PIfWNJVDv24+nqG/sg6ma93dp
	 PFQ9H1yaxWf+6wwBwuPlF9A/cP6gV9IqZvzJrjEYQWAz8h6kUiUWXD1kvaem3AIPMu
	 yAG+LOr+6O58D00O7UvJsk/tzzsdfL+tYGvJEFOKA5N3gSB5oR6J5sRIMmHxyh15gv
	 Kh33CQ7R074oJ74a0ZymGIbm9kNph2ajjNZZBXP48YKGQs21IMcDi1sbhc8JwQWfUI
	 z8y4xO7XFy3Y2gDkNPyYTJJOFuZg/NaQlZfHf8N/8p3l6wHhql6EC3UGOzIUx2RuIW
	 I6BiYFPTb4N4w==
Date: Sun, 27 Dec 2026 19:14:43 +0100
From: Alessio Ferri <alessio.ferri@mythread.it>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <zajec5@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, Florian
 Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review
 list <bcm-kernel-feedback-list@broadcom.com>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>, Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, Conor Dooley
 <conor.dooley@microchip.com>
Subject: Re: [PATCH v5 0/5] bcma: support the BCM6362 integrated WLAN
 backplane
Message-ID: <20261227191443.6a81f0c8@fedora>
In-Reply-To: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfGKdoXd5uahRDxw4tVoFfRWm8CoIyl6pgLuwi5BbM8tLJUkArmVQyWtKUOmO7cBiwjZtx/UfxNxSJjOflkgzEaDng6w+bZkrOVaYcJwsaLRfwyGa0zlr
 z8EzjGpki/DSknvW90E/BrfR8zxqIAi0khJ9IiLqWBtnHA1rvpYupKXYt165tJ2NsdgmfoBlexCbDQTy+qGHQjzbyE71D1lYlQAiisbQX/T0PoipZs8rQvrr
 E61ztMAKjqbUxvBQcqetsuGpwNJqI9jWzKyHbTtbdO8x2JCuKm8KVNkXRhibFeODa/ZNBfop7jV65uteIWfvszkiInnIINtwK5+bcBtrVyL4nev9XzbYi0kP
 d4nBAtB8oazczcOsolnQ+CwpTMnrSgFQh/elBWAwfn2WyKPKUsuujpD6a0dGwn1ZtTr1haw81tmxN9kBQiEcGmvVn9YlugcbsgMdsSi1wZwjTpO6ZCxN/bwJ
 9KK3KpwYs3Ah693DShMoaun3plIVjnEEsK3RLDiIC+VWUbLWPUPGfijzHxklpaPYt/wpljo46ZdPt2Fid9x/PCjrQtZeO+/+E/L65U48BSbK/gGMm/Q1LTvV
 L6FohxEKX9ttWp5G4K7muDYN9H33r/+tI87WFTaE8NTTHon+Bf5l9B5y10FnvDggYoA5zVQS2TSn9L00aGjeqCOf

Il giorno Sun, 27 Dec 2026 19:10:04 +0100
Alessio Ferri <alessio.ferri@mythread.it> ha scritto:

> Changes in v5:
> - Rebased on v7.5-rc1, no changes in practice
> - Collected an Acked-by sent in v3 from Conor
> - Link to v4:
> https://lore.kernel.org/r/20261104-bcm6362-wlan-v4-0-f001f6d75dc3@mythread.it
> 

Obviously I meant "Rebased on v7.5 pre-rc1", I still cannot travel in
time.
