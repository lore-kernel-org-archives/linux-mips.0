Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953355;
	b=qIob3fgb1twaHP0o1+x4ud8byk/GzkJs7rlCF7UzhTgp8y7H07XCpaRCsGhAXCCKmvys
	 1JxZFg9OtxXSmRc+vrF3flcxmAl1woDDV+Kr04BgcbSJgGG5na5nGk0FH7Zz/CGshxGbU
	 T4tEfgiONE6Waoa2k7TI1JKqsDwmcpFuoJqVVAvCF/JPI5koDPvXuWK8nZD7I6b98Q31Z
	 Bz8ystmnkeKvpLHSKZoo97E6+ZTtLowb+ZkzazYD4xc2TVH2mSXyDG/T+OZDrz5mDPMmU
	 uZc3Z2zrdTaxYTDKLvZQ4r0EHEs/IpREQGjwGAswnABIRrv+5NipN/XfvelHeTeddgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TazaEYZAscrv2OuDC5nHCvB6CKpbu5GBwIRklbxt8k4=;
	b=OFiabXS/wXJj31SsFRLb62p2VO09bFH3FSgmdBeiEIrvsL7iNVSGYlQJUbZSbxB3SdIr
	 dzVEpf8vuasy4nGQYlQRi2hgHl7xKIUv7SxYCTAoDXxiwEhwU632CgnQ0RZk1gEe82ptw
	 XoTaQ3vuMCxQ7KCtm0K4I4yekdzJ3N57yJwVNhRz5ilo8XE/YgCEKS/0uFT9YtEMl9CvA
	 OpaW5rX9Kbj53WMGvluWItMrbEAmA2YlIaWCZTydlOTAxEi1jZNkJbQyM9TC3KlJsx9pL
	 gKL5c7sev8t8X/djJtReCxxMYjX1EJ474p3u/YSRMTBsLsfZEFUbdaFCxgR7Lzg1ARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcgHL+31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C607C606A31A;
	Fri, 11 Dec 2026 01:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcgHL+31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1851F00A15;
	Fri, 11 Dec 2026 01:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953355;
	bh=TazaEYZAscrv2OuDC5nHCvB6CKpbu5GBwIRklbxt8k4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VcgHL+31F0IfSTsk3Z62Sl4XmvtWvB1stJmE3yuMoIQz25q1apb5v6cgnZgt6ROcm
	 HLnum5+4VZGcwVvc2xmOOXzaslRQWf1V3PaFOeMux2TAEsM6XEJUc4DZpIv/NJxmoW
	 C4gj9QPyTcNtoUsRcJLZi2yCGe/sio99OjDaNeNNu+cH163klBS/FHwy/ydJ73Yc6j
	 m/AtqXMwZFRzeYPMo7gf6Cwzq38Rd6BgMjfCO2wfmkSSfSp4Ujcjc+vwn3HPWu6bJe
	 DIisJDNDVgmjnlCkFfXdL/Ia9RO9NK4sELUYBCOk3EESnmI/qmC3gBBnQ02bFZgXzr
	 81mOesEVTdkuQ==
Date: Thu, 10 Dec 2026 19:42:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-clk@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Antony Pavlov <antonynpavlov@gmail.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alban Bedel <albeu@free.fr>, linux-mips@vger.kernel.org
Subject: Re: [PATCH v6 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe
 PLL clocks
Message-ID: <179695335260.110748.12862380335055203245.robh@kernel.org>
References: <20261208232309.156415-1-rosenp@gmail.com>
 <20261208232309.156415-6-rosenp@gmail.com>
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
In-Reply-To: <20261208232309.156415-6-rosenp@gmail.com>


On Tue, 08 Dec 2026 15:23:07 -0800, Rosen Penev wrote:
> Add IDs for two more clocks:
> 
> The second, high speed UART of AR934x, which is compatible with the
> qca,ar9330-uart one, can run from a 100 MHz clock instead of the
> reference clock.
> 
> AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
> PCIe host controller nodes need to reference.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  include/dt-bindings/clock/ath79-clk.h | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

