Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997400;
	b=Qmucz1tDz6NsB/RlpbMOqS452AkYxAZv/OWkNGTzUCG0h/1H/3mGLSztYaVyjHOm0gw2
	 VV7Q4cSPVK9MEXiWCktkjM2iPaSwDLOJJ75V6vbndqg6Qu8YBVmWzg4n3bgGtUlJmEXk1
	 JndpqJoXyhSCtZVN0Um8MhK9X4AYWnwhJGjDCi0aus+kLzYyqlPSOqeTeegXulDEHYTwV
	 AVosTPoBDrMvNX9l+hS6kEG42XeQWqXlCgM79JzRJI/q5xPcZT/ngEBXlb3RUHMlHrR1e
	 gmsYUCRt2/NY9tsKrXlcKXm/iE+yAMlq43xAtqPzNoYdFuSWQVz5Ec46Te6t0ZmXFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997400;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4GWhJY/PxIamlI1HZ3Arip3kLsDzMJpo15xqNozbozQ=;
	b=sL+tjX7RVLdrJ+k3VdAFyW3l+N0q7DBfY+V+yXuVQkyjxU3YRvIGs+LvEXj3soXQqQEm
	 oK5OTzM9F1wGiWvMATpUL2qfhy7dlIGRXHDd48IF7n7FJS7dPE1+lwqcUS/oEPpMAfgZn
	 BHlk2dJCzrwVxX56DckeFvetL+ew2twm28rrvN170UtSAvFI2FysycRdUKCxXF6M8oV0x
	 E5N1FlRo3dJOihaJRuK9VOXS3GGlJJdBpZhYHPxUyusq+h3BJiE/qQhrnz6GgsxoeAs4X
	 IHumYQAQZKjdYKAU+3/bgSG3Vag6xtelu2q8ZL8jzBgQy4Yaci5RbfRG550pFzjX1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/YySyl2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72220606A325
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 00:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/YySyl2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D431F00926
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 00:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997400;
	bh=4GWhJY/PxIamlI1HZ3Arip3kLsDzMJpo15xqNozbozQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W/YySyl2Jwzr3McK4+uUzGNWIEKPZZyG5yzKn5cPNPcDXVSu3hGIFp1PLaLAv81Fg
	 SCP8WicUGvdkE56wz1AoknUx7ttdnF0lUTDiMNWPO5Bxb6jrX84/CHrzWJAhaLit18
	 yUoiRk4ZsN7fIF0hMVYWrqf6xqEte+c58FHryT8LHUf5UHtf43DlqxHKsrxD1jDlrF
	 KBYHhCdYmkdzAsCu8OY2/K5t5jKySTg1fFwJTf7c/z3LwTGtxL2RfWtwlJXyKqRe0X
	 4MEKwTC33uOdZEpsaml5tdzPZFTENQxeX0pL6SP3Lp32yxB6+Eikz4m4hYY0hB4x7C
	 T9QC1N2ogYgAw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso5180402e87.3
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 16:10:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPlGjat2rt0rZC/opu8cw8OCU/28dUmlg0kvj56Rf97RHapFtA3s3JGrrCKVEgiGkkYCG2iiFG5g8+@vger.kernel.org
X-Gm-Message-State: APuU4Z/H6dhFOHigDeWcd4QHzVZfswFYut+mMbHO5fRyT8iF5UnuPt2z
	YEKfLIXJdOcbfAi6xOtTG1VSjrIKhNtQ3egyHZNYHiSpod/A187MQJ6nCS6YU0pNoLo95B3/jTK
	6Ik1jzbE74O3XvKeYQOiXF/jAOqU8hIM=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr8534574e87.24.1795997398733; Sun, 29 Nov 2026
 16:09:58 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117214141.3826637-1-orgads@gmail.com>
In-Reply-To: <20261117214141.3826637-1-orgads@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:09:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
X-Gm-Features: Aa3M54pAkBBNJFhqi4D392X6gKmfc5E-NNPr0K8s288KqTJNnYYr-hVGvNeHCz4
Message-ID: <CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] mtd: point() for cfi_cmdset_0002, on simple maps only
To: Orgad Shaneh <orgads@gmail.com>
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	tsbogend@alpha.franken.de, linux-mtd@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, kaloz@kernel.org, 
	ulli.kroll@googlemail.com, john@phrozen.org, nico@fluxnic.net, 
	dwmw2@infradead.org, corbet@lwn.net, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 10:41=E2=80=AFPM Orgad Shaneh <orgads@gmail.com> wr=
ote:

> jffs2 scans a flash in place through mtd_point() when the chip driver
> offers it, and copies every used eraseblock otherwise. cfi_cmdset_0002
> has no point(), so an Octeon CN6635 board with a 100 MB jffs2
> partition on an 8-bit M29EW spends 15-30 s mounting it at every boot.
>
> 1/4 lets point() through only for maps read through the simple
> accessors; cfi_cmdset_0001, lpddr, map_ram and map_rom point today at
> maps whose own accessors swap bytes, switch pins or lock the bus.
> 2/4 adds point() to cfi_cmdset_0002 behind that gate.
> 3/4 gives each Octeon flash device its own map.
> 4/4 lets that map use the simple accessors when no eMMC shares the
> boot bus. 3/4 and 4/4 build alone, but 4/4 only pays off with 1/4 and
> 2/4, so taking all four through mtd with an ack from Thomas seems
> simplest.

I guess I should test this on the ixp4xx but don't have time right
now, the patches seem sound so:
Acked-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
