Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748427;
	b=Y79I3Ciwto0ZsLRe4zM3GoaG8y1W0ZMCC1Jmp2jTTIt5Ass8/VRVKmEbPyu/3KxTKHoJ
	 z+2VgKuECiZg2uG0uORG1JbRZQr1w1KTMz7+9HtdFoBRMvmj14z+zbBljEkgOxcfXMAXd
	 QxZAItWXndpW2R+0Xc9lY7J6d7TVssNoxAl4r46FJlKFaV6ObAfT40XmPe779MlRkPo3p
	 VTzJ6NtXWPpW79FfzgMzgK2UQiAtGiYQLoIde7kUTrh6uNFzvaFsmlBDsV+3QFQCMbFkJ
	 8PcbO+nIpOhptNKUMVxJF5ZnWCVxs2Bg2Elmu6CynB4T4fCH5ffvRsxnj3ZA2XdKrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
	b=PN7suCgw3mc/u2n6ag4WY9LPa99QCmFCYIfyO7p6guIdjR4cAsgnUbtb8hqNzB/8qPmv
	 5o5/bdUVbgvtQ+8+q8iR1kjFfwKBP8bxOoOlIbaIzYt9xcAg7cioRZ+BAzOuMcwFvpP1s
	 Dq9u1j0qyI84aqX9qKAYztZkggVTzc3JL0EnutExmC6iiSfrRzg2wcSa3bO5OrtxOK2Eo
	 53kJG4Gn73K0CkdZv3oS2Br8DM/J77vTdSxWHZYVy6FH0LhRa7Ru0U1OHQpcBLjxDtBkF
	 ZqdDYUcb2SWRMkowXTSrNdTwYtmpcZ1OH+FIodZ3hOVjw4l4d585pl/zXNCHmW3JnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so+NEVLr;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D234606A31A
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 06:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D234606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so+NEVLr
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so801455b3a.3
        for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 22:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748427; x=1798353227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
        b=so+NEVLrKuwJi1vrdqRlA9Jr/w+sohED2Zqk9+eR/i45tUZr9vJaO4+Q35RykcKd/E
         8Kxl80P0+Snitq+N0S0dCmBYx7E/gJVCVR4eO/A4aBTBMg11r26nM3ug9RJ7jnczsiGd
         Shw+6L8c2oZA2O7CHZcWVafOItYg3yz/R+u54vKiOxOBXJdq/D2mbw0IzJN1dF78yB7Z
         Edd+HWx1CSajVtPAkHV6fcOP2Ed7dbG9Glqebk8IoQBJFSmH++ORA55W7JuZkDpswIs6
         6TZ1cJj1i3wKSbWDP+0GshLhykDoSUvJHxMb8IikxGSeOTFumCCRpt5GEQDBZYNra30h
         JCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748427; x=1798353227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
        b=1OIQcAwGVk3LwYJyra//kS32kGZfpLwZaiL1cK2IttCNDkMSL2uS++4tHy1qM+lvZk
         NHuCGlqfLVYlwaArFrfxC4mEEAUuGzCf71QPgoUNV23zBXe0qK6lNfGsv5Kect4qBSFc
         yFqwFaYdr5mgD0rERwjrkeemCvQ6Elp/05KesBj5eOJ5psTIbNPAIAR28Nx7IOTc2P8v
         ZwP64anzXUdm5I8fNEOsW5lx0hgZV+YOcztd/bcJuJaHGJQQ3RC7R3mrVmDr73+o1inq
         zAxiq5RopAkQPITfL10ulUkrpWrxW+uVSXAIkoyMxDcZKxSjDOlFJZ0jIPdimy8ELSN6
         gbhA==
X-Forwarded-Encrypted: i=1; AL+hErEz4E6DuPZLnsyZiaItxTKWczbH6xtDN26lTH5RGg2y8S5Xhs19ot5D+Kk40Cm5t0Ga2qvlar1/dFKB@vger.kernel.org
X-Gm-Message-State: AB4q+uG9rtYv1gmb7XwOoF1+YdWL46qpG8rc0U5/vqgAeRn4e0QSb9k0
	dD9cE2KDGTzHdUg0UOBwcC5xICQxTpS5Q6qE0m6AlFzRQpBeTahsKc7b
X-Gm-Gg: AZFdTZcP3tLMvPMxHzemplotpYJvmpiTlFxEecFnUTEzNcLXy6j/CUICoi49cWM/x54
	67b2LCfFXLOvXugVE0NLvCyy73x0C+LBGiFtbKGKMpuxwjtHnu4sGkwsQ61kHm/zE7JGvEBIb7t
	GLsWmCzwjFkwqL7CK2714P0RQyz5405L8aIhqC1KRiHqvHcYmqZ9dOZ3hqbRHbgITS9jTwSHH49
	8MKDa+nKRNJIgmt9uJZVI4pPRShNOFRkc4c3CNKt4WV4H29ZgSQfy7cj2Pc/zDGGNO3lj1WtcPm
	yRQYyL5xZyjZ1vRRpUoFvjwAXGXSJhqPTRIbto4GXNUDZyqxLnOW4eN3GVpc4ybpAFmCswhx9pI
	FXTRt9ntvVqzGxy+94RKYn1ZX0PJ1VyqF7YBhHgt67CiyA4en0UWgh8Ryiz1RJBAQWdN8OvqSqB
	1P4SvkN9kFQDe0Yc0mf2UwsNSwcXJC2U9Gauic5Ke+RQlx+g0bd4qc7Rcg6v3LBD7G7dhRtQwxk
	RumBfuciMmnvrfHW8NSjxcuERTXsSgYdw+bX0k2RN5G4TvQSgxDH9KAWQevkyNYspx/QGOfMjID
	rQdpeWDWB/Ifo5ouidDxHb2DxrDFCc09CbE/glmgoElDeWNCUCe5cv4=
X-Received: by 2002:a05:6a00:90aa:b0:8e0:c5fa:cd1 with SMTP id d2e1a72fcca58-8f2461269e7mr2788090b3a.57.1797748426651;
        Sat, 19 Dec 2026 22:33:46 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm2553998b3a.9.2026.12.19.22.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:33:45 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-mips@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	=?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: Re: [PATCH v2] MIPS: Make cpu_has_mips64r6 constant on 64-bit r6 kernels
Date: Sun, 20 Dec 2026 14:33:36 +0800
Message-Id: <20261220063336.1296074-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126055324.3562889-1-shingekinocore@gmail.com>
References: <20261126055324.3562889-1-shingekinocore@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Thomas,

Gentle ping on this v2. On 64-bit r6 kernels, it lets __fls() and
__ffs() use dclz instead of the C fallback. It still applies to
mips-next. Could you take a look?

Thanks,
Tzu-Ching
