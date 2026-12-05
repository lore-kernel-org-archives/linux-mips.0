Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508036;
	b=CdEldrTILDuU8Q+jFEYjCDO3RNtnumNMZDA4tBxTBNv6//qHPjA0MySVfKgs1zt5zGe4
	 ZRrU/ZYZE/FczQn6w0KVKxb40clPi6UjkCiiuN5agSmSnds0l9n6VnFXMgdj+mQJq0FHN
	 Bp+t3WoIcsAsbO7b4lU4Nt2qhYknQijIk3D6XOXltkdIoUX2v5WLsZWZo1+DCVeACy2N4
	 3rI3YhZ+6kdOyscOyEcTu8f2ri4SiN11+9P4xTB2SCh51LewuNWkUNHKIGQH8S6p/h5gQ
	 ErheplmpbCSJquy+uNbnDxLEOgd28an1RSFWIO/jxQxOKW/+pS0thQqZFKUN4vjhPVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508036;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MXebZbNY4TqiqtoZYR2u7KFvaglQVpyZ0fU+ijsm2ms=;
	b=sTjuAQLdragF/0JEgNE3oMO1VRLvFQrmSvabRRJaA1H29u9ijbvNuY+VSrjryGS5NO6Y
	 gYE1A4JLpVGsZwpo8Kijbm9AqvQC15dSrDnYHUt+E4E6FqJ1E7LjXFWkK7uQBs17xFQG4
	 qCFngGUakrO4KNlKtOX7Py6XazYl8+rvcFvrW5DtQwAPXlqffyJnVzwhtQo44Bw0LeG9B
	 9+CBTYkTwoKnlI/3q1l1fiW5RVwlvFQeevFZZX6flEbSIw5YY96OTbwxkj+YQXTMDBANd
	 2nrqkWPMrTIbpDCu+1DG61+Ly+oJrK1gpPDdvJdIDm9ZPVEVJfrXQajoxC8O9kDakkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="J/S3j6Di";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6BF606A31F;
	Sat,  5 Dec 2026 22:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=J/S3j6Di
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4E55740E0262;
	Sat,  5 Dec 2026 22:00:33 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id wRbJ6A2z7DCL; Sat,  5 Dec 2026 22:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796508030; bh=MXebZbNY4TqiqtoZYR2u7KFvaglQVpyZ0fU+ijsm2ms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=J/S3j6Dit7tH+CpyonThKGwkcAHOLX1gIFnZOvh79NC3QoqGwTA+mAaQ6T588nRrz
	 cFAtmPExEwioykuj7apQXVFHOajmY04waXjUx91rhjfeqrtCMaZYFwzlqD9wBHHppR
	 c33HzN06Rn3qjGCXMDpaKTyBSdrrdO+I6oi8mAntrIvBwV+36PAe9o4qwTeejSQ5Zg
	 hKw5cmVtIPk43Ngw5an4PB5kZVL30fK9TFuYTdUT7e0gtZ97jtNfihUbI21XvfyqKO
	 +qzt7vzFzE6noEVQZ87UXBqBSTg7dx0Z/wI1VtkCCWgXegJP1Qoc09QaCa2yKFWZpY
	 gXqupNq+20GwZyI/b9BajeUVo7wHrSgvmdXwU8NRts9xN7Yoo3hC7m+qBTjbDjYLHp
	 roFV8GAodpWY93hmMIX4CzDRhrElP+7VKb12kDA4UbYI+k+m/VD4VsTtR2rGPltN3E
	 YCn7C14WpkP/YPRrgHL13am4OCMumkHqzzaICUXf0Pp05WxPq16tKZgJBXUvu6OtKL
	 s7v8DH6lWZSXibFZPQrr/DG2TD40hiXQnDBkbjGPHI6VQ6i2Nl1Xlacx/HDQpO0tIC
	 VjPI+h/tAzF8cWiXVaJNQOHragwJc9qZNBOZFS1/4CC0NPkcsCVEB9CRNzR9GviHGI
	 l1cQBJaJzCHw0JqLYDlfHVc4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 736DE40E021A;
	Sat,  5 Dec 2026 22:00:23 +0000 (UTC)
Date: Sat, 5 Dec 2026 14:00:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
References: <20261114121516.1306-1-chenaibing@cmss.chinamobile.com>
 <axP2Vz4eg87Tybol@alpha.franken.de>
 <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>
 <axRsZT8JY1vsCps4@alpha.franken.de>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axRsZT8JY1vsCps4@alpha.franken.de>

On Sat, Dec 05, 2026 at 08:56:21PM +0100, Thomas Bogendoerfer wrote:
> I've reverted it.

Thanks!

Btw, I'm still open about fixing this buffer thing properly if it is actually
a problem but not based on some heuristic only.

Alternatively, we can deprecate those drivers if no one uses them. There's no
point in wasting energy with them...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
