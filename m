Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414343;
	b=faMVh7IJu6ZfdnD3qHBgVjn6B80/Rv2VICBFKeGOWTsBjrwIeaUWutnOn/vcSuXmQ24b
	 jJjv0IXPJoElVPkyJcMWZTG35bRC+pcSYcw7CvveZe7LsRtUjD6FqVcCsL62n00L5RUrU
	 AyTbXpSHhAmj0ORBau0ssceuBBWxiERhY/8xr2h4JYBe0uaxHs1pr2zJ4trbUCGN33+sm
	 PaA4/U+Rvw/mmbK0azc5BxWA08PWltVN+iUIB9sIyw5P+CzKCi7dyiK0zEgZs4C5UwU+0
	 vYPnvFvH+/sLO9LbWgudvddbZGpug/CkzhjkDHaB88r29QbH7rtSO5R877ZAWIEBM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414343;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=EaFNxWjaIGZnCrGtnTn6W/y66yb9u64mz2wZz/SMgppoylwl2RBanylcsfnTpw0c7v4J
	 9Pt36/MEDjUcJq3ON2K4ewBtqlAXfX7XvgFoTC+TQ3CyYRfLSvVq1bbXvba3L12ySPZ2D
	 IIXc89NlCVbihNPs4/zJaELDaOemWzrO7NpepMhR2sWiDzfGRIu6Ar1kDcFiV6MobXQoH
	 hyY2mKTQwv80c9xf6ImB0KAp+lNwxTuVXPzCZluSQNcWktbfqEGL/+ptMfxJLny74B+Kg
	 q65vvaeEPpPwI6nj1ISa7Rbne1zCgufkDN4yR2oM10krLOZPzVhKbAFYNRl6Xs4uSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mMIOTPv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C3npRWy7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D9F606A320;
	Wed, 16 Dec 2026 09:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D9F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mMIOTPv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C3npRWy7
Date: Wed, 16 Dec 2026 10:45:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797414341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=1mMIOTPvLK0DIkohz714r4xBWq5RYkYBiQKA3S26E5tvZ8CIP30aAV1AQXH8UROqlwnefq
	4lt0cDxEf6esZWNLcxkDs+zXAHsqbKMCkXzATkOEEeEXnlp+rfQKLFpHeg8s+lsGE9nOTp
	wIMd2lQfIloczK2C3DbxZWSaDzbQnGmOay65RdrTy0gRzcpAgsqxgiO5n79Hqz2GFkGrMy
	q2PkeXeNeoOkTH/J0CCoPQz8ursEBFZluUejt83sHf9U6SFFAjKfUzIXBWpinq6AHuMWC9
	kPyL+eTt9MusS0laFivt3nCr5EWABOY8I/c1xh83qWVveHD4od86fjBHDRk3Kg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797414341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=C3npRWy7WaBGJmpBv46lrTjZWDnCNV+Qk54fE7WlySrZ9NO4zPC9YRnSX0fZKvyeTNvfjO
	h5C7QldUcgP8gkBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>, Marc Zyngier <maz@kernel.org>,
	linux-mips@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v4] irqchip/ingenic-tcu: Use direct MMIO access in IRQ
 path
Message-ID: <20261216094539.ZoyjZoOC@linutronix.de>
References: <8733s5hyeh.ffs@fw13>
 <20261211020457.496198-1-shanshanzhang711@gmail.com>
 <877bhfhiq4.ffs@fw13>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <877bhfhiq4.ffs@fw13>

On 2026-12-11 17:42:27 [+0100], Thomas Gleixner wrote:
> On Fri, Dec 11 2026 at 10:04, ShanShanZhang wrote:
> > Changes in v4:
> > - Use the generic irq_gc_mask_disable_reg() callback.
> > - Drop the now-unused select MFD_SYSCON.
> > - Update Documentation/arch/mips/ingenic-tcu.rst.
> > - Correct the commit message hardirq and shared-regmap description.
>=20
> First of all. This does not apply to the irq/drivers branch of the tip tr=
ee.
>=20
> > - Reorder the new base declaration per tip-tree rules.
>=20
> Secondly I fail to see how this is according to the tip tree rules:
>=20
> >  static int __init ingenic_tcu_irq_init(struct device_node *np,
> >  				       struct device_node *parent)
> >  {
> > +	void __iomem *base;
> >  	struct irq_chip_generic *gc;
> >  	struct irq_chip_type *ct;
> >  	struct ingenic_tcu *tcu;
> > -	struct regmap *map;
> >  	unsigned int i;
> >  	int ret, irqs;

Reverse Xmas tree. Are you going ShanShanZhang? I haven't looked through
the other comments if there is anything else=E2=80=A6

Sebastian
