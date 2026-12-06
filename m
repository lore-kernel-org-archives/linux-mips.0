Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525201;
	b=gW7Jh45v868r/nYN/dsZDa3EulRGkvomaMVfocrZpEZ2YbNUBewd4ag1tIzZuZVXJsOS
	 tQ+Ry70erFyqmpu/8Bo7NNjOfK2hr7Hs9XMI6sU/wlWZ7eZB1SbzUh3ac6fpfUuL1mwzw
	 PCKASeVaJ7k5jJoLpL85ptSB0QQ4wjGgvusxz1nd7B7P4ICnBCOAlAk0pMhjovTFY7haa
	 HCicTZabdwbV8JBX3jsBI1REmEaFLxYgHW5pFgbJsj+NTUeHWmbrqoKDcPQyaROTj5uuE
	 ho3tJmQkWKn0i4lzDQQYGzViPqLc8gqKEMIVjyPjHSG+Kr5MBu/4ixN7mHR/gIiDA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525201;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=qA7LHjIPNQnEV49v2KWBhCjoXiJfLGpag32rhrsaceE=;
	b=Z5L84f05GGAhzxHcoI5Y3mhvlAzmjrX9dLsIhEyy00lNvwsgOgMj/Sl0XevpLQjx15hz
	 61GAFbKKWbHCeZMNKEPGg4Afe/1Nq2t/j/GZQUjKx2D+HkNeiH8bj3NwPU2Ac0bm2xmSo
	 q7/Vyn9bEUdbSew/kszi1jllMPl9KrANu1zMOGvgv0bImKA4ibCI5So6zpOhkVRWz+ZaR
	 l60bSXaevA6sNfG4nG9TFcQwhHraxFBduJ14THoO3VXhB8wLFvJtG2NbYShRyat6jU3I6
	 1YMZneyk32+evM789OC3eZ9tXKfd0V6V3995dHV8Z+N6iEuCpa7trSWWhCA17evhpiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=tWGhKUM1;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13645606A31F;
	Sun,  6 Dec 2026 02:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13645606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=tWGhKUM1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796525198;
	bh=jUHpcopyChQZuMO1/BsgOLaNdvnwS104Ysy9ZunXuP0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=tWGhKUM15IbKZmT1ZyFMobHzPofXD48tOWrKARditzIOfe3AyXN/lReUTyz40X9hj
	 WFjgI8mIqXxjvlTnXgs6RFQdL963U3JkpTSU5SuNdLaIcX3/pyLzQ9Xc9aG1iXgZtF
	 L3CNx/TQi9BllIJ44BWCN48hV04UoUjVVgp7nkM2hrOcO62lTA6FAoNC4lR+i0wr5p
	 QqnhSEzg/gOxyB/LwV51DpN3XQD87J9ebZF96AKeSDIQZCzE60unPeCx5v32u5xEM0
	 /07ym72Ofkeui5AuHYaNPQxIpGg0D3eXoU4hTVn9Y3B6z2S76U1P1WYuPGQNNS6rjK
	 pT4TNLb2I4J8g==
Received: from [172.16.1.1] (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 256901C00FA;
	Sun, 06 Dec 2026 04:46:37 +0200 (EET)
Message-ID: <c9a846f8146ac412f1c3033bd3f6b5be6f04023a.camel@rendec.net>
Subject: Re: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on
 probe failure
From: Radu Rendec <radu@rendec.net>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 florian.fainelli@broadcom.com, 	tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com, cernekee@gmail.com, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Date: Sat, 05 Dec 2026 21:46:35 -0500
In-Reply-To: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
References: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 19:29 +0800, Guangshuo Li wrote:
> IRQ-domain creation can fail after the per-CPU parent handlers have been
> installed. Freeing the controller without clearing those handlers leaves
> them referencing freed storage.
>=20
> Track each installed parent IRQ and detach its handler before releasing
> the controller. Also unwind partially initialized CPU resources.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 i=
nterrupt controllers")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> =C2=A0drivers/irqchip/irq-bcm7038-l1.c | 12 ++++++++++--
> =C2=A01 file changed, 10 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/irqchip/irq-bcm7038-l1.c b/drivers/irqchip/irq-bcm70=
38-l1.c
> index 54a8557ef557..5cf1fd8e8b3b 100644
> --- a/drivers/irqchip/irq-bcm7038-l1.c
> +++ b/drivers/irqchip/irq-bcm7038-l1.c
> @@ -48,6 +48,7 @@ struct bcm7038_l1_chip {
> =C2=A0};
> =C2=A0
> =C2=A0struct bcm7038_l1_cpu {
> +	unsigned int		parent_irq;
> =C2=A0	void __iomem		*map_base;
> =C2=A0	u32			mask_cache[];
> =C2=A0};
> @@ -267,6 +268,7 @@ static int bcm7038_l1_init_one(struct device_node *dn=
, unsigned int idx,
> =C2=A0	if (of_property_read_bool(dn, "brcm,irq-can-wake"))
> =C2=A0		enable_irq_wake(parent_irq);
> =C2=A0
> +	cpu->parent_irq =3D parent_irq;
> =C2=A0	irq_set_chained_handler_and_data(parent_irq, bcm7038_l1_irq_handle=
,
> =C2=A0					 intc);
> =C2=A0
> @@ -408,7 +410,7 @@ static int bcm7038_l1_probe(struct platform_device *p=
dev, struct device_node *pa
> =C2=A0			if (idx)
> =C2=A0				break;
> =C2=A0			pr_err("failed to remap intc L1 registers\n");
> -			goto out_free;
> +			goto out_unmap;
> =C2=A0		}
> =C2=A0	}
> =C2=A0
> @@ -440,12 +442,18 @@ static int bcm7038_l1_probe(struct platform_device =
*pdev, struct device_node *pa
> =C2=A0		struct bcm7038_l1_cpu *cpu =3D intc->cpus[idx];
> =C2=A0
> =C2=A0		if (cpu) {
> +			if (cpu->parent_irq) {
> +				irq_set_chained_handler_and_data(cpu->parent_irq, NULL, NULL);
> +				synchronize_irq(cpu->parent_irq);
> +				if (of_property_read_bool(dn, "brcm,irq-can-wake"))
> +					disable_irq_wake(cpu->parent_irq);
> +				irq_dispose_mapping(cpu->parent_irq);
> +			}
> =C2=A0			if (cpu->map_base)
> =C2=A0				iounmap(cpu->map_base);
> =C2=A0			kfree(cpu);
> =C2=A0		}
> =C2=A0	}
> -out_free:
> =C2=A0	kfree(intc);
> =C2=A0	return ret;
> =C2=A0}
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Reviewed-by: Radu Rendec <radu@rendec.net>
