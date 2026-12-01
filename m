Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117250;
	b=5hgiUan+Py5ug/YdN3xPlVe/cgvrv7+08TluYVufetUe3137ulUBBWae/JnP28GoVOov
	 fF7qgVk9KqhzhTQxw0Qi9R/uSd87oECcYYpsvxSVyO3sj6v/1QRt9LSSN5qQuz76g1fbb
	 zJhJ39MMX/RoEaQWfafiTdjShRDD2NhceMB4b+rAssNjL78DKcM1a+852OLEzPH5EJQ9E
	 kokRqsvWrab1oU53l9bCza1yvlZskppG3Iz03a3dkh41TNke9xkhuTDuO7XYfiBKf1LFc
	 oBLQhzUY+nB+vIubNg/g0jBbtX5Poyjje4CPfjpZDh/AVC0dZdB/a08SSlEzZMt523Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117250;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
	b=r3WwPO8YqAqwtq3NJUGfc9bifGuioVWW5gmyFbqbFx467J0fIsHcj7pqdKpVxkHV8H1j
	 s79rCtwwqfMYkK6BKmUtbp7N0dacY0BU2z9O9owpAcMRHaxoG48HZqzraZg6CblDNQY/c
	 HAnJzJ1ErHui13hHJ1iWRY4ExJ+cmi08p4AZbQuhVPw649yZVV11D2IT1kgc8NqGiH9DX
	 6f8sS3AVtIp6JmNgjI5e947p54R7mUn+LozbcIfTsaUANrqH2fD2Sdz2KbgLC/i+leajj
	 Nw+RCbWWhncmMp8okbL5kVGIaHpqTtNGwnNKiqPadAqBSGmvRxJjYu2rmPBUz+jZOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B74606A33A
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 09:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B74606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02ee04378so89692595ad.1
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 01:27:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117249; x=1796722049;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Evc43kd4PZ9+M5QttfCLkkemqhWt5TbedMQdkmTYMMA=;
        b=QTzFPmawEZvHYAuoKn48A05aOEc1Vb19tWJ3KqNt0w5vSerpvdDLZpyabunLUy4uLw
         wp6WrM59tKvL4jMwyVK1uIKfH7DiY6davSvo93qZ3TUDgjyUoOVoupPPfbNkWelEASHH
         h0ap6698HdGn2ArNRkP8Sa2EP+uiFu9OBy8ODPbLSEjdVi0oJEmmSkpYXg0GMBWf2lCs
         DhnXg2hOxv/pCg7Igh9Re40tC89zTKWhdFNLh8gu5V0LYD4FLuTLkXTiJqj5jcUz2f8B
         QVdJ4CGWLkXnNouCg+WEj0CLZ7tM/usunrC5PoLr5Ybocucs+MKpALjlRPvvcWNQtc1D
         3xYw==
X-Forwarded-Encrypted: i=1; AL+hErFrAXukGEuMCm7x7Hu3PMYLX3ReEBhenLQwdQSD2steUDnHSAQWIsXPwpP7USHGzq5oF68mqz5qlmYH@vger.kernel.org
X-Gm-Message-State: APuU4Z9yNGwH/5BJD5bQV3e8UYIF/G72PGhkCqMGf0/dz0fT/h9kFeXa
	1tjC1/eN16MgUErRQ1kZVJ0rsBbtQz8Jjwf39w9lhqihVvvVLgRhB8iMEo/GwUd+
X-Gm-Gg: AZFdTZdCYSkmksTQihNMdVT0iDndcabhwdRrB6yLsPezWnx+OVShADw/rkLSpSNCivI
	iNOb0saMuCIwc96MiAQWk/vGuYmHbY/8hSYHrRLcImlTqXgF3HTUasq+98iXy34r2Yx2iy+bjqR
	VnpglGK8wWMUTM9Sz7DrcyJVPBqH3/Q2XVpYgTKKydMEcGUe5f+A1WqoxdtSCzpjMgI4dpYwFt2
	IFlc7k047FZ0joHLNM0o4p5MXsrF2sYxjgM1GJHsvBV9fb0m4ak8HitvPTOtiw9BQ9NRiWvcMEv
	M7lFB3w4tUAa4gv8IE8nktJtHtG2/dpECH9Jqem8bX4WEKE0W/AVPVnz5DPGtrXoVL6GZKuYEUy
	2QPczTnH/v/aX/+w0ECrQoCzZZWVSWQBlBdLN5Z8uAkqvlNmZ8sM8ejNikA4qH2SH5prcF9hUlp
	h7UtkfkGrJrKovJOEOIoo0q32aOMO4rX78NMaoVZ0YuOqZG18CUy2cjwUob6dxGG+KNgPRVXc8p
	w+n1gtW5anRvIMK8vIqjKd6h7AEtRSbkEkoPt64NEZeTC17OxzKT2BvXklXgjcYxDNz3foND3fn
	W3OQ0zrhn/oviBnJTEqELYlnt88lfGE3RkxjiVkacHNNdItjqIHIRX2G1vzHFI4b+UpFn/LK4rW
	KF5zE3ijqF7KpUr4BYaY4RcTAx+74bqO7wIM97bKZan8=
X-Received: by 2002:a17:903:2f90:b0:2f0:2361:6da6 with SMTP id d9443c01a7336-2f03f1ea69bmr399331415ad.26.1796117248841;
        Tue, 01 Dec 2026 01:27:28 -0800 (PST)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com. [74.125.82.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84294sm178111255ad.9.2026.12.01.01.27.28
        for <linux-mips@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:27:28 -0800 (PST)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so380045eec.1
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 01:27:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGslvgmDZQwMtPD71FA8ema9KXNKqFr/B8A7xjv+buyCDJl2Mn340eWm9ud7T7GOrLLLb5yfTCTeQp3@vger.kernel.org
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id
 5a478bee46e88-386a5d018c8mr29023332eec.37.1796117248103; Tue, 01 Dec 2026
 01:27:28 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>
 <20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev> <aw6Czj8lEWbt6bOE@alpha.franken.de>
In-Reply-To: <aw6Czj8lEWbt6bOE@alpha.franken.de>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:27:17 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
X-Gm-Features: Aa3M54qTvtnjDnID6xQTKVSblUWyDhUJLT_R3s_iAGRrQDygypv1_XOEU1B-TzU
Message-ID: <CAPY4CJ6wCWTVUdPeGuWGddjAQW_R9U7uXtpCcpUA6RHAQ+hkDw@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] MIPS: Add support for Siflower MIPS SoCs
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Paul Burton <paulburton@kernel.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Chuanhong Guo <gch981213@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, linux-mips@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 09:18:22AM +0100, Thomas Bogendoerfer wrote:
> this looks like the same patch as in your clk patch set. It would be
> better to have it in just one of it... So how is your plan to get
> this merged ?

Brian suggested on the clk series [1] carrying MACH_SIFLOWER_MIPS as a
patch of its own, so that whichever tree takes it first can put it on
an immutable branch for the other. That is why it is in both.

I'd suggest it goes through the MIPS tree with the rest of this series,
which does not depend on the clk series, and I'll drop it from the clk
series. If the clk drivers are ready in the same cycle, an immutable
branch with just this patch would let the clk tree pull it.

[1] https://lore.kernel.org/all/179545199778.209212.13754058672210050271.b4-review@b4/

Thanks,
Joseph
