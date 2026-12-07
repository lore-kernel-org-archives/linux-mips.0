Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672931;
	b=wvzCZjv0rW9tppin+c1h5WpQPdqi7dfo+OCvhpI+88eFczU9+rBJavjZuS8EMX2Rv7T0
	 Rm+1b8Db1JsD3f+37zK9cI23rVljC55waO0x0wQoFAmek4z5mC0V52T/sFjfPAkQ1JkW9
	 SZXi5ApO0/sX4tQtCV2Zbr7grstnGV9hzJQ5LACs9+x0R1PIteZHiaAoCxgoFiSBf1uZY
	 z6j3HX0DDqAQ8BUsVm31q8ArEcyXTLutZHDmL/agGe/zsl8nb48M49kDe6q4ejJryEWXo
	 ZmivZ7nDBySL/IeDmsbEHxDcWYFXViv+Nh8TQz3jblwL+FGt+CoL/pnZOG3FmedA/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672931;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bzBE6LkW3BYEh6N6HuolPK4EdpUAKVyVOlEaoA7CMyE=;
	b=I5lUnVqpVmo4XZkNXI91n+wmwZdNdgyoCHCSuwa8IpKj4Syq3LQl0mP2I3Uz0F25aqvT
	 kgPj9tLJB+kCk/nuqFAoGzIE1IBncFw6BXTB0U1pCxFnZ4flInv+k+Q294azuZrUk59pB
	 oYcCUy3JM2WLbT24hkS/CdT/n0KoyQT5xqrGN0JsaHo9HcTMl8URyu5hhtoA018NvYUkP
	 NGcGCOHvNyJtMbZLCE5snKGE4SuoQKhucCahdgnI6/c8URHxeMJeLECDXfN8Fx8/7ZQYr
	 UMTGo1z2+u/uU2ZKBmjE2XPu37Si3/2eYPTgYZroz66M+ykQM+rJKh5bKNWOgHYA3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MelBzOWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C58606A31C;
	Mon,  7 Dec 2026 19:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MelBzOWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE021F0093B;
	Mon,  7 Dec 2026 19:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672930;
	bh=bzBE6LkW3BYEh6N6HuolPK4EdpUAKVyVOlEaoA7CMyE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MelBzOWgFbOEliQjrxg/d5LqDjiJW1GA9/3qUN2EzDUhpr69r2eESTG9gA7Gr+160
	 MxkHRICkHXtKq8s0HBVJRrF9LLj8yhRqx0naNW4XSt0VbXl/F9Q24axFiYPcjCTxxq
	 ceOC1gXIGfwk4MfLGP7TkLKh+ATKsZslLnwbTdOsfzcvqU45TeZV57Afan9Bqp8d4t
	 nwu6+T0eYc5BERRhJiDnEc9XUije/SD0dEK+CATO7FaKPIbKyth4/RXNg0IC+hAMbC
	 kM0K4efnhvSGz4f9hAR074/AafXsy6TIWYuBD7ShTxrwxBaF1v9Fxw+fNQvPHiRxFL
	 PmdsI4jEPi16A==
Date: Mon, 7 Dec 2026 13:48:48 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	devicetree@vger.kernel.org,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	linux-clk@vger.kernel.org, Stephen Boyd <sboyd@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-mips@vger.kernel.org,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 2/4] dt-bindings: clock: add Mobileye EyeQ6H I2C clock
 indexes
Message-ID: <179667292843.2959666.12943449092936427633.robh@kernel.org>
References: <20261127-b4-eyeq6h-i2c-v1-0-d3232984fe83@bootlin.com>
 <20261127-b4-eyeq6h-i2c-v1-2-d3232984fe83@bootlin.com>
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
In-Reply-To: <20261127-b4-eyeq6h-i2c-v1-2-d3232984fe83@bootlin.com>


On Fri, 27 Nov 2026 17:09:50 +0100, Gregory CLEMENT wrote:
> Add #defines for the EyeQ6H I2C clocks. The I2C controllers need
> these clocks.
> 
> Constant prefixes are:
>  - EQ6HC_WEST_I2C_SER: west I2C serial clock
>  - EQ6HC_EAST_PER_OCC: east peripheral clock
>  - EQ6HC_EAST_I2C_SER: east I2C serial clock
> 
> Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
> ---
>  include/dt-bindings/clock/mobileye,eyeq5-clk.h | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

