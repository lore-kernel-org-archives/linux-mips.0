Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542312;
	b=4O2PoRL166pM/2pUqwirgpFS1I2lgnOIuLgG6urQJ5TGFiKmqdSDp5TPv1HTBpDVDEEL
	 iMPbaaZCjzy50uyOgt2HBA9pG3cvW18jjlVbVHY8lRT1SuY8FdE2hRBinaKORBpyjJPB9
	 45dQ6HZr4lOE7ik+FQJmg+xAld0LGNqhzy6NOnDIs38NTDY4MYp+vKf+UfPNiq0Ly4x3L
	 n55uIYdUrnIR0/kdSkL9loqNo7RvOiyc3taCGPyNe6y3uaeuoc0StAJ8lNnkZo51FG4kC
	 3a+j7W4PmOwa03mglukzeqK9K36JtUR+Erts1Cs++eeuCcAmcqtyrNIpkk+uo03RFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xdziuazeO3241JLoP4YhGJx/eEb07bEmeTzzy/6A9Kk=;
	b=I2FvDB4AvxpS9Mi07yBCPx6MR/mlZdBtKC8oerraPIcmSKXzJoEIETMVW2WwPwCmOhPg
	 GP+4KnyIfZrlkZvTAY5OxKn2VBvH+A4gy+on8wQZS8xc8Rz7BoKmPPU9M8AHOKLZjn7US
	 7k7RGthhAURwpzAdBEATEtUE93dbqpZNX4XFAC+txHHF9Y2uO+q5AFLzfIhXVWOmIwOqM
	 2u8VI5K+nz5g0WtcEDVtCTs5Zmm2gjWy8eEs4DqdyAwmcGA3ycs/7DGCxOxe5cRM4axet
	 kGxoDTq6n1yyIjGztDPSz0dziwKdNn63Y7W/hKAGQ2lNsPPpn10MESK8SVDF3Q0HLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w8zW9Sh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7DB606A31F;
	Tue, 29 Dec 2026 11:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w8zW9Sh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC6D1F000DA;
	Tue, 29 Dec 2026 11:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798542311;
	bh=xdziuazeO3241JLoP4YhGJx/eEb07bEmeTzzy/6A9Kk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=w8zW9Sh1AoPQ3nZAWQEvbU6hR7myn326RRFqdmROxBp5/Y55+ECWj9dxrCheGQ+mC
	 /g0c8cv2viR+RDaKLWFNAjVzzBaTnApO4lo+S7QkDCkuuIrJ7tEL1tebQr5O2G1BKq
	 Zbl3PKJCqxNbbZMcc+jhFllMoOTlQz0DDo7QvZcA=
Date: Tue, 29 Dec 2026 12:05:44 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-staging@lists.linux.dev, linux-mips@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: Re: [PATCH] staging: octeon: Support in-band status on SGMII ports
Message-ID: <2026122932-paying-gong-9cad@gregkh>
References: <20261223134936.8473-1-kaloz@kernel.org>
 <2026122345-bodacious-froth-5e36@gregkh>
 <73060682-dca3-4ee7-951b-22cdf35a8a5d@app.fastmail.com>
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
In-Reply-To: <73060682-dca3-4ee7-951b-22cdf35a8a5d@app.fastmail.com>

On Tue, Dec 29, 2026 at 03:52:07PM +0500, Imre Kaloz wrote:
> On Wed, Dec 23, 2026, at 18:57, Greg Kroah-Hartman wrote:
> > On Wed, Dec 23, 2026 at 02:49:36PM +0100, Imre Kaloz wrote:
> >> An SGMII port with no PHY in the device tree, such as an SFP cage
> >> holding a copper module, can only learn its link from the SGMII
> >> autonegotiation in the PCS. With managed = "in-band-status" such a
> >> port got a fixed PHY that never reports link.
> >> 
> >> Power the PCS up at open and take link, speed and duplex from the
> >> link partner's SGMII word in the periodic link poll instead.
> >
> > Please don't add new feature support for this when it's in staging.
> > Work to get it out of staging instead.
> 
> Fair enough, please drop this one.
> 
> > What is left to do?  Does it work properly for you?  if so, want to move
> > it and take ownership of it?
> 
> It works fine on the boards I have here, from CN3005 to CN6880. And yes,
> I'll take ownership. I've asked Thomas (Cc'd), and he's fine with it.
> 
> The TODO still lists a general cleanup and untangling it from the code
> in arch/mips/cavium-octeon, and that's most of the work. Thomas has a
> branch that removes a good part of the unused code already, so I'll
> start with that and send it together with a MAINTAINERS entry. How it
> leaves staging in the end, by moving it or by a new driver that replaces
> it, I'd like to settle with the netdev people once that's done.
> 
> Until then, would you still take the two small patches I sent the same
> day? They aren't new features. One skips ports that are disabled in the
> device tree, the other sets the port's node on the net_device, without
> which a DSA switch behind the port never probes:
> 
> https://lore.kernel.org/r/20261223134155.26752-1-kaloz@kernel.org

Yes, I'll queue those up after -rc1 is out.

thanks,

greg k-h
