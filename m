Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796972270;
	b=R+akNjR3IOVr2VWKQuO1p5iVOXes7YTvPH5ZaDtZrp7D7nP6u4D7A7Yeciu+w+WXoxZb
	 11UT7aTRGJgNSWZLypwu/oBR1QjpdxPYQX3vNk3XfPTqq6LWGIkBo6OG+vH/4AgL6Ha4z
	 mxHLLLb8JsAn0VYQYHd4GLucas8TZw36AzIah+XcjOxet7D6EASWeML1amy8X19Anv3q3
	 19kZdGiMxQuYX1snNnY5/uS9IG+E6YjOC3UHPOlX/z6sACorW6hO6nMfE86z/K/Jsobjy
	 +qdNEHIOkr2KyqELixUIPGRICC5t619Lk36TGf/Dw7KrRrDSWZeqwQn8HeXY7A0Yfdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
	b=TpbTCQvI0sMHoVZkFtFzduRnvMOkvB82xL4JUGjVh9zn7LofMLRaKZwCYN2DcP5r7apS
	 l5frzvtVxI6Eh3DZCwe4M9mxn8rGNjfr7NzsGC4FpPjb8q/GgJnlXO5Xmh0ZOeC2LyoF9
	 DF7ZwwmZsJw8fGdjWxWT+ne2EH3BrwhpH+XkwqECX3l7DgIWWtqB4vhwZgmS+zmbbV1yL
	 I5xpEhzMLFD8E/Wx9MzSmlfKMfqaF0TgvBd3W9BSXQRbA3yX0su9QZeaAgwA3/VnZAnDb
	 VaolA0Ry6+IJLW8SgX2GV+LnhQ7M4EsuU0Baw87rH8cHfVc0c2XAoaxWXLRyhIFoSzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZxhS6Hd;
	arc=fail smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E7D606A31A
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 06:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZxhS6Hd
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce175672d40so271734a12.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 22:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796972269; cv=none;
        d=google.com; s=arc-20260327;
        b=ro7sJtOdCxfcPs3dj74ZF1YKpx9Mww7GJ3BHAmzx2yobiMFXuObBMRRA1e471VWlUa
         MoOBoPUCj/o8IbxtDknG3K26ddYpShZzKyYreA0CBM/MurpJU1e2ZKcfV8Elq/ytfezD
         0LnhuQarg+8obibvtco4WGqO7Y4u3P4JgOm2jfn2jalCsFaPmeU6j1DJ0xH0MbV1j6Be
         ejfLjPWQNBSks4WI3zSVZhADGvvMvcUWJNMEx/6HfjDT7d9+e/0IZy3eT163h7TOMR5v
         k43ulBfF0oHSZiC5X5uHIEgH+godq9RB+Z35fzCXct8Q5aqHyO1tRU+EpEL5+aoQTN8S
         T8DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        fh=E55cge+W7VLT8RCIUoB2IuhAzKZkgdggng1kf19FiKI=;
        b=CqNes43NHx7IgARVrp0G0PkOHy69D80Hddp7ZGqprX5qr+m8wXd+mu2mMhp9oK46Mv
         t77nGs3zxYEW+StIEVSIulDwvlCzbVgAaAg3UjjfGjwicxoehYsetbofXgtF4rVsN8uI
         WZXgTzat2PiND+2ahno1WiC96ui+QdEIFeyKZIeeEYNORkzgGge1AgXcpZhoBXYXgMar
         EMVJwaHQ1MYSUHoGKQRy3dYnCZmGOWxH0mcM41NDdrlt3sNR8g6EFkY0YdZoO7JAkci9
         u99tf99PzRIlh4U02JFU01oKlN1dvcc9iRY9+oWf31WbWojU/9PeuuJHafvZdtTXlkW9
         XOLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972269; x=1797577069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        b=sZxhS6HdoQ8/hKthcTWIvXxonqVSJY+6VVFGOszBX2eKDsaoR8+Gg6kWiikjX/Ila3
         M1yCJXq7FU/rz5rFu37JJwZXD8IPEiwbvrb6MmFhisr6fhrf6HGCHjXBdoD3F+9fkAy7
         6usEeQGaIEiPVqpLKKy/qhe3MO66nrBB9q3qBrAryDtvLp3Jcos/MBUtM8AvnYuwJ3IK
         Xhw49fPftN+dsVrGc2LwlhWsavxQ2WfCyqCQ+oEbIjsnq+1GbTzAddsPeRNUtTCuynnu
         5KX7ekpORgp6UUC5586WcsU4w4LsEpM6kL3oGxSwiZDQp79XnENjqQItGCWfWGuve/ha
         ETrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972269; x=1797577069;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jF2bnZScYRY63FsK93RAQgNwe98pWNK8nrZh3QI5FqU=;
        b=K2Xn8pKR9UeMCl3hFFSOcC3y7frog5vZg8fvLb+FGxqpTcIx0N49B+u4BNrC8JdwDr
         pbxiAoelqgHMBXUErOvzs4zgT73hj5Aa8mFmocPVYS21NzUA/8XCftyJw+sC4YZD+JTg
         2VVh6WhDHLPvj+fuEXWzYLz64FC+ThXV/SzscFDt5he2C/LwVb5z/boG9Er4E2C+Wa1c
         FKVbu8yqcxARjWaBy7WsT2LTZb4nDsfTSzsh9T6cl8esEkEt0IiVgId1W36aPIx+AO45
         5xW2Xcq4Th+bE2FOUCMM+vP6xmakr57/fB0tljP+UAJB4Rc4XhsHpy/UYEQ0o2UE5rru
         qwFA==
X-Forwarded-Encrypted: i=1; AL+hErFhN90ryjcCOg0rpuf1UVV9FCWVoQWGPKcOptdJi7zoHPu2+IrPM7vJbZhEU/PnlKwyo+lRMJkYJerK@vger.kernel.org
X-Gm-Message-State: APuU4Z+p/4UEi8glimJwCdBXvIN7S4TIYubrn045ATYRMySOWMQ6tKfC
	auRbBBkkqJ9UsvmLP0vOHvUOVfDtruGKYgpFe2S2G2x0cTOYMCWZAMOizFBWA6I30qoCDRMLguw
	EaHmLbajNFIjD5rv9VsTE0U3rd1kiq38=
X-Gm-Gg: AZFdTZc+VAhi20U5UJaqnXRbv0A/towA9q8q4VlA4XwpmkU5eDanjZtvjZBNIMZfBSW
	YOWJaBHXq1hc2q7v2t8YP4GHdwJ6pxvbo/CObjOem26r2MrFePnFCW1kyOcmtpZsGdnBDCD62v/
	CWfs7BNk2X7GT4bNmw5uarIz3Wo9bSnaebD1AaN7o5AeXu+SQPisa6VKuFILRadM/SmMA8l9J2L
	xJCq7K+U7Q8WRQceokCQxEzJbEQjMjzgx9KMpOTnqasKI/rxMUcKLDKw6ULsOPh6HdowIrpnHZU
	WcGV+aUmW0zZGQw5/i4pRoBQENkz9G/xkF3xSudd95VzClTgPCJVxZpQKWBw3UxIcvrQpbYiQnz
	82Gsps6N4tbMaig3oo6fqAR1CioqmWl4hFSWkOYvrqko4dYsrXDPbYhmqMEpkD67+WLYKRu7mxP
	fE21vkpqApt11p+lVyGlLrTwrgoa8FtnNsf03Vb21fKS452YNxJw==
X-Received: by 2002:a05:6372:45a7:b0:3e2:9025:5c50 with SMTP id
 adf61e73a8af0-41f32488a48mr1804471637.24.1796972269097; Thu, 10 Dec 2026
 22:57:49 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
In-Reply-To: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
From: Manuel Lauss <manuel.lauss@gmail.com>
Date: Fri, 11 Dec 2026 07:57:13 +0100
X-Gm-Features: Aa3M54r_F2sSWbxFkCXVnbFeGOutNbspk1-y7BYKoasZezLN0TbEqdTuZfSK2cU
Message-ID: <CAOLZvyH7eXoL8GBJfu5C0gmsSGb+FmxzSJNBfW1eNNJSb0ViuQ@mail.gmail.com>
Subject: Re: [PATCH] MIPS: alchemy: Fix double free on devboard device
 registration failure
To: zzjas98@gmail.com
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Mon, Dec 7, 2026 at 9:29=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
> When platform_device_add() fails, db1x_register_pcmcia_socket() and
> db1x_register_norflash() call platform_device_put(), whose release
> callback frees the resource array and platform data attached to the
> device, and then fall through to kfree() the same buffers again.

Really?  platform_device_put() does a kfree() on the
platform_device.resource pointer?
What if this is an object on the stack, as it most of the times is?

It has been a lot of years since I initially wrote this code, so
things might have
changed in the kernel API,.   I've also never seen this path fail on any of=
 my
testboards.


Manuel
