Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992552;
	b=xlyMqD5B2qiJvL11ajtY9GcRffiJyk7gW2R5qbZ3Dy0j40VsGWIHps0mRu5rZdg17qUu
	 3nVPlxJ0fp3IudZDocH/bfam1qZ1lZVGfiMhaGpsY7r3SdMY3YErjEhK6KE6+JFRuB3g5
	 ZPV8odWWD0t4eHMguLSOS++VTocJLaJZFICkmcjI+AAg1pMJd+iDx01zk2eOwYmwDAFhP
	 oLWTIIndQOWlJ9JGpR+yU45osSaJFZ6oLCuNKeRKv6ZPnMqwpIHqrdXQtBNv5djMDn2Ky
	 DyMCWLP3iv05YYehKpt3ABzODshbpSBV4SLFl7PkLRDq2DwztX0RnrFhyxmh3l46lfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992552;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gfPqiZGCznpIR/MkMaiAmX0c2t3yFxcd8HM9B19iX+o=;
	b=cOZdtrj1QrjliXt/IJX1AhPGQwTTUlWHNqf6Kdv7a3a2Swlbsnh59dzGu2h3wqpjm8l+
	 M1q36Ht/y0D9tNaWl5wsy0FYpuzjmt3FnAVddej6/hobBQuTQCK1/Y/sR9MxqX9+ZHqaB
	 chbfuSMgaJpV7aqAtd5ICGa0pCIJgP9VWYlmNI2LYAeoq5PaETnPeWebpGj8SQj+Vuokk
	 qdwCaKFycUgdMZVq4kTx2ydPxt5mMRvGhyJMG3/jWB7zbrEA8FdgDzBjTQAm5oIIggmSN
	 e6GvhUta+JRDx8ChoV4vdPySyhAeooRcRCtWVpIJ4N2+CsTIaAG4i6NcTxlsOe1bCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0E060A2631;
	Fri, 11 Dec 2026 12:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0E060A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 8003410042C; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 138D7C10EF; Fri, 11 Dec 2026 12:54:17 +0100 (CET)
Date: Fri, 11 Dec 2026 12:54:17 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 09/30] MIPS: SGI-IP27: take a CPU's node from the CPU
 table in per_cpu_init()
Message-ID: <axvkaZLSqvXEwGZ9@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <a344f6109ab4bde26d593b615f1775effe612847.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <a344f6109ab4bde26d593b615f1775effe612847.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:23PM +0100, Imre Kaloz wrote:
> mlreset() sets master_nasid and then runs cpu_node_probe(), which
> records every CPU's node before the first secondary launches. Take the
> node from there, so a CPU coming up inherits it from the boot CPU's
> scan instead of reading the hub again.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  arch/mips/sgi-ip27/ip27-init.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
> index fab4fd1a77d2..1db4a74b8428 100644
> --- a/arch/mips/sgi-ip27/ip27-init.c
> +++ b/arch/mips/sgi-ip27/ip27-init.c
> @@ -81,7 +81,7 @@ static void per_hub_init(nasid_t nasid)
>  void per_cpu_init(void)
>  {
>  	int cpu = smp_processor_id();
> -	nasid_t nasid = get_nasid();
> +	nasid_t nasid = cputonasid(cpu);
>  
>  	clear_c0_status(ST0_IM);
>  
> -- 
> 2.47.3

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
