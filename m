Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466213;
	b=xLbmAZWkDE0OJqpTdW7G3r3UJcD78RKrQscehekmmZIcEJUt0tf1EMJCoH5vBaQYXOY+
	 GVQ3C4BODYS86iefAA/vB6hR7UMmRcNFsAfifUCqiOCmcJBj1b3A9dVEFd8mQAtnXN7w3
	 uPRtK9nRB1AGVX+Ajk/9ZYoLFC3LajuUyuPfehPnkKb0Fuvj8AcPajh0v0FXQSxB/8kxu
	 Stl6R6isXYiCyX4BUqcnKT7xK0gf5hIPNxe8PEg3O+vYQJxgqu6RPY+ztH+A4nYFLB3V+
	 0HZTJOyOkL0gUyFBsne77SD6vqMfyLNnMGHpOe2CtCAaS9BIgbyWfwWbPAafnjYI6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466213;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bFz6T0Q8gRy74rjG0qFKnMDro3pE3W9hFAQ/9IEf40g=;
	b=U7PbltAyq+oU1ZSts4rlOPGvzFLv8dEn0VyUcCpgdqR64SVKa255pV1l2gn2N1fMEc+w
	 EYPRWgEMxq2RwvxdtNSUWql9vCO3w10rpZQr3oXhIkQfGbAsXLAgS3omYnOAhD2vn7YEM
	 8E36PJkK4c3WP36XRqtpcjK050xYL4Qb0W4UyzrPpDIlerPvY2wsFcQF2k3OVgrChive+
	 JyoAlvDuQPT1RlFlcoqu8Tj72rDzOeigmu9H/SGXHV+MqfoR3DQi0j1uWcR8TrtCJLGLm
	 ifHHKbjETH8B4gzE86eqLAJBsnix84UFSoJG9x+1svd09xt3gOraLUFXERjEql5pEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E1B606A69B;
	Sat,  5 Dec 2026 10:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E1B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 64AAE100454; Sat,  5 Dec 2026 11:23:21 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 595C7C0193; Sat,  5 Dec 2026 10:35:53 +0100 (CET)
Date: Sat, 5 Dec 2026 10:35:53 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Orgad Shaneh <orgads@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the
 fixed queue map
Message-ID: <axPa-TDr6mnt_rFh@alpha.franken.de>
References: <20261202131515.3630964-2-orgads@gmail.com>
 <20261203212114.42640-1-orgads@gmail.com>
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
In-Reply-To: <20261203212114.42640-1-orgads@gmail.com>

On Thu, Dec 03, 2026 at 09:21:14PM +0000, Orgad Shaneh wrote:
> sashiko's review asked for a Fixes tag on this patch. The count has
> been read before the interfaces are probed since the driver was added:
> 
> Fixes: 80ff0fd3ab64 ("Staging: Add octeon-ethernet driver files.")
> 
> I can send a v3 with it if that is easier.

b4 picks up the Fixes tag, no v3 needed.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
