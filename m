Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689950;
	b=EQisjhHlBVgfpByytlyaqtADPZtjDHY3ADkAfN80KW55lnp6lKEpMBwDa/ZimZmPWKLG
	 ORrGgmS5/JPKVB4Z5nEskvHiKBcO2E7cbl4J31iGDrl3zmNzXM4XZRXYv96Kp8qIUb3gY
	 CYhVN8479HqyEVuq9QrkRfUCpOyVE4z+YkHPVB9QeMeLjvg8p0hYuBPN4C7xPlLFkiL6t
	 /q1GbbCrJ1l8OjW0PkZwoqs9EK6WwhpBjZ1iDF7zwQJgDvj0Z92PY/mYF4fToLsOq/RJZ
	 apsG7/ddhq4I3dU0YiMk10eLufUofM8LjepiDc22TreoQ9zb8xQSuk2MU/BYAldiZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689950;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NEX3X/EKHj2yhw5icp3RtHieLW3Y0/vlnApU3dK4/b0=;
	b=UpHOHDxtnS7zpKFIBCkn2ZvUfMVPq/dlQTEinRgcMZ0dwVCnDS2jA2N1MmYnLGEoSd/7
	 p100/CQ3om+0Zu8PMuMpM9fp8Tn14veUGnLZci9v3abkkNK4IDfaUcioGzQUrjhfedtw4
	 Ui7a3/Ev+DVoGilDnjElfM596nbY/Ii2z8rULtWLzZk86Ubo3C+B1FjFLAhNmd2Gv43QX
	 09RiDlqrXsAToXgqF3qGL/oVDmyDkLKgeYTmrStEHka9+cn4wI/DSZ2qhyL4JJ64Yr7pn
	 PmQw9cqW6WC7XSiWlKXLumAQFg+iOi1Fava2QH2VDTV9v+IlDlPomSJ9U5R5MnV10GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75601606A333;
	Sat, 19 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75601606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 5612B10044A; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 3137CC0A35; Sat, 19 Dec 2026 15:12:35 +0100 (CET)
Date: Sat, 19 Dec 2026 15:12:35 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: shen497@purdue.edu
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MIPS: OCTEON: irq: Use %pOFn for the CIB node name
Message-ID: <ayaQ00MzDLcnucp_@alpha.franken.de>
References: <20261208-octeon-irq-pofn-v1-1-ce1ef7ad6c20@purdue.edu>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-octeon-irq-pofn-v1-1-ce1ef7ad6c20@purdue.edu>

On Tue, Dec 08, 2026 at 01:35:41AM -0500, Mingjie Shen via B4 Relay wrote:
> From: Mingjie Shen <shen497@purdue.edu>
> 
> Commit 9475e90f024a ("MIPS: Convert to using %pOFn instead of
> device_node.name") converted the messages in this file that print a
> node name to %pOFn, but missed the one in octeon_irq_cib_map(), which
> still prints irq_domain_get_of_node(d)->name with %s. Convert it too.
> 
> Signed-off-by: Mingjie Shen <shen497@purdue.edu>
> ---
>  arch/mips/cavium-octeon/octeon-irq.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/mips/cavium-octeon/octeon-irq.c b/arch/mips/cavium-octeon/octeon-irq.c
> index 900cda918a9a..edd2277d6f25 100644
> --- a/arch/mips/cavium-octeon/octeon-irq.c
> +++ b/arch/mips/cavium-octeon/octeon-irq.c
> @@ -2218,8 +2218,8 @@ static int octeon_irq_cib_map(struct irq_domain *d,
>  	struct octeon_irq_cib_chip_data *cd;
>  
>  	if (hw >= host_data->max_bits) {
> -		pr_err("ERROR: %s mapping %u is too big!\n",
> -		       irq_domain_get_of_node(d)->name, (unsigned)hw);
> +		pr_err("ERROR: %pOFn mapping %u is too big!\n",
> +		       irq_domain_get_of_node(d), (unsigned)hw);
>  		return -EINVAL;
>  	}
>  
> 
> ---
> base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
> change-id: 20261208-octeon-irq-pofn-721ce9748309

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
