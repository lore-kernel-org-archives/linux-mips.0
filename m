Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157709;
	b=EHAE4t0yaMQj4KccYdnn/RLjWMfYTWkAY1UrkDDlIboUUiRo340vwhqA7J+AWDu+3W9b
	 zPA2CZ/DKZWVfHLXGehtvaUoyzskQZJlsO/AF1uhAmFs4HOW6mMaEmPqbo/ru9ALKoQ6E
	 psILe/wkW+FgD/PQMmUniO3+1uIB18OIup/ji59A+xVg9bZR/EyCTJhrAorXXmK6DfHSP
	 8U9XPb5FkHLJMbk+ob1bL5gJyUmgioTNps9waUw0bdHQaQcJJsi1m1irhf8t+knjUeLDP
	 oJiY9gzZLOkFGkmjGFhwi/eoAkzGZsIPM1XhMyLBRv/SUC+c1L4JDc/4WvphReo+tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157709;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jZZTHkd4x4sl9AIWzmbA8VhQvPUKavXk8fezylxKeJI=;
	b=1NfYVaUlLaMq/Vz7bRtT+dvo91SUlXeHhwD7tyANs+cfya9bxHF6xr8TNqLrfN2X0vRM
	 GLaNiro4XFH1Z3aNYW58L6TCKt4mdtB/gexeHB0y3izDm6LFKdoQP/fxG4d7PQ2IGZORx
	 a4nekzK/wLzYd/ZGzuFiz5yt/KxTJtMQPYrzxL69cyYwbiDBPwf/LI3TS5rph+EEjX97x
	 10mtJl0PFchqLdoliBbrDmghzI3xwkxcC2eEAIZtvPDvqX1spPvgQ6PO+bF7HHuF8V2yr
	 2VakBBScLKLcHSa9ZOtq3tNfm8rGk0YGrTAEsXZ/kdqXdfFCVCFs4XKKI4CNyAvmm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj7Ioub0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF66606A31A
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 20:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zj7Ioub0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B8C1F0089A
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 20:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157708;
	bh=jZZTHkd4x4sl9AIWzmbA8VhQvPUKavXk8fezylxKeJI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Zj7Ioub0CCmOlptgBIIQZK2T7LlU19aUCkaSnMWoZylrs6AitE/K9g464UanuP80f
	 g4O90z/vhfQ3WZR7vr+T+hWrkTkO+9c6+gC2vrNU6/9yCLOu91p8X75IswUzUGjZ2h
	 G6Qz2Y2Tp3WgbLh0UJIM9YOFj9daaWTrzk1z3xTP1Upira6F11a0FgJcFaPAcs3dQF
	 kMURS+dDOL9gzHx6oN7n0c7SLQeGOq0fcwHCNgl2k3SYYrH9n664lqKhXp5jEG+Np9
	 qLpL8Ovzloavg+t2mRSuJiXN6GjOdNpdJ6kBC59gJKggDu3kMuHZcgQA6tdInKvm6a
	 Z3tJiiINfuIYA==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so106821201fa.1
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 12:41:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOhbfwHnLFc5N/C6yCxiMJgmhOiwQ5d+bGkPmjLAh7DaVScDXk432kBWftKC4d4mGvJ3Zj939odEgQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9I4PtqRolp3K1FJ7Cge+n8O5kKNGYdLd5HWnuF6Tf2ZRKkK99G
	oMheuCyBwuwUSvMpXgZ9y98U0BsRrT28obIuv4eKYF5fydtwXKn017zhIf6RK6NInh/Im5+rXuG
	Lhfmxb96hXpBwLr2SXVtRs//hHrIcPrs=
X-Received: by 2002:a05:6512:1301:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c1bc660898mr11769527e87.6.1796157707296; Tue, 01 Dec 2026
 12:41:47 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124143432.3234864-1-arnd@kernel.org>
In-Reply-To: <20261124143432.3234864-1-arnd@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:41:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLkcyYwxBdbhrp7qQMu+rBNsVYoXnu_O_8WBv9bC3bYHow@mail.gmail.com>
X-Gm-Features: Aa3M54pB9LfEcWNLKXQFbSOX54wsRjPnhz63gh-kMKhd1NYJcC0qt5-VnOiye2U
Message-ID: <CAD++jLkcyYwxBdbhrp7qQMu+rBNsVYoXnu_O_8WBv9bC3bYHow@mail.gmail.com>
Subject: Re: [PATCH] mips: txx9: drop linux/gpio.h inclusion
To: Arnd Bergmann <arnd@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	=?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
	linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 3:34=E2=80=AFPM Arnd Bergmann <arnd@kernel.org> wro=
te:

> From: Arnd Bergmann <arnd@arndb.de>
>
> This header is going away soon, so include the appropriate one instead.
> The legacy interface is no longer needed since the conversion to a
> lookup table, but the consumer interface is still used.
>
> Fixes: 0caeacb11691 ("MIPS: TXX9: rbtx4927: Use GPIO lookup table for SIO=
 DTR")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
