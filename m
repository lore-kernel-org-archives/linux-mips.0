Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443211;
	b=b/20t0fpRG+W0bfNeAiARfbQN8Wcy6oA2AtmCXe1EhrAX92dTR29/7aypEUqpy+gDhHL
	 i8A30eZwfimejbXuLuMbWGwgyM6Cld1OTOf3D4J+iEY4rGEXznuMIUbelRZ6RheAlsVls
	 T9AMfovt2oGY1CJWulAU43KBLnUyDfGWKHv9mbmrIjpAAbZqhzFuD05l99AeELrBtcxAL
	 TJnqaboZik4JsJdaOviOuQaldmywgl+xsODlWolGXc9jZ/DJ5M4mS8SetyEHfhkGEfOZE
	 bYnFAOeZAmicpL/TLkrdys35KJEuTgGF0BBW9p0+o0UaazXP+CyECHdAM10P9gboZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
	b=rwQJbqW5UZ6+pcu0CdYiFqfF3KXGwFF7wSZaJTk/PHWx6L5EZsTHjrbQ2cnL/yKQmoCv
	 YOcNtsfayoVsZxzGGg1ZeWzweWh/eesivOeoicbtG76lCrzVPcVJW2P6ZwiQcI6+XgvpY
	 1DgnDniA8iUmPEwQOyPimjlR0vMn5dx+4QwRDVQmISVRba/gCz+ALARr8UlMnoemL+Pl2
	 sytfxEgm159VCZQgH+b20JgI4cQEYI9/PxMvR5phw8gepMRw482PvxL0ZLrmyzxFXLYKv
	 zxBnFug8wKHHItZat2PlKdOQMDTJmRIIGcrXXR+estpQI9Fq6QRsxtdfmCZe9buDqXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35274606A684
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 07:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35274606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1071101f8f.2
        for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443209; x=1799048009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=Om+GLlOQJS9ab4ERmafqBdICyJAkBQ73zLCE8yX03rBni22fpbeMFM4hpvewggKn6o
         KzGx25r2HjMQqodF5ludiztgSmqQ0mhS+wa6WPqCir9eHaMkKxmJAQm+yyOCd95WUnP0
         Lb3sTHrtyqgFhSxEDmc8UkG0o8mepcM41Hp5/kQnoMPK7bhNAUjzCvBsS7znPLGYQ/hW
         OSSqvmjU5E1p7e/jIL43Fui7RdYpHaO1vuNZ9/CmFdU755KK5fSUiPiPlNym3DIvLN6X
         a/uxegnbRF8qCeAMFZv8VpWTmzhFyqMTlV+25cEkT+GYmxz5ab6X+F28f/UMeIMF/tvx
         UmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443209; x=1799048009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=Ljoc1ES1HboI/3zZl55Jw12MwdHhvqZb+GPUUGBorGvNJYGy7mep5eybqSrqv8kRZP
         vquWvKI68kUIXM/cXWE72C11t6r166JpxSGFE7URK94ra51IGHL1ELLCl6N+xOb51aWo
         n3Bvj3RhyvK4Dhg6Zr5+tbRW9S9VcK64Ai/T1QLsaT7NKi108DcVc5Pc5fVvaOlx5Eio
         n4RmU7PvosQL4OWVG0Eo34bQTKXQMGPdlLbPzZuaKmLXcy6AgMtj3Qp5dmO8gLZSpnhg
         liccCwTH2s2fB2+8DMcXVSmf3U9+iI2UuLmt8LUTzW7Yk6TizmBEi9r6mg9lczk+QucZ
         1SMQ==
X-Forwarded-Encrypted: i=1; AL+hErGljHVPJ8ZCl0gy/0H4kfQAwt4FFXFNTEFkH9dumTl6Gi+SDhJrrIPE4fd1sEpQKLs5yi6yKgovdlJK@vger.kernel.org
X-Gm-Message-State: AB4q+uEVHHn30Xg5wcdLQztFDLIB/3EsjCEGyeHFIWTAmRNcWQwms3S9
	iVtBftFUV22zp+7E46UtO3Uo5cGbGRht2kZorweXgqtgI38u2Q5RzbND
X-Gm-Gg: AZFdTZfY6nqgq1JdcuQO5UvEN1bJJ0kmeHd/VI0flOg0Sba7FC8h0k0q6AK+78kXTAN
	pafvwWLTFE6m5H4ZEyxSXy7ZM7huir8w40bk9pXx7u8r+MQ63Iuxo13yd1FjQBB+D7low2aUT87
	EiDKM4D+vnBNORUMs5ebw5C7dI+Dc5cpsWJYYBcGoiTfW/ZK1Beugx3DrJiPktPr4E4l61qmEl+
	cib4x8/MQ/w9fdgI0j5Vva2r0NBAF20lhxd0ilgNfScUqblAN7q2f2WN8guYTsORBOBBP4mUkMo
	PO1Taoaw8HZlRKSsGeWSKhLcJcHaGtyjJsmBNOZeBq2CAnRuTFrV8Hm7zxlZKFIw69nUhe8Bvym
	eKDRmEEJiTzd+WwFlPAIk7kUyIR7tkSagXXsD9Cwp/+utgeVdXv0JEfyEZSd3/I/cdtFBzz42gU
	XR8iBEkacInKYo1bxvHUUHgcn1wR9orU3rRnoKuUQYsXuYFnsy4uM+sCEql7fRU3wHeNQzwiMy2
	aeBujDokeL8lWDicNJgQW9pmTp3dn9SaEdsPOJeNhetCP/kNeh6Nz/hgc54B8s4LVahn405DXlC
	pVRRtrKX0Oh11vjl7dwJuO+Fd4l0SxSjUX8LtsZYO3dnL/DHb6jZhyHpuSZybvftXB1hnWeFqJH
	LYSDWm2CmQtFSZwBGHvYUhF03E547QaLuJxP0s0XInNr4EEj4M/DthHRpSnJ2TlFPN3kM5BFZcD
	CP+HsmyS+NKwbk4UcAtxJLI5iclys55w/WEhtTig8RXvIbh1Vcvqs0pJXjsfMBQwk+WqCIdKGGb
	+KJgYsjfKiXCP0RFeIHjBI=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr31730108f8f.32.1798443209388;
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm36545219f8f.32.2026.12.27.23.33.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 28 Dec 2026 08:33:27 +0100
Message-ID: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221171316.1184659-170-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-170-sashal@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 11:51:25AM -0500, Sasha Levin wrote:
> [ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

Hi Sasha,

could you please queue these five commits for 6.6 and newer, in this
order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

a2710072ddec ("bpf, mips: Factor out div/mod emission helpers")
668508db5ecb ("MIPS: uasm: Add signed div/mod and sign-extension emitters")
47c26a8570d1 ("bpf, mips: Add support for BPF_SDIV and BPF_SMOD")
86187bd3cd5a ("bpf, mips: Factor register moves into helpers")
07ebb8c386d3 ("bpf, mips: Add support for BPF_MOVSX in the JITs")

The MIPS JIT silently emits unsigned operations for SDIV/SMOD and
plain moves for MOVSX, producing wrong results.

All seven patches apply cleanly to 6.6.166, 6.12.123, 6.18.71 and 7.3.11.

I ran test_bpf with the JIT enabled on 6.6.159, 6.12.122, 6.18.68 and
7.3.10 in QEMU (Malta, 32-bit BE and 64-bit LE). Without these five
commits, 11 to 19 tests returned wrong results. With all seven, none did.

On 6.6, I used lib/test_bpf.c from 6.12 with the missing macros added.
Three MEMSX tests still fail due to the lack of interpreter fallback
for unsupported instructions on 6.6.

Thanks,
Josef
