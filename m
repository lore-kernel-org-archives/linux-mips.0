Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998576;
	b=wiIyWc+Mpb4kCT9oewlGyIuucc/VGNOhz3Ev6WUSKuvlR+wsiUSRRERWiz0jIdKbEb3/
	 Xin/kSP7qXQpLQ2F/vTI/bNqGqVeRifZLs7SFqAo1K8DdSj1lLIuZ+JRD9hBd35HSrlJX
	 XB1LHfAGVliYWwftunNpqmO07tKlq04WNCoMEv5KWWlblAV7SfejnUspIC2f76KNbSTrh
	 N7YyZemlSOvNdCrEBgpZeE88JZD16RUzYOgCUVCb1j+Qz0Yb+EGNuDn4FfRozMS6lKrm7
	 HiqY1lhAJMBT8z64c47Z66b+M3ppQC+gk9R4Y+SHDihag8xrD91r2hVPZT8j4FuwHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998576;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7DwoC0siKTepgQygpVZQhfyde7E92vugIrI9NrOM5IA=;
	b=yEkbtSi5gYPc9e2RzjAibTf0acRzOGh6UITFg7TeSKcoxwSlSBgnRAXelgSo+8iS4Hss
	 JWNZcXuuf86AG5YCST+o1U0Q4IIfAKyNw4HKKcC6rkV23d/+9ybkr/zSM90DOC/Bz2+pL
	 h17JBno2H03l4lh89JqtghSSLtqWOxNwwH/wVboI6lltPybTsoBtb+BAL5JS7BP8ln4OG
	 Y8RQXqScL0+hJEi7zifjBiQ6I9CnNTragouoHv1bXBezqJNKjqVU6chRO7iDRCf4RqQCO
	 k78ZRUK4Kj9tQnSfgfrTzILL3ijFYUR+SBWo2gOVWJHOapWPq2iK47C+zxq9zkPfEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljoAXXY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E8A606A32D
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 14:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljoAXXY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8F71F00A06
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 14:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998576;
	bh=7DwoC0siKTepgQygpVZQhfyde7E92vugIrI9NrOM5IA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ljoAXXY8Rxa342kkOe2aIFozRf53EAWtNf2g5CzfIFdUI+6TpmX7gGk2i7LT9vvrM
	 eFXIz0Yh4EUR/hzOSBLqnFDSQUarQNkZjZbq6y9KMbeGtZ6lk10k91+S0P7M6wIvBU
	 iAxjsLVAbfYBnJRtKEaBjvDhdrrVUt2Dh+bEdSs1EM4F9ab9wYbIoxXApgs6CQDZ0J
	 Og4IuWrhsaxiFNcWPoRwlj0R2k/KAR+7hXV9SgKSo8ag2xkqjiBXkh093CYC2Bfzv0
	 6VZgt4351Cl3ZEhXsTJRZAWR8lBdGO2spCP4X4W/905Z2O1t8Bypcvljv29B9wPLA/
	 Qi65DZdOOXwnQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1124513e87.1
        for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 06:16:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrD+Wqcw6LM9cZ0pf/YaUyrDWvT1IAuwNfgEkBm68soPoTQ5Lu7zrTJE5GmADAct5HO4kgT/kL2vyb@vger.kernel.org
X-Gm-Message-State: AB4q+uEUH1QEOF4PN3K4y0xdPuI8ZxyND4BkxoOqzyyIwLazsc8ZN6ut
	ZekM0+VEchB4EwNTQjMzItEujM+YA9pcrtUbic0GZGX/G8GoPK3Jwrxpj/zdDOEOO1zNNhDNkPd
	OiEwRA1yCYkHFz9L3LpZgIIFf/U9Fwy0=
X-Received: by 2002:a05:6512:acc:b0:5bc:cc46:1849 with SMTP id
 2adb3069b0e04-5c505592322mr757358e87.54.1796998575285; Fri, 11 Dec 2026
 06:16:15 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <663677670b3423e5d0d99c2607bbd429a1aa3af7.1796928987.git.hns@goldelico.com>
In-Reply-To: <663677670b3423e5d0d99c2607bbd429a1aa3af7.1796928987.git.hns@goldelico.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:16:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLkNhb9E5e+qC4WAvbEtHgNkPUsFVBOSQ2O+aj7A_ezzgQ@mail.gmail.com>
X-Gm-Features: Aa3M54raiVvB3doCzPocjs3RlGr31iDdQKTYTAj8DKSqSCi4vWBS79Srwe97TfQ
Message-ID: <CAD++jLkNhb9E5e+qC4WAvbEtHgNkPUsFVBOSQ2O+aj7A_ezzgQ@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, linux-mips@vger.kernel.org, 
	linux-gpio@vger.kernel.org, letux-kernel@openphoenux.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:56=E2=80=AFPM H. Nikolaus Schaller <hns@goldelico=
.com> wrote:

> PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
> Correct the pin assignment according to the X2000 programming manual.
>
> Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
> Cc: stable@vger.kernel.org
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Already applied but thanks anyway!

Yours,
Linus Walleij
