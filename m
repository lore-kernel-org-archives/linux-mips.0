Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747842;
	b=JddbEiBFfCn87nsfsuUfXL/3kCKfRgRgFH6VeCh8JHTdCQ+LSMcbkQDq8R98OUmF22Kj
	 d90+KQ00AciG2mgVGX8WNVZ5kT5EiWggSot8wHZTIEkrFtxCDJJ2oM7phlJ/OH2nnQSjF
	 dAsR7vJnyi1RLLK9bIhhSRj3OUoBTC8dowMXCWheee5NgqzNk0NfWZ2WpreYfHnqlrvHV
	 j+Ng5DfjzS/wL1kgZe9sU2qoEDEuwGV1y0HLiu2XmWT84yUXrHAMNxH42t2XpbG5whNJ1
	 hZiVpGdbw33nc9WDPm0Lb9Saw3A5nzlP7xvTlddYzJ8vKuhm9sFKuaDGJ7J1QB3UliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=9KQDupwS6s/4FobwBzyWdgCHX6AwvHkeL4+fOIlezd4=;
	b=Zdq1gPDhC718hFExjY437eRhtyludV34cBmDPiP2L0dnAtdqhzdxQzCW/d3KTIc7XbWn
	 vJ2nk5iWUQ97eDk5rP6KvQXwQl2to+qk0JtrNFkor+WKnVOqYGXy7VYXxQVJklFxJlRE6
	 F88emnyrwFetAb7kQfonZhqAmS6VZDXfNfeArQwATF+6fGN0zZoPlADx4wC+NIuC0IkpJ
	 uF34Tt5tC11rYxnIBMkq/irCLlniJzksrb94t9a+Whf6M8J+bPd7qryv55/AteT5FeqzB
	 BKf9jFV3kjrWIK6MQPQ/rObU2M8DG/TW+MNoVia6BFeQVCIyiXpqLp0zLJpkS0wPPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC0tjV0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D6C606A333;
	Tue,  8 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC0tjV0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378D81F0092B;
	Tue,  8 Dec 2026 16:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747842;
	bh=9KQDupwS6s/4FobwBzyWdgCHX6AwvHkeL4+fOIlezd4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=OC0tjV0Sq2FSGV/XKZWPlyhYKJ+tqQvPIuS43PnPWt2ETkgp+X0Hfk1tXbXCAg5og
	 jby76n1eY4KrwgEZ+6YSbQu938zxarg0k5qQuGZd5FznwMQMnAQBaLl+7/VJrm6hD5
	 dKMz+JIvp7NBYsPuE/MlG8ilnxuZMxUBzUkxQn7ogCLTBrJueLUfDbGOqjB/bXLbAK
	 0Aj2xJexHAtD6paZCl10UhgJKrObbyEgH3JUUi6OLoQOfxPyPwsqwWK+7476cEI/cZ
	 EpQKrNE4zCIMZSUxsizmcmD0W1CK/xGAI2czsAlpDE6gaalEbYsMFF2v11p+ibk2gO
	 EDacm0RmhDY3Q==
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
Subject: Re: [PATCH v7 2/5] irqchip: irq-eyeq5-msi: add EyeQ5 PCIe MSI
 controller driver
In-Reply-To: <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
 <20261207-eyeq5_msi-v7-2-aee08bc49c87@bootlin.com>
Date: Tue, 08 Dec 2026 17:37:18 +0100
Message-ID: <87y09ziv9d.ffs@fw13>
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

On Mon, Dec 07 2026 at 16:45, Gregory CLEMENT wrote:

Just a few nits. Otherwise this looks great.

> +static void __eyeq_msi_mask_irq(struct eyeq_msi *msi, unsigned int bit)
> +{
> +	u16 value;
> +
> +	lockdep_assert_held(&msi->lock);
> +
> +	value = READ_ONCE(msi->mask_cache);

You can move the declaration down here.

> +	value &= ~FIELD_PREP(GCSR_IRQMASK_MASK, BIT(bit));
> +	WRITE_ONCE(msi->mask_cache, value);
> +	writew(value, msi->gcsr_base + GCSR_IRQMASK);
> +}
> +
> +static void __eyeq_msi_unmask_irq(struct eyeq_msi *msi, unsigned int bit)
> +{
> +	u16 value;
> +
> +	lockdep_assert_held(&msi->lock);
> +
> +	value = READ_ONCE(msi->mask_cache);

Ditto

> +	value |= FIELD_PREP(GCSR_IRQMASK_MASK, BIT(bit));
> +	WRITE_ONCE(msi->mask_cache, value);
> +	writew(value, msi->gcsr_base + GCSR_IRQMASK);
> +}
> +
> +static void __eyeq_msi_ack_irq(struct eyeq_msi *msi, unsigned int bit)
> +{
> +	/* Write-one-to-clear the status bit. */
> +	writew(FIELD_PREP(GCSR_IRQSTATUS_MASK, BIT(bit)),
> +	       msi->gcsr_base + GCSR_IRQSTATUS);
> +}
> +
> +#ifdef CONFIG_SMP
> +/*
> + * The status is acked in eyeq_msi_pre_redirect() before a deferred flow
> + * handler runs, so the flow-handler ack is a no-op.
> + */
> +static void eyeq_msi_ack_irq(struct irq_data *data) { }
> +
> +/*
> + * Runs with desc->lock held on every dispatch, before the flow handler may
> + * be deferred to another CPU. Ack the status so the level parent deasserts.
> + * A disabled vector is already masked by IRQ_DISABLE_UNLAZY; keep its status
> + * latched so unmask retriggers it.
> + */
> +static void eyeq_msi_pre_redirect(struct irq_data *data)
> +{
> +	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
> +
> +	if (irqd_irq_disabled(data))
> +		return;
> +
> +	__eyeq_msi_ack_irq(msi, data->hwirq);
> +}
> +#else
> +/*
> + * Runs under desc->lock, which serializes with irq_disable(). Leave the
> + * status bit latched while disabled so unmask retriggers it.
> + */
> +static void eyeq_msi_ack_irq(struct irq_data *data)
> +{
> +	struct eyeq_msi *msi = irq_data_get_irq_chip_data(data);
> +
> +	if (irqd_irq_disabled(data))
> +		return;
> +
> +	__eyeq_msi_ack_irq(msi, data->hwirq);
> +}
> +#endif
> +
> +static struct irq_chip eyeq_msi_irq_chip = {
> +	.name			= "EyeQ5-MSI",
> +	.irq_mask		= eyeq_msi_mask_irq,
> +	.irq_unmask		= eyeq_msi_unmask_irq,
> +	.irq_ack		= eyeq_msi_ack_irq,
> +	.irq_compose_msi_msg	= eyeq_msi_compose_msg,
> +#ifdef CONFIG_SMP
> +	.irq_set_affinity	= irq_chip_redirect_set_affinity,
> +	.irq_pre_redirect	= eyeq_msi_pre_redirect,
> +#endif
> +};

> +static int eyeq_msi_domain_alloc(struct irq_domain *domain, unsigned int virq,
> +				 unsigned int nr_irqs, void *args)
> +{
> +	struct eyeq_msi *msi = domain->host_data;
> +	unsigned long bit;
> +
> +	if (WARN_ON_ONCE(nr_irqs != 1))
> +		return -EINVAL;
> +
> +	scoped_guard(raw_spinlock_irqsave, &msi->lock) {

raw_spinlock_irq(). This is preemptible thread context.

And you don't need that lock to protect the bitmap. alloc/free are fully
serialized in the core code through the root domain mutex.

> +		bit = find_first_zero_bit(msi->used, EYEQ_MSI_MAX_VECTORS);
> +		if (bit >= EYEQ_MSI_MAX_VECTORS)
> +			return -ENOSPC;
> +
> +		set_bit(bit, msi->used);

> +		/*
> +		 * Drop a stale latch left by a previous owner so the new
> +		 * owner does not receive a spurious MSI on unmask.
> +		 */
> +		__eyeq_msi_ack_irq(msi, bit);

This does not need the lock either, right?

> +	}
> +
> +	irq_domain_set_info(domain, virq, bit, &eyeq_msi_irq_chip, msi,
> +			    handle_edge_irq, NULL, NULL);
> +
> +	/* Mask on the first disabled edge; the state-aware ack keeps it latched. */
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
> +	guard(raw_spinlock_irqsave)(&msi->lock);

See above.

> +	if (!test_and_clear_bit(hwirq, msi->used)) {
> +		pr_warn("attempt to free unused hwirq %lu\n", (unsigned long)hwirq);
> +		return;
> +	}
> +

The mask needs it obviously.

> +	__eyeq_msi_mask_irq(msi, hwirq);
> +	__eyeq_msi_ack_irq(msi, hwirq);
> +}
> +
> +/*
> + * The same callbacks serve the PCI MSI parent (root complex mode) and the
> + * platform MSI parent (endpoint mode).
> + */
> +static const struct irq_domain_ops eyeq_msi_domain_ops = {
> +	.alloc	= eyeq_msi_domain_alloc,
> +	.free	= eyeq_msi_domain_free,
> +	.select	= msi_lib_irq_domain_select,
> +};
> +
> +#define EYEQ_MSI_FLAGS_REQUIRED		(MSI_FLAG_USE_DEF_DOM_OPS |	\
> +					 MSI_FLAG_USE_DEF_CHIP_OPS |	\
> +					 MSI_FLAG_PCI_MSI_MASK_PARENT)
> +
> +#define EYEQ_MSI_FLAGS_SUPPORTED		(MSI_FLAG_PCI_MSIX |		\

Alignment fail.

> +					 MSI_GENERIC_FLAGS_MASK)
> +
> +static bool eyeq_msi_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
> +				       struct irq_domain *real_parent,
> +				       struct msi_domain_info *info)
> +{
> +	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
> +		return false;
> +
> +#ifdef CONFIG_SMP

This can be

     if (IS_ENABLED(...)) {

No?

> +	/*
> +	 * Ack in the parent irq_data before a redirect, and make the device
> +	 * chip ack a no-op so it is not acked twice.

That reads odd. How do you ack in the parent irq_data?

Something like this perhaps:

        Let the MSI parent domain chip ack before a redirect and make
        the device chip ack() a no-op so it is not acked twice.

> +	 */
> +	info->chip->irq_ack = eyeq_msi_ack_irq;
> +	info->chip->irq_pre_redirect = irq_chip_pre_redirect_parent;

Thanks,

        tglx
