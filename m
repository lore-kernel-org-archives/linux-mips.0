Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785564;
	b=qstjxxABU2yAtBXt73qEXhjhd5X3KGTe6gjRYegco1Z05PAdfwbtVuGhsEcYWrsYieod
	 jAjpBflbxmex6oPemJ2hM736J9+SVbI6knk+Zfez9NrgwkmlG6T49d4hFiELzy543IqYV
	 EXqdy4l/PLBYiUsaxI4OEfN46r/NHY7eMlN6VSMUaE5vtUzYU9Jvp3tdhWwIhBoYTQf19
	 hsVpJzGbr2zv/ghre5ivp/gBChPN/oJQpqiuoAL3nBo0QfKgFUoVHAATefuvRk+Oz86jH
	 Ft/0GuPhojmkjvLiQCTOffMsIPsNm/tPpjCMqUCcgMaF+1Y/BuawIOiaSCPO6gvbzYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
	b=PASZpH96aUxV3MGJODZ9J9eOKhRwRoRRWAgaTY2j/bcxkvl49Xx6fFHoeYzG31OD+5Pz
	 0RKDXK8hH9lgi73Vsn1Caf0xWQVD083DOzA1EiWoInwcOPs0qokvxf8GLaFzqBcqJy6Tb
	 +Tsa382bXX/Ivnk6v1PbeRnQ5oPsA21W20vAeF7MCicNyTwS41TCU1mTAcim9aQ4NfHfS
	 9VICydb/aczOEePyTQlUEHeti/hXJ2lffBHUQ04fxb2HlMqRbXKMwokHAGFs+yJ2iUnOR
	 4J4y9aFulAguonOEbPi1mP2mnYSChCTPBXzxxc9wtg4EOfdEOUhBLnc5RoC03NeQ+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmsRqIUU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83724606A332
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 16:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83724606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmsRqIUU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so7236023eec.1
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 08:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785563; x=1798390363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
        b=BmsRqIUUCBj7Loy+CE8V9EsR4+xZMM1i9wKp95JroHAuCGRMO0/Wx++8qE8yB8qEnp
         2vRMT/xuuPSCon3qxI1OZxNfKjXjkk4m893+VgUL1+WBhfLNUBmFc3fZNH9GEKA4mKT2
         mfrI/Z+TM209rLcpkwBPMzd9pu6uq3jtf+buoACPIge+/6r5m66FJxT31NVavCWfUso2
         S1yn4n+ds458zK1cDVqftKQvE62stn5ipTFFCVTPc1wgeNqkNrxHrsKHzt+Tk4lDKKJP
         XU5wZIQvDNKeOzeyw4OqtKrcoMUYlJB85qL4gE3IWV3HI8LAZkwNJvhOdf2wTXgnsBzs
         /8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785563; x=1798390363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/iPRPLhbP7lidsFa0YbGf/5qIPghKi3opCaVbGD1xQ=;
        b=m1votEswpVgm1SDjVhS3eZnk5IV/l3RIRV7BqZ29NIbiNT3ULracUhA1qNhMgdbFZ3
         f/Yh/5yNB4cHGSRn7OdXHh66vnfKsRcojViVw6NTNng5euMdhKoFl+kzw7hLsiZcViea
         m71NzNNy5cPu2O1QTH3Kwrkwmxdldlou2OFvpFDA3v2uZRV1SpvNyz3/huUKViWgiBMf
         eX4ZG95vMepRTmj9Z6I1mTwhVoX/LwfgR6PKz1z7DwTWwEhmC0SzU4PsKREMO5jjhxF0
         C/XlqZ0TP8r6FFzrJ4osH28zPi5p5WGynsQV+/om5JDUvmn+HXbsaOy8LwXzt/F1Yx4L
         ptNQ==
X-Forwarded-Encrypted: i=1; AL+hErEpOscj0Y6W+32jXTa9/tZ0ben9jeomVM06odnUH5pvecxpQpc0BKdjJ7pZc/x2THVyi0SzVP/56R7M@vger.kernel.org
X-Gm-Message-State: AB4q+uELH39BQwAtnjCsHe8iTdkQDBIqLMtonhJZ6pcUdJ1uFyOwApI1
	N9qateIYgUypPDOQW+d/f3pQ2P77gsn89GSOrjmQY1XFQDIOFx9Aryh7
X-Gm-Gg: AZFdTZfyC3/lKNzXD2t/FqXNxkjIk6GUoXqaYVTlXCdZFXWuqksCxTk6xDJGUFrHPlN
	yLWq3QoKvB5okGDAsFaMxE7j6vwdkKwXs+4VZQuEgWg0NKSBMvXI/N6kf43dqI7IYBEcpzbPK11
	WO4SKddELYYBQ0ah4wphI7UUF0A5fvuUdPDd+HCmQYF4BORkNQy38sl3FmuqGmSp2xV6gKdr+uf
	LpEodDLsOsFjb/XtEPKfjAX0lsZbbwQuO3EYR7Id20S/Bhe3gISzND6rWWdTDRLsOub0w7SunXJ
	DGMdEpzb/gxup9vk8t6yiHXSdGEwbbPWudVCmJoIEImOIviX2g2u6scEgBaN5vWswgmhA7v1PNA
	xIF49XIco0KI+o5lfekAGoecbzZHOccGr43/rPO0Y7ZdmcZpbice+xDVyNn3DilLb7P04ToZ0Wm
	XW9NVbQIZ7mc5uuUpf0wiI577AeWGrWZIrr5q+jYPzrz6z52S5VqjKaA/Ft0j+AvuGrcSQtZoex
	mELKgwqAcMgipzKheWtv1xeiqdEMjkwvnVImpD1u4NDXPYMVsvwApHg86I0AMqHQcwg0qVRkT/D
	dGM6odI3Jejfd69eG6ZD28KGNU8ryo1dUW9hTG5EhiIo771lpF//Fk66LRMo0MXFM+BvsEEUejx
	g/WS9GSJo0jlbPNaEsrVRM/yr
X-Received: by 2002:a05:7300:4350:b0:369:21a:dcca with SMTP id 5a478bee46e88-38a9a33edafmr6974932eec.10.1797785563431;
        Sun, 20 Dec 2026 08:52:43 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16574988eec.11.2026.12.20.08.52.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:52:42 -0800 (PST)
Message-ID: <27bf85ef-d13d-49ce-88e9-0b28e6a34895@gmail.com>
Date: Sun, 20 Dec 2026 08:52:35 -0800
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MIPS: Use the generic spinlock types header
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: kaloz@kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Waiman Long <longman@redhat.com>, Steven Rostedt <rostedt@goodmis.org>,
 "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 open list <linux-kernel@vger.kernel.org>, linux-mips@vger.kernel.org
References: <20261220035756.2477788-1-f.fainelli@gmail.com>
 <4afa04af-90cb-4482-a808-d481afcb064f@app.fastmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <4afa04af-90cb-4482-a808-d481afcb064f@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Geert,

On 12/20/2026 1:33 AM, Geert Uytterhoeven wrote:
> Hi Florian,
> 
> Thanks for your patch!
> 
> On Sun, Dec 20, 2026, at 04:57, Florian Fainelli wrote:
>> The MIPS spinlock_types.h includes the generic queued spinlock and
>> queued rwlock types in the same order as asm-generic/spinlock_types.h.
>> Use the Kbuild-generated wrapper and drop the duplicate header.
>>
>> Keep the MIPS queued_spin_release() implementation in asm/spinlock.h
>> for its mmiowb() before releasing the lock.
> 
> That's just a FYI, as it doesn't have any impact on the patch, right?

Correct, that was meant to explain maybe in a roundabout way that this a 
non functional change.

> 
>>
>> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> 
> Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Thanks!
-- 
Florian

