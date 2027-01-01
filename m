Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798793390;
	b=fG8KQECd9ZdNiCpUdF5GnedK/HtiSckF3tfAORUSJpLaSSDj1V0rcTzYegG6KY8C8EPA
	 JmceIWgIfI3VrU7i20+uZWfHFbArvTxDbQvVy3MqlssShn43nG/bzWWbiNl0s9/sYUijt
	 ENH21fAp9EXNTwz8WoW3MhBj1vXiynQ3S+PAuPp8tGbbpe/MGTk8zbSdylWCMM5fbWHi7
	 ES+MkMVB7i4BA+/wr6reJma8GB2fx7jlp71rbaO0WyHrKcP3CmZGSRBDBlLXO5CyiWL2s
	 wx5aEPO0ItzjReRTtJJ2QKu2k4kcrmONdsK1nCI/xPIEGV2XlbX24lgh1XKLs9UnNuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
	b=I5b+MiqDvCR/UXV6L+NMNGpRE0h7XigLIPizAi1MLUdZRt6jwIKW73WHf6KXFOJyIPzO
	 yyIkPIPiIRUgv+EZWkXqLLTv9mQ5e1kUFaRhErIIJncqmSP/86vtEukV6Ma5hPYGLrsCH
	 zsY1OcMWVmHhZk0RD7qi4bEN3MeQK6skLhOMNJznpmhc7124ffVxQBXH7PiVlFnIa/EOH
	 Udxn05kKLDkRzaQI3Vr9fUL+lGCRPHz160Io/oKuTL1/9GbMGko+XxahT8+i2D/FVuxgB
	 y4AMxgXYQPZuB6atTNc1MjdmCMJhuE+rD1q/Zt+j4fGjipx5Lz1TF8mEdEEw3k6uVFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn937KGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00275606A683
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 08:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00275606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn937KGM
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-767b43c5f44so3735eaf.2
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 00:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798793389; cv=none;
        d=google.com; s=arc-20260327;
        b=Vwmt+NBdqczGZdnUtc4g5sfxFWwO5txMc4rQeEFyUHx2+uYJq0mZ15dTtnCDngd9VO
         7Hn8kvlKB5+6mqg62vW2aZLgoqZcH4ndUftkbqZD67Q72i7h7JOIS5RzdfqkDxAX9YTE
         Oxcxper/ilLl2zTIHCy9VwiooNWKtEvtecGGe6UGADGr+bXRD4r4Rkbf766rSzzoW6r7
         k+njbNBtZooXs5F+r+BszKB+cZIU6FCstCaAd023lHPfHTe08gFpn5CBaKvHLeQ4gEmk
         8ooCSrDpYJXEWKwBCgGNDzABZ1gixQ/+nbyWE4egn9lTSk3s6qFriGT98tyZiZQUevpd
         Z5+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        fh=YwDfqCqFDOTSREiXQSrC5H0TMGIT/Mvmn8twM656qeI=;
        b=c36DwENBcJ7nuK9Mvm1v15W9Zp2kcENoX8sb8tbxJjQNB4MlNmpT1cJ6tYkb2CghQC
         DciPbLwRr6R6f0w8X1sVSUZsNflQ+/gaIWqpsnpDmMtijxMsqRTkvYSN2UDz63Fuchl4
         RxyEdk4QUgCA+42TiCRnzPvEoheCLpDuhw+pA0tGToTeyC3fxNZQSVJoItlpIs73w11c
         HYbDRmHB+V5dumf9dUl2ihzlQI2kK0n5C1+zThCd4NWR33MbUi/Bl/AvHvxL8pTtsPTU
         QReixMReOrovISZj8eW/8jovLvMs2CNpgrLHm2m7KW4kRgEmFB46jRSXWqPZyjbhW00f
         BCsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793389; x=1799398189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        b=Bn937KGMWTWGQgWx+6tMwnk5rBHPVs2dTMWQO/BeEiWELSlNn6irZbd5hs15NaGRhZ
         IK94bBFArCv0hRDszfVtW6+sO/+nqtxYE6g3HhTeRoAFYIJETdQCw+XdOy6zIz7pcoLh
         ELYCxIi+zTLJ01AbyBLG8frH8QjVTiHKTSnApQGzgAMaFI9ykmyDOPmF7mlfwJ+t7AxW
         NTI1T3Jy5J1q/Im1neAIJLx0/A7JPLAeEQ19cm+9RKNMoZx6RpsHDaEgOL9PF3Hj+DC9
         UF1qgru2OQQUI61Q/SeAM/5eKBlatVQDlYrMIQfmXz/tBESAkZuVVICN32h+WSxSjLVE
         XFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793389; x=1799398189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3QYe4tgFs/j6WX4qiAlZcn/SUPkRkfevSZ5vutRVkI=;
        b=qrA3X+QRKR/9CuUh0q6Bp5LjoTgQPQZVdMsWa2Mc6lZN2kBEKfFYUeLX/7YyjjhLEq
         Viww/s4cMzj0siLQDfgRZ2zgdqVVYE3DrFViU8UTMlRFLOrpG/zDNoUdK9Qt9bH35BsG
         73sgujs3g3f3Vp97I17fvEuBUTjfiyxEuEHA/6HOTn4+nHTz7hNCEB0m0f5IyGvv5UmR
         8nQl54FEgN7ytpW2+WS62ko2aphmda9aFiRdFl9p2Hc1A++CBzKASJcvb6S2E7fhuI9c
         DX1o6KSJFO7SJ+d4p7loV1wy2B8J2Z01+z2BNf4L0/PkMt4PJcqO4HOP6GufOXJkJUW6
         qfdg==
X-Forwarded-Encrypted: i=1; AL+hErE/MqUNsiHeMILlu6YdRr9lCe6wLSFiWkGtw1yubEqvSdvTTWE8imBZ4On89z7kbrQ7/CJvFLnvTiT6@vger.kernel.org
X-Gm-Message-State: AB4q+uHyPX3CHypKJ9y4iFiDFzOZUDvG5M6OWS6pBCmvUq6lcSDIEXjz
	aDTccefFz7gPtGZwMC6VS/7Gej+QPw24lC1L5qhUC7tza8iuc8uVi+rBWH+idRdgll92tJz11dg
	mgXWuKE7I/nWvv7pNQgsQdVa7tkeoCYrWoac1
X-Gm-Gg: AZFdTZfkGZ0YQ1aqbDeSlgQdBQ3pUCy4PeU8BHa1QNIARXW1gQcGayBXKyfsJrnmg1g
	T4rB9Fx3o19c8q+ze8VqvX10wvVZn4O4zy34jyP3DDQiKkKPLnAfc0E13FYZy/mZuTAWgNDQKCU
	/3yOin6MJ24jVdGOeOpVlLWI7jp/VJdnx8sLQlzcbkcwspbrVvrg2u6yLO00uTWt0vGcVK++c7C
	OXAP/RVo+Ej0hmf2lzOWOhxl6kfJlqLZCRrL8hT2/o3OYmC64MXKR6oahELrTpe2nBkyJJKHgZQ
	dV2smRO+Z8Ub0FRqx7i/Efe0OMfBVg88mhCEJ7WpWyVzoKewaY9p1ocXkTptpJVcDqsVxzB2r72
	3IP9fjbveP79EL6F96c8yGbVfVdZcOG7NcVdfU/yysDoZlZiLV512w+CkxKBDsXFqsfjYoighGj
	sgo/fjhcM8OePtxeG0rXw4Q19k08kW
X-Received: by 2002:a05:6820:f027:b0:71b:bfbf:d457 with SMTP id
 006d021491bc7-73ac6398c64mr22466973eaf.50.1798793388933; Fri, 01 Jan 2027
 00:49:48 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231174531.31814-1-kaloz@kernel.org>
In-Reply-To: <20261231174531.31814-1-kaloz@kernel.org>
From: Manuel Lauss <manuel.lauss@gmail.com>
Date: Fri, 1 Jan 2027 09:49:13 +0100
X-Gm-Features: Aa3M54pxq_Cs3Bd030QevmkHhjVky3i6iLZXr8sVsbM6_j-30BPtRmK70r325QU
Message-ID: <CAOLZvyHhc4QsZyJAN28vhBkCTX2C5Ji__b-AvW6iyayvn48AbA@mail.gmail.com>
Subject: Re: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-mips@vger.kernel.org, 
	Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann <arnd@arndb.de>, 
	Linus Walleij <linusw@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 6:45=E2=80=AFPM Imre Kaloz <kaloz@kernel.org> wrote=
:
>
> Commit e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
> made the boards pass their card detect GPIO instead of its interrupt,
> but the driver takes it as a GPIO only on BOARD_TYPE_DEFAULT. Pb1100
> and Pb1500 are BOARD_TYPE_PB1100, so the GPIO number is requested as
> an interrupt and GPIO 0 is read, and Pb1500's GPIO 201 became 1.
> Pb1550 still passes interrupt numbers, so gpio_to_irq() fails and it
> does not probe.
>
> Pass Pb1500 GPIO 201 and Pb1550 GPIO 0 and 1, and take the GPIO branch
> on BOARD_TYPE_PB1100 too.

Looks good.  Unfortunately I do not have any of the PB1xxx boards to
test though.

Manuel
