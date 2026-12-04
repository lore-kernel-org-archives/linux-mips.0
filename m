Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358615;
	b=OEJiewO50E1BwFrT22YSoVJok9xUeLluQbF4boTlJd2Olq+ZxuHmfA80jShl/uYeBBde
	 DrpRS2BtqgxPr7NhxKyZ/T8v7QzwdLX+YXd0zWw5ltO08tZHPvFWM7IHynh8VqW4sCsY2
	 7WngONCWOec7vp6bUHOyaMoJN7jdvUuEbra0fkn150J2ooxjWX+Zc5MDJGZBUswwCsF5R
	 TQylz1r29yiy+W38XRZsS2K9SvQt8XyONavmK6003Om+reRekr6Huv8Gk6xMFxy/9Ji0T
	 QihW6KwBAouqdECQPD7T7QJFHchlAipYsmVtsz1WGKGWLuyK3w+dkfOo0kJaQ8PqdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=2RPt/7Zxe3JMmKXxHtL1E1MJsNFHJMqqE1O7dDBX4S8=;
	b=W9VQTjQBcLhlTPjfs5XYpTufGMxDYO69vIc+Chvqp2j2JFKQxfaCJ4lirJl23EjMUNJB
	 bTBEWunjyTc5lyP0ldsNfp7Fw7gtNS31OoBnIYqpglQQk8HqjcdvQ9mSL0mqO6+xWYRkp
	 KObIcIibsWS/85Xp/I4SdbrGk+eAmg4W/SiuIa7Ya/A5gPe+ezuVM8M3z5SeXLyhgO0p6
	 1X0WtDOf/FiNa/NlxwyllSB6s04skMPfrAhu1MldfgZKdIT7LRjEYlPrO3Tqhqz3JHawL
	 z9cupu1ZrQ0Y6mBoETERIiEllpGUr5rbn7X8XnOyL5diitqo+J9OlNDke/2h0vlq4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pJKE9F3v;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A08606A33C
	for <linux-mips@vger.kernel.org>; Fri,  4 Dec 2026 04:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A08606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pJKE9F3v
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so133789585a.3
        for <linux-mips@vger.kernel.org>; Thu, 03 Dec 2026 20:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796358614; x=1796963414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2RPt/7Zxe3JMmKXxHtL1E1MJsNFHJMqqE1O7dDBX4S8=;
        b=pJKE9F3vTetJ/22tSmid8FgzmQHqi48sXwnKr8/qqp7GaM7Q0vEScaL7CxZ8OHzf26
         W5TSWSEVCdNYggrxvUCPyAf2kmDsmp+jG/TAVmvq7vzEUqDd3DVBI36TW6uAOjzN1w8n
         5FT9wL/Jq6rc6eFWFZr75bc+6PpPORBmpHo8yDuzxk1R74DOsSVsrTFAPw3tC8MjB1g3
         v8LmGTtcAyzZBpKHNXzdm/cnzEisKn1vmTwUJI8SX+HfjeBKDATHX4+dmSHcZtKea/Nh
         dtxkMtP+rKab9nPnPcX3WcQrPOCw3AmMb8CrqY5ea1xIYeVkjH7cr//bZYbU3meREpqj
         x3Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358614; x=1796963414;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RPt/7Zxe3JMmKXxHtL1E1MJsNFHJMqqE1O7dDBX4S8=;
        b=YKKGwRpqCkh5zCcU6DW7FDfF/Vwu46Ktofc5N/KPmsWkxNkDOa2Obj8lVHV++ibHt0
         PonikNfapThpwGnZgxzhdGZ9KJT4o1i+hpHW8CiMSbGBRzAZl5hQ8FbZP60wJxZYGjQz
         kDs2c2ESUc3yIF7CnQ1mNjNocNfMdqlfcrHscPSuSEtJ+jAmXnpYhfEx6S9pWuDl0n5A
         c579PGCWm7FSxmYBX5TBjWYVL9MFrGfaLItFtHKYuaP1LXz53SAOAhV2RS/IMz7AjQhk
         ua8FtoQEPWHY0M8AuppJElDWiQE5hnYD9uBmNPSefOcJhKdjkvY0WeJZcSdU2YTZm8WR
         SWkg==
X-Forwarded-Encrypted: i=1; AL+hErGv2Y9hL5IlV5ZSiDo4EHBNjlVPATb1hPyKeW9+uSTd/+9jQ0eVYOVghL2viyXIp1Km7nIk5nFs2R5U@vger.kernel.org
X-Gm-Message-State: APuU4Z+/F2BjZQc+n4ceuqDivAQElbYFaKVBH1suTnLJFSyW/ySuDhPj
	+KMUUqfXdJR2b9ozH1AWjC2w06QFj/Xm75tBaReQIL+M+AegjBl3dFpO0WnHcLivPUnaUPHa2gQ
	6S22zdDMLTg==
X-Received: from qkhb13.prod.google.com ([2002:a05:620a:4ed:b0:949:331c:244d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2a06:b0:93e:49eb:a274
 with SMTP id af79cd13be357-94a827b94b3mr152197285a.23.1796358614108; Thu, 03
 Dec 2026 20:30:14 -0800 (PST)
Date: Thu, 03 Dec 2026 23:30:13 -0500
In-Reply-To: <20261128154953.2664-3-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128154953.2664-1-kaloz@kernel.org> <20261128154953.2664-3-kaloz@kernel.org>
Message-ID: <willemb.1d854c02a7876@google.com>
Subject: Re: [PATCH net-next v2 2/2] net: sgi: ioc3-eth: do not wait for the
 link timer in ioc3_init
From: willemb@google.com
To: Imre Kaloz <kaloz@kernel.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	linux-mips@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

SW1yZSBLYWxveiB3cm90ZToNCj4gaW9jM19pbml0KCkgd2FpdHMgZm9yIHRoZSBsaW5rIHRpbWVy
IHdpdGggdGltZXJfZGVsZXRlX3N5bmMoKSwgYnV0IGl0DQo+IHJ1bnMgZnJvbSBpb2MzX2Vycm9y
KCkgaW4gaGFyZGlycSBjb250ZXh0IHdpdGggaW9jM19sb2NrIGhlbGQsIGFuZCBmcm9tDQo+IGlv
YzNfdGltZW91dCgpIHVuZGVyIHNwaW5fbG9ja19pcnEoKS4gQSBjYWxsYmFjayBpbnRlcnJ1cHRl
ZCBvbiB0aGlzIENQVQ0KPiBuZXZlciBmaW5pc2hlcywgYW5kIG9uZSBvbiBhbm90aGVyIENQVSBz
cGlucyBvbiBpb2MzX2xvY2ssIHdoaWNoIHRoZQ0KPiB3YWl0ZXIgaG9sZHMuDQoNCj4gU3RvcCB0
aGUgdGltZXIgaW4gaW9jM19vcGVuKCkgaW5zdGVhZCBhbmQgbGVhdmUgaXQgcnVubmluZyBhY3Jv
c3MNCj4gcmVzZXRzLCBzbyB0aGUgbGluayBwb2xsIG5vIGxvbmdlciBzdG9wcyBhZnRlciB0aGUg
Zmlyc3QgZXJyb3INCj4gaW50ZXJydXB0Lg0KDQo+IFJlcHJvZHVjZWQgYnkgaW5qZWN0aW5nIGFu
IElPQzMgZXJyb3IgaW50ZXJydXB0IGZyb20gYSBrZXJuZWwNCj4gbW9kaWZpY2F0aW9uOiB3aXRo
b3V0IHRoaXMgY2hhbmdlLCB0aW1lcl9kZWxldGVfc3luYygpIHdhcm5zIGZyb20NCj4gaGFyZGly
cSBjb250ZXh0LiBUZXN0ZWQgb24gYW4gU0dJIEZ1ZWwgd2l0aCBERUJVR19TSElSUSBhbmQNCj4g
U0xVQl9ERUJVR19PTjogbGluayBkb3duL3VwLCBkcml2ZXIgdW5iaW5kL3JlYmluZCBhbmQgYW4g
aW5qZWN0ZWQNCj4gZXJyb3IgaW50ZXJydXB0Lg0KDQo+IEZpeGVzOiBjZmFkYmQyOThlOGIgKCJb
UEFUQ0hdIEZpeCB0aW1lciByYWNlIikNCj4gUmVwb3J0ZWQtYnk6IFNhc2hpa28gPHNhc2hpa28t
Ym90QGtlcm5lbC5vcmc+DQo+IENsb3NlczogIA0KPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvMTc5NTA0MDU0OTgxLjMxMzYuODUzOTQ3Nzc3OTA1OTE1NDE4MUBrZXJuZWwub3JnLw0KPiBD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBJbXJlIEthbG96IDxr
YWxvekBrZXJuZWwub3JnPg0KPiAtLS0NCj4gICBkcml2ZXJzL25ldC9ldGhlcm5ldC9zZ2kvaW9j
My1ldGguYyB8IDQgKy0tLQ0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMyBk
ZWxldGlvbnMoLSkNCg0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvc2dpL2lv
YzMtZXRoLmMgIA0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3NnaS9pb2MzLWV0aC5jDQo+IGlu
ZGV4IDUwMjNkMDVlN2UzOC4uMGJiMmU3MWJlZmM4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9zZ2kvaW9jMy1ldGguYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9z
Z2kvaW9jMy1ldGguYw0KPiBAQCAtNzE4LDggKzcxOCw2IEBAIHN0YXRpYyB2b2lkIGlvYzNfaW5p
dChzdHJ1Y3QgbmV0X2RldmljZSAqZGV2KQ0KPiAgIAlzdHJ1Y3QgaW9jM19wcml2YXRlICppcCA9
IG5ldGRldl9wcml2KGRldik7DQo+ICAgCXN0cnVjdCBpb2MzX2V0aHJlZ3MgKnJlZ3MgPSBpcC0+
cmVnczsNCg0KPiAtCXRpbWVyX2RlbGV0ZV9zeW5jKCZpcC0+aW9jM190aW1lcik7CS8qIEtpbGwg
aWYgcnVubmluZwkqLw0KPiAtDQo+ICAgCXdyaXRlbChFTUNSX1JTVCwgJnJlZ3MtPmVtY3IpOwkJ
LyogUmVzZXQJCSovDQo+ICAgCXJlYWRsKCZyZWdzLT5lbWNyKTsJCQkvKiBGbHVzaCBXQgkJKi8N
Cj4gICAJdWRlbGF5KDQpOwkJCQkvKiBHaXZlIGl0IHRpbWUgLi4uCSovDQoNCiAgICAgW3NldmVy
aXR5OiBtZWRpdW0sIGNvbmZpZGVuY2U6IGhpZ2hdDQogICAgIExlYXZpbmcgaXAtPmlvYzNfdGlt
ZXIgcnVubmluZyBhY3Jvc3MgcmVzZXRzIGludHJvZHVjZXMgYSBidWcgd2hlbg0KICAgICBpb2Mz
X2FsbG9jX3J4X2J1ZnMoKSBmYWlscyBpbiBpb2MzX2Vycm9yKCkgb3IgaW9jM190aW1lb3V0KCku
IEJvdGggZXJyb3INCiAgICAgcGF0aHMgcmV0dXJuIGVhcmx5IGFmdGVyIGlvYzNfc3RvcCgpLCBp
b2MzX2ZyZWVfcnhfYnVmcygpLCBhbmQgIA0KaW9jM19pbml0KCkNCiAgICAgaGF2ZSBmcmVlZC91
bm1hcHBlZCBhbGwgUlggc2ticyBhbmQgcmVzZXQgdGhlIGNoaXAsIGJ1dCBpb2MzX3N0b3AoKSBv
bmx5DQogICAgIHdyaXRlcyAwIHRvIHJlZ3MtPmVtY3Igd2l0aG91dCBjbGVhcmluZyBFTUNSX1RY
RE1BRU4gfCBFTUNSX1RYRU4gfA0KICAgICBFTUNSX1JYRE1BRU4gfCBFTUNSX1JYRU4gZnJvbSBp
cC0+ZW1jci4gUHJldmlvdXNseSBpb2MzX2luaXQoKSBzdG9wcGVkDQogICAgIGlvYzNfdGltZXIg
YmVmb3JlIHRoYXQgZmFpbHVyZSByZXR1cm47IG5vdyBpb2MzX3RpbWVyKCkgZmlyZXMgMS4ycyBs
YXRlcg0KICAgICBhbmQgaW9jM19zZXR1cF9kdXBsZXgoKSBleGVjdXRlcyB3cml0ZWwoaXAtPmVt
Y3IsICZyZWdzLT5lbWNyKSwgdHVybmluZw0KICAgICBSWC9UWCBETUEgYmFjayBvbiBhZ2FpbnN0
IHJlc2V0IHJpbmcgcmVnaXN0ZXJzIGFuZCBmcmVlZCBidWZmZXJzLg0KDQogICAgIENsZWFyaW5n
IEVNQ1JfVFhETUFFTiB8IEVNQ1JfVFhFTiB8IEVNQ1JfUlhETUFFTiB8IEVNQ1JfUlhFTiBpbiBp
cC0+ZW1jcg0KICAgICBpbnNpZGUgaW9jM19zdG9wKCkgKHdoaWNoIGFscmVhZHkgcnVucyB1bmRl
ciBpb2MzX2xvY2sgaW4gYm90aCByZXNldCAgDQpwYXRocywNCiAgICAgd2hpbGUgaW9jM19zdGFy
dCgpIHVuY29uZGl0aW9uYWxseSBzZXRzIHRoZW0gYWdhaW4pIHByZXZlbnRzDQogICAgIGlvYzNf
c2V0dXBfZHVwbGV4KCnigJRldmVuIGFuIGFscmVhZHkgaW4tZmxpZ2h0IHRpbWVyIGNhbGxiYWNr
IG9uIGFub3RoZXINCiAgICAgQ1BV4oCUZnJvbSByZS1lbmFibGluZyBETUEgb24gYSBzdG9wcGVk
IGNoaXAuDQoNCiAgICAgW3NldmVyaXR5OiBsb3csIGNvbmZpZGVuY2U6IGhpZ2hdDQogICAgIE9u
IFNNUCBzeXN0ZW1zLCBsZWF2aW5nIGlvYzNfdGltZXIoKSBydW5uaW5nIGFjcm9zcyBpb2MzX2Vy
cm9yKCkgYW5kDQogICAgIGlvYzNfdGltZW91dCgpIGFsc28gYWxsb3dzIGlvYzNfdGltZXIoKSAt
PiBtaWlfY2hlY2tfbWVkaWEoKSAtPg0KICAgICBpb2MzX21kaW9fcmVhZCgpICh3aGljaCBkb2Vz
IG5vdCBob2xkIGlwLT5pb2MzX2xvY2spIHRvIHJhY2Ugd2l0aA0KICAgICBpb2MzX21paV9pbml0
KCkgKHdoaWNoIGhvbGRzIGlwLT5pb2MzX2xvY2spIG9uIHJlZ3MtPm1pY3IgLyAgDQpyZWdzLT5t
aWRyX3IuDQogICAgIChNaXNzaW5nIGlvYzNfbG9jayBhcm91bmQgbWlpX2NoZWNrX21lZGlhKCkg
aW4gaW9jM190aW1lcigpIGlzICANCnByZS1leGlzdGluZw0KICAgICBhZ2FpbnN0IGV0aHRvb2wv
aW9jdGwsIHRob3VnaCB0aGlzIHBhdGNoIHdpZGVucyBpdCB0byB0aGUgcmVzZXQgcGF0aHMuKQ0K
DQoNCj4gQEAgLTc4Niw2ICs3ODQsNyBAQCBzdGF0aWMgaW50IGlvYzNfb3BlbihzdHJ1Y3QgbmV0
X2RldmljZSAqZGV2KQ0KPiAgIAlpcC0+ZWhhcl9oID0gMDsNCj4gICAJaXAtPmVoYXJfbCA9IDA7
DQoNCj4gKwl0aW1lcl9kZWxldGVfc3luYygmaXAtPmlvYzNfdGltZXIpOw0KPiAgIAlpb2MzX2lu
aXQoZGV2KTsNCj4gICAJaWYgKGlvYzNfYWxsb2NfcnhfYnVmcyhkZXYpKSB7DQo+ICAgCQluZXRk
ZXZfZXJyKGRldiwgIiVzOiByeCBidWZmZXIgYWxsb2NhdGlvbiBmYWlsZWRcbiIsIF9fZnVuY19f
KTsNCj4gQEAgLTExMzEsNyArMTEzMCw2IEBAIHN0YXRpYyB2b2lkIGlvYzNfdGltZW91dChzdHJ1
Y3QgbmV0X2RldmljZSAqZGV2LCAgDQo+IHVuc2lnbmVkIGludCB0eHF1ZXVlKQ0KPiAgIAl9DQo+
ICAgCWlvYzNfc3RhcnQoaXApOw0KPiAgIAlpb2MzX21paV9pbml0KGlwKTsNCj4gLQlpb2MzX21p
aV9zdGFydChpcCk7DQoNCj4gICAJc3Bpbl91bmxvY2tfaXJxKCZpcC0+aW9jM19sb2NrKTsNCg0K
PiAtLQ0KPiAyLjQ3LjMNCg0KDQoNCg==
