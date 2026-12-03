Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328594;
	b=LY0ehp+LZDtd7+O8HjoLTpnK8GQStP85NUvwzu5CXYxccu/xhF9B3SpC8oX8cg9KZBi5
	 1N55vXKDEd92/OrKMWjMuJ5sewooC+F50zebDFd685ivn1vAxGA+wKUQdmWIYGyuijvtl
	 bvsIqFGdcZL29t0tYkrDbihgc1NScfEALgtoV1MaLjCCISNdmsaOoTIQGDtLRLiYE+c3g
	 W1tJYimm0PLbAUb7bRkg/4MbLTvuTQhIs6b45nTEEebVUT2dWg/Ali/RhT1yi52J/oiOl
	 K5B+e6iyUXN3+pyGPvEDDpS56ITUdrLd2w4DPBlylsfr8jmXHSJ478TgIeQaP2cM1Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
	b=y80ERErRtOfRIYjHLRXSGOuEa0VsnPBlAQ28R6JML4WmtFupRLdusDQCgmxXRxJtTrcr
	 bR3CDrZtz06G5MJhjrt5YQAWE2fkGz1I/cvBOz6RozwRtKm2p9pfUPFhxpGKxPe9yoYRs
	 qyhXzltXTjZ1Hk3ABdmm3E2QbwECwNuNt940hFgNnEYA6tfISpHD4Er9ipAUajSit0R0m
	 v5GqyjAjL+o5dbsIt2zL0ClaCML/mlrsfgYfimWDzztj+hZ/zNy/bXrV2EREREIxiUula
	 WfnQIXn/rzq4+JoHyy0kc3u5JsfAfYpQ/Xd+A+zNqcaDcuQzZfh3z1O01HgcoRdTeYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZP0+t8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B0A606A330
	for <linux-mips@vger.kernel.org>; Thu,  3 Dec 2026 20:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B0A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZP0+t8
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-990703f817fso42500241.1
        for <linux-mips@vger.kernel.org>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=knZ/s5A+QtbWtA3IO3kcuXItEZoxx8o4ITpm/1ZCxtu3Y1wcRbNtEiSajtxDJldMfK
         EXddpUyOyAbRm+UyzcV/EJO72YaxduPHBdK2n1uYEHanbcV2E1ioni/sXN2jcEQv1P61
         Q7a3QxmGaoECa55G0ESJbCHZ1uzLsA4UwAC51PMsAEnF6lyvNRe9mJg0kQhuvdRVEvNo
         ZUuwb7k/29JVmr9JD2LRSXxk2xaGes7ph2cNJs83LVp7Ubcq4ZBSJnygTJAAi87KQCN1
         Y7hAAAi2CpN4s5WRlugojIomtybR5uTD4HH95g8JtAxkBCd7+zTrWvpFG8GDTJCaRVVn
         lLNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=eUIGreWFMwGZmG/T2i0sJYbcehvlXeE2nScnyFjzW8w=;
        b=BSya2z9EgV8TD9vMEjk9Br/AuBsAE+dfX0ih2BwXR7hun48GAkyjwwgUR1B4d9M8UP
         fgLyaTu83T1WahA+NkldLTX7rKRXVQBynvCwlVOssGX2oADUN/7CszVCgAT91cmOIWdy
         srfpCD6edA+HkwANkTrosYyDCmVqUfV9CRn+nsajRJHkJhUcpvtG9+QQTjU6pOZR09RN
         gWyw69ef0hfah/vlhAcZI+pefgEwSYBlteUDvGG34PrRSQDLDjAyHmwjI6tbjg6sGmOA
         w2Ctf9+xptUcumA/aYWI0nBLxK7HdkEjAyYN4Ws2oYfHEMwb3XaTxhqseRMCkqOBxqai
         d3dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=0MZP0+t8vakuvslv6jW3BgNfW85fFDKX4ZNkW+IDiUdO3c5A0zTc9a1I3PbcAa0a/V
         ljvX/SyRcQohqo5p43+NLK2SfkcYhrLScD+oi2z3Tr7EKEgmHxRQqeP5EesWmpKxZVkn
         ecRusWcvj8hzpn0/Dtw7u5UgD1u4ztzSsdXjH6PTP3uRd5pyFi+DCEIeadEkH83FwNNH
         69IGD8UilIGQxlEfZwpGIc39MYqQnHruo56QCQmh7DK8TSpdmU+/5fLyR48IfWV+yGDF
         rHJ/JDXHyIFjOmjrX+JCX7BA+suNt4dp2KDx+PUavZhA8QAuIRpjzWWjuvFN6sOXfVx5
         JPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=hoRHFZjEQWF+uPhzpYRBSrWyIslZeOb+m2mZvUuvXFR4AGUkYIa5sjyDra230rbhsp
         4G834mXIzZwfCp2y8kU1WR/Wx8qkY07x/2sSZoHwrPzQyw9bW1VchqeE+ULGqEp820z2
         WcD1mzP0ughpAf3yTv+/YiWMYduUgMrGoHw3HXb88QJds3pl0+xV/zxXvE85GRlp2di8
         LnSJ2GDcpT4y7XWb61YcblWlZ8nj4YtpnKMJ/m1rVJzKiCFafuUCLH9+YENzftf2qt+l
         QA6tNKobsNSt6lOgtiWom/CPBFu81RDVnjTvKEZ4HG+9XTK/kukrNaxcRtMJNExU8qbB
         40Xw==
X-Forwarded-Encrypted: i=1; AL+hErE2u2raP0jBnt+Y8kAFhQ0P2ccv89bZDHCJTl60sfuJdbN6EnKenX+lYZ8336H4RMll9alCY0QbnUr4@vger.kernel.org
X-Gm-Message-State: APuU4Z+G7pGca3TOB4iBd2D+xgDc47MZ2dS/bDZ6HTE6Nq20QkF/8KQz
	F2oR9EgxyoDZ7DsCS6yf2fHzQ36sNegc9bMywBHHmM1UlWErh067kFpbv/SgCxs/FxdNMP2DuEn
	nGnB0qJ3QDONe78qBKwvrIhRD3ZHpe/I=
X-Gm-Gg: AZFdTZeHW08lqT1M4UhpipUfpIBaNXmNcArN9BUsGnE/nXS1irIjAtWOfS8ijqqxifJ
	LvM+5AEgTfsVuMwk8yKkZdsj+aq0kNroX2e0oJCzC4N7v2k0QKq/0jG9Gk/ybamwNC63gg1ucEN
	EPbWXFMcCmrThYFM7L49QQOw9wgR2+PPhQfIaHAI1r55e5kmgueqpwDoOyMcIi6aWW9mx1vX5rs
	pROFi18YWvXHi4zGM3wNj7IjOfsZgp54v6TJAoDEJHNJYIFdapD+78QVfZ67FeEsrIloaeQkZ62
	LN8IvJz6aPqviUtftJyaA/uC/oEjKGzk6t8KbYHtlKWZ84AFTCCvxx5Z4x3lAPYf85Q5CIU6iWY
	2zjGVpw9Nxu7gvMUJr7QP6G28w3tNAOq5JVqbpyEMpdBnFPbtMlZQUNMO6u00NcEM9xJsRcez/z
	gPFWh6IH1kKwqoeo+fZaNVi5aJN1Un6n6feUDf4tfQN+lrjNKRw7ltxDPk92F2ZUFJQ6Sn6VzYV
	qELCKuZAFaCXYyvv9O8dHkXDWen5SOLfPjMiHkF3HSfqgaZQhpQ
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:46=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> Hi,
>
> >> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
> >> orderging? I don't know, I haven't looked in depth at all the
> >> patches. But the current approach is clearly not acceptable.
> >
> > The issue is what the MTD reference owns. The change in [1] defers MTD
> > core cleanup until the last reference is dropped. In raw NAND, though,
> > the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> > keep the driver's allocation containing that chip alive. Reordering
> > devres cleanup can't protect a close that happens after detach.
> >
> > One way to keep the fix in the core would be to give consumers an MTD
> > object whose storage is separate from the chip. At unregister, the core
> > could disconnect that object from the driver and drain operations that
> > already have access to it, much like NVMEM does for provider operations
> > [2]. The driver could then free its private state. Reads and writes on
> > the old file would return -ENODEV, and close would drop the reference
> > without calling the driver. The main change for raw NAND is that it
> > could no longer recover the chip from the consumer's mtd_info by
> > assuming one is embedded in the other.
>
> We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
> transition could be rather smooth. But storing the framework device in
> the driver data is very common practice, so there must be another way to
> handle the problem.

Those helpers give us a place to change the layout if needed. Embedding
mtd_info is fine as long as an MTD reference keeps the enclosing
allocation alive. With a devm-allocated nand_chip, unbind can free the
chip while an open file still holds a reference to its mtd_info.

> > The other way to free the chip at removal is to keep the current layout
> > and have every consumer drop its MTD pointer at unregister.
>
> There is already an mtd_unregister* call, so that would be pretty self
> contained.

Unregister already notifies MTD users, but it doesn't disconnect the
pointer saved by mtdchar_open(). Even a writable fd that never issued a
write calls mtd_sync() on close. On raw NAND that takes the chip and
controller locks. Skipping the sync alone wouldn't fix it either:
put_mtd_device() still needs a valid MTD object.

> > That could
> > work for mtdchar, but it would also have to cover in-kernel consumers
> > such as UBI. Fixing the close path alone wouldn't be enough.
> >
> > A shared allocation helper or a per-provider reference, as proposed for
> > SPI NOR [3], would keep the allocation until the last put. That's not a
> > permanent leak, but an idle file could still pin driver-private memory
> > indefinitely.
>
> What's the problem? Isn't that normal behavior? If there is an user,
> there is an user. I don't get why that's a problem.

It is normal. By "indefinitely" I meant that userspace decides when to
close the fd, not that retaining the memory is a leak. For r852, it's
fine for an fd to keep some memory for an ejected card. What matters is
that it can be closed safely and can't read or write a replacement card.

> > Waiting for the last put during removal would instead let
> > the same file block removal indefinitely.
> >
> > Would it make sense to pursue the core-owned MTD object, so an open
> > file can survive removal without keeping any driver-private memory
> > alive?
>
> You can try, but I will definitely discard v1's idea.

The reason to try a core-owned MTD object is to keep the controller
drivers' existing devm_ cleanup. Unregister could stop new operations
from reaching the driver and drain those already in progress. The old
fd could then keep the disconnected object until close, without making
removal wait for that close.

>
> Thanks,
> Miqu=C3=A8l
