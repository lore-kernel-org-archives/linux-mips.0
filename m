Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811205;
	b=NM9QlF+/Os9ikVms2B5+TUWXOtXhEx2KQMJED20XkxgRmSzGcb0G7y1BocojkowswiqY
	 jEpYWPw7M++D3fgcgckAIJhXLdlgVFkZfPPBiZAgIecD7SjSGiQtvie/Tzt6bytIRzYkz
	 A0hU0fBZ023bMJpGB4xiDHY3QKv9T13IuGrutTkU3l5oDICJ7Z44k7ZwbDT+5OZAaY/ji
	 LUcYLcwZHHE9SpsxGpYIAdWZXz73LbNdQNhfpQBJfLME+TG4fEMv/b/tpTvA23szZgYXc
	 mU2wjcFE7adATsRmk4/xgNXMjFDIYKZd1Me3txSuZsm0v+wigczw1wXGe1noGDZNupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811205;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=MEg1uVkJ04rZ9tok25+IMP23pHAPoses9giRlm25Vi7a+u2YOKX1DhGu5MzKa/6BNLth
	 bhEYhFvqrtYzLjoATXeuXqQVF3elVI5OLHFqEgKjtvwaCaUeXIH0FEcSA43jsCgXMGIzl
	 1zzYAvvuPxz9L28dtTMuDVZQxhw0CHMHm833FOoa18CERMJDP/YLYUczM39ggcKX/RsC/
	 m47s035nx1Ao5pGjG79ESaayIT6OoGcRrvkOv2RcTEsxuw0OxwAe22gLA+vLGfXYq76z+
	 wnQbggj/g5yBPUPaZhh/RdRaE1gKIVF9RLD9/H0v7V3Wq+P+9pW+wOESYWDByTpW0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oe7HVf8T;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5094B606A31D
	for <linux-mips@vger.kernel.org>; Wed,  9 Dec 2026 10:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5094B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oe7HVf8T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811204;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=oe7HVf8Twmt1svhUsfMzn+oqV0BfrspBsCejEQU3bjU7pqXjmvjUNliFS2+M9zWt
	MPR2bs8e1QU7R9tQ7j0nvEkqp3nqQL1KOOmGVHi6v7jQDLgsJqUXB49E8KbE8Xg+eRS
	UahqJF3VUC+o/8LNKoFM5NImy+lbxaTsOUOunfkg=
From: Customer Billing <support@mslogicmx.net>
To: linux-mips@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4b2790-d0c1e3a3-fb7b-47e2-b9a5-69a557947951-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:13:24 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
