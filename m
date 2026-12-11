Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992550;
	b=dMTYJqTxrlbreGZ3PXKKjUX0uSsPGti9YqQWzdtTEskkfrFOVdEMGmRq0EIpXqySBw3P
	 24LwJdglY88APHTO7+uz0TRPqVLAP+MJfDjhxyzd5X4BkURdSdve3VJVCq4kptjlp5+iI
	 2sKPyJDVgm3P374LxefGYrd+VTga+zRYgKwt/Qg/NMLzI6kgcQlV2/Y2ggsTb7peSg9ag
	 cV0EtKsQNze1rWXKGXUGmp4RiraO49P/1xlKhNoKEwCnxaVJuW1BieyVMPHpPtpEfIDXC
	 1VrTTFZ+EqK9oPxsA5GnZNJPknOFw4ML2Jb9avbCTAHCOSTO3UyuEb3BBINGUIO3FMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992550;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6fNX446VCn0edBjDyFBZDvgoML9sM69f/YcH220MrCU=;
	b=Tlk3y1z0GiwrylxWMi+Q0g/OgqvfXIaLA1oYNOpElXZoVbwH1KevrcPZhMSAe+JY9Gya
	 NY5ubWegSlgmGCLT7KiJgKUC/bfV3XD/pJyrGadWL+Gabi2rbn8XyfEgq3euGJwfAhfxb
	 jDQop4Qii1qIfuOakO57Bjkvm507SEAV9EBY+ma+M2vbQuhk4ugcBIU/8lGpdnpHRHOBA
	 zKzHyJAKMH/xZFQmHGVl80smhYWk2Zt1BCImFIhGlBp/7Q2la/1n//IL9zU8bs6MZ+QNH
	 Vm/FxWlFi6BYWjELeb/DteSXRn0BIs5G1OaYvNc12idpNge1yZ0zIe8SS9FP0GrQ0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C9D606A6B4;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C9D606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 5121C100498; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id A7AF7C1181; Fri, 11 Dec 2026 12:56:44 +0100 (CET)
Date: Fri, 11 Dec 2026 12:56:44 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 16/30] MIPS: PCI: xtalk-bridge: recognize the PIC
 widget's 64-bit-only registers
Message-ID: <axvk_NPbkUrgQKej@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <90cc44f343435736c19dc4bbc279a837770c0815.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <90cc44f343435736c19dc4bbc279a837770c0815.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:30PM +0100, Imre Kaloz wrote:
> PIC replicates the Bridge/XBridge register layout, twice in one widget
> window for its two PCI buses, and does not accept a 32-bit write to half
> of a 64-bit register. Flag it, widen the register accessors to the
> double word, and spawn a controller per bus.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/include/asm/pci/bridge.h | 71 +++++++++++++++++++++++++++---
>  arch/mips/sgi-ip27/ip27-xtalk.c    | 30 ++++++++++---
>  2 files changed, 90 insertions(+), 11 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
