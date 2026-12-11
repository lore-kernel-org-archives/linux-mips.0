Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992549;
	b=nsN85EjegwqWg2TmEmiHs1OOj1GbYXn7JweyHIG4Q8gVkJbFUoUYJuarQCj0CRhTyC/v
	 1CDUZas64lwWI2CUdJ9burjUVAmzU3Jse9I4cuRZ8lXS3aas1BYmUqc8eqpArod7VBTvW
	 b6nf38fOxaCUbqpnhqpetptc83QMkIQtfDS//uue9tLLLKUSNZBZzqcv8P6YXDdhufP/L
	 1lWZ6XCsGft+AudwcJtDk3sfKdBR/Cf23ScG73P/Vsx30IscG9zo8MT+6tNqPOD5pjCue
	 Y5n9lee3YyRlwvrqbHTGHFf0z099+QXNWpjLwwoinzI2ezdKLxc8BivGO4FKMvbeL/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992549;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OnKUdjuEF1cnzFm7bDsHMr6QF8UzQCKVLGJgY06+cmY=;
	b=yOH5A9zCHog4QlVUXBUkyW/TMCbXYd2o0XhJBfP5cKoD6Zq7YWsiYUj9mxibGiMhJ/nS
	 /BkIG2t1oApgSV+OGJXRp/8Vo78k4nBS91d+Cg0Ppm6Kt/L4ZDCNHN9hTg+91aYr0jXJd
	 eHcn3AiLF7V/gL8FCT2tLh7ErgzFtr5C5ofZibABExX1UterjUwsqD7S0YySptzemIWUx
	 O9/3tflMFwXsw43JpTVZhu5T+ppHJCnUqa5NAqcGRs/es6cUjdcz29mFbA4SMikTBcoF6
	 wN/zn9xloGrzp++Yt/Vj78gzBSH/6mxMIugesB1pQUuvcNRI88+zRBmGcrSgCbIMHEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CC3606A6B5;
	Fri, 11 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CC3606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 437FC100456; Fri, 11 Dec 2026 13:35:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id C94A0C0E9F; Fri, 11 Dec 2026 12:51:57 +0100 (CET)
Date: Fri, 11 Dec 2026 12:51:57 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Imre Kaloz <kaloz@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 03/30] MIPS: SGI-IP27: decode a Bedrock hub's node id
 and system size
Message-ID: <axvj3UezyAaJBOuj@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <774014b5cbd3302ea066472138297a5eb046d772.1796598827.git.kaloz@kernel.org>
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
In-Reply-To: <774014b5cbd3302ea066472138297a5eb046d772.1796598827.git.kaloz@kernel.org>

On Mon, Dec 07, 2026 at 12:39:17PM +0100, Imre Kaloz wrote:
> Bedrock's LB_REV_ID holds the node id in bits 39:32 and the system
> size, which sets N mode and the region size, in bits 47:46. Decode
> both by hub generation from a new Bedrock header; the MAPPED_KERNEL
> assembly keys on the widget ID.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
> ---
>  .../include/asm/mach-ip27/kernel-entry-init.h |  8 +++-
>  arch/mips/include/asm/sn/agent.h              |  5 +--
>  arch/mips/include/asm/sn/sn0/hub.h            | 37 +++++++++++++++++--
>  arch/mips/include/asm/sn/sn0/hubni.h          |  3 ++
>  arch/mips/include/asm/sn/sn1/bedrock.h        | 24 ++++++++++++
>  arch/mips/sgi-ip27/ip27-init.c                |  6 ++-
>  6 files changed, 73 insertions(+), 10 deletions(-)
>  create mode 100644 arch/mips/include/asm/sn/sn1/bedrock.h

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
