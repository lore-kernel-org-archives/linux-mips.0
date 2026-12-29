Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542730;
	b=G/43rCqLPeDpuqw5O1aUR8Ebt6gGbh1tSDvsL9U6l5k8uM0S8r4f3HIAWQhsi42utXx4
	 Zb+fnmc3nAS21jNs6DdVv/MJsUBMOqH4HZ6CIxsMJOoaJkT9u4GplisiD5IavE7VRYClY
	 vZYcoizeQYlkSEWhnrcblNM768ey98EjDTRtjrh41JAz/DMHZogqssc9u8InuYtrtKPaG
	 KcRqebHQwQNqCl6Dyzow19wq8hsQyPOE3D5l5X6bMe8cANL/GgAS1XMoj+MbPVKFfR/zi
	 wNvCKF4nXnc/qC0MU4IcWno5xy/gXBtCrJ37f3AZFvYPe5kfTLo9SOfh4pJ9E86vDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542730;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c0hKB7zyT1Iul2o44cI/aulpo+M/J0g3sQVPlo4Doew=;
	b=PdTDozkB+8W3RB5J1aNq/6Jo4xNiO777F2+PxERUuCTx1cH21VctxrsEheXYyOUs8BQY
	 NK63s+S6Dq3CGsTS7cFSncnBb/GhO81RFAIvCbpDmlLyps2zJMB9MlKtvKDUKB5Qq1GQD
	 Nl7Rq0VvmqXL06v6zGwxRKgtuCcN7mBWfGK/DXdDHASZP9DIm5/4nK18x6MfhRnvbryr2
	 xPYRJwj731loKP3C3KTswaZryRY7kXbrXiNZHfbC10bi9Hm4gDd3NjlZW57vKP4YGIS2d
	 4dVDXI9YmIxfeHXXXmeC5Gn7PKj5Rkd4vHoEzAGoVROl60E3scWTHCzGy524xFJruDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E153606A330
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 11:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E153606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 31F56100453; Tue, 29 Dec 2026 12:12:06 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 774C1C02A7; Tue, 29 Dec 2026 12:05:01 +0100 (CET)
Date: Tue, 29 Dec 2026 12:05:01 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev, linux-mips@vger.kernel.org
Subject: Re: [PATCH 2/2] staging: octeon: set the port device-tree node on
 the net_device
Message-ID: <azOT3QEXEX8K3dZa@alpha.franken.de>
References: <20261223134155.26752-1-kaloz@kernel.org>
 <20261223134155.26752-3-kaloz@kernel.org>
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
In-Reply-To: <20261223134155.26752-3-kaloz@kernel.org>

On Wed, Dec 23, 2026 at 02:41:55PM +0100, Imre Kaloz wrote:
> A DSA switch whose CPU port names an octeon port as its "ethernet"
> conduit is matched against the net_device's device node, which the
> driver never sets. The switch then defers probing forever. Set it to
> the port's node.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  drivers/staging/octeon/ethernet.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
> index daf032709286..49de6f4cd1aa 100644
> --- a/drivers/staging/octeon/ethernet.c
> +++ b/drivers/staging/octeon/ethernet.c
> @@ -854,6 +854,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
>  				free_netdev(dev);
>  				continue;
>  			}
> +			/* A DSA switch finds its conduit by the port node */
> +			dev->dev.of_node = priv->of_node;
>  
>  			INIT_DELAYED_WORK(&priv->port_periodic_work,
>  					  cvm_oct_periodic_worker);
> -- 
> 2.47.3

Tested-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
