Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739344;
	b=g2fFgr/sFvijNv0qT+/kYsmYthNrwdB+GLkuypumX63ORcqKcW8S2vUWMGgL9cr61OtN
	 aL9jcyEFJ6MQfj7w55pB29Twfo20pTcBvK/cR1s5iZyvqoLsQEd+UxOHBu/6PmA5+wpGw
	 5ZTp48OCm7PH49rPgUbpu0yMN6cqgJ1aVfCvtA3UgzkRDgRnCmDQrpejFptIjPnZegpt0
	 YZObMLN+jAe8sBaSrOd56rtT27cffC2jdS3J8UALwNNAMX3wlW5zOeDIlT5ZEvdEbIncp
	 y4GjQ+vMroOuWFlNNa/dAKllf00breWGcjhJjQzP/g3QAKYhisv/bkgrb8DJaV4Rhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tNjGcH/nZSElRpeDp+bZhDc5C9kpufXIXa5XCRmR9tI=;
	b=AD61m0kNZ/E4XgAjslqN/sTQDCwfd5TNtbdosuWtDN8dZTiupv7tbe5Mq4K/71KhZH6f
	 KKFWnyqzd9cHCPtZyIj4BSrqTZvs+VVlM3qkG0TQyJx2kc7nkmB2QrNiTadydqSoGIXOm
	 2G8+ndQ1y6dv66dFP8VA+FwCauL1DwAhcPvG4AGpL+IJFXX26u3ksQzckX52J9XrBbWvR
	 lx5m2+Nd9+dKMNc4pRYeVMUIPIXxA76fpNJc5jPf7mMXExwOmzOMp0JSq7MgyKnJMQJyV
	 ieBQRYsH3SEMGQ2u7Qv6cyKCBUsnnC9NHorLvnl7nfBhqMs8YasbIMoIS8Oc6n5Je4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O08lFNoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196E3606A686;
	Thu, 31 Dec 2026 17:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O08lFNoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C4C1F000D1;
	Thu, 31 Dec 2026 17:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739344;
	bh=tNjGcH/nZSElRpeDp+bZhDc5C9kpufXIXa5XCRmR9tI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O08lFNoPWwvz2GBhfjWukzVE5SIw76QwUzRMyjuOVEEqBx0/mI7SSlJru5MEe6UpX
	 Yo9F6nVWwqfUFuqWJ2/SFwDk2f5NHt2a7ynFw8XVfkt3fmmTWIDKQCCN+98NK1sC8A
	 8GSPTK+egIyBzGzBWjrQPqGaUymgVPWvzg6geYilooJ0cC8d03b9SIAEfL18jBszEQ
	 G5fG/IyIqkgoJhV6hUxSreIkJJmagsgLK1A+rErTO2rj6bDJLyOo1DF88OzAyPyT+9
	 vCevuPWMhFb1LtXSr3wvmBmI00ofRBauYyVJfnNEmnwljinLyTKcEITXehpH0feNpu
	 htRhndE14+rQQ==
Date: Thu, 31 Dec 2026 11:48:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Florian Lohoff <f@zz.de>
Cc: linux-gpio@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: gpio: cavium,octeon-3860: add
 cavium,octeon-7890-gpio
Message-ID: <179873933882.546729.1295003716512692602.robh@kernel.org>
References: <20261231155618.2201289-1-f@zz.de>
 <20261231155618.2201289-2-f@zz.de>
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
In-Reply-To: <20261231155618.2201289-2-f@zz.de>


On Thu, 31 Dec 2026 16:56:15 +0100, Florian Lohoff wrote:
> CN73xx, CN78xx and CNF75xx boot firmware describes the GPIO controller
> as cavium,octeon-7890-gpio. The configuration registers are laid out
> differently than on cavium,octeon-3860-gpio, so it needs its own
> compatible string. The properties are the same.
> 
> Signed-off-by: Florian Lohoff <f@zz.de>
> ---
>  .../devicetree/bindings/gpio/cavium,octeon-3860-gpio.yaml     | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

