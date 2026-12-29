Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537417;
	b=oc4Zh9h44vsKkUGa5XF78eqpjTZNB/K26fBMwSg1iACy11ffUc3D0j54p4LnlhL06yWJ
	 W0FRNUUBI2nOU0ryPUjkTT/sTRS20SfbaieoQECATLpg5GCTCDmqvhMPsb9CKRt27eH/7
	 edqvFzF4MiE96K1wuo+WQxsEOy9nxoMT5ZGknzPeVaJS9vRrQlTLS8fa06rmOtQ7dOm2Z
	 ZqGtyLze1WPEwybw2ANuxexoW9jF1fOWjDVHWHVwKPWYMz2VITsKAI+i/j5RQDzLoyHRu
	 QNnkzTpf+zaC5SKnVHwtPR7AVREotw4TJyKhAAZ7z3w0wByzHg1ziMhMDeJ0R8yEqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537417;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WT7vcfSOWQfpKX0XmsdyAN8+EnPPmIZZADNe0MAv8Kk=;
	b=WW0r2bDRlu/1e1MpsF2tpnNocX/ZwlgLrSQgquUE35hIeJ+hIfyP/3biBPIiSHLN0CLM
	 FarXT06XjyeTP+7us1oYEOtxgeUVrNfVJu0mOgsQ+s3ARebf4GFsMnLz2qLJd6Cgmnjds
	 7U0y9HFT8V1IM/IpIJIILVJn14xYT1IrIbshDQWE5LmlRQ1HN9beMHpP9O2Su5pgRPgat
	 m2fgbCFLQS0YVQkw5tmA+ogaICk1D1nyB2t076ootZlDbYLtvrUl5mbiCt3tAFAZdMro2
	 dNEIiHOYrFeZoCo6lBWRqPQ2d/1MZMZK0wTz6/K1QvXQ8+YbAXqAtFlwsmcVzvI6pFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9B9606A330;
	Tue, 29 Dec 2026 09:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 07F74100418; Tue, 29 Dec 2026 10:43:27 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 5E115C04C1; Tue, 29 Dec 2026 10:00:38 +0100 (CET)
Date: Tue, 29 Dec 2026 10:00:38 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org
Subject: Re: [PATCH v5 5/5] MIPS: dts: bcm6362: add the integrated WLAN
 backplane
Message-ID: <azN2thsq68_MVJca@alpha.franken.de>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
 <20261227-bcm6362-wlan-v5-5-4c40ce5a2666@mythread.it>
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
In-Reply-To: <20261227-bcm6362-wlan-v5-5-4c40ce5a2666@mythread.it>

On Sun, Dec 27, 2026 at 07:10:09PM +0100, Alessio Ferri wrote:
> Describe the bcma backplane of the integrated WLAN macro,
> with its clock, resets, power domain and the interrupt of the 802.11
> core. It is default disabled, boards having the WLAN need to
> enable it.
> 
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  arch/mips/boot/dts/brcm/bcm6362.dtsi | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
> 
> diff --git a/arch/mips/boot/dts/brcm/bcm6362.dtsi b/arch/mips/boot/dts/brcm/bcm6362.dtsi
> index d74021925c53..c6de39588840 100644
> --- a/arch/mips/boot/dts/brcm/bcm6362.dtsi
> +++ b/arch/mips/boot/dts/brcm/bcm6362.dtsi
> @@ -261,5 +261,25 @@ usbh: usb-phy@10002700 {
>  
>  			status = "disabled";
>  		};
> +
> +		wlan: bus@10004000 {
> +			compatible = "brcm,bcm6362-wlan-bus-axi";
> +			reg = <0x10004000 0x1000>,
> +			      <0x10007000 0x100>;
> +			reg-names = "chipcommon", "wlan-ctrl";
> +
> +			#address-cells = <1>;
> +			clocks = <&periph_clk BCM6362_CLK_WLAN_OCP>;
> +			#interrupt-cells = <1>;
> +			interrupt-map = <0x00005000 0 &periph_intc 7>;
> +			interrupt-map-mask = <0x000fffff 0xffff>;
> +			power-domains =
> +				<&periph_pwr BCM6362_POWER_DOMAIN_WLAN_PADS>;
> +			resets = <&periph_rst BCM6362_RST_WLAN_SHIM>,
> +				 <&periph_rst BCM6362_RST_WLAN_UBUS>;
> +			reset-names = "wlan", "wlan-ubus";
> +
> +			status = "disabled";
> +		};
>  	};
>  };
> 
> -- 
> 2.56.1

Acked-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
