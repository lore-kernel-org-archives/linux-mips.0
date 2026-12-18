Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585844;
	b=d4wvO9NKKpUPTPBPvNXjr/hvoG82Hg4ruKTE+q8MF1fWrBBAk97G5UU/+TGdCyVunyEv
	 pRGQnIu5e6Q8v7tvI7AmOsNGK24J68PAe+eJ3n3RtGmw3dBAv6oFTqGLedlbJahjq+vka
	 FPgUMeGWNkqXusf8he5lBh1+30/ktzTz1acpBPIPMiFfV/l4t2hADoesEGMmj1CiLgZJr
	 EPCqkaqOv538sAQG7a7Eg5ZjOo0JllobpamCWp96PH6xFp5llSl8PA/XfeaVocpGPRs93
	 +8tuNx1yv85DySzQJoX025obY1z+qlAb7MTgo78qlKBqWDg+9lyrKHEpHEutfX6DMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=b/a/EzQSZnM9sygLhd1ub34uRyZTh3YUU3q1BHnCWSQ=;
	b=HD/uqt4S5IQ6SdHXM06UDUZFfYoMLESnwSy6rEKvP12PooLcxBcRY66spH/dOF6wlKWB
	 KxsyYwN4b+KskEIo1MQaS2D0In3jeCm3UrjGP0mRqAFmSRFbOKv2UtGLSmgSI4/nxrOXV
	 tQzebUkCaBGNV0XPvgAMWxKxsFaSdtltL1djefQiUSDvEgnBSAZo1VExal1H52fVAqN3j
	 OEqlOAc4GnMZn4pkqsYGNXk6HNSemmtSVoixBVLkIZXK7CNd3Jewrr8b8+dNhJzWComva
	 qy8HLHJufAfxwg0ecKyiwslaI73YNHHEr4g+D35A8eiwa0YFUkx0DtP9ycO8JaFrhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C20gacB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5264B606A333;
	Fri, 18 Dec 2026 09:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C20gacB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293F31F000D9;
	Fri, 18 Dec 2026 09:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585844;
	bh=b/a/EzQSZnM9sygLhd1ub34uRyZTh3YUU3q1BHnCWSQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=C20gacB+YAntmmgf5HMe24b2/P9havFqm6siBNCbj5SSo40nqTg6g8uQwaAuyJbrX
	 uMNFv1bzBSU582GMQ97ODu05CxEIxDsSSZOFBrqHy5sn0vQxsaxTVdkPyBO6Rz4JhR
	 e16UWDOHiDFbNOiupMpKTmae4wgmk90O947V8dWxdeF54/7JXexAsTqG0DwQOhBWt1
	 QFnomrwtVrxKro1Z3txpLgU9UKtqM7wtAYrzFf6W0EyBBZjgQCr6v0TtAm9PX6IpRl
	 buIu8S8V6mT643Cu7q66QEpT7rMYacro78RL1rGkdnXSTUSAPsgq4oHHTMs2Csd4ZD
	 vq61b+rQzoLBA==
From: Thomas Gleixner <tglx@kernel.org>
To: Gregory CLEMENT <gregory.clement@bootlin.com>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, =?utf-8?Q?Beno=C3=AEt?= Monin
 <benoit.monin@bootlin.com>, =?utf-8?Q?Th=C3=A9o?= Lebrun
 <theo.lebrun@bootlin.com>, Radu
 Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Thomas
 Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
Subject: Re: [PATCH v8 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
In-Reply-To: <20261216-eyeq5_msi-v8-2-16d09bfd72e9@bootlin.com>
References: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
 <20261216-eyeq5_msi-v8-2-16d09bfd72e9@bootlin.com>
Date: Fri, 18 Dec 2026 10:24:00 +0100
Message-ID: <87fqvvdjrj.ffs@fw13>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 16 2026 at 16:46, Gregory CLEMENT wrote:
> +
> +static irqreturn_t eyeq_msi_isr(int irq, void *data)
> +{
> +	struct eyeq_msi *msi = data;
> +	void __iomem *status_reg = msi->gcsr_base + GCSR_IRQSTATUS;

status_reg is only used inside the loop. So move it there.

> +	irqreturn_t ret = IRQ_NONE;
> +
> +	for (int i = 0; i < EYEQ_MSI_MAX_DRAIN; i++) {
> +		unsigned long mask, pending;
> +		unsigned int bit;
> +
> +		pending = FIELD_GET(GCSR_IRQSTATUS_MASK, readw(status_reg));
> +		if (!pending)
> +			break;
> +
> +		ret = IRQ_HANDLED;
> +
> +		/* Masked vectors stay latched; unmask re-asserts the parent IRQ. */
> +		mask = FIELD_GET(GCSR_IRQMASK_MASK, READ_ONCE(msi->mask_cache));
> +		pending &= mask;
> +		if (!pending)
> +			break;
> +
> +		for_each_set_bit(bit, &pending, EYEQ_MSI_MAX_VECTORS) {
> +			if (generic_handle_demux_domain_irq(msi->msi_domain, bit))
> +				continue;
> +
> +			/* Unmapped vector: mask and ack it, unless it was reallocated. */
> +			guard(raw_spinlock)(&msi->lock);
> +			if (test_bit(bit, msi->used))
> +				continue;
> +			__eyeq_msi_mask_irq(msi, bit);
> +			__eyeq_msi_ack_irq(msi, bit);
> +		}
> +	}
> +
> +	return ret;
> +}
> +
> +static int eyeq_msi_domain_init(struct irq_domain *domain)
> +{
> +	struct eyeq_msi *msi = domain->host_data;
> +	int ret;
> +
> +	msi->msi_domain = domain;
> +
> +	ret = request_irq(msi->irq, eyeq_msi_isr, IRQF_NO_THREAD,
> +			  "eyeq5-msi", msi);

No line break required.

> +	if (ret)
> +		msi->msi_domain = NULL;

That's not really required. @msi is nowhere used after this point.

> +	return ret;
> +}
> +
> +static void eyeq_msi_domain_exit(struct irq_domain *domain)
> +{
> +	struct eyeq_msi *msi = domain->host_data;
> +
> +	free_irq(msi->irq, msi);
> +	msi->msi_domain = NULL;

Ditto

> +}
> +
> +static int eyeq_msi_domain_alloc(struct irq_domain *domain, unsigned int virq,
> +				 unsigned int nr_irqs, void *args)
> +{
> +	struct eyeq_msi *msi = domain->host_data;
> +	unsigned long bit;

Declare @bit inside the scope of usage please.

> +	if (WARN_ON_ONCE(nr_irqs != 1))
> +		return -EINVAL;
> +
> +	{
> +		guard(raw_spinlock_irqsave)(&msi->lock);

Eyes bleed.

        scoped_guard(raw_spinlock_irq, &msi->lock)

_irq is sufficient as this is thread context.

> +
> +		bit = find_first_zero_bit(msi->used, EYEQ_MSI_MAX_VECTORS);
> +		if (bit >= EYEQ_MSI_MAX_VECTORS)
> +			return -ENOSPC;
> +
> +		set_bit(bit, msi->used);

The bitmap operation do not need the lock. They are serialized via
domain->root->mutex in the core code.

> +		/* Clear a stale latch so the new owner gets no spurious MSI. */
> +		__eyeq_msi_ack_irq(msi, bit);

This one obviously requires to hold the lock.

> +	}
> +
> +	irq_domain_set_info(domain, virq, bit, &eyeq_msi_irq_chip, msi,
> +			    handle_edge_irq, NULL, NULL);
> +
> +	/* Keep the vector masked while disabled to deassert the level parent. */
> +	irq_set_status_flags(virq, IRQ_DISABLE_UNLAZY);
> +
> +	return 0;
> +}
> +
> +static void eyeq_msi_domain_free(struct irq_domain *domain, unsigned int virq,
> +				 unsigned int nr_irqs)
> +{
> +	struct irq_data *data = irq_domain_get_irq_data(domain, virq);
> +	irq_hw_number_t hwirq;
> +	struct eyeq_msi *msi;
> +	bool found;
> +
> +	if (WARN_ON_ONCE(nr_irqs != 1))
> +		return;
> +
> +	if (WARN_ON_ONCE(!data))
> +		return;
> +
> +	msi = irq_data_get_irq_chip_data(data);
> +	hwirq = data->hwirq;
> +
> +	{
> +		guard(raw_spinlock_irqsave)(&msi->lock);
> +
> +		found = test_and_clear_bit(hwirq, msi->used);
> +		if (found) {
> +			__eyeq_msi_mask_irq(msi, hwirq);
> +			__eyeq_msi_ack_irq(msi, hwirq);
> +		}
> +	}
> +
> +	if (!found)
> +		pr_warn("attempt to free unused hwirq %lu\n", (unsigned long)hwirq);

More bleeding eyes.

     if (test_and_clear_bit(hwirq, msi->used)) {
		guard(raw_spinlock_irq)(&msi->lock);
		__eyeq_msi_mask_irq(msi, hwirq);
		__eyeq_msi_ack_irq(msi, hwirq);
     } else {
		pr_warn("attempt to free unused hwirq %lu\n", (unsigned long)hwirq);
     }
     	
Would be too readable, right?

> +static bool eyeq_msi_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
> +				       struct irq_domain *real_parent,
> +				       struct msi_domain_info *info)
> +{
> +	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> +		return false;
> +
> +	/*
> +	 * Mask on disable through the parent chip, because __free_irq() clears
> +	 * IRQ_DISABLE_UNLAZY and request_irq() does not restore it.

Why are you setting the flag in alloc() at all?

It's meant for drivers which want to set that for a particular
interrupt, but interrupt chips simply provide the irq_disable() callback
to enforce unlazy disable semantics.

> +static void eyeq_msi_program_hardware(struct eyeq_msi *msi, bool is_rc)
> +{
> +	u16 control, value;
> +	u32 match_bar;
> +
> +	guard(raw_spinlock_irqsave)(&msi->lock);

s/irqsave/irq/

> +	value = readw(msi->gcsr_base + GCSR_IRQMASK);

Thanks,

        tglx
