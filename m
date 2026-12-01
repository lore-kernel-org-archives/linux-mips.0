Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138530;
	b=SxRWhKbWLMSRCHAwfi4k4aOWJx64si5uaTojSQmqCaRpX9a9b7L66LMtkKHflyJAsGZt
	 VOMmp+w0Hh+k+dmeiqIzycgLlLOFG7hKUY0wYtZezpYSoxD4FGKz4iA0CoNPcqwr9XTYH
	 L1YbW8P9+UVp6WryaCC/JO/BDfQvi9dbkUKe0ikX1YH4l9gkugtbKCaY7J8v9oLUrpW4/
	 3HaIKCCwNU1oP3ambABiDu9uWRJP+9ydpO2me/VNzwPoxOmJtm3ukSthEwC+cglNPpWd8
	 Ih+gIx5qHktBH0DawMy8da0WVSBOQMkjfbdSWS2Gs/HwPP/5rz7Twp0MQdX2GLrlEEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138530;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=Ukj3uQ4YYgZpkBsrHCV1Y1x61Rr1Ay5Gc6347MucVME=;
	b=F91o8abeIPXAn2U37H5A2ca56i6b4pXHDp1YCHiAH624xYdpvJ2nh8CFgh8m0Okc/94U
	 Mh9iUD4goVA4JspqJE135Dwt9zno9weF401fO9fKEqbfN2+7anQHParLr1DBLax7YW33l
	 BGzkexsle4PeaM0wFCzTRvPvCfbXZfyhfDyS4VbikpufYti2SyKENVFtni+Wooq40Qajj
	 Y2YQEYpt/ygW2h1LgbKfztxgfOWp1E6a8picAGhZwgpFgxklALfGQJPXgTpQj38OyItmR
	 b2jyLilLX0osE9K3KZoeTc6X4PDShKHRxJ/0wvUCk1iBcEamtjWoweQ9x3Mn0Bmezpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GE96qB3g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0DE606A325;
	Tue,  1 Dec 2026 15:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GE96qB3g
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2B8FD200033;
	Tue, 01 Dec 2026 16:22:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ukj3uQ4YYgZpkBsrHCV1Y1x61Rr1Ay5Gc6347MucVME=;
	b=GE96qB3gmRDkHdIBaYe3W+Ovq/9jYebGR0SEEt79XM1IZlTK2TN+BibRw0bsSFW6mv1mok
	W7pcfNHAIsrOBE+QEwMKXzV2dwyLS+r5LAKjpHF/UwFNK+z9gQBsP9vhttzmfpM0IgiBki
	O8PYBB/ISsy/qVQLMmPYFg25nIQzWEOeMO41c6tzOC7pv/hq2ihMtKWSbXoZyePLLgCGFZ
	7Nw+64eyvOs2su8Wz+7RTkYsc7kv+H/coXl9YsTiFn1pRjhLK7fpQCJIWimasBVoIz37Y9
	ru9WuWSKWRAvC/cEZahApAqFFdxnZvQ0qK8U/38Zx1bxzIX3zB2yWL4k7ZMDnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796138523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ukj3uQ4YYgZpkBsrHCV1Y1x61Rr1Ay5Gc6347MucVME=;
	b=Nm3bY9jsIuzJrbuCF/1PEoFL/JHrHbfhXtulWTilo7hyZnF4p16H4QkoykFhPM7Tx8mqMx
	wr6AsSqdj4L5PyU8uTtmq76cqJCQ+2W5aiTENyTM5aKbpKayRrnXC38CsnsndrfbEgqCZn
	ENmxBDpovOBC32D48PHXuHDDecpHBHkTmuPMtAE7ng7gPcBCeVNRqH1g81O+tLkZJTuNEf
	iPkRaI1hwlU69svHlxbm0XZ60/QwgqeNvu/oFjL5tfpPaVfBBf2KlQGSK4dUDGmz6IVCbk
	KwIGRyI3+wd8lxGW9mtp+cu0CKXm7h4pqes60HzRRhZRud2pi/wMI/8tMlYXGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796138523; a=rsa-sha256;
	cv=none;
	b=JQDD9PhEFs18fSPk4YxqjVi1oXB2XDjkwM1Lquu+lS6BWG75e3QBGRo7PLHPndqHzS7cvt
	Nqz0PQhi22aiZGdwe5aacWcY4VI9K/XhKJ8f21tYwMb8U+NKNAccCMV1sTC95ntnWjHHDb
	wi1m8R6zrl0ScaVvxRZAEFr5IivIXRko4EahvJ+cF+/NTJhF9iH2pXV+OG1bKumgoRfnVo
	+/STcM3XtMNb/lXbylEUyF/eq4P0p1fQN5NezlGYYj/55BzuB5n/uou4NzcVv3zU5Ftqbp
	EtDyv5pfwYjLk3bmbUtwJv8HXP0n7KcTSzvapXq2+qVP+maJklsfaqDpyh6cFA==
Message-ID: <1edc1d929eef012db0ef006b693a027fcf3883fc.camel@pengutronix.de>
Subject: Re: [PATCH v2] reset: Remove ARCH_HAS_RESET_CONTROLLER Kconfig
 symbol
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Andrew Davis <afd@ti.com>, Russell King <linux@armlinux.org.uk>, Catalin
 Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark
 Rutland	 <mark.rutland@arm.com>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>,  Paul Walmsley	 <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou	 <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, Arnd Bergmann	 <arnd@arndb.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 16:22:03 +0100
In-Reply-To: <20261120174751.49247-1-afd@ti.com>
References: <20261120174751.49247-1-afd@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fr, 2026-11-20 at 11:47 -0600, Andrew Davis wrote:
> Many ARCH_HAS_* symbols change some behavior based on what an ARCH
> supports, but ARCH_HAS_RESET_CONTROLLER is used only to set a default
> for RESET_CONTROLLER. Those ARCH symbols that select this can skip the
> middleman and directly select RESET_CONTROLLER, and many already do.
>=20
> Replace all selection of this symbol with a direct selection of
> RESET_CONTROLLER when it is not already in the selection list.

This part is what makes the "minimal builds without reset support"
(mentioned further below) impossible on those ARCHes. I'm not sure if
that is an issue for anyone or not.

> When
> RESET_CONTROLLER is also already selected we can simply remove the
> ARCH_HAS_RESET_CONTROLLER without changing existing behavior.

Ack.

> Some ARCHs "select" this symbol when they actually "depend on" the
> RESET_CONTROLLER framework to build, in those cases the indirect select
> could lead to broken randconfig builds.

How so?

RESET_CONTROLLER is boolean and has no dependencies, so selecting it
instead of depending on it should not make any difference.

> In cases when it is not needed
> for building the ARCH code, these selections can be removed to allow for
> minimal builds without reset support.

"... again."


regards
Philipp
