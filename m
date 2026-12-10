Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796868720;
	b=Y4wAVhrMicY1jzqrgbXiDY35SqeY0rJb9nCP1ztzNUb8eoEami5VHlAu/4bkLQgVKiK/
	 wdAh2T0GZOia5DICdns2y3KuhXD3dlCLq56VieTBTNOwZYIh+deDudQMgpNtDAVLAlpjB
	 mXRB244I82JuG35Be9acYBPwKcbM31RGLD9yzVEit9D4KxH8M3vSJ1aRyiziJnwXuMwD8
	 LGbVGJ2zw9IpWLEpfIhIDkaWp0JCgH57e9ODX5+aQDo99N+hae6jp4lxsiTC0pv3Ma9gF
	 leQY0m7w1jXxfEbZ7NxwkGwPENDAjFOkaobidk/JT1ynDP+97xQgwxFA/XjfAb3almw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
	b=LywFo0j5s8OWfb9Gr2Q7nG5Qr+OY7otk6SulseXrh6rvFvrtJFEw1xz+LZPDluNiO6CK
	 VxL6h+otk697JWnZ1/EwgnmEY938C/MM+zQMvDqpBnmentdrH/TOY5wtc5DdcLZY0UgWe
	 rLHSBg6AqmYkiz3/txt2hc+hpFt3kL3IHZ+hGUW9jj/HlL20IM/RR4M1951joIXuMr7RJ
	 HVeY4BafMD3StnLeRtG6BC+5HGrhfpEeYj2lpDz9LE37kbI30z/m/m8rdEXrHDD7c940f
	 08V0X89cJUSPpVxMv+5C5+7cg1C6IlNpQ+hOiFXZW/xsaf32YQ2K3iff49pdWOJwz5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865EE606A31A
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 02:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avnJ6N4K
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so2596176a12.2
        for <linux-mips@vger.kernel.org>; Wed, 09 Dec 2026 18:11:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796868717; cv=none;
        d=google.com; s=arc-20260327;
        b=p8TDq0efvyNJ2/5q5xRvojBRbdZcv4uO8GwKpgnMTZLb34cAbH7xHCrKrwE0P+OPj1
         wPfBDuX7CTpkjXD7ss70StuNXpfGO1zPTTPYIXf3VmHkU0dDdCDtQniCuHh0oLrUyWsb
         hu+a5Hb8rzVGW51GUJljLNY325NkxBTEhfscePTYqEPcRvPx2tw142bhSOzQdzjZ0kDI
         wtusPlni411R5qgsJhKxclDFWhxtmcoQ81NNVqju+Pa8bSk1ai7f4CveKQ32N8ux76bk
         VaJ0dS16+VaLvydldmGLhF13xxsGNFMoFsFc9xsSMQZTv8Sp9ZUr251i/MG8KWeFdBDE
         veiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        fh=9fFlP3zK7e+G+2+6DGSHqcTUAyMOU5XsNDllF5dgw3Q=;
        b=c5jri9aQLgghOK4fEaCV62UwEWo6QO/h0xP4XbA87D1sl4hQhnlqa74qdPpoWXkH04
         ztXP/Wo6jcYKlGeMwjs56+T0I/HmjlybqKPqqeKTEyMPlnc8r/metep3fr43B1StQ52Z
         sbq6dAk5/YqiwTBSSlQH2YMubpXDX7lk8C3D2Artf6TJHdVSL3Z0G/HWIPixbKf+S7pr
         YqMWM69KJRPQUUzy9/SE1+nRdmkaZk115hNHfc4onCdx2kGe/DUgJUHKA2v2mdCPXAQL
         fFgkbNIzUwhmJCARdANMODa4t4nAbDrYGaWZngzn8eMUWwNGRjiLgrxLwr2Nq01vSdbr
         GNtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796868717; x=1797473517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=avnJ6N4KDYsZF6ZAZumt2JTlXIc6lq5cTb+o7JEp+xTQZN+qAQEcZZCNctHAT5CUUq
         bytbK47vhcvGJkE14j6gh86PmCxgYpq+DS9YcSLnUyNyyMqj1BNPDr5/R+1rPWOitc8d
         ekedxVSj9Ubks1e6OaZ68lYMG7Zmms91gXtwg4A07YPIxmhztIeOTSG4toUjjm/ryHlU
         WJu96F3ghA46DgImdBI9smV414vJ53HuHRIfPtlPJ+ga/e7rT+Po+saLqeeWLgLDO0zZ
         qESkq3A2EyjYSDhnfsRU/+Rjufmya/HmgxiGRLT5NVnAWE8NLJsGsvP63S+JkrJpb/H1
         bz9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868717; x=1797473517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwruIEeWEMEZAv4jn2zmWjvdSPWJF4zsZHKKx6mIdI4=;
        b=1W2wCqVrzocGEIyHv/JZwZ/tLLsJQlZZ02wNfDu3PTGRXtbpIJv1U6ouE9rTDUxyi4
         xw9faSk5rX/u8/C3qKsDkl9U/iKCikXMiVtbqA+X6fltFBreaEptBy64PpR2DhpmlPW/
         3ObEK3v24EtJrCR25y8nAJOoCUtggIX9AtG/xr+cBsax5CEvep0b5qqHSrowzEQwgNuj
         cokoqSHNHYUl7lxjjSZ/HN+GRAF/Q5Gg62sLaaSqKfNmOxhT9kSou8+nzXm/lEFd4qVD
         I6DTZbDrdIT5tx0qgLdw7DVm5QwBVxPmkaQY9n+KfMdtkktJT2YfukT5EAkcBYxx2SAf
         LqFA==
X-Forwarded-Encrypted: i=1; AL+hErEvpn55P+tTSyg4/MlZkRWHObWvSe22w89kkhKRmfD/Z5pxE7FLUfpakjk8W6qL//H4vQsHl9kV/H/w@vger.kernel.org
X-Gm-Message-State: AB4q+uG7tGtXZY0qtnhT3TwKi/92PQsNMClU+TAMEJgKkhhqxpHE1dii
	WKpQ9R0waGjLKFFgKZHWncZv96kpRjyooxJmNsy7orwCf8RnF/vW5wRW82E2coRoH4PgwpuPE0R
	VYV2juHeGifDTh12wujs7GKBU+KANmik=
X-Gm-Gg: AZFdTZd8z8gYM3LiEL1XBGwOwIkEjE7AnZVbSEo577F/6RLfPFTVkhxznre7F+nwC4y
	PKdusudGk1fdmA9FzRQSS0pV055k4lvyQd3E73LM3fe5xuV+yhZk510ZY4EZgVpnJgBagMz982D
	Mge785D/L6Vuw21T2Pqb15QUJIhXPKBfFYD+yKUYz/ODUV1vvcFqKdgi6l1XgsoZbXpVox5VjUw
	8VX2RbkI7Zl0qBys7Kk9AmL9gvZVf8Vz8K7OQlNyM0pyO8MbDYODL9blv/cIlixx5lJy8YZjC+4
	lBfZmMmn+cmcQBen/SotgBKEnbHPL8vAPAW4a2lbW+LKOEUnADPlQaVuN8I1DC/adiF/lFj/8+n
	dju42PSyFbbYw+XfjrJNt+JeYWwXtPjVWQ2UgulRPvXoQ+1/91t1uWnxJzaXBv0kn25w0vmSaqc
	y0R2gKo0802g1iMD5Mo5uZzQImGp3uWnx8GEPvxFg+thRfKSTvIrFBDdw7uyyEJ+pLWDlZ83YD/
	iFLClQfcwOPId2Nbzo8CDWv4rXylU/oYICvZAZ5uLL25oecXec493dXkeFqD6xQLuED5+w=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3003354a12.22.1796868717326; Wed, 09 Dec 2026
 18:11:57 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208232309.156415-1-rosenp@gmail.com> <axoGL6B8q5x8Teko@x1g10>
In-Reply-To: <axoGL6B8q5x8Teko@x1g10>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 18:11:46 -0800
X-Gm-Features: Aa3M54rJeLm72w_cjfg0jAfQWsZP08PgofIFt9dmPN-RFl2cp91444JmTQw0e2Y
Message-ID: <CAKxU2N_t+w_R2oCh0bZrd-evK7UYrC9LSuSeKXP1KDedMrNsJg@mail.gmail.com>
Subject: Re: [PATCH v6 0/7] clk: add a driver for the ath79 PLL controller
To: Brian Masney <masneyb@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Alban Bedel <albeu@free.fr>, Antony Pavlov <antonynpavlov@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, Nicolas Thibert <nithibert@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:53=E2=80=AFPM Brian Masney <masneyb@kernel.org> wr=
ote:
>
> Hi Rosen,
>
> On Tue, Dec 08, 2026 at 03:23:02PM -0800, Rosen Penev wrote:
> > The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
> > arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
> > clock before the driver core is up. This series replaces it with a new
> > driver in drivers/clk.
> >
> > Only the reference and CPU clocks are registered early, with
> > CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
> > plat_time_init(). A platform driver bound to the same node registers th=
e
> > DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provide=
r
> > returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.
> >
> > Patches 1 and 2 move the two remaining non-clock duties out of the arch
> > clock code, so that it only uses its own registers and the clk API: the
> > QCA956x timer interrupt workaround, and the reference clock that is
> > read from the bootstrap pins when the device tree has no rate. Patches =
3
> > and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, an=
d
> > patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
> > driver, and patch 7 removes the old code.
> >
> > Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
> > DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
> > of the old code. The serial console, both GMACs, the PCIe PLL with a
> > QCA9880 behind it, and the WMAC all work, and no devices are left
> > deferred. The debugfs clk_summary, consumers included, is the same as
> > with v2, and stays the same when the clock-frequency of the reference
> > clock node is removed. These results are from v3; v4 only changes the
> > QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
> > use. v6 was booted on the C7 again: same rates and clk_summary, no
> > deferred devices, and the PLL and watchdog drivers bound. The other SoC=
s are
> > not tested on hardware. For each SoC the rate calculation was compiled
> > in userspace together with the old code and fed 2 million random
> > register sets. The results are identical, except where the old code
> > overflowed 32 bits with register values that no real setup uses, and on
> > QCA956x, where v4 fixes the upper fractional part of the PLLs.
> >
> > The series is based on next-20261207, which has commit ee9a78f4e103
> > ("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
> > from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
> > 7 removes, so patch 6 carries it over to the new driver.
> >
> > Changes in v6:
> > - Make COMMON_CLK_ATH79 impossible to disable on ATH79, so that
> >   COMPILE_TEST can't build an ath79 kernel without a PLL driver, and
> >   make it depend on HAS_IOMEM (review feedback).
> > - Take the early provider down while the platform driver fills in its
> >   clocks, and register it again, so that no lookup races with the
> >   update and orphans of the new clocks are reparented (review feedback)=
.
> > - Register the platform driver at arch_initcall, so that the DDR and
> >   AHB clocks are there before the drivers that use them probe (review
> >   feedback). The ath79 watchdog, which got stuck at -EBUSY after a
> >   deferred probe, is fixed in a separate patch to the watchdog tree.
> > - Register the reference clock from the bootstrap pins only for an
> >   available fixed-clock node without a rate, and skip disabled PLL node=
s
> >   (review feedback). A PLL node without the clocks property, which the
> >   binding has always required, is reported and not handled; the commit
> >   message of patch 2 now says so.
> >
> > v5: https://lore.kernel.org/linux-clk/20261207204207.55818-1-rosenp@gma=
il.com
> >
> > Changes in v5:
> > - Rebase on next-20261207.
> > - Use the mean of the dithered QCA953x CPU PLL fraction in the new
> >   driver, as commit ee9a78f4e103 now does in the arch code. Not tested
> >   on QCA953x hardware.
> >
> > v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com=
/
> >
> > Changes in v4:
> > - Fix the upper fractional part of the QCA956x PLLs, which the old
> >   code computed as (hfrac >> 13), always 0, and follow the formula in
> >   the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
> >   differ from the old code on QCA956x (review feedback). This part test=
ed on
> >   Archer C7 v4.
> >
> > v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gma=
il.com/
> >
> > Changes in v3:
> > - Register the reference clock read from the bootstrap pins as the
> >   provider of the reference clock node instead of with clkdev, so that
> >   its other consumers, such as the AR933x UART, find it and fw_devlink
> >   doesn't hold the platform driver back when the device tree has no
> >   rate. Drop the clk_get_sys() fallbacks (review feedback).
> > - Wait for the PCIe PLL update to finish after each write in unprepare
> >   too (review feedback).
> > - Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
> > - Drop ATH79_CLK_END from the binding header instead of growing it, as
> >   the number of clocks is not ABI, after moving the old clock code off
> >   it (review feedback).
> >
> > v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@g=
mail.com/
> >
> > Changes in v2:
> > - Post the new driver as one patch, instead of moving
> >   arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
> >   patches (review feedback).
> > - Register only the reference and CPU clocks with CLK_OF_DECLARE, and
> >   the others from a platform driver (review feedback).
> > - Describe the SoCs with match data, and read the CPU, DDR and AHB
> >   selection of AR934x and later with one function.
> > - Keep mapping the AR934x SRIF block from its fixed address. It lies
> >   inside the wireless MAC registers, which ath9k claims, so it can't be
> >   a reg entry of the PLL node.
> > - Drop the clkdev registrations, which have no users.
> >
> > Claude Code (Claude Opus 5.5) was used while preparing this series. It
> > wrote most of the new driver from the old one, together with the
> > userspace test of the rate calculation. I reviewed and tested every
> > change and take responsibility for it.
> >
> > Rosen Penev (7):
> >   MIPS: ath79: apply the QCA956x timer workaround in setup
> >   MIPS: ath79: move the bootstrap reference clock to setup
> >   MIPS: ath79: stop using ATH79_CLK_END
> >   dt-bindings: clock: ath79: drop ATH79_CLK_END
> >   dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
> >   clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
> >   MIPS: ath79: remove the old clock code
> >
> >  MAINTAINERS                           |   8 +
> >  arch/mips/ath79/Makefile              |   2 +-
> >  arch/mips/ath79/clock.c               | 688 ---------------------
> >  arch/mips/ath79/setup.c               | 119 ++++
> >  drivers/clk/Kconfig                   |  12 +
> >  drivers/clk/Makefile                  |   1 +
> >  drivers/clk/clk-ath79.c               | 823 ++++++++++++++++++++++++++
> >  include/dt-bindings/clock/ath79-clk.h |   4 +-
> >  8 files changed, 966 insertions(+), 691 deletions(-)
> >  delete mode 100644 arch/mips/ath79/clock.c
> >  create mode 100644 drivers/clk/clk-ath79.c
> >
> >
> > base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
>
> This series doesn't apply to my tree, and I don't know which tree the
> commit 065bc586f60ad077f3887e9d1ebf3b8b9600aecf is from.
linux-next
Turns out, it doesn't apply to clk-next since it's missing a commit
from arch/mips . I'll just include it in the new driver.
>
> I have a clk.md file that you can use with your LLM to help with some of
> the rules of the subsystem. Once this is merged, Sashiko will start to
> use this. I suggest using this on your new clk driver and see if it
> identifies anything.
>
> https://github.com/masoncl/review-prompts/pull/123/
>
> Brian
