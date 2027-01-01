Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798833456;
	b=FdmQaNtjyY6ptPbOfsWBLQ8AnBPbpO7N+Qs8P+fORS7esZqI8wxCpU2XNrhbTbuDUSYO
	 zLshs14Tu0CKNXJLuSjLRZ0YLfwAZXXBxeYDtXAUcURV4/dNPILyQ7PI2s13v6lIFQDWk
	 IW5tL4L1kSZ0o2ITM9nx9DDVD8j9DXRRagq8pbD9UZ3BqXNwW1Q3Tt9RLz4mF0l6eqgnf
	 /Dq+BfpoZnwbT2zNBX/GCz8vpHhyEs4o7sdzP1XXdArov+sDL2F6tp4HVe7aylIR+V/e3
	 6pF1s6j64aOKCJgvN1UlMTq020rDUCRQqLcgoeL6xEmVsV/+UmwfpHkPDCvl4n6nAzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
	b=47TxozbgfFCy0x6RgQSuc/4usxxvA/7c8AK72hKq/nL1RhUHiGsBVVELI/zGE5ecHapG
	 b/1qbKFZLJLp9tkJ3psQfqCedZfYAgZx1NtdIav9vPPTMncIW25jWveGzWuFPtwsJOCLQ
	 z9oyxlzmDoASPsuD4Sj06qTcqnteTLlJWUYRd71v//D0sZjPaufI/3SdMRlMFFAd1vav+
	 CIdFOJF0HFzbm5z8dhAv7xXwdFMe+lVfY0otxNB2NpKSh5hoWnKk3T0Ng+UlgvjCJVWhW
	 dj33HBMG7bzjWYBmgzqQISESrkgkjutHuDoQwJjBXKGV0BBuhejKRU9o3lKMrQqk8ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ;
	arc=fail smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AE4606A683
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AE4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=ENi8NKbZ
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db135ccd09so4837663137.1
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 11:57:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798833455; cv=none;
        d=google.com; s=arc-20260327;
        b=NC9YXTajb46mRkA8Z25sYm/StRgAMpxX0aqaesDEGNJBi38YovF+ylXDhmEmu3Nm5A
         Bc7DrOoaxae8SkxY2w9NTOWsrNoaEV9JKOBRP2lMuOeNXJbp+HY4myFWqAVFuQsXCE6q
         EUdbtTe9nPW5Ex6Mru8ivoEraeWQvf0EQ3fKNX+LCeVAg6kLxjAMTjjoJTIhrK1CRjPF
         vE0MyYpf3MvCkzWYGiPh8jivZmJRTR4Kp3jhYjul28ZQdKb7vvKf6P/0/GXXzOF7nWqe
         6an34HKBdHNCSrlkRu2miy6KDMWCKE47U01Z44pTLmNqREeerSA0RsMvT/XTYdnCBH0w
         zCPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        fh=nXNwhWLhIIZvm1TTB49NgAFfGF9gZPVLp/ETWS1ydoc=;
        b=ZgTwil7jy0dV9C2VwO7qsFfgKCBCiIcYNAumKPwwIqSvG7CuFP4mHg+4apzqzQUWFU
         g8kSD4R/+R7/I35YozJAfJQsgDXaYv37fa6tbnXiwDAt7PaoQiS7P6ZtEr8bZXixeqir
         ytE2vnNIASxBfET+CtHy5c+/ngZ+tPBuHfNHGeEoRJZyU4qV3QoHjTEYiRaw1K3fsdoa
         5Roro9zzAG2FLZpiT8cTYOh+PTYaBuBZH6Mb3X/lRXPdQTRyvXg+x0Cyqh8q/5aiClNH
         1Mxx3dUf2i5/o3oE/+gl5HmiCGf3QXjngL6de31b+VUC59Dv2PUvgEBAbMbx9mNEC/zU
         i6AA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798833455; x=1799438255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=ENi8NKbZEEVYXNRx1Dq9bHZLr8SL/WRqpStMsPYvlNsUhf/OfvQHo2lLrqfnkmi+mv
         obhjzjhUXQi1S8Terl1NDr47PisKBW6k97fblej+zXJP9VjOUDxjXv17LyU5aZr5SEO6
         kbQ+U7k4X9dbhfAn4MQYKL6fSpN1QS88g5ADgJYtKqFTK30TH8/3c0VvR/M5uYMfRQun
         vnVBkqW2xEcBxoqqADI0+52wBi0d7mm9H1kLvDq/YkPb8u0pTsZvkrt6GkTjGOzagoPO
         EwYGaZjlE8ppIShhhHdZ/RJXMj2jVODa6jUIqy8Lehqn4m/ZVHaRW2ixsWFx6YkP9FMv
         h/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833455; x=1799438255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYk9FwOAUvkx3smZt9Kb7EIj9Gj9UCbcjxJcs/C31Xo=;
        b=PeS3DKLuKlR7dXJuKGKi0V3TyHKTzpNDKDmfA8beUKtS7YYvxY4bbmsT9RRGq8SGV5
         yqoEUZqAcoo18dxahkMsanat//nKh6c/TzMkZWrU3QjZt3VBTQuXReDkdHDjplqHD7zf
         O+LR8/e004gU+dmUwdXGEiB8z5ZLLevRcvDuDGzU7iMlTeD4K+ZywI9qUQG+Nkn45/Nm
         WqGAYuMBtJ6BhAgQXjaI6vQyCvog2r6nmdrftWJOXeQytpqjgpDWOfNBU2D26B//HzSr
         uMRz5mqXUI4UdyEaKeZmweDHnYxxI8tPClo3bAxiPa5DkQHifTGvNQD79VweKZvXv1Jc
         Ek0Q==
X-Forwarded-Encrypted: i=1; AL+hErGWdv1xqyZ64qij2exh9sBn93QwITFIYQaRyC8a4ubkkKPFMpwbvXJYbU/9OB/b2IZziAXFOe3kwkAA@vger.kernel.org
X-Gm-Message-State: AB4q+uFMmKd8851eV65J/OxCEn5sti6OZNIurDVcA/0H8TpYNYoM1S+z
	g8EoUqGnrpMfF1wY8o6KunBvm9JWWHdSLdrHH03XjwoIIdEQFG9oC9lkDzwzKb3QqWuJlOnOjKM
	iPdPQXpKyA49gwUcJ85TP3JP1Lngl8riI53JjOoFXAw==
X-Gm-Gg: AZFdTZfqiSIzBTItNekCALrEghHD25Y/HmoaNbN2FhWqYzIVkMimrfWS/LI2S1OWJbR
	5niyG/8TM/y894w9KmAMDbMtGN4CuAw2/0NYuMK8n1g0keWK/8VdhCIukMyv9tqmupbMOOYXb8R
	Sn8P4ouDGYl0vLZlrErKDnVggdwyNZ/tRwf4X2hEUDBz0K7+S6KM7ZQUu6nu4iZvtuak0ByRvE0
	s2DA0xcN7uh3QJK6V9Zy1oEh2ZZ5jXg7tVA3oARkkABgHLv5AIlo4A6/154V1K4Tx2006uTd7TB
	62EWWCEUnpG76myS0bT5vw3ix8dp35yXTYhF/aBA08GRUtlRv3rDb9fhQjiZ7Mq9d7c/NVrShCT
	DD11Jf5SA03dLLBmr5N6On4EpdRoOV6jlMl1WqVaIhSZgRSx7taX+Ccx4ag==
X-Received: by 2002:a05:6102:3f55:b0:7dd:b2b7:3c2 with SMTP id
 ada2fe7eead31-7ddbfca2793mr10737876137.0.1798833454727; Fri, 01 Jan 2027
 11:57:34 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com> <20261228120155.58498-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 20:57:23 +0100
X-Gm-Features: Aa3M54rayDlG6MEY9SFeB4j4oCIUHyfw068OZqQYv_mTwqeJ1HXP6ujJhQbcWF8
Message-ID: <CAM1=_QQQVohQ_25mzMKXQGBRt6eK1kXtjRhor-LG-FMhqzkViw@mail.gmail.com>
Subject: Re: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register
 in the 32-bit JIT
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	"Maciej W . Rozycki" <macro@orcam.me.uk>, Nicholas Dudar <main.kalliope@gmail.com>, bpf@vger.kernel.org, 
	linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:02=E2=80=AFPM Josef Schlehofer
<pepe.schlehofer@gmail.com> wrote:
>
> The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
> restores it only in the epilogue. But the kernel keeps the pointer to the
> current thread_info in gp. Kernel functions that the program calls use it=
,
> and interrupt handlers too, because the exception entry code does not set
> gp again when it comes from kernel mode. With a wrong pointer the kernel
> crashes or hangs.

Thanks for catching this. The JIT does not use $k0 and $k1 for this
exact reason, but I was not aware that the kernel uses $gp to hold the
thread_info pointer.

> BPF_REG_AX is used for constant blinding, but also in normal programs. Th=
e
> verifier uses it for signed divisions by a register, and also when a tc
> program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
> 7.3.10 and 7.4 when the program runs many times. With
> net.core.bpf_jit_harden=3D2, Linux 7.3.10 hangs in one of the first tests=
 of
> its test_bpf module.
>
> Use the ra register instead. The JIT already saves and restores ra when a
> program changes it, and nothing needs BPF_REG_AX after a call.

The value of AX may still be needed by the BPF program after its own
function calls. The 32-bit JIT implements some complex 64-bit BPF
instructions using helper calls, for example 64-bit atomics.

Since $ra is overwritten by jalr and holds the return address after
the call, isn't the AX value lost in these cases? $ra is marked as
callee-saved, but nothing saves and restores it around helper calls.

I haven't verified this, but I think adding $ra to JIT_CALLER_REGS
should be sufficient to preserve AX across such calls.

Thanks,
Johan
