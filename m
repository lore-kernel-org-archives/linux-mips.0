Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335751;
	b=oY1Hf2Q7nHfV3Cx8wdWOMt6n5B5dq36Bq5QwdXa4sFSPaug7ESpqZLxrtPvVThrwmcCh
	 YcmvCGvw4kCFPjF4rSj5RPFU7QGjkuyL3NTAvbVl0AjWzXKx0yyBx9P8n+VmaanNbV/4h
	 sMpYSq7g9keX4kwL9btwl9mPP8ahc0c6jusUPQ+uQBy4P2br8+wcEiyINJXsKyzITXNih
	 zbYxAyaImjQS5mfI2mz6QVXjgyfXUfwxqaBO6sGgoGE7HyYLjnhsMTCW89tYrLaG36yU7
	 biYnl50GNJ0bJ32hw0BroFBzjnu15sZKofuQNMbJ8DFLb980cxDrElklJUw8GfF6llw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335751;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=;
	b=pn54K7hcviqRLVoRLn/duKm3aL2YcXaP80DofXp79u2TvjILf3gpxvlyg0RixTrbE3fC
	 m1TnlpQ5lT1X2RwqJMY02aw3ZEo1/4VaMTJdDvzH3b71wUAl4c/ZUhztzU4vrxpOlyJrT
	 2f8EE36jVxjqN9YFfWo6MTyWWMpF6AdO4xhXq/41CDSu8rOeSImBO/Z/GTmWtibeTKJNl
	 EdF/25qDKN9ODzJpAvcUEu1bKMpjoIUy0PWdbv/AGhfqM83jR0fAEUIa+L8PQi6Fs/SjO
	 gIXJ1ewIQnFnHPJQp0J6M5+mQUwVl8plbt7EF7gY1LDfLctv+gM1nN3NbGo/mS/9oYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MDck/n6G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980CA606A31F;
	Tue, 15 Dec 2026 11:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDck/n6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633441F00936;
	Tue, 15 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335751;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MDck/n6GfebdN4dqCZ3yl8cCw6vw6W6KxUtZcL4fgq4zDz0YiDELS0I7pgYNWMkSN
	 d4nABdrTxga7cZ15dA+RRK+T1sPSpUb0oWOWvs7+TSADbp5g5t5zVfYD5gDxPxv7oN
	 zERG7JMzz+nkjTg02bVURxCs48Yv+JwdioN79nX73SUx6U7qDOxnRB2o0x6z88GqfN
	 Sj7LOT/Epr3HqYtPTrg/EyAHjkCquTMyUpFEZ2YPjq7/Ms5WBJhXT86vdfUvTVVFS3
	 l7olXMqzhSIzgYKEZ+mmgdL4rIE9FcP1o3tJuUEmJscgGVnR0s56t+/75TyzbgOFqa
	 Zv8YSWlYUnwmw==
Date: Tue, 15 Dec 2026 17:25:47 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Brian Masney <bmasney@redhat.com>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>, Zhang Wei <zw@zh-kernel.org>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
	imx@lists.linux.dev, linux-actions@lists.infradead.org,
	linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Message-ID: <ayEqw3xkFixGpFXH@parshuram>
References: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>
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
In-Reply-To: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>

Hey Brian,

On 06-11-26, 19:06, Brian Masney wrote:
> Reduce boilerplate code in these drivers and convert them over to use
> the macros subsys_platform_driver() and subsys_platform_driver_probe().

The fails to apply on current code, can you please rebase

-- 
~Vinod
