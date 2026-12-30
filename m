Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620171;
	b=cN/rglj3OJ/Nv5mRtVkmSzTE2IwpNy7kIR633DncJW3g34fZV0Gx380t489UBplA+6i/
	 wMYMjFkwydtqnl8L16iXiaFA9CWi5cUC9nCy0cgSIpGJqyic8vn2axdUpxLpT9EBsoWa1
	 NOD1VyWlyFrc7W8kCMt3jdbQihd7JzPWvtplO1pIpdE/5/ZsEW49zIxBpSEFNDz1FLGXn
	 11oWGAIieu141u5zGNiK9tKF2DMPNeQNq0BmoEMJj1oHHT+oRsLbt75UCCuMLu2GMBx3z
	 7TesTtXkpn+jin+H4LuA0Y0m0fANNzSPNpkFSqmp+392ogJT/coBUoW8qo5dcZzoElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7QPde1f+6u80QokKqpPN9rRMpdRgwoe+18XTrbHeRnc=;
	b=uyJtZIZn7Ka2Zzo6qFoT65+O0zZsaKvsN+AqM0DqfCkjINoEBE53kYYJxAjdY2ru8kJW
	 HDUvcYx02OXcSyjXLomcE97R9QgZsZhCERspwMui3msJydhx0OH1UeKbMZGKGToqaOcDr
	 fdF5Gn2z3e1pvjJ3srvmIZaydPclcxvRs/v7iv3ptYAynYYSLJHAFEFB6nr0bL7SYsc9Z
	 jYL011wgUw7yJy0fRCVyCTKelRaN9D4YhpOpidHgO3McrvsCYA4S1AUzTuMVZK8kuURdi
	 3QUui9z4mSAAdHCIkxN0sKZcyD15OYi5ZfR34GgYij6mdX+tkIXOVuk77VgchvL9ZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+Epd8Hq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A56606A682;
	Wed, 30 Dec 2026 08:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+Epd8Hq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A33E1F000DA;
	Wed, 30 Dec 2026 08:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620170;
	bh=7QPde1f+6u80QokKqpPN9rRMpdRgwoe+18XTrbHeRnc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m+Epd8HqIaNcLF1qzEWMPDXkcu5dqr8fqiFafDxYar6C5Eq0U5eKHypWsWny6OHgF
	 Qc91CfDoshonwROnqr4/RynX1zMgq3KAYaHICUlImm06UqTvN5M2w7d6uwZ6dJYorL
	 aC+3HpgUO4MF+UDjr20lIvnJ2aIzv/txAu4Kzt9dpLVaFjFQVNXwqO1r2pjin9TQhJ
	 ZQrINgQzFdVdznJZJ4QUT7RsVZQv0zG0k1vkMtkGCK+TbWzyVpkhEAbsq7VOAC/uQn
	 J794j/QwmFGNhBE6vM/UHQ9S2QEMXoTv0+KFQCUUIM7vgwVhHjhCe2GDiEZIHlgoVZ
	 eZLD+GKU6tlEQ==
Date: Wed, 30 Dec 2026 09:42:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 1/2] dt-bindings: clock: fix indentation of constants
 for ingenic,jz4780-cgu
Message-ID: <20261230-hog-of-imminent-camouflage-1790fa@quoll>
References: <cover.1798553152.git.hns@goldelico.com>
 <daa62f1765709db5826339c5a4fc431192235aad.1798553152.git.hns@goldelico.com>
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
In-Reply-To: <daa62f1765709db5826339c5a4fc431192235aad.1798553152.git.hns@goldelico.com>

On Tue, Dec 29, 2026 at 03:05:52PM +0100, H. Nikolaus Schaller wrote:
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock/ingenic,jz4780-cgu.h
> 
> and
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/include/dt-bindings/clock/ingenic,jz4780-cgu.h?h=v7.4-rc4

Please drop external references. Just explain briefly - one sentence, 10
words - what is being fixed here. Trivial change like this should not
have 15 lines of text.

Best regards,
Krzysztof

