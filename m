Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836146;
	b=4iA5lvZE4pOyxEi3R2+msbYeWuqhyPhgvF+EQ/CyNQHGtzlogRQcENeWKG8tY4hIWUqy
	 eHZFh8hzzvMSx+Due1zIiHSiYe1IvpqX8M1Lj7W+y/FfWDQz0IA09z/4aK3t+asOo9Sv1
	 SDVVykzGr2pPwujmwgk4yZgHlSd4Bv7i5eQOILiaAN5IkbcP/5SUQ+p36vHMWqtIOEVIE
	 u/5MczZ4pYd0pHkQFdNIvNJJHiilrrfP3sy1cJFN26DotN72fEKwserM5N7x1vv5bBk0F
	 Ms6IunyrjlYxvOWat2FlIyCu3co48KwwpcQHX91HCgC1XAuf+NhW5TskH/bYWkfDviw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
	b=S9LpJ7nsYzZFERnzwUMI2BBgN8PN7c5WPa8ZZesgxzkcLiqf3vZ2m5I2DJPBNHO1Brr2
	 5In69j1nbrl1sjALk+IXoAwzMp33UKDTX+bbEV/6KN47y/MGy+FixEr58nFae0+O3u2/t
	 ZXHp7VpGNPpv5v+YomDN6aCj/vVlGO98M1mtR3iHGbRhYNeWrtJFjORb3+vlh2OC1AXNI
	 71NkI/y58hu4uvpTJLVHKGyHmpofjyr+ve/HcQB6WTHyRT/m6XjILLYt1AfZmcwLmDfhI
	 Bx3kF4DB4Oa0CHSQ8Tmf2vXkHQMbQn6h/3zrqf64jZRCnpOT4ZuQ9pyAd6FZHUbs3Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937E2606A683
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937E2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1c92fbfc8so4547948e0c.0
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 12:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836145; cv=none;
        d=google.com; s=arc-20260327;
        b=eNosPiKTVOUqqFobGrP2ATlX+0AtBnXbvGIXtep5rqb+81cmwB9fAdvHRhTgp5LZ8s
         lKQaUQRl3Mn6+K/9NrYe2H2jPlwsx9Pzyh7bmpawh21uz48byMlqC5GVmH08R+lROe9N
         bxeQRoN+qXzrJGbtezLyAkC8mwU4tuGXB7eGlx8IHYLqCDWsPAFnQ/xepPlKl3mpMhFL
         SHULdYBuBT58HgqOg/PZ/IxuUEdca1A9Kp4YyHJq6R0lI3Ns/q081UvfNArYymSpdX19
         dIzXwgtDaqNKdL5PzYqtywSCHf1dfj/8NxaK4ovzduL7xYYTlZUPtvbe7o4u9OcuutYm
         FB0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        fh=EJrtIfbkk79mIa6SnwBX7sCaeLa3m4p7wV4BR3cRWE8=;
        b=Zz8visez2LwaUJu5a111U5R1huxFMLyXyhJXCtHAk1PBdZLkQCkIb6YAWELeKPyWWs
         s/+73zDuo1CAboeLOMDT50UYE1+yxBweWi+7GXKOytcp1jpJsH6xRaA5qULPqq9LGINl
         LOkZxdJBurpx+7zlSdxOMtMEY8WBK4O6X86SWiSHCoCOj8zCSgavPkZOa4OooBkJG9fS
         c9NnFbott7IdNwPFkNbDCIzFZL3msxYSpIlePmpienfxXQgpcRolA7s/1lmZglchhGkU
         5W/fsz63Vfja/9kTCkh8bb0tN3GYwWD+rpN9DuBuR4m0GLHLPTiAXCiu9ePRmapFmxga
         jZhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798836145; x=1799440945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=gQkPGBE6I5obm4i59a23w0SjqLdv0mcY+dLjS3A8w0OprHcFt7WLMKBNnLG1Qbn5BT
         miLy6CEIoJTW5xFP1ToXn+82/x3skG1L9HRByZ8bAWe/Vy6svRum6gZ0v5RW2xQFJfV8
         1vZlfIHrpzPs35NJEz6Xydd5GVBFM3ierq4kB18KLAb7Y3R3tZCxR/1GEO0s2+arTGNc
         3pNTx6qWSlp7nx/niC5PlJ4xZ+HzXrzNuqbSQOBczHR0/fTbQLsJNzzWonDYgM65BqAL
         r0y6rVIa5Qh3xu2DXPHFKeWzaUwEID9XDLnxEFvdKZ/qjnduSvW4q3NZLHPBkw7zfkvi
         17ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836145; x=1799440945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=1S6fnEcgQDsre3rA7CAimIuzoeldxBQdzZolZFNu1yWC2/8P4hJy29b9OUycRNlgbs
         QIivzFCj+N3DAq+mCzc3v2OsB5G2HkZi9J9srn5ARGTXlXm217ulcYGiFa6jv/DWq5nS
         cGidJdy/9JW6Yhtmnid7XE9AnMO9N8xoWNoR6C5l1C2VYK02jTYUrixFfrxDXu7XvdTo
         DRiPlJvEjksyPLgAUACVaM8u64JLbiwLXyysCkLruBK3rCw3OoRgBMxM0hYQGoQgpb+V
         T2RFgkWI0Rs9rkgDUWf6tDAQQ0pNIQPluzNRX3ZRF5H8vk5jySrppA9O1RVybzTMgDt3
         Ldiw==
X-Forwarded-Encrypted: i=1; AL+hErEXhV4Ku1pEkeK3IV85ssUea5y6TxytrODhDTh/0ngAMlENDFDGYFT2F6+YzqBo8U/B2dGvV1LSyBKM@vger.kernel.org
X-Gm-Message-State: AB4q+uGwiXlDXUgue289RuZoYUl/Gq1dC/C8EzbGU9wLr1TgzUiIvPnD
	/dJZvD0KXcu8ZuFSsj4rAliH1VD7yg0LVSksWj7vw6CjivFhm8F2Fd4lTvUORX9ttuGJhfdi5Gj
	J8kXq1j/Dt/KUjmpYKAJT1XLcyrFX26Me8N7pjfTjXA==
X-Gm-Gg: AZFdTZdQXhvyoY6EqqgQMaiNub6qLrn/mmZu1g/keTswSx7ES9yxlNiVdEUZwISX8aP
	KgAAnLKrqjWXvBgVmEYX9k6P8dz5lfrTlfj5WvzMMXP0ZeJlN3fMkVPnnQyBZL1e2gZMSEGc+bS
	BMW2RppcGah5uJVumFc6K8943NRU7FsE1TfeGHfE7gKwmPWNUts4KxhQnI+DwV7vVJnmPkYbjDW
	luWPIk81Q+JyjskvUFvMGG6OdKrnf8MPA7ESPT092FSL1v3ZVgU1CMSsvuVJLfjvIqd5MkA4WXf
	KdkgmEKKsLLB/wcHnNByl0Fmtm0srQwhCDEZO/eIEpCjyPZgFmHdIOaFR8hGKLJsf0hzTd+3NOq
	NuFuccNzh2KtyVhb4I6DVFidpH7G71xxHlBQKB9bptnYVy8Z4P6r1Zr4kbA==
X-Received: by 2002:a05:6122:45b:b0:5f0:2b3a:3882 with SMTP id
 71dfb90a1353d-5f1f2416877mr4908233e0c.3.1798836145648; Fri, 01 Jan 2027
 12:42:25 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229193312.1130089-1-utkuerol71@gmail.com> <20261229194206.1132404-1-utkuerol71@gmail.com>
In-Reply-To: <20261229194206.1132404-1-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:42:14 +0100
X-Gm-Features: Aa3M54r31mamS4WQqnbQtvqQeZ7dvYDqhEPpxLVtrdI8EgjhsWNJ_VaczyHbII8
Message-ID: <CAM1=_QT8HVW4yBncPb5TfQ76tsw5S2T5kEyYvOF6CBfUVa6w3A@mail.gmail.com>
Subject: Re: [PATCH bpf v2] mips, bpf: Do not count a NULL-slot tail call in
 the MIPS32 JIT
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 9:59=E2=80=AFPM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_tail_call() decrements the tail call counter and writes it back
> before it checks whether the target slot is populated, so a tail call to
> an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
> checks the limit first but only counts a tail call once the target
> program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
> increment tailcall count when prog is NULL")).
>
> As a result, after MAX_TAIL_CALL_CNT (33) tail calls to empty slots the
> JIT refuses a subsequent valid tail call that the interpreter still runs.
> After 32 of them both still run it.
>
> Keep the decremented counter in a register and write it back only once
> the target program is known to be non-NULL, so the counter matches the
> interpreter.  Load the program pointer into the other temporary so that
> the counter does not have to be read again.  The same problem was fixed
> in the s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment
> tailcall count when prog is NULL") and in the powerpc64 JIT in
> commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
> when prog is NULL").

The 32-bit and 64-bit patches appear to address exactly the same
issue, but have different commit message titles and descriptions.
Could you submit them as a single patch series and use consistent
wording? This would make it clear that they are two
architecture-specific fixes for the same underlying bug.

Thanks,
Johan
