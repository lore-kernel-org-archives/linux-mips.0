Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553181;
	b=mZLK6QZqJB/ak+Euh33Q8ar26xvjIFpOZhWi0yv3IwGwbb35YvB9AcwbGNzYn3x9UrNy
	 7gTHRcCxvSa4tR7ExD01ybimQo8D+qmRp6bb08bZsQnRKQPsx8W4KH0XWmGxqVJzlQlEg
	 aDz+c9BhP2PPSM/ZzAoaGkMYgx3SYX8+PsURRoGko0xegrG99BsLxv1cCux+yeePI+nF2
	 mK7yDXyp6OCmpMNzieRTTAD2beSYkjSQdNfvUb+xNaWU1wuNvFsMKKTeFFMxl1/yX3bWr
	 aAjI6bG62aO+5Wz1kTt/nCwvq7MIzkfoWb0o8I8HXN9cRYAuZ6D4R7KzHWk8OAyCZjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553181;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=ZNj+/5d6RBgRfvPNMFwlKIambZERPfkb6uOyfGuToR8=;
	b=YrR7hPkhw/aqPiaCc/FcgmFL/EQF8UHiwLMyNySWsBhIeU+jwJncqrkpQ6w1M1gFaHQq
	 NdSiCZZsVh0j8Ie1YZJbm86YdLxoKGoFR3owHZlxhlaDe2coA46AtF2YB96zAbUxyxr7m
	 j3Qvt7vFyMHizqfGtj/szYhwQeqESHXKj+lX5ApabHVjKXase6FkXce7qcGqQQCuxCjyb
	 UWXdH/aA1L9pvcEh4Jy4gJE+clb4u4tYBGRylHHV03nMe5Ug3uMARLsOj6E1v0MHohZ+n
	 K5SALMeSjDNrk836pYCOkDCxXlm4mSNV1pCpt3LrFxf39sMf+Fnow8AwsulUCWDycxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="JQN37rl/";
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="W/Ve+AGW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABF8606A31F;
	Tue, 29 Dec 2026 14:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JQN37rl/;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=W/Ve+AGW
ARC-Seal: i=1; a=rsa-sha256; t=1798553163; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=IxknmrHIVIA1DeUco1M2meh6dBxfdm7LSmEbOXmzwBXNLR7/Vq19mA1hKeAA7MvCOV
    LJx8DbskaQwi5u/ItQoV0q8d3pISyT60p0fAGN+FehshwrOvqEiZaqzApfcWyn9Dacmp
    /iQa8XVfNLpa9pFBt34mjrnJLIUfZYeBS6ewS7yY5CMBBYMkYYteWz246+/X2uigkQmm
    M+PanZqDN8hMHm+WxSmmGbCtSSKh6tKpuHcWQuN+jqTftRRLlIbLL4+tu9WuTGjQFngC
    0jV5r8puYiIWUkCt+tE/9uwnV1aEURr4EXyEFvamHz1Pw7k5TTZetF2K83PuaRMqXp7f
    7pFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553163;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=ZNj+/5d6RBgRfvPNMFwlKIambZERPfkb6uOyfGuToR8=;
    b=eT5rXWjH67Yv2OsEx5juxIdQ0oM/p7CmMDg9BnwW+3XY60fL2dDBVLyPQivApWVJag
    nw9RoYocJxYyGMUqCQr4gk16RO/HYdeyd+Gv6YJHWeu1JVUgEUbcL8Chdu5BD77OepHA
    /H7Bk7qIpA7KqmdAcRNRZk/9je77+AQ/9EPuTaiTDG8eVp4LkgaSkWzo7udScW7Df/s0
    YoQ9LSRhPLkJUBBC2BdsCTKs2mPpeh9CzJJYzgRtz1PMxOHrP3dA9SrRUO7SN1YxOL2/
    UbhH8gs2S5yijha6OkNnHYWYZxgpsC8l5o5/zT/Eui6LpJs6WWf+NIAckxtZSQBZkWTW
    WlJA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553163;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=ZNj+/5d6RBgRfvPNMFwlKIambZERPfkb6uOyfGuToR8=;
    b=JQN37rl/05gQOy7ZKJj2cwALZzhY3y0drmjIsxQTPHOzi8/lwbSUuvYwGZPsEv6gJr
    IWcHE2G/Zvn1Iv9PArFAAvIidxe/KODM74+vCeLV2n8tDZyvTSakmY3OEpTv9boFDyPZ
    2jOBd7hc5a3wofgJMgzLBXzTTDlADzQw8oMoewDDJWq38aRUIEIk7mmcxMQT1zY7zr1Z
    IKZ27KRVC6PgeMepvvQxdPWk3+OcDwOXYGq3nyssheQEPgM3JvXQ8yXt2DOl3PwgC/Ck
    fMPDaS5VHtoSnD6Po07K7m11oEVh03cv5zVBasnUyyeuscyP/r0/gVheabNmHeyZNpGa
    VfsQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798553163;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=ZNj+/5d6RBgRfvPNMFwlKIambZERPfkb6uOyfGuToR8=;
    b=W/Ve+AGWI0OgS5XEjasBc/ah/PzOHe6mDLnxXZ5qWHONeVIz3zku/ha/9Rov+tSGSp
    7mf/aoJgWSt4SbRmbrCA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE63M2P
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:06:03 +0100 (CET)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.12\))
Subject: Re: [PATCH v2 2/2] clk: ingenic: jz4780: fix indentation of constants
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <1fc4f4c8513939ef7b90231ad66b4378c0dc0348.1798552801.git.hns@goldelico.com>
Date: Tue, 29 Dec 2026 15:05:32 +0100
Cc: linux-mips@vger.kernel.org,
 linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B14405A4-FA32-4A31-9BC0-B782426212C1@goldelico.com>
References: <cover.1798552801.git.hns@goldelico.com>
 <1fc4f4c8513939ef7b90231ad66b4378c0dc0348.1798552801.git.hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
 Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.12)

Please ignore this V2=20

> Am 29.12.2026 um 15:00 schrieb H. Nikolaus Schaller =
<hns@goldelico.com>:
>=20
> =
https://elixir.bootlin.com/linux/v7.4/source/drivers/clk/ingenic/jz4780-cg=
u.c
>=20
> and
>=20
> =
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/dr=
ivers/clk/ingenic/jz4780-cgu.c
>=20
> show different alignment of constants for jz4780.
>=20
> I've checked the actual source using 8-character tab stops, as =
specified by
> the Linux kernel coding style:
>=20
> git show v7.4:drivers/clk/ingenic/jz4780-cgu.c | expand -t 8 | \
> awk '/^#define / { match($0, =
/^#define[[:space:]]+[^[:space:]]+[[:space:]]+/); printf "%2d %s\n", =
RLENGTH + 1, $0 }'
>=20
> This reports that most values in upstream code start at column 41, =
whereas
> some start at column 33 or 49.
>=20
> I.e. the indentation of constants for jz4780-cgu should be fixed in =
source
> code.
>=20
> The patch adds the missing or removes extra tabs so that all 75 clock =
IDs

This are not clock IDs but register constants and the number 75 is =
wrong.

Will be fixed in V3.

> are consistently aligned at column 41.
>=20

