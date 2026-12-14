Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218707;
	b=jYRDVoWRKfCNHCatm6LVxNWHCfTNYYDIt2ai8rf7MOkBMyloL3F5N1CnV/YVaQCy1bTE
	 cpbo6JInFIuiYGK0u6A/LvebHC3jUYTsLHxKglwTrPGuiZfvCtKefzijF/DDSXcomGbEn
	 et4TADJMxZ4eLz5QsYYYvpoL49RI2z3eFeaEEsMRk4gjrnCO7yhTWaGGUJ2jxP4Mz9AE6
	 PRA0EW27qx81PNRrN1GMDuHcr7W0b0AqFMWsVsw1l0BjPqi9ud38nRGBgrEMhHIOKoJo/
	 TcfIT0lTe2JIVvJeS1r4ZKDbNmAzF5Tn8EnzwnjHxYD396mGhaphYPYmLUkfB4veHKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
	b=qI4ir5tur3XgYDrMLCVOJ02D7STaiuwKA4M1sTH8K+GvYWjz+0az8AtzPAPOepti4rGA
	 1vHzhU8TsmlSA4rPK8SIwT5oqCx0P8atwhcdg7ro7+zcpwauV1QWwXfeAEFbEYB+YudSa
	 ux3l5aaW/+/XOvbW67+qQt9RfXgNnpa081LrmwpcVfbmF34uN+FkEf4emouanfG98Q38N
	 F5v1Ok5z/lMWS9VkVu62ymuhy90dGuO4HzJlqp3cdzCU3IDp5ZvIfMA83SqMQ9YInTGMZ
	 h7MpWP/9KaQf7lrzPzArxZscZ0bhMUHHgLKdydUpUqoORhQAdI1gTn7AEhN7g283JEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtDUceBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F831606A32F
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 03:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F831606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtDUceBd
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b76e3c8cso1370127a34.1
        for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 19:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218705; cv=none;
        d=google.com; s=arc-20260327;
        b=sNo1om5haYrfyp2ZOBrOWx6A9J+VzxthkIsE5mmk89E7lQgd+hgorNirewrW/cmNLL
         xMMeaCP2GQ9IKn3aco/d5cwsqZowE4WAby/8omy8atqkcbS8rqxBw+LxGG0cgrx38Zqp
         cAlB4mtM3tOoETqIpdmp37Y+Ldb2+ucp32uBEO4/1S0eRUGbXCu9h7Qioegz+Od7Zx5W
         neH84VaC54EsagxyAs/PUzdHFLPcxo4GR+nRahDaVYF34Vg/waM8fcK9lxELQ5CzD+SA
         ZyaQEa4w3ltER6bDEd4od+dJGxLGV/tzNiB6ftdTSUZBeQwHZPlFmqWYvul2RhZMf54Q
         N/Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        fh=cr4L295a+DlGGCCHKIvYI1H9sLuaw40Cbvtwag7Hf3Q=;
        b=dG+7d+MGeqIlJl9ew3H31sNASKXX9mU0xratyRMjfdINgkNFAntLHAJ1H9FtckiWjo
         96m/pZb2lFfoOOJW/tnw4B4ipSmULEq6TayKmNCgHxKf82QgUn8q56Xdls8n5rpNlPwf
         Tf83lzAuQ1CzLrQcQ4lH+yRA97+8qG3wKNgp7OZfKfWYF5OVJJ45DzpXanydayA4Turi
         ayG40QDbIMXyYsw9FlGvuxI36T1y1HE+406hPvojYx+hL4UhG+ucUPEMVPZ7iL9e1+bW
         n5ZWouDni7WfmiarUT+sEkzZLjME0tiSvYIuQ/vOezZitfEy1jEuj7OPtIsAUgh9wXGk
         /MQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218705; x=1797823505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=YtDUceBdXpBvyeVxbJvpUZ/2ceRfcrtmaaOKZmxZv6cD75ksOW6VhDdG476kPkozJq
         RlZ4crjLTMzjDKtJFasC4m3MLDpfVql/+VUdO7lDhh0d73/clUs9se8OufDLNkWME051
         QI5J6fSGEHYfyKzwnRA39PnbgTJIAb/SqQLjFEZBJTwCcXzI/q/LrVEchHlkzWC0EFNW
         IyDhZ1NHn9SdfJhtJs6kflJ6j9OQmhyEKoNerR1scRPuSKFlmW8K7VshNQWbBd4NrkFO
         c5JUa1nSDe+mdufIjqCTw+elFRqSCUXBqxja7aotpvkb+rK0eQRZATuX6oxZ1KjII/3Z
         lmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218705; x=1797823505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=dh6NcCBp35b8VsGG2KfttdscuZpU3XRKwSjd5HGU1Jh902s1ZN4ANMk+BuARsQJYaS
         yWItWnJNX94mW5BnPjVCPU+tU5YtBpR6dqSo2eKQA3BNvPnHqXD5omSE1nTLEXy+nler
         UaK8V8ANHj+VQKs8s8rG6j1ROS5olv3oK7s+uLIhQxyMPJ0cI+jlGvK3OYC0wGAQTDss
         R/gpOFPl87sKabHHaYc/UhjOoiJcod+IVT8/IQ9XOMDmM7bgdXuNQBfRQJtWYago0n6C
         kLLcZJ74oSr10ojYIOdInVAfipKKXVx9C5WBaC+g+BtkTPwveTDmyLdnkWd7ahTk5uOz
         OMJw==
X-Forwarded-Encrypted: i=1; AL+hErEOW93YhihXB8inXV8Igw08uicNNnxsqOwei9fRmft7MaS604vRWR4e0QRoIPO/wtvsAc5jSlAjKq+F@vger.kernel.org
X-Gm-Message-State: APuU4Z9zWQe4ieAc2raGr9blwh1RayhhcWZoNWTBkiN4eEYsSGNfw3Kp
	2hxIY217FJHAMfIQwz+lTb8SD8/I4SEAuz4TyasagwvTsfIe6IPTi0vddzoehfPtXY0mEj4rTsv
	ZKqJZYDqFFGa0I/Zxlwaqyr/kHiL6XGw=
X-Gm-Gg: AZFdTZcvEeKPrSdfTTFQHltgpi+gFcZpC9n2Ngy5g/sxolp+SJByiXGzWHbZDWxAOUA
	i34/37o5pp3jo0+4wknYiDbjLYzfiEfcrUFkhFAabFADgbGUQltpVVExvC+3TBtDtmHn0MkIZDB
	I4bwTqJoWDIFDG2HJHjgGWqFp9Rw4/HQMIY4MJeR1APcDSPxu97whp7y2bPVLatdokWHMLXhKnF
	sOLWuUQpI+3luSCiWXuWpmuWKZcJzGi5q7VTvvnzPk7zSXUvvmmdxoDtGgDRxNT3s2gYBKOWoTp
	FCaQe8gfG8r1bGnQxEzkhTWKwSlCobFwUMK5Skfm2EjZZgEEd8HFo+4gXnsUTZqR6vG7kO8sPaS
	62yf7/aSFAE3TC4FIeIUTGT2bY9QgdxsTe7CMgnRlCcJjh0uemlLaOxcB2J3p4rYU2z+MVowUtD
	uTNPBEawiIpHoYETNuYT+MmcZqGmgbvsxxgFC/uqvSLsa4QBc3mg==
X-Received: by 2002:a05:6820:80a:b0:71c:20f4:8a31 with SMTP id
 006d021491bc7-71c5fc526b7mr5433829eaf.71.1797218705479; Sun, 13 Dec 2026
 19:25:05 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 19:24:29 -0800
X-Gm-Features: Aa3M54oJAEFo3mrbBNKMqy8a32POzdqD7wQKEsaNEcAmqhdiWBoW3IYL5PVH9u4
Message-ID: <CABOQOSX88gp=TLkoUGe_+mXzdQXNw4ZM1fMZckETpM-kN7UYPw@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 07/10] firmware: bcm47xx_sprom: read
 ledbh4..ledbh15 from NVRAM
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Michael Buesch <m@bues.ch>, vit9696 <vit9696@protonmail.com>, ville+git@takio.fi, egc112@msn.com, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, b43-dev@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Add gpio_ext[] for the LED behaviours of GPIO 4-15 and fill it from
> NVRAM ledbh4..ledbh15.
>
> bcm47xx_fill_sprom() is reached only through the SPROM fallback, so the
> NVRAM of a bcma device with a SPROM of its own is never read. Add
> bcm47xx_sprom_fill_bcma_nvram(), which bcma calls after extracting the
> SPROM, to read the variables the SPROM has no word for on top of it.
> The bcma prefix lookup moves into a helper shared by both paths.
This patch causes bcma and bcm47xx_sprom to be quite tightly coupled.
Would be better if this feature still works when bcma=m. This mainly
matters on ARM SoCs.
I'll let the maintainers decide if this is okay or not.

>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/sprom.c                      |  3 ++
>  drivers/firmware/broadcom/bcm47xx_sprom.c | 86 +++++++++++++++++++++++--------
>  include/linux/bcm47xx_sprom.h             | 15 ++++++
>  include/linux/ssb/ssb.h                   |  1 +
>  4 files changed, 83 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/bcma/sprom.c b/drivers/bcma/sprom.c
> index 339111519..0d562d5d4 100644
> --- a/drivers/bcma/sprom.c
> +++ b/drivers/bcma/sprom.c
> @@ -11,6 +11,7 @@
>
>  #include <linux/bcma/bcma.h>
>  #include <linux/bcma/bcma_regs.h>
> +#include <linux/bcm47xx_sprom.h>
>  #include <linux/pci.h>
>  #include <linux/io.h>
>  #include <linux/dma-mapping.h>
> @@ -847,6 +848,8 @@ int bcma_sprom_get(struct bcma_bus *bus)
>                 else
>                         bcma_sprom_extract_r8(bus, sprom);
>                 kfree(sprom);
> +               /* Most hosts have no NVRAM: ignore the result. */
> +               bcm47xx_sprom_fill_bcma_nvram(bus, &bus->sprom);
>         }
>
>         return err;
> diff --git a/drivers/firmware/broadcom/bcm47xx_sprom.c b/drivers/firmware/broadcom/bcm47xx_sprom.c
> index 956ce2099..e2c4e3307 100644
> --- a/drivers/firmware/broadcom/bcm47xx_sprom.c
> +++ b/drivers/firmware/broadcom/bcm47xx_sprom.c
> @@ -29,6 +29,7 @@
>  #include <linux/bcm47xx_nvram.h>
>  #include <linux/bcm47xx_sprom.h>
>  #include <linux/bcma/bcma.h>
> +#include <linux/err.h>
>  #include <linux/etherdevice.h>
>  #include <linux/hex.h>
>  #include <linux/if_ether.h>
> @@ -204,6 +205,20 @@ static void nvram_read_alpha2(const char *prefix, const char *name,
>         memcpy(val, buf, 2);
>  }
>
> +/* Variables read from NVRAM whether or not the SPROM itself comes from it. */
> +static void bcm47xx_sprom_fill_nvram_only(struct ssb_sprom *sprom,
> +                                         const char *prefix, bool fallback)
> +{
> +       char name[sizeof("ledbh15")];
> +       int i;
> +
> +       for (i = 0; i < ARRAY_SIZE(sprom->gpio_ext); i++) {
> +               snprintf(name, sizeof(name), "ledbh%d", i + 4);
> +               nvram_read_u8(prefix, NULL, name, &sprom->gpio_ext[i], 0xff,
> +                             fallback);
> +       }
> +}
> +
>  /* This is one-function-only macro, it uses local "sprom" variable! */
>  #define ENTRY(_revmask, _type, _prefix, _name, _val, _allset, _fallback) \
>         if (_revmask & BIT(sprom->revision)) \
> @@ -241,6 +256,8 @@ static void bcm47xx_sprom_fill_auto(struct ssb_sprom *sprom,
>         ENTRY(0xfffffffe, u8, pre, "ledbh1", gpio1, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh2", gpio2, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh3", gpio3, 0xff, fb);
> +       if (sprom->revision)
> +               bcm47xx_sprom_fill_nvram_only(sprom, pre, fb);
>
>         ENTRY(0x0000070e, u16, pre, "pa0b0", pa0b0, 0, fb);
>         ENTRY(0x0000070e, u16, pre, "pa0b1", pa0b1, 0, fb);
> @@ -811,45 +828,70 @@ static void bcm47xx_sprom_apply_prefix_alias(char *prefix, size_t prefix_size)
>         }
>  }
>
> -static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +/*
> + * The NVRAM prefix of a bcma bus's variables: pci/<bus>/<slot>/ or its
> + * devpathN alias for a PCI device, sb/<core>/ for the SoC's own core.
> + * Returns the prefix, NULL for a SoC bus without an 802.11 core, or an
> + * error pointer for a host type NVRAM knows nothing about. *fallback is
> + * set when the caller may fall back to unprefixed variables.
> + */
> +static char *bcm47xx_sprom_bcma_prefix(struct bcma_bus *bus, char *buf,
> +                                      size_t size, bool *fallback)
>  {
> -       struct bcma_boardinfo *binfo = &bus->boardinfo;
>         struct bcma_device *core;
> -       char buf[10];
> -       char *prefix;
> -       bool fallback = false;
>
> +       *fallback = false;
>         switch (bus->hosttype) {
>         case BCMA_HOSTTYPE_PCI:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 /* On BCM47XX all PCI buses share the same domain */
>                 if (IS_ENABLED(CONFIG_BCM47XX))
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  bus->host_pci->bus->number + 1,
>                                  PCI_SLOT(bus->host_pci->devfn));
>                 else
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  pci_domain_nr(bus->host_pci->bus) + 1,
>                                  bus->host_pci->bus->number);
> -               bcm47xx_sprom_apply_prefix_alias(buf, sizeof(buf));
> -               prefix = buf;
> -               break;
> +               bcm47xx_sprom_apply_prefix_alias(buf, size);
> +               return buf;
>         case BCMA_HOSTTYPE_SOC:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 core = bcma_find_core(bus, BCMA_CORE_80211);
> -               if (core) {
> -                       snprintf(buf, sizeof(buf), "sb/%u/",
> -                                core->core_index);
> -                       prefix = buf;
> -                       fallback = true;
> -               } else {
> -                       prefix = NULL;
> -               }
> -               break;
> +               if (!core)
> +                       return NULL;
> +               snprintf(buf, size, "sb/%u/", core->core_index);
> +               *fallback = true;
> +               return buf;
>         default:
> +               return ERR_PTR(-EINVAL);
> +       }
> +}
> +
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix))
> +               return PTR_ERR(prefix);
> +       bcm47xx_sprom_fill_nvram_only(out, prefix, fallback);
> +       return 0;
> +}
> +
> +static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       struct bcma_boardinfo *binfo = &bus->boardinfo;
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix)) {
>                 pr_warn("Unable to fill SPROM for given bustype.\n");
> -               return -EINVAL;
> +               return PTR_ERR(prefix);
>         }
> +       memset(out, 0, sizeof(struct ssb_sprom));
>
>         nvram_read_u16(prefix, NULL, "boardvendor", &binfo->vendor, 0, true);
>         if (!binfo->vendor)
> diff --git a/include/linux/bcm47xx_sprom.h b/include/linux/bcm47xx_sprom.h
> index 40a7da3ef..47e9922ec 100644
> --- a/include/linux/bcm47xx_sprom.h
> +++ b/include/linux/bcm47xx_sprom.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/vmalloc.h>
>
> +struct bcma_bus;
>  struct ssb_sprom;
>
>  #ifdef CONFIG_BCM47XX_SPROM
> @@ -28,4 +29,18 @@ static inline int bcm47xx_sprom_register_fallbacks(void)
>  };
>  #endif
>
> +/*
> + * Fill the NVRAM-only variables of a bcma bus whose SPROM was read from the
> + * device. Like the SPROM fallback, only with bcma built in.
> + */
> +#if defined(CONFIG_BCM47XX_SPROM) && IS_BUILTIN(CONFIG_BCMA)
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out);
> +#else
> +static inline int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus,
> +                                               struct ssb_sprom *out)
> +{
> +       return -EOPNOTSUPP;
> +}
> +#endif
> +
>  #endif /* __BCM47XX_SPROM_H */
> diff --git a/include/linux/ssb/ssb.h b/include/linux/ssb/ssb.h
> index a89bdbf56..91de70aa3 100644
> --- a/include/linux/ssb/ssb.h
> +++ b/include/linux/ssb/ssb.h
> @@ -76,6 +76,7 @@ struct ssb_sprom {
>         u8 gpio1;               /* GPIO pin 1 */
>         u8 gpio2;               /* GPIO pin 2 */
>         u8 gpio3;               /* GPIO pin 3 */
> +       u8 gpio_ext[12];        /* GPIO pins 4-15, NVRAM ledbh4-15 only */
>         u8 maxpwr_bg;           /* 2.4GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_al;           /* 5.2GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_a;            /* 5.3GHz Amplifier Max Power (in dBm Q5.2) */
>
> --
> 2.34.1
>
>
