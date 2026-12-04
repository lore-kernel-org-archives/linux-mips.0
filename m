Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648036;
	b=kyuRPtPKRt4+M94tvCQGHTODVkHEWt8IhGJa8vhruD+alsEYixdGS7gTiU2UN0mEIlAr
	 HLLQIRXq510d4zDNUqqyPqPaTRpQYJVpEv5r6fhkg/g/47gN1LuMa/jIXnalI2crh4hEa
	 GRLw9bM3aC3RtTdUbC09YGxGriCNSS1Quimn2qXPZekd8nlW3Ib2czKA/SUhO1EiIbyk6
	 0IiVlNQhMaiVHTPy3OYCkJTmGWZah52+ItH0V0SFZrQnwS7iYHlRMqco07ctUGzIIzNbK
	 8xJrtdKCDWCOs3COc+dUgdRxritfiZukLuO6cQbqUQI4Je90ETSn8m1u7JkbdHE9hfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648036;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NjfBiV6gZ5hKDFAvqIY0GntiGheU2Vi8RvZK49hVzaI=;
	b=cjYxkIazCeTr/QeA/IlsKXPPBmj/NS4ilYJbmulfXd/VnujIXSCFxdtppHgCJOZ5YsJ6
	 pvppMn8QFg8c6z2gnp6RaAJt6YSUUfQnUNJQSYYQl506fgM8CBM90QCdsSbbsXUCB16ns
	 KzQOQrBm3F/i/RAx1HbmuuBeHTOjyUqMdrWdycCst0v8T/OVmz7Xj+5jMkTqChreFjGl2
	 5Awbd/KXrWW53EJkn5emJ58tUcX7TDhgLCYYRofsPrpNIXexobuhts7fbAs8/VXl6qaXf
	 TrQ1oh6Nrb53sMtj04LUgMZOz/RQIZspb2gUIKyH9ggCcU6jvVlBt2RpX6JrcTN/X1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2EYmz23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234CA606A31D;
	Mon,  7 Dec 2026 12:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2EYmz23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A85A1F00A1A;
	Mon,  7 Dec 2026 12:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648035;
	bh=NjfBiV6gZ5hKDFAvqIY0GntiGheU2Vi8RvZK49hVzaI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=N2EYmz23ig7BcZLH2RTRTSi0cPGx9v9fZXPQKcCVjDuMIenf5KGNHObi51wRVEMbC
	 KMrQpP5q0dnu3ZAlmDhvFsJo5FKO4T/RIRuN8mrWPGI3brAHfygZNAnBBV6lcLNIwT
	 rLK3Jti8wp+9UCH/939xf98RX9X0l7RsgtG/7oVdO1pHyO8EyBWkKxE48vW82T9dGX
	 skLLlX8V+PHqPrYJ8OCZNdBszAwEDJhdD2tb1KtSOK9Mk2DkXbX9NpLcDCJf7f8V7J
	 BTcfU89/qcOK/HbaCc/odBwlG6iuUTODVsuBREFaYe0PCQ3Jj6En/uoc+k8p+O6Z2S
	 5roXGX2YQx++g==
From: Mark Brown <broonie@kernel.org>
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 "H. Nikolaus Schaller" <hns@goldelico.com>, linux-sound@vger.kernel.org, 
 linux-mips@vger.kernel.org
In-Reply-To: <20261204144528.84715-1-olivier@mgcrea.io>
References: <20261204144528.84715-1-olivier@mgcrea.io>
Subject: Re: [PATCH] ASoC: jz4740-i2s: Explain the X1600 capture divider
 field
Message-Id: <179640223569.164407.8970499792096514532.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:37:15 +0000
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=NqlR4r7syTS+IInujnuBbYlyVLNbMXdrGpRDccCL2nQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1iT0zru6oS9jxyam3em7Jz9c98LA5k5/q/S50N0Jl
 8TO2WYwdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiB/cz/LNJnGl0anGiMfv9
 eL+lnjJNRseYyySrerR9Pns5rJLQT2Nk+Mxi2Cag+KPnwg4ridwrl8zVXSUsJriVvpOZLP17r2o
 1HwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 15:45:28 +0100, Olivier Louvignes wrote:
> ASoC: jz4740-i2s: Explain the X1600 capture divider field

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: jz4740-i2s: Explain the X1600 capture divider field
      https://git.kernel.org/broonie/sound/c/bb6bba659310

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

