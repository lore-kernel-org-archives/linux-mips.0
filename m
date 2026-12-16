Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797395545;
	b=KJPzUrNTLz82pNdrrNCa6zT6RnCXPlBGM6yW6/FhULV7nfjoflfZGqhJe4cYabop34+0
	 Lg+T9TmDC8H7uyYTWq/f9nvtmkF8yBf7rTG7WT9dGgwyz8sW4CE46PLF/zviPmhYcl/iH
	 8t7dqqfe3gBqcnQesF4EsEdCZdi6eSUUYBmAv8JMMiAiviFhYPOYVKGSYuz0OEDdu6cvb
	 QGu1ygvkZtBSLaAYhEpGMR5uZZggmv1Q+gh1yvt8GpWenDsN1UQP+o3b+LLhyOz1e3aGW
	 6Nldf7Mg+sUC+G2TeH6Am+Arae3aImwuXlDl6hksNyed6kMKt5dkrxXm7bMS5gNFcmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
	b=mzn75dkAmye2b2c9QNGFV5/N0uYWgpqIYx9JBba+mN0p9ShaqzAKsVICMCs4F/j7LwP7
	 5kNYa2QdFr0GRUGADvw0349X7f2YWNiyWwqdKcWcVD7434ZT0Ah8ZBhDrHBe3RzZJcdYR
	 0xoKHsoRLaeQRRk8hnh50LpLrprcbRCrvEyXn/FBce1+1ZHHAdMcB6gNiC1WNe3pPuc4/
	 qLYykH2orvIZwXPUdYNXAbr5uBLO/3G+pshQHYzwKOwLmdpsmELQQRfsKHmr7Zt9Hxtl4
	 DScVtGy0Lpa2+6/N/VaSR39ugMZnXrJPLQ7VGCm8yvoJVK8+1RPW7X3rzkCjLEv6+Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE374606A322
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE374606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so167443185a.1
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 20:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395544; cv=none;
        d=google.com; s=arc-20260327;
        b=bAhMgh+drajb9kca0ScAXUuvNzb/swnCX50Mrjycaam3S9yzUh5MSNctcQeYkSfaG2
         gpkVjtCWJeQHKS/nZsGXuvyCLytEmqJxq8sCNz5ibbpC4KhOunQrjHqJPgg6Si5GYiO5
         JYQYBjo15Kq6i/YafD0RJUDW+IkV+nown9J5pniaImOlIheaFOKSqiWMR0IR55LZ7n27
         yi29siF5zMWAMPq7yyV4X1lB1s1IGVXGwz1q+sk5E5rN11lgluR64D6UwnrfCv5/YeUq
         CWnC71mzFjpkMWrGpqPUWl4F9+qYPGWPvcF6fToDTNaxYsgQG54O+90xdwWgZ+Gv0ogS
         rbDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        fh=wFJ28o0GTT4l77IjL6UkFdOUcfOxgzMdlpA/wXfGilc=;
        b=nVQjv40Q17Bf0LnDjpdRy/nim+Ni8yaP7hxS2GrZGnVsU6VKgf+0n2I98ysEQHAXUC
         WfWJOd7TZdX+Jz08hScw6eh4EEgCff2YNjizVQ7SmJPRJyKWjgAros8t8TZScVLa7zlc
         0K8ErS46dwmDGC6JDfitLfWCg/YslBkrytujQwqivYExRCNtfWzvzh+pxNwPMeh3nd5l
         ucRa3fjrkAMg6VYiZ1k11J6/9K6jSsNvViJuDC9h/s+tw2M5gIAGQi0ofIbo8K7cfLR5
         LcjhnD0eH/uToZ/9FEqgysfWLN7uZUwtBMpnX3dKbR6lVVRdrV7lUvRiLeEX4CbQ1PMO
         5ybQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395544; x=1798000344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=mi3rXQKJlQP9QrVlPrg/xVBYdI+uQrNp+I94SGmn9N96ef+C02KAY5UxvzPtvnXB/o
         gxUgp3hY1rK4oUHEuj3D8aPOKZ/FqqhFP7TFj/5557zVGFbQGxSswhbFTMqLsEmF7YWn
         I4rgdrka0jrZNuSHXZGBTAmnXEE46dZgg3jSyQMJfNPJ1BNbt0a1pM7KmJO6DNV22P6b
         GdRZ6szhbtv5mt06cTxCrhWVU85SqHQ/esMUJFqg/jC/9XUUFdiyNLKc3/n7uEk48cAV
         vaVYBICXOsi82xMAlbBuHfJ7ESofcr5vtHWTLV+4ahwwhjiWRLkJnNWjWAI2YFQXerq7
         RyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395544; x=1798000344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=Ie0mMM+AiK7LfzqvxUMfYp9pN+cY7QB2VdLi1H6mrnofh42w+LsRioWvN+o1CbP0ds
         7XYmyJizJsGwKzrLogPFGIOcw7t+w3k6K722p9RsSslroWUGBPu41uS25bG7/dcCs8WK
         quntKO58Pgos5aCt367nH1MErvf6K3Wwxgn4tvSuYizzR381bCscJ+p7lViLWRVpgXVT
         Jn7zJhHM0dcQYM7BTXEh98fX0kVArwwkewc7AJ9LZ5WKbIsgAO1qD9hzpi87rrKRaQUV
         xlrKlLjm7sjjAqWfaumhX4NtlBwvH5VOB3sgi0utNWq+0sxznKC632M4iWpeE6NhpF9W
         rN+w==
X-Forwarded-Encrypted: i=1; AL+hErEB/WeCObJIQlFYlHPJjJpPmTF+VInNNA88gFkXTSfuuv60hUdYAi1JUhorNWdyTcoz4aG3ZjDxytop@vger.kernel.org
X-Gm-Message-State: AB4q+uG1osuwhMW5nCFkpMacVWhO64fLf2KIlQ7z4sU70MScFtUyoYtE
	seAA8jIGJGLI+ct26jnAaIvJGKskmIcoZwN/a0OAuD6h26q1XglkHp9xcQY8OUbYbPoKcdVeerA
	4u1FkzKhiWkyp92/x4sCRjJuVRrhKD3o=
X-Gm-Gg: AZFdTZc//zFPODQH+h9qx1/yRbxlt3zST2ugNFf4jlgbwbvohhRh487VjecheZ4+kCC
	BlAEASKa+tJ96QMus93btxUMTpNgXWtZDu2TLRH+bdKfST1+IsdWaflemw9+jrn3Z7XUVrW+cM2
	7BY9rud5Q6ly2BVPbECGjZ9kxGJIF2hQ30h+IqYZ4AoZIHiDIA89GP4xa6qKb/N/GCZDFZE0cLL
	RlolkStQtf0e+sva4JlT6MrXE0NxCOvCsQ7MocidaBBjASZ/Dz/Y07G+wngaLyRLs1MZ42jqDWd
	vNxzbQLE0xov95pvZYCwQz31GC21IrqCFmU4x99odhCjGfVtk20f5GV9g91ZJ1T8I9MGzha2WmJ
	PxnUZnI1NknEhwEaK4jcT4rPi4/8K1jTPqtJyHt0R5Oyuoql87ksjdO2tF84yMpr3WfnAXpgdLO
	BWNM04m3vY1HElh2VV4WjVzWsTDDD/Uuj9mkeWemCj+nYGbV31dhLiiGfZPFd6/Sl/zzhGCzVlh
	YaV
X-Received: by 2002:a05:620a:4555:b0:93f:309a:ba5 with SMTP id
 af79cd13be357-94d4924aae6mr293779585a.47.1797395543612; Tue, 15 Dec 2026
 20:32:23 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-2-deller@kernel.org>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:32:12 -0800
X-Gm-Features: Aa3M54opUf-hyIXmyc4DR-HJ4kkNgukHaa3crb2MZy25ESURkyH8qGZxXGTV4_8
Message-ID: <CAMo8BfJ7AO9JYe3uG+D1tSebuq5TSd7jCytH39fkSzvvROOoKA@mail.gmail.com>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, Arnd Bergmann <arnd@arndb.de>, 
	TAKANO Mitsuhiro <takano32@gmail.com>, Andreas Schwab <schwab@linux-m68k.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, 
	sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct =
and
> stores the 64-bit value at the correct place, which is that the higher ha=
lf is
> stored first at the lower address.
>
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so tha=
t
> upcoming patches can drop the architecture-specific headers and switch to=
 this
> generic header instead.
>
> Note that this patch does not affect 64-bit architectures since they cont=
inue
> to use the 64-bit "long" entries.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
