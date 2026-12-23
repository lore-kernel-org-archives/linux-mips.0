Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034203;
	b=orNbtYZPi/ZQtXphidYwg4U51yfFN35N1ajX6shQIIVjI1Gbs1xIqqRMGmS+vsT2ZaXw
	 EFZ7s/+Zn+FuX1Cps4Rt+68slyI85/YYwgEbIbdkHUtt7GE/AOkKMAwPmHthTkgxn+/vK
	 V334KPt0wAWZ2ap720rqsjzvJAIGY/L+JtuUSZ/2pp47GlUi4ZqwraTx4FSoYkjgOOG0L
	 ZfBjZeJ9rOODyEC0rYCUIytcrFpK5WLpSF/gMswNmNlFD9Jb6/r0IDsk89s6DMNWRE6ia
	 dO2/HLFgcD7wIWOhWz3UbhJxEyRxX6Fn5fTXGPFP7S58+JhueOYJrJ/crToGFyDZRNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034203;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oSwPa0l0cS+tPzbN5e/E4sfjZETg0HTBQUdQ1K3tNa0=;
	b=cOJjM++UWPN9YqfMlIwzLe/arwId+SC1r1PTDX2VdLUjZ7+f+4G5o6cOlpPmSS5z7xZp
	 KIMHYst7SrmZeOPNvh18d32Nozk9LFFL0bMs4N6d1NcIcjkfYkTdZ4akaEFRthcYZrSiP
	 ew++ofzg9LzZHEagGjjQTE7aBJwveGXIIdo7i9a/M7fRb+HQaXoohkgNIQlNVY7VMDtsh
	 qYQeEok8+O1w0MCo8wjLlDNDlOOBallQEU854BaAVinxAJSTPYkuWuQhrXIMGBKa2N5QC
	 0aqcMMzK11/xvqqJ0wcvm8zMv55hpeMbkhbe7C6RiuFSsuA3/cAZMaNpmvT8p/aTX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7L73c6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAAB606A31A;
	Wed, 23 Dec 2026 13:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R7L73c6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A841F000D9;
	Wed, 23 Dec 2026 13:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798034202;
	bh=oSwPa0l0cS+tPzbN5e/E4sfjZETg0HTBQUdQ1K3tNa0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R7L73c6yzZ4d/0WS9JKTxadbW+Nc2uyiLSHl8yu0/BtS0MHe5JTrXEj807Mw/xCYF
	 4TioHb6atFkav03015M9VGuayiRBaBxI7HKZjl2bkHn/a8dUBpRuW+0Clld2EpV5mq
	 BlTEouvNLIiwSg2EEJgw4JLadoLUZHVfmkTrHJTY=
Date: Wed, 23 Dec 2026 14:57:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-staging@lists.linux.dev, linux-mips@vger.kernel.org
Subject: Re: [PATCH] staging: octeon: Support in-band status on SGMII ports
Message-ID: <2026122345-bodacious-froth-5e36@gregkh>
References: <20261223134936.8473-1-kaloz@kernel.org>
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
In-Reply-To: <20261223134936.8473-1-kaloz@kernel.org>

On Wed, Dec 23, 2026 at 02:49:36PM +0100, Imre Kaloz wrote:
> An SGMII port with no PHY in the device tree, such as an SFP cage
> holding a copper module, can only learn its link from the SGMII
> autonegotiation in the PCS. With managed = "in-band-status" such a
> port got a fixed PHY that never reports link.
> 
> Power the PCS up at open and take link, speed and duplex from the
> link partner's SGMII word in the periodic link poll instead.

Please don't add new feature support for this when it's in staging.
Work to get it out of staging instead.

What is left to do?  Does it work properly for you?  if so, want to move
it and take ownership of it?

thanks,

greg k-h
