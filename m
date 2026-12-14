Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215666;
	b=iUruxqk0q9XJQzxNFDdyt3ncf1oiSvKX52UMl0UfRwhjY4xWJEentm/7PMisIDMMh668
	 iGsMY9l79iVIbxGzjv6+Uq/ekJ/9foAGG4LKRjsiRYLOEUooVltP3R8LiEnYl76OnhYlL
	 Du9wHPgVFTqoqtD1zgWZqQghyVZnl/6mRnGAqBkVhqftMKVBAO9x9IeerosxxT0bZS0eX
	 t216jXa/eBl2jzRSnc0XCjoKJ2koFmUrrME8jCYpvFlJMXvx/xeibKBjYd9bpwhgT1Xuk
	 MEbOwa5TOLYNd2hc4RA98K8wMWn+HMFvxdjCf55i/giTWZfi/0+on9bNlQY6zDmnbVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
	b=4ezbwxmq9BF8G8ZkhhXTBkx7fuuVz7xQZsIjqcOqVGHpLO+sFoQz7aHBlqBA89SEj4AV
	 b+BJLrzFYRjBoyVbMHSd9L5zjymGKKL20Z2j7BgnR4wFbElUu35ukuDQ0cdXeWWlgNPX5
	 1oB/6EjjP16zLWKuw2duf5bqi+tBxozHHapdKQZGYgY7OnFVA2CFCmxGU1+Z9l3EM2Esa
	 oX8xFmosFKAiUHXxJER/V9nliTZDMr2iIX/5/EKrEaKiyk1eSsS+fdrnf2E4CRCLhBtd3
	 6NIhg+pP7+Qw1+j2STIXtqQNkOfkY8Qkul1i9DoIqQgntpH7W1g9Crxa92t81lfQieQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnvNXORK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE0C606A31D
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 02:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnvNXORK
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1661995b6e.3
        for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 18:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215665; cv=none;
        d=google.com; s=arc-20260327;
        b=aJrFWPegLBgxEe3NdINhx77pyMfO8ZXcYmN0lTs+278aWLPDJ6pknOahrsl+/2bsev
         Qo2AVf0Vehbji216fUZ9+mOYauDgnLRi+0HXwSJtojA0jmmJrHKv4TVX8kRg9uwTVZN0
         yp/9eJvTuf07qcXVkUFTJgn3eY7HsTC9nQG70kF2oteVFcc6ArRFpJ/ah1qhsZg79F6i
         7Df+ofKdbpR0W28aQWQ7R8/VmmpZ/YyrXtW/JEyIvVuuuneIgPZZfPZGwm6k2PW3EMpM
         vbvrzzGhJef/2HtYjYW9M4N1+891+FmBicHc0Qkp1BpQlqa5xf/lVr0/93oS0lJ8NAmc
         4ADw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        fh=xDpeWr+ZExzFhW2+imQ6Fagr3uqChWT5vtQ7Is11eOE=;
        b=bmcD9aJEFHHQPGxg2FgNDhvhZvBrXxBOABPpo4EGHObjpD1+90+RSEu4CX1DwraVpY
         ni5tk700z3VYBR+oLbBoihGx56sIcjcEsmgfy4CO+PJfhcYts3544sp1N8qgqkcRO7FI
         H8cbopN3J6f5xGum0gWE1ahaml+Vc6xKt9swEJVk9Mz1c75ZT8haIRzgcAw+/7pNXBxX
         obZ2mpUHcYoJiWjJ80Nsw0zoOm3zOjplOL8u3GqCJPIYiGmihnB6ZjJm+/4GVc62J/Wl
         1lExtnCT/3NIfjJGidh0MbeuXam6rwtFEJoQ4US5VEWkkFsma+cxz5rrVE0njgkFxVWm
         XigA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215665; x=1797820465; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=YnvNXORKxoTdGd0aYRkApF+umeYmqBckGZPFijnodem5sK0Q047yb3PWp9EHsFDRDC
         K5iSJZumiX5g0J4Fix3pgM3Y77D24GSj/LqFRS83Yf2tLo2R69iiCmaoH7/uiEmAPNIz
         QDPTBrf4GTAa/VXQI7NVTPqeKU9EoPj9tKI1/Xw8iw9iwA36lOEoFAeGw5PWAVdJzuzy
         BjuMRD+jj7KXgoJxf1nBAv9lKRePFyQoVIVfnzhE9zgduwxg1mUh/UpIpThPCr3wnujB
         ph6BP37G+DTZKaOHzeJIjQMqy/e39LSg7/EjgHBUa+r1X6LnTubYNOZK6t9A8yApItQi
         3cIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215665; x=1797820465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=c294qO0NV+rxRNTwa5JFoxoJKlDhMWK+/E1HTl4NK8QlTz78h8cheJIYVCV8gYANob
         AM/89hGgjdJTqbY4nk152abDXm4attKwGFlbJ9A0W2esvxJ5+hf0Y3ewFmP1gbJ0PGoa
         Cfy7MTxesz76GJC+t9CejWykWluWp9khAkky/Qw42uKJ7e88YX3NFGaWQt+Lsr0DrWth
         wIp3I3tY6P3Txjt1kLrqO+XJoPfaq9WxSjUCb8mqoE0TyuKbsSHJIC5zWujg8mp7ANdx
         drTPLtd/z9lNg1DKA+HicOjI7gm3xuMt58rdZLjL/rc4SOzmXt4d3af9e45JT5dMlN1o
         yAVw==
X-Forwarded-Encrypted: i=1; AL+hErEnAxnFXjsYDdNM9LBdGiVVboPBNhplalFnPexQStC+tThVwivaFNSFpFoQpV1xNXBBTMSyjnrqGG8D@vger.kernel.org
X-Gm-Message-State: APuU4Z+MPNCJC2Wnd6qBecZo3RTOrhbC3gUP8oPrZrDwR7xMntB5FJq7
	rPjvfZh1dzFs//24+i8zii+1FecVrOUSml2GUiyy2U5IfXJcA9XDkphRy3YsrFSCc9Dcd5Jy/D5
	SBp0cK+m6douOBTs3NXjgV8NOqnSJqYdZ8s9JDzMqqQ==
X-Gm-Gg: AZFdTZf8Jgi/DxbHm5gO53JI5winfLdIshLNOHn9fDyXxmQRCFgTbjVJe4TL5m+QfUC
	3bQud86Qz7RApL7QDeQxO5buXHTlwLoA5nfOLUDZHH/aHrgOfP3ycs7n0hAlIHqNQEBjlMuE9L2
	5LKs8wrQzPdNC1ou1XLetiwQQFMIiIyc6kxc8NH7oR7z8c87lhpmV1Zhdg15BBUS3txwW+TQYNe
	gxFAi+8vA0fU1jXgHp1FWRVhajlcts7PINOnRYrwPCpuRAVxFt+wFJaYZ5aShrPIWUABoJxHH+N
	/0qNqiaav8HUwDYQBJWC/eUSL0J0QP73YQJ28XA/RNeFAwQrrH3LU413URQqEnWUtrK0eyp9pd5
	OwuMIqszc8Jgc0C+rIxo0f6Mrfgi4/L/7RQ2kO7/wweqfuqG1zNcgyCGUD8GDP7YZ1xP4QlP6Av
	cQmNsHLFwZFnt9EH06vRKIUMapwZ+sit3PxkgfjJZwneKzWfAip8M=
X-Received: by 2002:a05:6808:c23b:b0:56a:cf0b:a5fb with SMTP id
 5614622812f47-57fedc256e0mr6130355b6e.36.1797215664847; Sun, 13 Dec 2026
 18:34:24 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 18:33:48 -0800
X-Gm-Features: Aa3M54qk7Zxl4Ic-06Eh-RUW3XdgsGVazefCgFdlbRLCfYcofIZieGlITecHhvM
Message-ID: <CABOQOSXH9+x5ut_9JEfAeKPukxDefC_vCH1kSyex8KNW-Q3coA@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 02/10] bcma: pmu: init PLL and resources
 on BCM4352/BCM4360
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Michael Buesch <m@bues.ch>, vit9696 <vit9696@protonmail.com>, ville+git@takio.fi, egc112@msn.com, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, b43-dev@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Program the PMU as Broadcom's driver does (hndpmu.c):
>
> - on chip rev 3 and later, set the BBPLL to a 960.0098 MHz fractional
>   VCO from the 40 MHz crystal, unless the backplane runs on HT already;
> - set the resource up/down times and, on rev 4 and later, a min
>   resource mask of 0x103;
> - with chipstatus RSRC_INIT_MODE0 clear, program PLL controls 6 and 14,
>   and on rev 4 and later 7 and 15 with REFCLK enabled in chipcontrol 1;
>   on rev 3 and later, set max_res_mask to 0x1ff.
>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/driver_chipcommon_pmu.c        | 81 +++++++++++++++++++++++++++++
>  include/linux/bcma/bcma_driver_chipcommon.h | 14 +++++
>  2 files changed, 95 insertions(+)
>
> diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
> index 263ef6fa1..7a226fcd2 100644
> --- a/drivers/bcma/driver_chipcommon_pmu.c
> +++ b/drivers/bcma/driver_chipcommon_pmu.c
> @@ -11,6 +11,7 @@
>
>  #include "bcma_private.h"
>  #include <linux/export.h>
> +#include <linux/math64.h>
>  #include <linux/bcma/bcma.h>
>
>  u32 bcma_chipco_pll_read(struct bcma_drv_cc *cc, u32 offset)
> @@ -145,6 +146,78 @@ static void bcma_pmu2_pll_init0(struct bcma_drv_cc *cc, u32 xtalfreq)
>         /* TODO: Do we need to update OTP? */
>  }
>
> +static void bcma_pmu_4360_pll_init(struct bcma_drv_cc *cc)
> +{
> +       struct bcma_bus *bus = cc->core->bus;
> +       const u32 xtal_hz = 40000000, vco_hz = 960009800;
> +       u32 ctl2;
> +
> +       if (bus->chipinfo.rev < 3)
> +               return;
Add a comment here to indicate if it is either unknown what to do for
rev < 3, or not required before rev < 3. Similarly for other rev
checks.
> +       /* The backplane may be running from the BBPLL. */
> +       if (bcma_cc_read32(cc, BCMA_CLKCTLST) & BCMA_CLKCTLST_HAVEHT)
> +               return;
> +       if (bcma_pmu_get_alp_clock(cc) != xtal_hz) {
Why not do xtal_hz = bcma_pmu_get_alp_clock? Will non 40 MHz crystal
require other register changes?
> +               bcma_warn(bus, "No 40 MHz crystal, BBPLL left as is\n");
> +               return;
> +       }
> +
> +       ctl2 = (vco_hz / xtal_hz) << BCMA_CC_PMU4360_NDIV_INT_SHIFT |
> +              BCMA_CC_PMU4360_NDIV_MODE_FRAC << BCMA_CC_PMU4360_NDIV_MODE_SHIFT |
> +              1 << BCMA_CC_PMU4360_P1DIV_SHIFT;
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL2, ctl2);
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL3,
> +                             div_u64((u64)(vco_hz % xtal_hz) << 24, xtal_hz));
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +}
> +
> +/* Up/down times of resources 0-8 on chip rev 4 and later */
> +static const u32 bcma_pmu_4360b1_res_updown[] = {
> +       0x00000001, 0x00000001, 0x00000001, 0x00000001, 0x00860002,
> +       0x00000000, 0x00020001, 0x00080001, 0x00000000,
> +};
> +
> +static void bcma_pmu_4360_resources_init(struct bcma_drv_cc *cc,
> +                                        u32 *min_msk, u32 *max_msk)
> +{
> +       u8 rev = cc->core->bus->chipinfo.rev;
> +       bool init_mode0 = cc->status & BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0;
> +       unsigned int i;
> +
> +       if (rev < 4) {
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, 6);
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM, 0x00200001);
bcma_pmu_4360b1_res_updown[6] will be clearer showing that it does not
diverge from the table.
> +       } else {
> +               for (i = 0; i < ARRAY_SIZE(bcma_pmu_4360b1_res_updown); i++) {
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, i);
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM,
> +                                        bcma_pmu_4360b1_res_updown[i]);
> +               }
> +               *min_msk = 0x103;
> +               /* The max mask must cover the min mask before it is written. */
If you can test if swapping the write order of max/min mask in
bcma_pmu_resources_init still works. Could be cleaner that way.
> +               bcma_pmu_set32(cc, BCMA_CC_PMU_MAXRES_MSK, *min_msk);
> +       }
> +
> +       if (init_mode0)
> +               return;
> +
> +       if (rev < 4) {
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x09048562);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x09048562);
> +       } else {
> +               bcma_chipco_chipctl_maskset(cc, 1, ~0,
> +                                           BCMA_CHIPCTL1_4360_REFCLK_EN);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL7, 0xe);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL15, 0xe);
> +       }
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +
> +       if (rev >= 3)
> +               *max_msk = 0x1ff;
> +}
> +
>  static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>  {
>         struct bcma_bus *bus = cc->core->bus;
> @@ -156,6 +229,10 @@ static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>                         xtalfreq = 20000;
>                 bcma_pmu2_pll_init0(cc, xtalfreq);
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_pll_init(cc);
> +               break;
>         }
>  }
>
> @@ -188,6 +265,10 @@ static void bcma_pmu_resources_init(struct bcma_drv_cc *cc)
>                           BCMA_RES_4314_WL_CORE_READY;
>                 max_msk = 0x3FFFFFFF;
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_resources_init(cc, &min_msk, &max_msk);
> +               break;
>         default:
>                 bcma_debug(bus, "PMU resource config unknown or not needed for device 0x%04X\n",
>                            bus->chipinfo.id);
> diff --git a/include/linux/bcma/bcma_driver_chipcommon.h b/include/linux/bcma/bcma_driver_chipcommon.h
> index 0cb6638b5..525155658 100644
> --- a/include/linux/bcma/bcma_driver_chipcommon.h
> +++ b/include/linux/bcma/bcma_driver_chipcommon.h
> @@ -107,6 +107,7 @@
>  #define  BCMA_CC_CHIPST_4706_PCIE1_DISABLE     BIT(5) /* PCIE1 enable strap pin */
>  #define  BCMA_CC_CHIPST_5357_NAND_BOOT         BIT(4) /* NAND boot, valid for CC rev 38 and/or BCM5357 */
>  #define  BCMA_CC_CHIPST_4360_XTAL_40MZ         0x00000001
> +#define  BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0   0x00000020
>  #define BCMA_CC_JCMD                   0x0030          /* Rev >= 10 only */
>  #define  BCMA_CC_JCMD_START            0x80000000
>  #define  BCMA_CC_JCMD_BUSY             0x80000000
> @@ -500,6 +501,16 @@
>  #define BCMA_CC_PMU_PLL_CTL3           3
>  #define BCMA_CC_PMU_PLL_CTL4           4
>  #define BCMA_CC_PMU_PLL_CTL5           5
> +#define BCMA_CC_PMU_PLL_CTL6           6
> +#define BCMA_CC_PMU_PLL_CTL7           7
> +#define BCMA_CC_PMU_PLL_CTL14          14
> +#define BCMA_CC_PMU_PLL_CTL15          15
> +
> +/* BCM4360 PLL control 2 */
> +#define BCMA_CC_PMU4360_P1DIV_SHIFT            0
> +#define BCMA_CC_PMU4360_NDIV_MODE_SHIFT                4
> +#define  BCMA_CC_PMU4360_NDIV_MODE_FRAC                3
> +#define BCMA_CC_PMU4360_NDIV_INT_SHIFT         7
Consider using GENMASK/FIELD_PREP
>
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_MASK       0x00f00000
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_SHIFT      20
> @@ -527,6 +538,9 @@
>  #define BCMA_CHIPCTL_4331_BT_SHD0_ON_GPIO4     BIT(16) /* enable bt_shd0 at gpio4 */
>  #define BCMA_CHIPCTL_4331_BT_SHD1_ON_GPIO5     BIT(17) /* enable bt_shd1 at gpio5 */
>
> +/* BCM4360 ChipControl 1 */
> +#define BCMA_CHIPCTL1_4360_REFCLK_EN           BIT(11)
> +
>  /* 43224 chip-specific ChipControl register bits */
>  #define BCMA_CCTRL_43224_GPIO_TOGGLE           0x8000          /* gpio[3:0] pins as btcoex or s/w gpio */
>  #define BCMA_CCTRL_43224A0_12MA_LED_DRIVE      0x00F000F0      /* 12 mA drive strength */
>
> --
> 2.34.1
>
>

Best regards,
Jie Feng
