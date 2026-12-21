Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848986;
	b=Vnh0RK2jVhL2O362UFjmWqXEsD8Rs+V5zkXrJWcWuSCchv3yHEBj0QtniJxk72/UdoT3
	 czaVVXopqIHBx+Y1usAlDFtmRlOkBv7Swtp9n12lYV+LU+OfD4P63JarZypcShr0tC2Ki
	 FNrPjLx0s97MA05500fpqFcstpblbRKsCvjHsSvCOtQsqip8bXGy4y0wtDqF20BnpcLPz
	 8HO5iLm8ryum1QWX1Xyebjwl1PSeEyrc5m0G167g9vG7FQf1StYfvjpUJ4PdzViBvhk0C
	 VSdXRQoi5uCR+ulXQ/lmPnPYqd8Js0Sm3klBHiZfMa7yHwOyMDLvtmxz5d7vxD7SXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848986;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pZlFje/z7bK2P5FJQAg8GuJA2T2Vc0uw0evQSVt3+CU=;
	b=Wgo+tSP3JO88hHanipNiVWIqPA+EBdk+DBU9UYxp1RFYk+kGebamHs2ObyLIYRCschV+
	 eNZ8hfU8pFiCfCGoAkQWCsuXWgC1elmMsCVpF20Bv/2YvPHWnoRyjP6fX7qlvSGWcndWH
	 yoXoOVT5Tt3lA9V/cg1yWnfe3fcZpmW0jTJ+n1TWscFtOLyfbAZM3Klz9+axbL2RT/jZ9
	 KRpy9Zh6dLNWRc7Xy8gNrTlHlgrpmuVhaFbnbQDwaAYHkVpoPwvprdMXpv1t/Tw+TfZdR
	 PNIoi8Af5gGzqYlBV8SOI1FXvCvoF665cXkp9dwK91aXo2t2B2BxnNdH0kMXOpWBfEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlt1hsTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18DD606A68E;
	Mon, 21 Dec 2026 10:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlt1hsTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F074F1F000D9;
	Mon, 21 Dec 2026 10:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848986;
	bh=pZlFje/z7bK2P5FJQAg8GuJA2T2Vc0uw0evQSVt3+CU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nlt1hsTHEYcyL2izPOdpNCq0xH+zSEH6kDOlzPRMcUFcexMKzrMhbtIv11om2kNFY
	 fyvzsuJosHy4K3JNdE52xbvl7vqVAcAEFHY8Aa58ljZ3ByjZqNWePyGVwFMWZdYIIz
	 kCnjy+dzyZ8LTxamEp92gMv1S29YkvJZUgTVmcMeBdI0SLsA31ot5isJXYl+dMFhIE
	 rCsmi8SQ/sloTLXp0rLBLbCthgjqKtv1+tCxACu2qoS0ix4S+8Zxae8KPyvtIVZta4
	 UHY47DWbszoT8XO50PEPaq1QCCGyrQgh43wKTwSXhDUSVTPSzJNEAZq1vkWrYsufnp
	 /dgP1/vW4Idnw==
Date: Mon, 21 Dec 2026 11:29:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: fix indentation of constants for
 ingenic,jz4780-cgu
Message-ID: <20261221-simple-teal-capybara-4aa084@quoll>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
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
In-Reply-To: <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>

On Tue, Dec 08, 2026 at 04:56:18PM +0100, H. Nikolaus Schaller wrote:
> No functional change.

But what did you do here? Commit msg says "fix" but what did you fix?

Best regards,
Krzysztof

