Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978921;
	b=s/IAcqMx20jLeIQC22WUmU0g5jsfa/HSOni5CHQmDjMKZsjsBPKO3kaX31XEfBsc1ibS
	 4ZmVLUXD52m0wtFBRdPrE148yQ1JVIwvhOqiUYu+Ul1oFh375Pte0do4IyIMhI76TK2Jw
	 KcE8lRu4dlc+oC3ehKg3YWxTy38t/68p+LidlX8JrR+/hymkXhd+F6rnqDDVjVRgsMBsG
	 Zh+JpyGZINlFyk/AvXZA4jYuN5D96oudtX8QG9l+Y4RUuFHmeoLe/r90FPyi+nePEFWsB
	 vvtFrxxWz1CyjYQ/6K0ZhXEtgLFG3Hzt4smigikM2oZqUOXG60VZnoIqGFJo7uPz0hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978921;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=r6ef1QBdbGSflMhV7TR/ozK1S+4PYZ/yrxE7iUYng1Kf+kOUEWOshrWU94UKiiogylQK
	 9pkptXSymDj+jDfAEBIDkxEl9Ib//PNbVl0VBQpUUTc/L2kitcB8EUWNYz4ijLFUTdd6H
	 yoX+cuPYXNzNiS6SJTL9YmWvwiQZpiGTy1GjAOFl8DJK8nzzbuIVdLdzmTW8yGA3wExFi
	 hDxL9MKxJAdW239o0mOUHTvq/izGjzvBvfvG7dfAa8G+BvvBez/85YPZoCjaThg247DLA
	 abGQaDc6aF26jF3WHj8oi1yNj5lakNzshOzFxr537Hv1mqXjgBvSnPak9ZoOwLTRPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="j/3ZHBxx";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=UOTOBq7O;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774D4606A681
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 08:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774D4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=j/3ZHBxx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=UOTOBq7O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796978920;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=j/3ZHBxx0G4C7CrYJEU39PY/7dpuStvTNCMl+oUtkomlDRIK4I/6eR5uq5+PYJVL
	hN1tlWjtac8Ap3TKQAmLMsOC7oSXa73CrjuZ/iLqAOhTLiwZ/pdt5Fo5J/o/jBwFx1O
	a4AEGGSEteFSg1mUnOqa3E/4Tb4ypBhrQYSqbMOhvrX6r6tbSi/k6BTjYrhAZOymLyW
	J2d/LCGKkls0z1U3r3bgIH80yMY47EU4LhebGqX+lPdqjC1g0kCylUgB3tOxyidGEVp
	2gHuJ0uejf6NQFp9SIf/gs48MqFG4/bRhBuLcTnW0Id6m7CbChLPJ7tI0YziaTzzkjZ
	nYP/ekvEgQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796978920;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=UOTOBq7O24aLAyCDYcy7HDP3h4LPUNZwJFsMhOydGee0jWazo7nPh+q3pN7hwjM1
	OZchA9opV6DdjR2NJFpa/BjtIQ86mxyNLoaG/IVLNXN/P+lzyEv+d/60zV9I+Xk6qNm
	EplGBfoqeIcYcaMxnH7ZxUaDw+0qNto6uIfcHBb0=
From: Customer Care <care@chinamailservice.com>
To: linux-mips@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8D?=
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
Message-ID: <010601a2644a4b69-14f2be20-5778-4494-a820-e20faa41d3ed-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:48:40 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8D=E2=80=8C
