Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998351;
	b=L6G70k8gD3rO15b654S+0mLQoBxd813pcAWqfpXJrClpt8CXItl8b+cbzqeDREjtKg72
	 8GPfigz6llBksnDJd+AC8sN/eHrNHCsWcJWhM8eLj6bXvMeESmz+JNXLnc3fCUnea0O2X
	 SBL3HXE1dYdCz7hakCEQOmEpQXzQ1VxCAH7vnD2XrehZX1Rw2YVg5MFyyHHsPyy/F+fiP
	 Myl/BpszPY4+u+nh1eIkdPWvod8DTbzEsGkzVSGikhmaoZL9SuC5/SvEJyA17nuJBm2CW
	 xOsGKVyqmJqpCzluAQfZWmOnJvktwstHfZ2cLIXhCv6+6mM9KtwV3Do3mC3IsJADQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998351;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	b=0N90/k2uQW6Ych+Jv3noyrNUtoJqOXODt8/q2c4auznDwMCuWlX+1Q23Xm0bYTrXvT76
	 WQE46FhFWAC/l1qsPANajBJ+PbD+2QjnvZ+DJnRod3fqMwb6mP2S3I8OpJYAYfdp0p/p2
	 q5REFxrHXmU08vdksoqIIPy8i9633LoPcC9bhqSfJL3uChfhIe2kBudaN0RDpTB4r3yN9
	 DIGYZkKzzNrYHqQQpnyNMCpaQnKE/OI2VKgdrnmjNDfHvQxoxL8Jw3HAEVYez1b+TROH5
	 vy8e8xBxtGkbcNFxmaCT0ukCQ4ZH6tyiNRJKuLTDKLr50zJNhyeQO5Qyu4DgcfzyJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B88D606A325
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQASPm7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ADE61F00924
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 00:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998351;
	bh=JEXrh9i9wspnESxWO7FBtapSviXWA3K0n1kTgB7m7uI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IQASPm7UkJhgY+CRmsEUBiNsMH6ugvTFYOLT8uX2U1kQljjMbxpzQzVOX9DPBVR79
	 MK0OFyXYC6Bs4Q1cTbB/AQGwdCobiJQpTFYlyO2mIzV7aZUxSjOtZawWLcwyEd5xBk
	 LFeawWPeHEaihxGbYDoFrseb8cCLkv2yYP+eFKexehHw9kKvqheIvVjzYlFnaOQGtR
	 zH9rFsE9AujuzzS2pK7Xy/P+NdSQ5hm4axjLUxFI3ygqPLGY+CLDYUj75uDsWHuXBd
	 p4x7ncMuFkl+NYrfu1SkiI3Zbh5riyWY8xkEhrsbp3DS39J+/qn01siB76RiorjmuE
	 KCZ/++J5KPjvA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5bfa65c8617so2194239e87.0
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 16:25:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7wNIxRI8c+tyz5U08+2rCKISqPW6URnuERFDEHLv9bAx1STLh9oPYIg9jVFkgMgF46Hi/LBfwGN+d@vger.kernel.org
X-Gm-Message-State: APuU4Z/ivEtDod94gCktzjeiQi4VdeBAkVT9no8dxgred0oZ1hg0X/Jx
	w963RQXwE91P+PHtiWw65pk4wUxAY01zilyTE5C2woQd6X6rL9+iLbHKC2szObNiLQBKCq4j1ZM
	C8Lk1NaHRaotec5Z5bVoTdIysmkBzakw=
X-Received: by 2002:ac2:4f0e:0:b0:5c3:282d:4ee9 with SMTP id
 2adb3069b0e04-5c3282d4f55mr5429579e87.48.1795998349836; Sun, 29 Nov 2026
 16:25:49 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
In-Reply-To: <20261114-irqchip-cleanup-api-v1-1-4a9d598b0bdb@nxp.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
X-Gm-Features: Aa3M54ozV4kMo1J7VtYrlzDggA1CUr1VdoqjrnoVzCJUDm0WakBPQGzWS0HfFNw
Message-ID: <CAD++jLmT-D8gbeJM+w+s6=MYuYnHN1pF7t0Osbwn4nxM_Y1CBQ@mail.gmail.com>
Subject: Re: [PATCH] irqchip: Convert chained handlers to guard_chained_irq()
To: Peng Fan <peng.fan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Tan Siewert <tan.siewert@9elements.com>, Eddie James <eajames@linux.ibm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Caleb James DeLisle <cjd@cjdns.fr>, 
	Marc Zyngier <maz@kernel.org>, Miodrag Dinic <miodrag.dinic@mips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Herve Codina <herve.codina@bootlin.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, Anup Patel <anup@brainfault.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, 
	Qin Jian <qinjian@cqplus1.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Nishanth Menon <nm@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Michal Simek <michal.simek@amd.com>, Anirudha Sarangi <anirudha.sarangi@amd.com>, 
	Tushar Nimkar <tushar.nimkar@amd.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, 
	linux-aspeed@lists.ozlabs.org, linux-rpi-kernel@lists.infradead.org, 
	linux-mips@vger.kernel.org, imx@lists.linux.dev, loongarch@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, git@amd.com, linux-arm-msm@vger.kernel.org, 
	Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 4:06=E2=80=AFPM Peng Fan <peng.fan@linux.dev> wrote=
:

> From: Peng Fan <peng.fan@nxp.com>
>
> Use the scope-based guard_chained_irq() helper in all chained handlers
> under drivers/irqchip/ so that chained_irq_exit() is always invoked when
> the handler returns. Handlers that duplicated the exit call on an error
> path or jumped to a common exit label simply return now and rely on the
> guard.
>
> No functional changes.
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Nice.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
