Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070520;
	b=sT1qlfJmr+7kdpHn364REzDkgNC3/6vdZ4/kcEFjoGOpFiSsoobs9oyP62F+Hz1Vz49S
	 QsGnpP7l5Ae+7nOkkO2kiWruNnTy2qzL/hzqIGvwp3JQNiLgEe9bJMyJGd0jw/zcrZcqo
	 nezbUS4Sfbj70CsIRpeYaTeHpAoCZ8u8LtpUW9LyLVT9UsD8z8vh6oSg2HcTr8Mv7jQoD
	 rcQ07+4ATXpbyiqxK6wOkOnSdphVB7bQ1OCZzJZhAaLSq3dr7zxh5Fi8azi4v3Glns9Xq
	 aNIhOb4YuWXdGNSUMDgB+8QhJtSLeAjcdOgd15eNwyTxM8idphoTiBuZbLVn9nQfDTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
	b=5GbLmYSNqjXxDIL1ofP0x0m/F9xfBuWCvI9mtG8o8w3IKCG8l1qXTgGT3qziLJBxlgFZ
	 uBkV+7lIgxrVQlLOXkK9CSPg8EDpyRtiqUC/Cf4QhdIfW8SxYwqTHIjM/u/iJngOkKQ7V
	 9gYt0S43tSQawIY1C2f9cOpxU7f3EVYt+2es0zBxOzEkqr64HRn/U2Ib8YdvBupCxs9uY
	 fiZo5Ms2CdyrSbjPtCK7Tr48B7CywA9eCpYincSTujWClOyusDMN0D+tKz1ZOn9S/IpAg
	 4HVprxLPDdeSRhWDmoh2EhEb2zggNeuRPA6/YyCsc3i0RJxlz9vSX52dBjVzaIut+HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE66606A331
	for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 10:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE66606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so330521166b.0
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 02:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797070518; cv=none;
        d=google.com; s=arc-20260327;
        b=nW9y7ugAhLpTu+mK14/OGWy0zq9xCtN5YRH/M2fHmFAvdPSJbSNuFgQhne0hnUdH5m
         JDm0wntkW5dx37DX9n1OOZCmUznrE30cuThnjpjFuuJ3Rg0vsFY5AXS5020EDa3st7+n
         LRZXva8SSUCSAMLJOEA0uiy6kDqHcd7zb0SNONVjf4/5oji6iJIT1NY0kd1jCbe2OfwR
         k/2Ad1OrRkceIoUSuawFXoJOoY83uo+qnEWJUrFM2rCRSPee3ukQ6kAjwq+ty/vvJijY
         5OgeP3qzqRzikCID8KcX/4RjHnYp0wZ7l0N+YA0fpXqhPU9bKGVHzo+/jSTodqKkr6VI
         df1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        fh=mG2RCuIId8F3WOsRBpXM37PAC8cjE8L9xj5xWOtjt5w=;
        b=dM4+pIuk5UHgP1GjDkPyjBmV48f+mFjgnU4MC3C5NpGcM5HF18VdpNPz62n4V8y3T3
         qZHOq095etqcPbIPyEi/73ryBSb/ip2bjO/hTzz3zTcL0/Oy4iCa19NvM2XvkPdPEhdl
         4ahWF8yMBmCwSDJxx9u3RStJLbCeHJ3hvZZXZjQNPbYhW9h0aw3Iscwn4kwkNTAAf9Mg
         ZFOOJde2Xz7D7VloFDs5Q5m19DsLORv9dctL/peC/uUFMsKrHwfPhcjPxMvp6nvMFlG4
         p6ZLT5ei+ZgKUcgSzrRoCGS3UOeecCjGMz+bo6sYM0rSjnc2/Si0AxxVyPkM03pVNdS1
         c/LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070518; x=1797675318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=ewcYUQgUE5kkbhqVsphYEh7ggbFpMeICgAGH9O2d/eIDkqGVEJGuZ3p4LzqZ061m/K
         MjO7jnA4Gs9xC95wbYBlMIpr4oNEx9AXkbcAS3QFJRZ7qbJEO3TUpGvhA5XLfKVcgVPx
         HLMsj/c+EUdyYv/ktLIkXwGNaVN//jwNuXoSHcumj6xL2QDnzTJliGK0dYKLK9EVLptd
         r6WwDMAmFvpExSnwGmHwhqwxi8BJtXjsiX7nDo3CBlwTwNp1hjIRJWKhLEsoW4Z9FQCg
         dFetGUwxsgVZFrNO+pELZYbywnltv9NikN9EnAh6vGkIwKnevEDpfcmRTDGCvbu5WHaL
         EzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070518; x=1797675318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=Ky3qs8SYe7HDdVWUHhS4j1VjTWhs0p2TDccc6igIhDwQfespO5xeHOs3AAKSpfm/eL
         RUNqUle7R5WlDXZdVf8sJmK3s+2akjLoyU1Ianx1t/efouVUuB+EW5MS0dqNtY7xU9kQ
         Fj9rUJo8DHP9oNvIPIRzmqXNWOXNd74q7cmDRCIvaWAq7H5Ylz9zxkUsSaT5WpFMiubd
         FD9xEvsG95kAfbarmUvMksCrx9QVcVsqF2ZFw0M/HH5eT2lc6myL3v4ErCG2Xf3AJ+CN
         s2LdwRVqNhYB3LnUQ72XodnPWVpIedrE+9PEaW+3zRZmhktGGR61z5PkGB4EbOfsCH6J
         h6RQ==
X-Forwarded-Encrypted: i=1; AL+hErHi2vPt7TsKRtj/JtJzcp8NGpvTsEvXgz3yyGDMRgend6JmBvAvEH94a9QIHCdluvED1HKFyTFB9QUi@vger.kernel.org
X-Gm-Message-State: AB4q+uHsFto5lnCLqdtbZhLqgwmP0ZJs7/ecwo2Gw6ZY5CXADQBXD6dH
	4Byg27ao2kzyZpW+qLNsJvtFglzJmR37chEgEqAGIWc8J+9E+OHynPHvODexS+rJFagoj/h3QP8
	r9nQL8vfGmCyVmOEsbCfbThvo9zzY4UjwN4DwO/j9BQ==
X-Gm-Gg: AZFdTZdtwhLA6Zr5XfVIqVavxqp872wdoWIKsMpQOGYafXj00bpzvPAdy/mo0CERHLM
	PirCYnf70T1RxavZHWtiyNYt+Ivlxdr4s1XNMQBP+Ed6XG0NsxlPwq88IAuQQwgn0GhHKHeHe2E
	1cZ+upwV3CG2GKFoEOI9zZVUoZBlvTPMl6DYgYvL94ToxJCTweRCWbXy5fELHPAiKPAYwi59+3M
	cOJEb1PR8jQQGFEJ3k7LLTnF80jBZ6Apd0Op2HmX77SZuXi9L2HrK021Dq87fWI405JXuSGHHcJ
	yZ7MBJzDY2rzoSW6bzU429+xdeseZA53mc6nWMfO5hll00sSdTtnCknmSnMwdELEpqLnNgIQNuB
	shyfpdQHGj92tLeE1mPP5a6oSUlLxR8oFDyVxvoyoSQFcnVIkpNHQ8pOdim6Wd3XA3LuX9Fjsbd
	DGX+LCE1CwEHy/8j/ERwr27zs=
X-Received: by 2002:a17:907:c1e:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c55f397ef5cmr35550966b.23.1797070517763; Sat, 12 Dec 2026
 02:15:17 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com> <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sat, 12 Dec 2026 11:15:06 +0100
X-Gm-Features: Aa3M54ozgl9CsULpABh_o-zG2sLuxFCjpsdypqSfTOoIl-OsmUMFqT4V3BJLaMc
Message-ID: <CA+=Fv5R-OmUyHoUZbA9N8qGRTdgGDXr5OoqxPCGp1MR6ktMbMQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] uapi: serial: define framed transmit message ioctls
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "David S. Miller" <davem@davemloft.net>, 
	Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, 
	linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-api@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-alpha@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-sh@vger.kernel.org, 
	sparclinux@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi James,

On Thu, Dec 10, 2026 at 8:28=E2=80=AFPM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> Some serial protocols treat an idle interval as an in-band frame
> delimiter. Ordinary writes cannot express an atomic sequence of frames
> with delays measured from physical transmitter completion.
>
> Define ioctls for submitting ordered opaque transmit frames.
> Each transfer has a post-TEMT guard and an optional minimum duration from
> frame start to its completed boundary. A capability ioctl reports the
> supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
> the driver can preserve the framed contract with standard Linux RS-485
> mode enabled.
>
> Use aligned 64-bit fields so native and compat tasks share one layout.
> Reserve flag and padding fields for compatible extensions.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
>  arch/mips/include/uapi/asm/ioctls.h    |  2 ++
>  arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
>  arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
>  arch/sh/include/uapi/asm/ioctls.h      |  2 ++
>  arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
>  arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
>  include/uapi/asm-generic/ioctls.h      |  2 ++
>  include/uapi/linux/serial.h            | 42 ++++++++++++++++++++++++++++=
++++++
>  9 files changed, 58 insertions(+)
>
> diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/ua=
pi/asm/ioctls.h
> index a09d04b49cc6..cb2a003ddff0 100644
> --- a/arch/alpha/include/uapi/asm/ioctls.h
> +++ b/arch/alpha/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi=
/asm/ioctls.h
> index 16aa8a766aec..9afdc1872f86 100644
> --- a/arch/mips/include/uapi/asm/ioctls.h
> +++ b/arch/mips/include/uapi/asm/ioctls.h
> @@ -95,6 +95,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T',Hi James,

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

For the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus 0x44, struct serial_ioc_message_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  /* I hope the range from 0x5480 on is free ... */
>  #define TIOCSCTTY      0x5480          /* become controlling tty */
> diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/=
uapi/asm/ioctls.h
> index 74b4027a4e80..7e6ec9049266 100644
> --- a/arch/parisc/include/uapi/asm/ioctls.h
> +++ b/arch/parisc/include/uapi/asm/ioctls.h
> @@ -64,6 +64,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450  /* these numbers need to be adjusted. */
>  #define FIOCLEX                0x5451
> diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/includ=
e/uapi/asm/ioctls.h
> index b5211e413829..063d65e17bf9 100644
> --- a/arch/powerpc/include/uapi/asm/ioctls.h
> +++ b/arch/powerpc/include/uapi/asm/ioctls.h
> @@ -104,6 +104,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm=
/ioctls.h
> index 11866d4f60e1..483d634d739a 100644
> --- a/arch/sh/include/uapi/asm/ioctls.h
> +++ b/arch/sh/include/uapi/asm/ioctls.h
> @@ -97,6 +97,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83) /* 0x5453 */
>  #define TIOCSERGWILD   _IOR('T', 84,  int) /* 0x5454 */
> diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/ua=
pi/asm/ioctls.h
> index a8bbdf9877a4..ff84d0091f23 100644
> --- a/arch/sparc/include/uapi/asm/ioctls.h
> +++ b/arch/sparc/include/uapi/asm/ioctls.h
> @@ -29,6 +29,8 @@
>  #define TIOCSRS485     _IOWR('T', 0x42, struct serial_rs485)
>  #define TIOCGISO7816   _IOR('T', 0x43, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x44, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x45, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x46, struct serial_ioc_messag=
e)
>
>  /* Note that all the ioctls that are not available in Linux have a
>   * double underscore on the front to: a) avoid some programs to
> diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/=
uapi/asm/ioctls.h
> index 6d4a87296c95..f491ba1907eb 100644
> --- a/arch/xtensa/include/uapi/asm/ioctls.h
> +++ b/arch/xtensa/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83)
>  #define TIOCSERGWILD   _IOR('T', 84,  int)
> diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic=
/ioctls.h
> index cdc9f4ca8c27..0e665b5f7ff8 100644
> --- a/include/uapi/asm-generic/ioctls.h
> +++ b/include/uapi/asm-generic/ioctls.h
> @@ -81,6 +81,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450
>  #define FIOCLEX                0x5451
> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc28..309a91ea73c7 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,46 @@ struct serial_iso7816 {
>         __u32   reserved[5];
>  };
>
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +/* serial_ioc_message_caps.flags */
> +#define SERIAL_MSG_CAP_RS485   _BITUL(0)
> +
> +struct serial_ioc_transfer {
> +       __aligned_u64   tx_buf;
> +       __u32           len;
> +       __u32           flags;
> +       __aligned_u64   guard_ns;
> +       __aligned_u64   min_interval_ns;
> +       __aligned_u64   reserved[2];
> +};
> +
> +struct serial_ioc_message {
> +       __aligned_u64   flags;
> +       __aligned_u64   transfers;
> +       __u32           transfer_count;
> +       __u32           completed_transfers;
> +       __aligned_u64   completed_bytes;
> +       __aligned_u64   initial_guard_ns;
> +       __aligned_u64   timeout_ns;
> +       __aligned_u64   reserved[4];
> +};
> +
> +struct serial_ioc_message_caps {
> +       __aligned_u64   flags;
> +       __u32           max_transfers;
> +       __u32           max_frame_bytes;
> +       __aligned_u64   max_message_bytes;
> +       __aligned_u64   max_guard_ns;
> +       __aligned_u64   max_interval_ns;
> +       __aligned_u64   max_timeout_ns;
> +       __aligned_u64   reserved[3];
> +};
> +
>  #endif /* _UAPI_LINUX_SERIAL_H */
>
> --
> 2.53.0
>

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

So, for the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
