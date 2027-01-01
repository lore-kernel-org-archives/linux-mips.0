Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845860;
	b=mPWxMXkOGH79FPXFVnfRCFMoQxxdqxoCcqhEJyGQLmsy3I4blU37PTwSx7a0TECXVcwl
	 wAegAm1J0b0qmFIA70NmE1H7GF1fRZEhrjhaviAUhd5+O7Q5M5zcnuGb+Eu3khJhLPAzG
	 B12OqITU5F7cIVK3hGHinr2ib9KRrpPx78C6MGrcU1f15Xds6wmqSKFXuePOhL4+uuxJo
	 WD85s6tT1TZasf7gkDbwXcynVUtSuMJ0qBvJcDlQiAgdboQcxU8qLRm+XwPAogZzqSejO
	 buT5iDJg76zd59zskl4t51sDQFMPhq7KKk1E3d8AhFyZDefIwp5J+q8gPGCdQ8ebO8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
	b=EnmoTSmuznMoDuJILWdpCP+E2LjTfr2WhtZG2CaVo+VFy/8HGjd4eWgQ027Jw0y+5o8Q
	 QhRey/p2KHc6I98SPjp2/oucfv2961odwjErQNQ2lngxdjUjxTM2m4YgXcW8hp9nAPlJj
	 mcwj4TKM79NtTRKgGzQN7e8SUv0DOO12QC95czo8/cJHJPbK/SENA12Lji9hyTUZ9BjIc
	 QqfUs67Y4QI00s+xbbZ6kiha6Bhp904qHisSSx6yMwkaknGTXSwo4dQSi+nJ/Lx91dOjk
	 /LFlnKY4cAk4HkW3kPgYow0TwbTqPWERk+3p+HN8Mh/s8zA52XJdVQzuJFFEEJ2RrhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB86606A683
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 23:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB86606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dd7673d449so4083228137.2
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 15:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845859; cv=none;
        d=google.com; s=arc-20260327;
        b=eMYOHr5BW8LCF661gwBgF0VKW2s6Fk747FhxeVZwdOOhus7IuYYWywAk//reML0DS3
         zIM1SWqvXJ2kRGG4LYzZ2PUuzReZmR+/rl3EsPGj7rl+g82NuM7nMs1RVY2ZDfbI8gSY
         VzgeFOpfQM3tE2CcieXkekaZCWV2HMtclm/XFFErkcG1Wmg9dhL4NUVhFGkM9EkssMjm
         tmagLEQ2idiz5G/t17vboYd6KzIEKxUe7z1g+YKOcK+3yBARl2bxzRZfOCoXialMQ7HS
         0L0/B/0SlWTWPxFXgw9X+Xpqb0BVZk7OFstSaV2823cOWuvDXpWRymOsJox5ZChX8NdW
         ztJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        fh=ShI2TJ1N+wCoJYPv9ddYybQfoyA5N4BQi1a3tBuonOs=;
        b=XScWdHGSjp9yZDc7TlcVtfGMHISQLPP8DagHWccNzNvRuYgfcdH6TCbFZMRMrl8yHs
         +GhWTwmmvIW6AH3Vgz0a5jWLXbHfBtIF6Jw5YPq0/nKXT+2/dvQFsWqFizX6Ts5DqSCm
         eFqTpYOKmdGoytXzU5vmskoS4QC2t9t+mJxuaX50Ro4X1hDSkFa5IK0wa7MoTjQhj1K3
         eD0WhsBQA/zXY1IDQdE5bFs8ppbtXRwxqI/aoQ7l+B/ZkRO7emEWYyBIvN5dN/zEBNUd
         xQc+X9CN5FxfFEVaA0WWcT6N2Dp93PalFfNjBXcDoJifFAEWscoPwTmNJsAR2Yczfu/h
         B4Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845859; x=1799450659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=mSdtSGDDlBBxmj/B+SUjKi/d+h8gx9lrgUnMNLfpJ1mT0W+xoHhT+N+9KfeZ6gU/qC
         AVwbA/MQnw66b5F7seZLGkWw6fO0b12pKHhYwrqqM98UL5c6L+N8u2oIrxYKfs2VmVUb
         01q17WyQrJU3svy+I09Lpbturq7D7KIWlWFSdYXEmLBCtHqPu2sbQDaG0frNXCDXexmY
         vLte4OP3FM2T6wENkd3j3C5wRh/G3MIrnIh6GMLLygypXoxoSKcdax+2nfzXg7XLbN/k
         Y570KHcqsFKj5qtz+D/uF2PLx9D5Fk28ZT8flEp9PVKImPLPUVBOhcSKyMB+SX24dSwr
         pPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845859; x=1799450659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=dv4KK9up7NvWKi7sxDfQGC+EAPoazwWd/qiZc33t/deaI/PkCbvP6LlyFVT6et8L6Z
         IXXvo9n7d/soxZasz23degY8b2YVI1KOqQXs7JI0AVjpktbgI9JshHqGBVe79iG43nte
         5wpnDWQd77WzGVLOTBEkoXjR/Qtg42ng5e7QOalRpHOKDF4b1vwqXyoNlpO+peZxsU+N
         d1NKH0Bwe4sj/3auCg9KqymmdwtKksa7pAoUU9VSfAoqOJg/J7pj4LM2L80dkW7kcq83
         7xyQOdArgte2D+KRA0ZtIQumr4AZ/W8Ltl29C4qv4epeZz3Z5NP08yBZULmHmIYL94la
         cA6g==
X-Forwarded-Encrypted: i=1; AL+hErES7Urb7eo8gFplVHv15RcyLfdlk6qszS8G0RynyHE+yRolbwJSHgZdZS4NVP9IMGIK6CHj47xFNzuV@vger.kernel.org
X-Gm-Message-State: AB4q+uEILdIs+67TjPRdtEqA0vPRJkH6ebQlWf6m1TMsYxQAFsYIuBOu
	YMH5YuGPbN5DxdkgTd9FtQR5QDCroXKiEj6VW5dDc7HOqW9Efxn/R27QiCGE1BufC92/MIvgbZB
	ZdAQ9o4FySyMxOubIZGJIDleIkQkd4XkdCxctI8Gv6A==
X-Gm-Gg: AZFdTZfRrV4ahnKyqjI/9ggGwM/krvv+meL8UeSHEfCUSZYUhK8TAXaYPDBbWhRp3Bo
	7sVRiS/+38MQIyRrJ8FGKQKpeo5xyHzOrTq/DBc2qSc90yRJe3Xwd7n0VeDlBrpxgFxSSrvx9o9
	KOghfbSBuARn3feXs7Qzm2rJ81bHkIA5UwbIRatdPAORD+zU6oJ8m1hlD/lmiNPLl02D9/WQj+K
	RfabdINCNew94siOssutL0hMGi65NPCxw2XyK3OJG6yPM3HBqzHDcKiwtgi5ocUPBNm3b4YmE4b
	K3dnjLdOPzqNw0ZeBT5lbo+0tW08BZtCrIo+6WzXyvbo0R4Q/zAVuDzNyNqbj3KBPSbLRA+WoSg
	/T2u2rSKR5IzSyXQd3aMUVwSrtcgjSc2JbmtVzl7UDSx7rZKkOwmm6fmCqw==
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id
 ada2fe7eead31-7ddc00a2151mr10096968137.22.1798845859292; Fri, 01 Jan 2027
 15:24:19 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-3-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-3-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:24:08 +0100
X-Gm-Features: Aa3M54qSURpscF3i7beJxnJ8463NK5FQh8DCUe6S339xWd03uYyv84xjhFAkVSg
Message-ID: <CAM1=_QSKAkreUVYDoERq=BfWo=AbZjFeEenu6yt+hKnu42OMCA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail
 call index
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> The index of a tail call is a u32: the interpreter and most other JITs
> ignore the high word of R3. The mips64 JIT compares the whole register wi=
th
> max_entries, so a tail call with a valid index and a non-zero high word
> falls through instead of reaching the target. An out-of-bounds access is
> not possible.
>
> Zero extend the index first. R3 is clobbered by the call anyway.

Please clarify the statement that R3 is clobbered by the call.

> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mips64=
el
> (malta) with BPF_JIT_ALWAYS_ON=3Dn: with index 1 and a high word of 1 or
> 0xffffffff, the JIT did not reach the target before, and does after.

Please add a selftest for this if there is not one already. It should
verify that a tail call succeeds when the index has a valid low 32-bit
value but nonzero upper 32 bits.
