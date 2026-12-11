Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961265;
	b=KWQY0k8ugjLiWahoJ+KXDNFwCtKYUgy05pG2UIvJRAvWxCMrMn5nAvQWM3cykPzGCYVV
	 JhRuJDelAYBWS0y+7IF3dN2qZlYgNtPfvCQCdfJsCV3p+jkPxxwA09gzvAgksoxW9NdI2
	 NFbYzGbWtv+vXXqtKAhQ5W34B+qia4kIlucQZ+zwxlfQE8A1DrqWBXfkIHUSMRhr1el9c
	 QCGZX08WXkEW5YPN/s8EEd8X8CzKXBDxP3+lThd6sfi6CQWQVGRm/04iNJq/HSD7ZxqS9
	 V2HE71CtKOHQeh2du6KMSZrKZUB/DaMhZgCrTF09njMiXg0hyBuzaS1IXcNvJqtC+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
	b=LRj2yVoej1bvHYN79ykPO+bmamt/L88s9p7xdUjXPhyc50+UuV19xVVstY3/TW0FeN7W
	 jI1V4YDe+gQSY0Wvm9d3ZkQAoDvdJAlhvXSeTf7CcyCHUW8AYhNxmLvrttEDSahn4wbAI
	 +YNyPX0TjR4CExIW06QYbJ5/yaC9XonPYiRQyzfi8BOePCUvvepDnXdW/JpVd3yMwNgO2
	 eiXsMBJ1XJbnfodNkxyXsSUshL+Z8yE6DP6I61gKJyqkGU+AjPBGTjrqa57pKrq9ub+BT
	 qOuHcnG7WsH+KrAdGcTQ2Of3CBQ9VJK6vsjkadgnw2xWXW6Oq2AYqSX9ji1y/MZpwSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DD9606A31A
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 03:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d26094beso2142707b3.1
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 19:54:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961264; x=1797566064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mb9rLyJ6YpA+CtdXKgjIvUAeZfW2G3/3Qryv0++aHTw=;
        b=btnNeNq1rCo2ClhpylJbYrTXDoM9UZDIZhyGJCuKZz7/EdOjeyMfkO/NwAaz1PFvBu
         sQSGDFCb9k2A/28KWO3IZpgMYqkKrWk05koIRmiXXmtNfW3YWwsSvNZVD3Ic0KlV2ikh
         zZ3iM0YzF7Tlro4jjMbeZKvFAyBYZU6JIAIHmriVqAnS0eT/OrDe/JVYmXOHMkvwQ5xY
         WsoDFiRdD4Xnmv6evO2JM3V8Sh1yJn7JxpKRQ8jSsdl2mfUEEZSa4qxEnaXse6lTS7I8
         /jzXPXMvjvNR7Bpo01S/XTPpcpEUPrxj4xAodv1mnbbDvtR4OfmFCVueF3rsn6bQBPYq
         alSA==
X-Forwarded-Encrypted: i=1; AL+hErFxqRqoHVe2G2EtoTlOiDY+IIEBQFw6rpRfeKthMGzPYARo/Yp15b4Hx6sEKIGT1ISy2x54x2QpK8a/@vger.kernel.org
X-Gm-Message-State: APuU4Z88lpSZGwlVJ+wD0MMRoM1tpw4ZqOPUm7wqPifu4mIDT8/GVjMn
	3Hhf/A0lFg3Yxw23EpALr5X4Rrh0S5W/QNgzPK+AyuPZTTSFVrJrDQD7
X-Gm-Gg: AZFdTZckCB9PtyDPkw0BQDbgDVDIC4Jyygat3hIG8wG/9p6zIU+hJVp9GH0/ruUhd+3
	oepSK5MKoVontgaoH6hAerqiPh+ciMr6qu3F2nuu/QL6IvqisqsmPH5/oMV+C45THog8LJMVo0w
	JvHyq0aHGUu6Lphe5Bup844NolcftpWNtuWpvyOPLQWcxj9lIqeKGYPUuOHl+tcV3uncNwD7NGQ
	L3S7x8T2SWTUhRpfJVEIrhzIHW4s+iywXNb2VrJ7HZvZafXpVSHBJD3q351+Vp119bQ6EhVv42z
	0b92ihbHxavtWVwx8gYhDAx2N9kID8LjUgPONf3wBHCL0dlmu5qiWuabgsh3zcrPAtxd+AvrQPG
	dHuGgKCJH4OXl1vAeqTmA38SJFYBURxhyT3AOg+ARUSMFrXLsMwfAf9XVjHg+2yjHALbNdNVQW1
	8w1lbqZhyEt8JKOtxsTP1Zc7Ji93xC1vrsq9WAzk7AiTBgGK3mTtGT1GztXQ7IoF+TExi9jd567
	3eyrUSE/r/QFV59sLSnh3zJ8zfNt1LlQvKYvpV4NV/zSujm+jw+SdQUrHlKWItMclklzETXa/Ig
	SZWKfUa2sKRznl2icb+6gWGuBSJ+ymO6FeMFVotRze6BlFGLFW+EAFuHIr/ArDUTimfJeuC/Old
	2C60wspRE4Rm7351YokQrsxgqZekNBi/kDY+jsqU2WhnxuZohG9F8
X-Received: by 2002:a05:690c:f15:b0:8b4:d6ad:5638 with SMTP id 00721157ae682-8b75ea81a78mr7270617b3.13.1796961264465;
        Thu, 10 Dec 2026 19:54:24 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm5315977b3.29.2026.12.10.19.54.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 19:54:23 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
Date: Thu, 10 Dec 2026 22:54:21 -0500
Message-ID: <20261211035421.11095-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev> <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de> <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 04:27:17AM -0500, Joseph Telaak wrote:
> I'd suggest it goes through the MIPS tree with the rest of this series,
> which does not depend on the clk series, and I'll drop it from the clk
> series.

Gentle ping. v3 still applies cleanly to mips-next, and v7 of the clk
series [1] no longer carries MACH_SIFLOWER_MIPS, so this series is now
its only copy. Does that work for you, or would you like anything
changed before taking it?

[1] https://lore.kernel.org/all/20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev/

Thanks,
Joseph
