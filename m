Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617877;
	b=p/oDf/BOu0bidBZrjhUsNcnnzo+3fly8sN6iw2GK+SR1CdU+/85G7k1g92j/VC5jz/lm
	 SXIkuyLC7/BqFaz6qHRYn3RImMILEjNDWf1mGY8zavbdcUvOWlrNM+Dk6LcTdYgnADCVv
	 UxUZJl7ul+xL06/5tx15L6docniiZnUREi9pDt8C9XVB2FPZwicZRMlQj7Q+67ni+xa1A
	 Jx08AGj/Y3dY7INcW5g62pvETE5Phq8JOFWnVgixr1CogReJS3EB356wdUCgOxYk9Wkig
	 pMDqnM164zLQA+JBPyEOsJeAFSFh0euNxGplhPohdCaRkinJO9KKP156EXTy5GAiYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8SwbJy2eU3EDpq/tyWSibFSakGxqRAPI+v7/j08ZcXI=;
	b=SlArP5N3xNqMcBXTlYXydfDxJqPh8sXp6wyb4+fFsXzz9i6P89C0oaG3xod+ED4lhmi6
	 C7ceI6eBwPQldqQz8pFJBrW8+obGTmGimGW6aSNKlHlRPR6H/yWzh8Lw+XGj/hWs3i8D8
	 K6tsNNNoS0BWrMOBGXBBhGn77vAUWdrR9Qv6auarcMorxOyvCIZKfpJ8f1briSU+4+GDT
	 SqdIS9gO3y4Q3qGXbybuIZ1YgGMoRUCYigoZtFQnB71G9hQ9vUGGMMmTseenK27fOIzgE
	 lZNq1aJWaMYaeGPNSX+7Z6JWbWmxUUV6PQWPx8ep6njV+m7kJFu3iDUd8HHx0YEYERw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeJ6I4hF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A748606A32D;
	Fri, 18 Dec 2026 18:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeJ6I4hF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74F51F000DA;
	Fri, 18 Dec 2026 18:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617877;
	bh=8SwbJy2eU3EDpq/tyWSibFSakGxqRAPI+v7/j08ZcXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QeJ6I4hFu7L38P7UeX2aUpkNhKrn2XrSuTpq5sV1+MF59ZJ0e9PtIog7ZHLeP76gI
	 iTFNJf4kMJdXvQ1iEc98z54kf7ZO2jC0LJe7nrh724JfqJa8xB7O217jO+CnHT0kaW
	 CWHTGnRO0ww+Q05LXcI5sH5Z7n+sd2aWthJyWo3jtCQatd95ZOf/7OMxDQEosASsbu
	 a4WbRge9am8AnxumRqUdzRAAKdMIidB20DY6/jn4fMCy7wjmSR0veMVsLKgNaLZhCy
	 8mMHt3ni1b0mUkClMaHloD8mfSE8PbC+3f7xUFliviHcIdE6PnEAgN6BBHCwLeCufY
	 TzTb8IpiTnMvQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 00/13] net: sgi: ioc3-eth: error reset, locking and DMA fixes
Date: Fri, 18 Dec 2026 19:17:25 +0100
Message-ID: <20261218181726.27496-9-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <willemb.102cbb1f4bc7c@google.com>
References: <20261207115005.32526-1-kaloz@kernel.org> <willemb.102cbb1f4bc7c@google.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> Patch 11/13 fails the source_inline check by adding an inline
> keyword in a .c file (ioc3_tx_unmap).

Thanks. v4 drops the inline keyword from ioc3_tx_unmap() in 11/13, and
the Cc: stable tags from all patches. v4 has 14 patches; 14/14 makes
the shared interrupt handler return IRQ_HANDLED only for the events
enabled in EIER, and IRQ_NONE otherwise.

The Medium findings are answered in the replies on the individual
patches. Of those, 3/13 and 9/13 are fixed in v4, and the others
cannot happen or are left as they are.

v4: https://lore.kernel.org/all/20261218180147.6721-1-kaloz@kernel.org/


Thanks,
Imre
