Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998821;
	b=vWl9v7OcRr0R9Uc7fskeF4+ntMKQ9rQqc3I+SQQ/pBd5KA4oCek66/+O6dJNhSjoSdsg
	 dTFnd3t38ylOZ79M4uNafcJoNKyw2uwxcj0RroEcoJzb3sY7hmLQcIwyFAPpZmKEDBT+X
	 wrZakaf1jU/7okXVjYqrFHcn0Dsg+d8PvM+s5FQPzJ4uuVEQY8yMxB9YvnDXoHrnylLOm
	 x7qRxzaxfNf+3mLk8Y2zsUGj5wnDe8mjoNR4hkzdzb2gTXGmMdlp6PcOwLw/BX0SiNQVg
	 WMDr1VvuBoBBcyAOFhdbBPjAjKnwWRjb74c7DMsah3dxNRq9kCmlTPD9bw5IeCcnOlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998821;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	b=FEjb970GhT/ob/Uy5fco90+1Bq6ZR4DhPmU8sA6AqQ4aEUt4ftb844dKE7mPCJsCNzTn
	 KgRaLmIg9OyQIRsXTCeuWaBmip7UrRTFSx1FzHQYvuuaW6B6SSRzvM/KK7sWMFRHIcayg
	 LQVg1qnollsE/PaRBOMDTA8NleUa6S/+kyTGy1SRhpTwsTc3qhbskheu6EiK9rXmuN0q+
	 VeGHtXBxs4GpReGmHXUgZJDGuotdPGVDj0bFgMiZmlf21trpf9HmOtiE0DMNA/oAePrUH
	 aj/f29x0OTiDawacsMUyWJVSaSB3rNVg9l9hAyN1BVs+qV6BZ1wpOOxB+NcaNKowaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB79606A32F
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALxJZ1KS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340BC1F00A11
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998821;
	bh=b9o4vIaqgAckjbPVJd7uG194qd4/WynyJ1IzFj7VdlU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ALxJZ1KS4KEMf9T5eB6LjzfYuNsG7rp3IaFVufMTM3vAXjR+WpXSbyOS3ZdRtr1vl
	 ilZaZNGZ87bRUGV8fYrvWlrcW/BgT6YX7MfsS8CK7B8nBIwJUB9TiMBpqqCmRD+a7N
	 5Qg1jw83G7FmtC83HYBWTXdZBjUQkdfJJtTdFKiuBc9hI5hUCaMZ8NSt8uT+Ia6oem
	 ybG9PqmKvX7fOWzYO2CyaROY5a750s4sZLew1xbqgsOeG5iYcVlCaiLlpj7EJ9Xq2h
	 jzjS6djJ5JEbqvS9uwXuURLcoysuLiL+pqD34OedDlzJRkVh9/q7KsOqmGva9tjECg
	 8Wwu6HmvqI45g==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so681424e87.1
        for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 06:20:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVW7Cr3pvSn6rrz4LDRpnl60gPf5f53VSFsVCcosqQWvymOdV2Wz1WUJ//MKnET978bpvOKqPlCZM4@vger.kernel.org
X-Gm-Message-State: AB4q+uHkC9Opxuqlx8QK3RhtqMARRzGtGdwsH4UHAN1jeJN/icTJqHIA
	QgI6ooWdiBA8J21bsv5O75vNjng6aLqr+HaZ4fbGnIBjtcU7HtpVAod+JPwR4FiVg4pFWQpFX7L
	pU1UMRHOlStx99/A5BqDb+McD0Dmd/Vw=
X-Received: by 2002:a05:6512:304a:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5055dd14fmr593266e87.66.1796998819989; Fri, 11 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211024602.514080-1-shanshanzhang711@gmail.com> <20261211081804.560878-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261211081804.560878-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:20:07 +0100
X-Gmail-Original-Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
X-Gm-Features: Aa3M54o5wLm-BGJDvO1mnU8cAsVxuX6YdsfOBFxCl5K0h8sisraykta4Sv5U-w4
Message-ID: <CAD++jLnD-U_M65GKTuB3w6zXzsWav6KU6go990GFh79h9H41Bg@mail.gmail.com>
Subject: Re: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Bartosz Golaszewski <brgl@kernel.org>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, bartosz.golaszewski@oss.qualcomm.com, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodms.org>, stable@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:18=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
> irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
> are invoked by genirq with the raw interrupt descriptor lock held, and
> the chained parent handler enters the same raw context before calling
> the GPIO domain.
>
> These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
> and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
> spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
> regmap_read() can sleep in this raw atomic context.
>
> Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
> regmap use a raw spinlock.  The protected sections only perform short
> MMIO accesses; behavior on non-RT builds is unchanged.
>
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Cc: <stable@vger.kernel.org> # v5.15+
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Patch applied for fixes.

Yours,
Linus Walleij
