Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689950;
	b=jPgzeVndlC1s77nAP/hPAAopTJq3pyNQpmWZj0Ifj1WCnFeTj+VaYxrnPVb2yue2sFlo
	 d/IQZA4HIePgAN/CCQfw28jAi/lkObW1fMUc2evqFGP9qm5atw9Kh+moL7/DOkEOekVAc
	 ED6GDY1cL9MKBrCMgjxBKnvQDazGVjlsO+MB9G4WEWdKhTD9rM/blgzhMVuftrutFuSa+
	 PM7OzKkaQHVN0HZwipuKE+PU1O1hN7KZmImd2luOVabU48jKKdZept6AzddNRbbT9cRis
	 NRgBZ68HQkakXDPhip0EVE/sQsltPKMt26J70KEAY1C/MN7I9m52U0iYtbpOM7A87LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689950;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XEklPL8V1bYHj5lRy/4zfchIrz54sbFAluaa2FfyPjU=;
	b=XMoTzpyRY+hx/Y5Mj1PWVG0IasqaNs8v+6xuH5Lu3OGV0NjRlIJTyXPmP1RZlg718n1p
	 VlZedCTK1hwWpSEZxSswiJqfFrcZazxKCmboengak5Hb1uU7c4KC1HCDzLYkHvlONrSqz
	 pvnL+jXIJ0AmYf4r5gMvRMr1NhsCLMnHYSTMvmfdwaDSVrJ3uPr+3GkHKAHNe12JKU+oZ
	 dv+3cORg4jvvnoHO5bFboTxjtYlp1Xq0hb+jxrQlOzyoptyC+WFAbNniRKhtKAkG9hCpO
	 1c+IKjk54FpbUf7p1BZUUudCc9Po7atoU/i8OlqcbSHvebFRSILg2QJVvbUckUVb3cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DAE606A32F
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DAE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 5ED79100456; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id C30C7C0F0A; Sat, 19 Dec 2026 15:13:28 +0100 (CET)
Date: Sat, 19 Dec 2026 15:13:28 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: Cobalt: Make cobalt_board_id __ro_after_init
Message-ID: <ayaRCJZRZLz9FXXz@alpha.franken.de>
References: <20261211215601.3401308-1-f.fainelli@gmail.com>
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
In-Reply-To: <20261211215601.3401308-1-f.fainelli@gmail.com>

On Fri, Dec 11, 2026 at 01:55:59PM -0800, Florian Fainelli wrote:
> Past the PCI fixup, nothing ever writes to cobalt_board_id, therefore
> make it read-only past init.
> 
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> ---
>  arch/mips/pci/fixup-cobalt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/pci/fixup-cobalt.c b/arch/mips/pci/fixup-cobalt.c
> index 00206ff52988..80bfcdf89233 100644
> --- a/arch/mips/pci/fixup-cobalt.c
> +++ b/arch/mips/pci/fixup-cobalt.c
> @@ -141,7 +141,7 @@ static void qube_raq_galileo_fixup(struct pci_dev *dev)
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_MARVELL, PCI_DEVICE_ID_MARVELL_GT64111,
>  	 qube_raq_galileo_fixup);
>  
> -int cobalt_board_id;
> +int cobalt_board_id __ro_after_init;
>  
>  static void qube_raq_via_board_id_fixup(struct pci_dev *dev)
>  {
> -- 
> 2.53.0

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
