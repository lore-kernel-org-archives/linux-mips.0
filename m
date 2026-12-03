Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332876;
	b=aI+CAjBAfzmuJG6Hwsexp1x94JWsXaNsCOKuce5XDXpC95pP5ESkCdBWEPs/42rQBdUC
	 eL2hI93IcwhvM7I+xGf01ete6DltXaqXDRTRxHdbCFLE/3TpuTlpI9jqmiG9JKfR7A1o9
	 vaJW/ME+l77+hpw8JFqeW7xD1QQi25/g6WKXe710b9qxRtSYJzjPJdwtsTinTidKQIhHu
	 //AicWyn1V3/+MBvz0fVkc3D40smZ9/URKPYhpLtwEr2kX+o5GY3adM7CbrRVx450SGCW
	 Qcn/d0a1AVY/R5A+8l1zXQrULr6YCCpTutT8EbAJkcPyUsod3vyuIjV9sPixxbwjn7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
	b=lOZWE9SQ0Y4GEuUQp46Vje7aU1iLVfnog2SocnjtCDiU48JEX9yY017IZgFSYvgUj3GV
	 VlKmRLvD38sHnIlD72RFEu+4ZRqwo/er+D1js1bYHqBhJgX5xR9N3ZMY4f2pyifU294rU
	 HrjeTgJBhD3y3my6HC1ov96zi068kPECXRiIvZnuBu0rN74K6MDV9LzuJzbtOIKHe2WVJ
	 032d2JqAY66l7Uy8p5AFSZjp/pIrnMttBlkmBmvSf47omZTmmTxc2+Yscut4TXCXWWwVk
	 +JzPhBKyk6VNta3e4LN8Nv7GeT/LGhCFVdWesAuiIM29uYM4VzWYWGTJAYBAlfTMVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2e7DZKs;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD00606A32C
	for <linux-mips@vger.kernel.org>; Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2e7DZKs
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so285003f8f.3
        for <linux-mips@vger.kernel.org>; Thu, 03 Dec 2026 13:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332874; x=1796937674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
        b=L2e7DZKs95mEAvSqixjIaT+LhzjTRZpGXkg54FyuqJsf4BP/7CYDfeBXIMhBw4Up7w
         bCD7mtj2ZFCAVjEXauzJonnbDdpbu/55IFmk10RPa/jjCIVCEu6tS0hG2jP6Bg4npgSv
         pltE5q3htpJ4qtn0zCB0l6M1+SZelxT1Uk3WjfgTOD3OYK8KCtFX3pVMGga2/50GBZwX
         75h9iRsw4zStg5jkr5slxeKu1zR6N4HachMIi3ESq3gKeTT/UuMtugX44HQpu7Mwz20/
         SS6+YGL02NhqkqbsjqCXeEr+pXcdrvY+hVuNGi+eqgxjFWEN/853G/3CvlBZwcFi5bXF
         vNyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332874; x=1796937674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gEyQdjoSf19ZJ5vj+IlvShQlFLTduCyKriuGl5E0EM=;
        b=Sw9K9t3DKqit12kP3WFkBtLnScJm+0Z/3EAPXzKRYepH1mCdWzWqkF79e6fxPzSCX9
         gGISS9MKRl3kMWsvdN2h2T3qqXmGo6VDJ/oc9OPk56vaLzRcemi79IV3SahzaVvOClPq
         IadGOJJIswa8I7ZvAu1yp8ZAuRMIG3HmAauceLuOoiu/OaIkmKncCCaWvGW8U4aZTj8G
         VgFPs2CIktBhdRvDb4wGfb2FVGgJxFVegZ58P0TeYFHDQwkPhW9w6BG2qxMvnCnCFlQu
         ihrMHWzwj2hoJwgQkaDuoLbGu585dZldxFJJSMeW1cGwSvkohL3sdw87mZ5o2bG2RyTs
         c/tQ==
X-Gm-Message-State: APuU4Z8hglEA5FSMGbsLNodE5fCnrxaqVF322xzgsFm48vfB5pAerdx6
	LBiUgo7e2uxPu1F8yMQZjeMaFYM5tSIhfS5YbxxksA5q6aCtZbhmzxz7yU3rYxO5
X-Gm-Gg: AZFdTZe1YNHbZRvi5mHff2mW/caSSu2yo4MDqWNFch9+KKGXhm83SpuFs3HB7XG/kab
	S7Ls6FnyXOa5DdcUuFt52oN3xzKm0au0LuWi6Nq4IbXhXcnKX1hpvKuhnqzvodkFilJUvcho+n9
	ePVrDySXSnlbP4cDFN0v51pdCxsbt4n3QUWLjiQeKVVsiseTXGg7YxKdXcZ/+dAHdoG31Bu26eU
	CkJnZbTWbUDxAAuQ6dxJ/J1RbjIMGL1mEq6yWPE9YWYYlhpt88Uyx+m2fY9RpNwo/Ox20QHtAJH
	0lEDKlLY4iJViM+P5yOM6sU+aMFsWXA3GRH+JQLJlcskFKjCZ0/1H3RruWRgUqyo9OoPszSIB8y
	7ZOknOhMUxpn88ax+SOBq2v+uHQGj3icm2nkLjzpU2HfQC86d8Wli0/ENSURTXX9BC1zlklLRLk
	/IKKgy0DqprzNma8ARa7crwuEUNTsVAyFQXZnFxKeCzgudOWnP4zmtOn+op6Wj7PKK3UKlWVhUE
	4M9Rm1q09wjGmbKa9Mhv1QGaCylvfSILMKdGUf9fhwdTry79PbKqRniKtN+vTBLcHQ0hssVnDHJ
	tzJ9PR2r3MWELiHZfLGs/ca+kfAcLbY/QwRg9I2RGWQmkSE+elkmTA==
X-Received: by 2002:a05:6000:18ad:b0:4cd:2310:d329 with SMTP id ffacd0b85a97d-4d1e909a56dmr216814f8f.11.1796332874078;
        Thu, 03 Dec 2026 13:21:14 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm1365029f8f.43.2026.12.03.13.21.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] MIPS: OCTEON: use the free memory below the kernel
Date: Thu,  3 Dec 2026 21:21:12 +0000
Message-ID: <20261203212112.42623-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126085913.814434-1-orgads@gmail.com>
References: <20261126085913.814434-1-orgads@gmail.com>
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

Please do not apply this patch. sashiko's review found two cases it
breaks, which I did not test:

- After kexec, the old kernel frees all bootmem above 1MB, so the new
  kernel would claim the blocks that hold the boot descriptor and the
  FDT.
- With CONFIG_RELOCATABLE the relocated image is not reserved in
  bootmem, so the claim below _text can land inside it.

Consider it withdrawn. I will send a v2 if I get to cover both.

Orgad
