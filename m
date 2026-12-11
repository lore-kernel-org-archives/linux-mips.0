Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987956;
	b=3O+uYja3p3FENF/SwdO2eECetJchWrWhKXLGW3lQ5Rp8ItMChXKw+ltmzWDj6D06cv21
	 TU8Icl7tcEnNyNvQ02m3qC5AvAwMuJ774TWkJZObh7PkFDTONjXhISkIngermQIq1XPNL
	 5+ke6C4+LseWl74uM+FfIlytcVPepZSsZsbgMOFKMIKDf8dXI5FLHio1RGXIi4Nl4PAc7
	 br9dHGl2n4kPlr0TA/gcGTKWPWEh4soYnkjCSe66k4vDewcEogURIbB0qAU/YI6cJgerJ
	 IOGFeHIfIx5a8+/Ce6VW8FRQx+O615vdVMbPxdwcWj0LV5US6qYaE++A3GQyFOy44Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987956;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6JmDybhEMDl80K3XY3Xt6yFMj8+T0uxVDAgg1Qm/d2A=;
	b=FIDQLCqXinHnjd+FsMBmr9aHMVVPijq/xTpu0ml9AKfd46UAoTuCN/PpN9/SLrPUi1Z9
	 frraB3lQc2UB1jud0sg7fMKsCM9KLj2aMGoz2LUEkI421B/bcbA5wd8MMEvI7Ev4Unyzs
	 v4pzMKIfadjKmxTGA2igpF6DShcYJCb4U61szEYvkPVvFmgXQzFy+Sgo6eUg/eb1UMVuX
	 lOoKaHRJ1LmLBPbZT8xZcoS1R/fEzsDBY0HOdd2oGwEzxTeGQoAI/6DQ3INDC75UmJvtS
	 7nQ18wEUUKo+IAHWMtds4ikInxMMixlCzgIetapuGXVY+DsgNwSuOcL+1Z4kvp3Q2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DBF606A31D;
	Fri, 11 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id BF7B410044A; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B77C7C0EA5; Fri, 11 Dec 2026 12:10:36 +0100 (CET)
Date: Fri, 11 Dec 2026 12:10:36 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] MIPS: OCTEON: program L2C_CTL on CNF71XX too
Message-ID: <axvaLJrY3128RYS_@alpha.franken.de>
References: <20261117163939.3727065-1-orgads@gmail.com>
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
In-Reply-To: <20261117163939.3727065-1-orgads@gmail.com>

On Tue, Nov 17, 2026 at 04:39:39PM +0000, Orgad Shaneh wrote:
> Since commit bd978130307c ("MIPS: OCTEON: program L2C_CTL, not L2C_CFG,
> on OCTEON II"), cvmx_helper_initialize_packet_io_global() writes L2C_CTL
> instead of L2C_CFG, because L2C_CFG does not exist on OCTEON II and
> writing it hangs a CN6335. The test is OCTEON_CN6XXX, which leaves the
> CNF71XX - also an OCTEON II, as OCTEON_IS_OCTEON2() and the rest of this
> file treat it - writing the register that commit says is not there.
> 
> Use OCTEON_IS_OCTEON2(). OCTEON III (CN7XXX) still takes the L2C_CFG
> path, as before: I have no such part and do not know which register it
> wants.
> 
> Fixes: bd978130307c ("MIPS: OCTEON: program L2C_CTL, not L2C_CFG, on OCTEON II")
> Signed-off-by: Orgad Shaneh <orgads@gmail.com>
> ---
> RESEND: bd978130307c is in v7.4-rc1 now; this still applies there
> and to mips-next. No change but the Assisted-by tag, now dropped (an
> LLM helped write this patch).
> v1: https://lore.kernel.org/all/20261019034918.3805764-1-orgads@gmail.com/
> 
> Found by the Sashiko review bot on the original series. By inspection
> only: I have no CNF71XX board to test on.
> 
> diff --git a/arch/mips/cavium-octeon/executive/cvmx-helper.c b/arch/mips/cavium-octeon/executive/cvmx-helper.c
> index 107b1be..c02448b 100644
> --- a/arch/mips/cavium-octeon/executive/cvmx-helper.c
> +++ b/arch/mips/cavium-octeon/executive/cvmx-helper.c
> @@ -1028,7 +1028,7 @@ int cvmx_helper_initialize_packet_io_global(void)
>  	 * to the cores. This avoids conditions where IO blocks might
>  	 * be starved under very high L2 loads.
>  	 */
> -	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
> +	if (OCTEON_IS_OCTEON2()) {
>  		union cvmx_l2c_ctl l2c_ctl;
>  
>  		l2c_ctl.u64 = cvmx_read_csr(CVMX_L2C_CTL);

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
