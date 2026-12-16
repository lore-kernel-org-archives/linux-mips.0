Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404310;
	b=5ggu21Vmts4V143U271fkUpLsALn1R6Lb51WFGM2NontP9paT+2SRHZbKgdFXr/v9f83
	 VI3cr3EoPDbfJWXW1Z9AG8rWdELAfwqE1w2IqaZoo7M/jdyDCwH0JmYvEnQ0v7HRfcX57
	 xaEYPysEJC4zJzkHGry+QuGoHK69SzyFbSxmFO9vT5v10G7RQ4Kj8c85paM3Oaivjmd/J
	 z9t7WFLVL0zJb1KruDM0KqUEiiqUaTtpaPibD+EbLD5vNWOgLmNpco1G7NQdObEQOvUfk
	 jzPR/kG75tUbvTjJPm+hFNvkkBdi/LfWlROyBkVTm4xYIDBgHjsL2mCB+2dJzqP3baw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
	b=I16iIBlNuueMEcuzCHvijQxFFWxQ+Dz+jzyWxQOPsof8IVfSM+y3icrtfjYwavkRmgQM
	 lB8OKdlkhxE2yOzUdpoYuI6bIq+oc0293GD0ksbvPcabGcu2G8nZcziEzXvcX/AjBAl0I
	 hf2/fblmkQly2lk7m8qnp04waOZ3YQ52Ufm4TqzG38W1QSSbfKR9p8hDYxB+ZXwOUvUlU
	 lArcWgDmt4fiXEQCCLB3nZ8N4CeFFCBAWCNDeAHmedYRSC/qw09Bv9SF8QoP3mV5n4AE7
	 b/c62H4WK9uaw9ApsPFNDkJ/RKeYHN+k1zlSZt7UPEEAsa6NWxusn5VuSakkEzmHsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5enU3G7;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5588606A337
	for <linux-mips@vger.kernel.org>; Wed, 16 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5588606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5enU3G7
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1142421b3a.0
        for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404309; x=1798009109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=e5enU3G7qpiv7N20l5DXR/CbfS/phcmlqbJqEfolcOcERtLiKYFi+rOI9z9Txh/vjV
         58iN6fameUa7rn/Fn5H667GYDTroK5hyV/lOAVw+aKAd4ob1l1qM507X67wijx/OVwbU
         Yc/X5jF8PfpZmNNL67iz73VwjTxjYT3Z5JKXtChTYDlcVsR2p6d3Fhe+vYO6s+50QgaU
         jktrq41t+uT/YEwh/xmPgsPOmi1yOOWR+eAEP2btWgagPg0wptcog2Uxr7WND/B/TlAX
         neA0DBTMfiPklRusiq159YD/Im2Y3+kQp8LEgdmxwLgwyOdSIOcemtImffHEdAog/O/f
         FlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404309; x=1798009109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=fKaMDWgSZXvU+3v3wBg3hv3rt596KPzCBmhoLYCQyyB1jEKbUC4iwEr90bfufhOtj5
         Oh2MJO9oKY3V2Y/uZMEq4X1+1BLXLwvzc/5oGQquOYY31qcFWaKlyu4/amyT/+VXKFXQ
         dEoUfX2GIhcdo2RdM17pWgBL22iYsEwY1VPUnRktQ//l8EeYt9gXsDCSU6AitdPau+cf
         l4LN6mC65zYv5C+q0cZuLhZy4kC1yot1BnQmeVC6EqyT7reCwsOdoqLLQK4lp2wyIAV5
         DqHks1IFCu1y1tRMCc7nocOv+w1BiYJW4pzXxktT4ky4ZwW+AbaRT64jbLOQSpXXDgV3
         snxg==
X-Forwarded-Encrypted: i=1; AL+hErEluPhfeV+uJOBtkRFje0U9td1/G/Vgh5Pa4W206JsIxSdnTp8d8BWAj2bjA4X1w1RGvlwBY6kXP4Qw@vger.kernel.org
X-Gm-Message-State: AB4q+uE5JW34+YN5yeLjUGhkD0vBh/cO6jk2TonZXkEUjtROnQ9TLgnT
	P69p3d5zUpWqzxsQCgxRNXIeJfwBAugsN6T7aKO6JyYTBjxxD8FHb8uB
X-Gm-Gg: AZFdTZcfJrfRyy/npclyloefveDkNjXvxLCp/kQo/D4wHMTZPkyDNjvZH1ggWDjxMKr
	pWv4D8BaoTzoy8GriBcHeKJ5a6ZfLln0IDde/6RQpkNXnv3tnIvj3dbkuFpE25ad4Kk29c4Srf+
	2flEqNQCRLS2k4qZkX+AxD47zTudtFysUXMyEX9SIXvMNSiBgU6jCx5YDhnG4r2bWn858zVG9FK
	NBi+GbbuZbR7Wsfa/dAUhzouXt/ACo52ZDGAmX+1NhjjmoP0Q5/LKe41UTjlpPCW0WHlaKnmUvN
	GZXTn5GzP3OmfNYTM517N83H7p1+DAoUJBX/IPlDvybl4RfA0UJ20hitaZ91dAOy7yZOugISH+r
	wL7vrH3JgbpClY6N1nzmoTAeckBn2VxL/LCqJ2nnFaV7EEXSPOvrBXyhTRmY9SWIxnsprTokFIe
	DPY3oSfBaPeAfw1S4cQkfhVW0zzVLoaD5PFqrCpSfI8ME23SChfvowzTWCWv0bUbb6xMY5ivIaM
	u17Rs2ZDYB0Y9VMSbqEXsD+ka1GlSF6Jd3I7CaQvx6M2js5kE59c/+iJZba5brHZuHOZk1XrvwB
	BpafkZbDDKBrAM9fCGA1p4zOnGJP9BVsVDGGJWBTum40iL/1+4ZqFI3Jm8c0oYb2bHDipCUH9uU
	Q
X-Received: by 2002:a05:6a00:8007:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8f0a3bed5fbmr1161920b3a.36.1797404309043;
        Tue, 15 Dec 2026 22:58:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm3978519b3a.51.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] MIPS: Fix genex.S build with LLVM before 21
Date: Wed, 16 Dec 2026 14:58:20 +0800
Message-Id: <20261216065820.1707267-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261123025645.2385330-1-shingekinocore@gmail.com>
References: <20261123025645.2385330-1-shingekinocore@gmail.com>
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

Hi Thomas,

Gentle ping on this build fix. Without it, LLVM=1 builds for MIPS fail
with LLVM 17 to 20. It still applies to mips-fixes and mips-next, and
Nick has acked it. Could you take a look?

Thanks,
Tzu-Ching
