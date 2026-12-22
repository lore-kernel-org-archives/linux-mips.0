Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966741;
	b=x3Toqc/X5FcDDy/bcqZ83t7f5Rygf1R17gRitKJPCXvQusDo3rUkYxz7zcMUqYLf/+gq
	 OqNOnpYbNNM3nS0kKRFKTNj1MQ4Jfw2XjMkb5RpXL0AnfT3wexBkCNt8JqgOsaQBSt8JH
	 NtwX1r03m/e82u1y8tX12elahg8gGrIVU3We79X3xS1BQD+3OIjYnOFAkXo2jaPN+olr9
	 OGuUvjwucA5zj/sJISzF9xnneS4o+VRanYh4+2/tcCHFbCFV0uZ1XTq/47xaiEim0fKxb
	 0hQfU3saL30qAyWjXt2iy6q57TW1M+a5ot96mNAcjANWeBF7eZEJ7tPRQO8VaiatCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
	b=YNx/RgD9kUt42LD84x1kmw9xLKQsYQXg7gu5VYvuf7OVnEQFrIeb6GeiOfbfUp+n/twT
	 d2KscTfxhm6Ang8zCTDHSIrNRF/rKuPDBW4CMr0Yy5YrTuLutGRVR7EnG2WPYEKW8UHmg
	 UgYlU4aDpvKC7KahVhteWtDtvOZas/WQtfLT/1l52EqHzwLqNcjRXwQV9vLgOVWA/bh9J
	 /rCqmqOvTHW35rUVnhDtN/8pFMlXDvJrVv7+PNBReMVtXYtdIejJkljKmn1Q/DNoUFkeu
	 QUo8tX4UXrzLR6RbAF/1LmaIUV8Kn0kydYtEMWFRjhTV1lISFoKR0CyoYUb3qKBFnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF5D606A69E
	for <linux-mips@vger.kernel.org>; Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF5D606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db2122e74dso560378137.1
        for <linux-mips@vger.kernel.org>; Tue, 22 Dec 2026 11:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966740; x=1798571540; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=WMJkovLPFQEmLCD9ypUnHWDemijgUnw30MeQrgw6HcY8MyWWB3rPvEB8bkYcWFgh1W
         yPKieCuCBQ6TGOyWRfcfZZrJXcNGfY/2NCmjqxU1z0fVOZksKqp3PD6m3PyoSJ7LRZbZ
         QZ7SeJUNVmLqE1aqe9knbK24A1nNaWQB4bwI9sv3K8b1rTKmU8ymFTJcnKIa0UmMNVyF
         D3djEYPNGNW8KQ7/euJ1K1sqqwv7Qh0GoocSN/rCTcM4wb2IqtZEU9Itsc/wEc6NxFAW
         GV3EL7iNTunpTF7T2qH8sl5u8z37lXzJCj0t3P+IHB+tlOtl16kLCrkYUFQo2tMisTxr
         ViEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966740; x=1798571540;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=OFD7fEevQnH+IlTYkW8yPSU4rKQFZDibxwcriH12LaV/MM06WecZ8Jc+8vV/5gClRx
         2HgksFRATLXzguA4D2i9KQqwBk/+kPhhzf9v/uj+RvoKDekqHyXavaKeM6WVb7V/nLK0
         4ODuuioxC2zX8im0M2N8qTOgZUhHcFmGLQeqDfXnn6jHtX+FU6Cwe/qps+ps8fmt/yB3
         MCVpFhLRMsHbW7/jFI4JGsI+dQPtIh8r4ftUvZdYtmxGm0i/+fL3Qim+WKJfOYyu/psM
         HWeDButxLB7f7YpJwKoRuJ4tXPPfxd6iTG58Lk7Kc0oUye0B0pncml0corB0BmDBDNtZ
         BPOA==
X-Forwarded-Encrypted: i=1; AL+hErExcGuaEWtup1DgFSqHh4rx0qb5LuUkGOSdr0aVqdWHGNPwkMc1cQz85PK8wK4pFXoV2Uy9O1hZ2Byh@vger.kernel.org
X-Gm-Message-State: AB4q+uFvkJ+34kCVF7nnt/t7WcV/oJ71Gld5sURyi75hhPZiz9cPWhxs
	+yUVCi7JbRZ5zp61c+DBgui0ViZEf+pgyQOo1VZ3/ou1s4rAMVg8hxy0
X-Gm-Gg: AZFdTZfZKiEDeGkZTHIY4LwZ+pogC/10qoXoYHfDvL47jWW85neTxjZGjl3tTM1cKYn
	HrUTaSKZiQWnc2rZGd0iAjoFDB8FW++96BEiIgsci04ZzX09spVHyKBjbeFn7HWUPpNjK8TaKtH
	6M8z/WnUJKmduK26RBX4tMQabeitKkisH5vl3svG3pSCdoiI2izdQohwRUUfl8pqjFOOcVKjvZW
	iWXFbpWTDEI7ErXcynwrYpP2Lpa/y+Yb4CUriTDTNJmH3xfXdORZD3mxKHIWhKtHaE2wNXZapZe
	uvLrc0FY75N/iozNLX30Ibyq2Dvy+UX8wjzRVNzssaY5CO8nR/vMDNHjXHWv9x591P5VQ9QduBk
	br+kqIfAttNFvgiaiDcTJWITwRC+I7B2JoKZnNBuGd924cRp7WIk/JjOIenZo4QIs5xK04/59AT
	Y7orqgnmgrfp/q9pxblQt/kLm6zdLz8rufc6ugP5E8T0NCmstGpdqLamP1YlOgSzz7ySmLldhWO
	eTnI1P/wlqIGAVrTv0DYGqwclR3UjfRUNdpe/bZPXh2mYPjmIkXyC9C6capxX6R2vRiM3Q3fkC8
	HNXNxQclKzoPzEDZGH12fUF8DA1AB8ruT4Ii/PdqvAFcVqbK2ZeArVMI6A2+gaA9CIKULaZFH2A
	JafDkxStx3uzq5A==
X-Received: by 2002:a05:6102:8501:20b0:7dd:9943:5974 with SMTP id ada2fe7eead31-7ddc0010fb8mr1031554137.18.1797966740167;
        Tue, 22 Dec 2026 11:12:20 -0800 (PST)
Received: from [192.168.1.181] ([170.205.167.19])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm3866071137.1.2026.12.22.11.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:12:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3aXkNW8CVUpi379TrarF4hbG"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: multipart/mixed; boundary="------------ZkyaUQuRpa0ggg5VYUMh90E6";
 protected-headers="v1"; hp="clear"
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>

--------------ZkyaUQuRpa0ggg5VYUMh90E6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Aliaksandr,

Thanks for reporting this!

On 12/22/26 10:50, Aliaksandr Samatyia via B4 Relay wrote:
> Hi,
>=20
> Nixpkgs builds kernels from an architecture defconfig and a shared set
> of distribution settings. Expanding the defconfig before applying those=

> settings can freeze a default. For example, if B defaults to A and both=

> are off in the expanded .config, enabling A later leaves B explicitly
> disabled. A fragment applied to the original seed lets B follow A.

Just noting that there's a caveat: B needs to be visible in the frontend
(have an active prompt).

Anyway, I've looked into how nix builds kernels, and in my opinion, the
fix belongs in the nixpkg:

Instead of converting the shared settings from nix format into a custom
format for the perl script to use, convert them into another defconfig
fragment, as the architecture settings already are. Then they can be
merged. (This is closer to what other distros do, like Debian [1])

So as an example, take these shared settings from common-config.nix:

    {
      NLS =3D yes;
      NLS_DEFAULT =3D freeform "utf8";
      NLS_UTF8 =3D module;
    }

and turn it into a Kconfig defconfig fragment (probably script this):

    CONFIG_NLS=3Dy
    CONFIG_NLS_DEFAULT=3D"utf8"
    CONFIG_NLS_UTF8=3Dm

Then, in the nixpkg, use '-m' with scripts/kconfig/merge_config.sh to
merge the architecture defconfig with these shared distribution settings
without evaluating defaults. *Then* you can use that perl script to
answer the prompts.

[1]
https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/bi=
n/kconfig.py

- Julian Braha

--------------ZkyaUQuRpa0ggg5VYUMh90E6--

--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCayrLkgUDAAAAAAAKCRDElYPCBXNxIIqY
AQCYSmgxe/JtYNqDw9bJWgtqrV7FR3ZHuxbFBDoLUQmbsAD/ab40+Wbt1XW+sUR9+glKvB4PE/MO
0kY+xJTpIbth/gU=
=xyBx
-----END PGP SIGNATURE-----

--------------3aXkNW8CVUpi379TrarF4hbG--
