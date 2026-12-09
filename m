Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810885;
	b=XHKx5XWinz1wWqgYLB9rmWLxwT0qLjz+VZiNEdDfhQf+lypNm5m0BIgo+X8NOtcU6srB
	 RiJWwS4AxSnm1RyqZiYPGEy256i7azmx1Si4Oc3GnZgjjtXcXRPN1gB1UbgQfzurKTyyk
	 FEzbmwh/DM6jT5R6j7laDywKwDO6TtO4tF5R0ZH8+zfwtLCQ5T1oWt0dGH3uJSXQFxVws
	 e12LHtjyjqeDTGJUsEghzl8WGtbl9rLV3O99LCDKqDrsYf1P+L6PVBCVotolAQzTMt5D/
	 lx1acxzwQGN5pHFPcezj4euU2mjghAXpD27PB/6m5oP3WsH5GnfSWAUm+jzM89D5Lkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
	b=Kaqhebene1T6MuVDhqX5xE3JyvAoi/zIRxrGlq7uIQ76b0hxxQU0fV5fUzBrsd0JOHl3
	 piPloFH0P/RSCf+NCY4zY1iLVi+bvLSbmGA7vxxbngM/FD5l4I6A9/JMT3n+em33oezAf
	 bf2R7aokzREv2xWu1xLFCXAXwcb5cy4wq9ZzIx2p3SKVJoUar28DUnc0KwXdj79XFwI7l
	 a/F3yY30QwsH/XmBc7Hzbnbt04F1K+52BawN6s7IPnkuKsMVn4AKr/EiVLe9rldDsXPim
	 aeiAA6xYR1q2Hi6sNn88nNZqx5wAqR7zXvkju+IDtmr8mGoOlORjqEiDm+Rgwn4T3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E417606A334
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E417606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BRgdB5VK
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1048845f8f.1
        for <linux-mips@vger.kernel.org>; Wed, 09 Dec 2026 02:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=BRgdB5VKgSqLuyHSB4GwlAI/CD6jg0TWTHPZNiTlgi/9yHUEKhGghDZUpzuBx+QtpT
         BxkzWnviISrqfyHPAsAuM5EVakv/vPWSVAOlMe8QMR8nRexT6ayu0sL9JOh/o3EIRbuK
         zP7FftWBEavvWwhAw6XauF1kRD0sB1Z3Vjhx6rDyq0zyZEwFuKZPQPvhXS+Iu2imLBiO
         l3pL268NfR3MtMKzUwb2EHN4k2xEqyJzi5jzXNVBk07VwBfyUG1LR9du+FUunu6LihnQ
         pVvh0kqbamJH9ZX32sIGJBfHAU0sbsiqGW+rt5wxiqpTxNuLP8A6HNj6TzyWw83qTCK2
         +8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=IR2KdtAno837PlB4y0D1j0YybTlu40ya3LipLZxSe3NSt5C2kd9KKH4ZgatpMK865E
         EwTCMvYukop9JeQZzdrChbjj/xo+TtJkS/r6LAvG6CbwhSDwjm1ePdjdfxQKuQzGuep2
         Fz1PgXS2NAmXf1MUg7IRZWV/B2fMaP2MMHob58XN/eIn/doYh1/FTBbQRVKxP8Eztq0h
         FDEIQUWItIZwk7dzFJ1YShhhawDI31otQPbvrUdXcSQRzq3Fe0EVi6Q3xVEMIFr0IIKO
         L03PRnNRZ7t5PONvD05Xhuvx/b3urxCrzq7MvUFYkN0+BQnd21PyCyFh6FhCqB9NWI8h
         KkRg==
X-Forwarded-Encrypted: i=1; AL+hErH+y6gmQ+k6dq1xSDCUJ268IkpIHccSLRtQVoa4i4YtmuKvPbNr0xDk9TpgSWgb364Zfi8L2v35PnWC@vger.kernel.org
X-Gm-Message-State: AB4q+uGajifEi8uGiGfZytmmapZ55Wki6KQjTWmRr7PU/gRYfqDc983Y
	GTKlu7FSg6hMKMzA8FmansKWQPjuJve8TIXYMfqNolebyKBLXr/kT+u4fQfbNOZ7k4g=
X-Gm-Gg: AZFdTZfI1LiCl2XXHLKi5BxNStudanO0soi0xbQJfbRWQq34082I6t6mbbYXw3svzDy
	sjcENhyvx4pvQ7vF62sS5Zrw4AyIqAuC0DxD7QXxvJ2MPKmTIWx9RwSO+40nvn0SDZDpj59WAmX
	xZrgZbslwlab1s5R/Bv+fiyy4Q6VpfjTOgeTR4eK6q0F+gZuQhyVtTv7t/GpMV3tNwg9snzU/mR
	9v4jTtYZux4pGxomQXWyBmGJAJl0tz0vcu0ZbftBRFKU7cAzt2ia/ApyHErU2SlraoeQeBLztuE
	VtjYTRv2TaxMjZf/zo0uDMSHePip0a8AnEFYcRwyj/LPQ27Lm7IvrXAgF21IPcEXBwG4XMZ8sC2
	uXkqgOuHKIyQEr2wPkXrua4ztaYHYeZM8dZ3gqU5g8JWdEbgYs6R4zyqazFhSdTQvZSmFnC6uAP
	fuue2zFwc6cZEf5R/UrZ7Wy+x4XADCh7UfMwtz2G4UILmsVDr2nkP6x9NlXfxhOAjv91bNLUa7c
	jIL2AvqveXfRPvvYw2Xe20v1dE2igOsLYzleuVeV/8fs+rbMJM0qwNWgTeHALv/GBQZPgUVznta
	ekCR42qufZS2wnMzKw/zXSTawe2+Q1UuHr+Q9nfcolejSolBgXnYmIwHIJXu69hTeLCHOanQcxk
	uWlMPGrBFgSaJCMQ5xEOZJGEHBJlMjByHBG8C
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--
