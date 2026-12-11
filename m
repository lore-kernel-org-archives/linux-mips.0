Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992549;
	b=5p3EpOWY9MN4PwzdFSpnMv/iyiH0i9D7xxskkLvy+M4pfBqTxW0JF54AgxGsCljaH8dX
	 aQf24Ot/GEw/SYw4pckasCiaNq+uCqIW4rqmqzB+d9kTtR727Z0nqCnKcLJis+T7A4bvy
	 a07RiCJaRakCOBSLhOv2FCycvzl1tfP6yxjk8NftcDkCMs/0D3HBjN0lo7Cvppd07y6qG
	 Y06WJADrtowfx1fjpbjB194iD0lYLTfDTBXNFTD5QY2Mpbp+w0jJJm79AT+LVlBA524qF
	 rMTSgYcvNQnpP9vEfeHUnc/gqOQ5F/bC8f/Q7mC2wiV69ryEtZaZDLtWe9VS8PGwghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992549;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UImaiM9/yZMA0oBODL3Aw3hMP3LHyE3//uryyWkg37g=;
	b=hj98iUxQ9ImoujfJKOM6EAxwHT9YkVpHuN6/xdvuNb0pD+JTpemYi3K8p/oO38KXfm3x
	 g4k4HFRpjKPmvtZjQ3RaoqagM7zUwzlTudlYra87+NPHCn8HrNo99XJMdvBLnA92GmZ/v
	 UsoozfdKz4wk3Rw0uqYEzCP3Rk2eIo4XjljHQjI40A44ZTxDVhRbHwC6fMsRdoylskd1z
	 EqFOXf6Hy5jcE7ThaOn/eodimaki+jxXbcAUC3cOYhQ+Ff98QvHhbN6fX8jtveghmRP0K
	 3cXahXQV5uU+TSVFxBaNZmYWV+dU/bWfvqxPOKMOFkKBdjpjeAYvVaFTlPBLlsSgwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C7B606A6B3;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C7B606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 1A73E100496; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 57DD1C0ECA; Fri, 11 Dec 2026 12:53:08 +0100 (CET)
Date: Fri, 11 Dec 2026 12:53:08 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 06/30] MIPS: SGI-IP27: reserve the bottom 64MB of node
 0 on Bedrock hubs
Message-ID: <axvkJEjrebMda6CA@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <accb4adfe595e6a0093f0466112428b08865bfdf.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <accb4adfe595e6a0093f0466112428b08865bfdf.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:20PM +0100, Imre Kaloz wrote:
> On Bedrock hubs, reserve the first 64MB, the bottom of node 0, and
> place node 0's node data above it. The PROM keeps its directory,
> klconfig, launch and NMI blocks there, and firmware regions up to just
> under 59MB on Fuel. node_getfirstfree() covers only the kernel image,
> so the area needs a reservation of its own.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-memory.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
