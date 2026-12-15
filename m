Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338287;
	b=xblSVwXgSMcpIwyfp5B3OjIX0z68p/0yF/fpwDTCUFQMB9S1+bBLuj8ZhilMWoxM9txJ
	 gY9evcbFe/fHpt2GBSzeYsh1KHZE1BvKsZTzMls9b2gyW7SsPM+NtYUStYUV/RJJ+I7Zs
	 AR9wuQPJcSPGTv9mkapU+xu/6ibDyahRHRb0DKx86t3j7uCpagVuZjmpEvYxAu1oyxgS/
	 qAORcTECLW3rF6F/tFhW4/KOck59Tf4ei2Q5xu+Qt29zzEcPSEXTiqIW5tm02QLmWkBKp
	 Q+EKzpL6IUMPglQj0RNZMs9ePCo47vos1by3Z5/hOdC+fZmFF1g+kPJ7OuUwscmezOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338287;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=rnDYjkTbf22P2T+bwnqwzWWGr7VcqJEncnSw23Rh9As=;
	b=lFdNXBnUzYMBiMWfP1GWPETCB0glsBDNwMD+W0TUHVpEnem6QaCQngjRGEFjgN4xIrq5
	 CCXkK0GSFAS26mQCEh6Qh4QXjdhd+u7eV1SUUT795Be2LyVKKbq0oIqIwct47PX7xJJqs
	 2IRGioRqf/pc7Hx6AKlf5RSTZplVRo3ob/OylHcCwHx4CLadf+TQTZJxUEccOHTrSKYaF
	 WzlTvOzC0qGc4vFjOm0NYAoK2zTh3itKVyF+p0GRvPwYUUDLRK0LYLH3qwDiMWst1idWn
	 UundisnfhNNm0aiRG/wTxD8N7FQrMsp3yXLJ1oIfyR8VjCcpztlOJwG9poW8/RjWVuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjmwVl3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F08606A326;
	Tue, 15 Dec 2026 12:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjmwVl3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F5D1F01565;
	Tue, 15 Dec 2026 12:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338286;
	bh=rnDYjkTbf22P2T+bwnqwzWWGr7VcqJEncnSw23Rh9As=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mjmwVl3y6E0LUfvHDcKejLXv3sh298XK6N3bWeunY+F2F11Bi9YMUuAJ10o+HAoWV
	 Y5/dlrgrM4UIC+Aj9E1znTJ9HPSA1sIkral8RiYniieG+ZA+IHRSsoRTLGr3qk/sgz
	 u6SArDWrvjXhuwKJzxL1GEaXhhox0fldO32Fl9EHRWxhHnbZCUEPehZ+UMEjQ/hvZO
	 lvHbw88au09zggC/1hGPs1l2EQQFwhM+693TSdNgP9mpUjbvEmARSxaEEydmMpWOiN
	 o3wBx25jdrZwplocxfnCU5/DjazcBDbM/JBMoRt7zn4Ib7ICB5Ebr6zQ78Vi4qm0wv
	 NgheSFQX4eiGw==
From: Vinod Koul <vkoul@kernel.org>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Frank Li <Frank.Li@kernel.org>, Paul Cercueil <paul@crapouillou.net>, 
 Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, 
 "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-riscv@lists.infradead.org
In-Reply-To: <20261104113302.1634102-1-peng.fan@oss.nxp.com>
References: <20261104113302.1634102-1-peng.fan@oss.nxp.com>
Subject: Re: [PATCH] dmaengine: Convert to subsys_platform_driver()
Message-Id: <179733828188.276377.10301679191704348061.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:01 +0530
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Wed, 04 Nov 2026 19:33:02 +0800, Peng Fan (OSS) wrote:
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.
> 
> 

Applied, thanks!

[1/1] dmaengine: Convert to subsys_platform_driver()
      commit: 921c0c7b4f0d46d8e51975c1163310703abe5379

Best regards,
-- 
~Vinod


