Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050238;
	b=YAUkHMUDdwPd4MbE/vWJQtb2/Q47vXKDurFBgbyuJKHZF2v2tlVQWVHLwsXz4h3LbI7i
	 w587E6uETpNOlt3h2UIdd/kSosmdE9Nn3NM2+0NoIw3HNBSYQJiAKyHSPjlIjw75Tyh8p
	 8k5oj9k8WOnBvV50FCdmJSvZXAjOm8o8yV/xe4Ys2sBJdyxDp4BeECLk5eWpk2DWrt7pI
	 AATdex8gfFvLS9QtWLSi+3wbZD5pinS2QcDmWlpRDqnsnVBjDdxoQmV7Bt/PaJCtLfc9t
	 EfJkGKVz39KNEy3LzoMtFHxeRMvBLJ9Og409L0KbTI4bFooTHvJPbV/LDP3lI6I8Clg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
	b=MJZvb7+UgME0EphYXo6fDjYVJz9VIBwTeUQ+veVd98962vhVyWMtJnHhhPV7Pb/H03UI
	 VAMRUGXmG5bFkLxx4NJWuRlxwRKplgxU1YiTyPmWuP0oCH/iLN9hIBXSs+UQOHyj9YHIE
	 AH5hFvjKuZCwW8aQTLuJ7JlE2nLRzmxEuewjIi+3styo7JveoNyI1w7x0WmweJ6fw3It4
	 7zFJQHeeeFeoQ6V2B77cQZZ9XJgp0IFto/NSEvZL7naR2nkfeQBFcZrIvBJGrCxE7afQD
	 6Ga1w3y/g10t5EHY9kk0ZwoRi5EmI7ORg4HNp5OVCB+8mG52dioVVorDgJ1UQRfpOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2v77DWA;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEE0606A32C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2v77DWA
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so2546119385a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050236; x=1796655036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=e2v77DWAMXwIrqg1REWoSvTK3yI5hWOJPeeRd2rZm0/9T8JiDMTZZ/oflGalmji7uK
         Da6Zwn3gOHrE/CHbaYBlFz/iVdDQJNwlSotzh+Xhnr8r12N3ADRYRUtMwfm+QKBdmJN4
         neZmjRFIu+TFPrMqo/pTbTuTBN9pOBIfz/HDelJ0k2wkNtDuxP8ojI3sx/PyZ/mF3fwr
         2kcl7ENBXmbGrxW67v3tVjj3DK9/cczLMRAFMplVJKymA1U44CvU8k9uiPcfGo22sol0
         FlVuKY9OlU94Q2aTpK1a2GFEp2OlNVa7RCmJQSrnyQAybvA6rzGYW311TYhgZgFg6TIX
         UwxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050236; x=1796655036;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBFoLlL7AJU2mUdy++fYnEQNEkhIIK4Qa9a8vhe1QOs=;
        b=2hXo94Ck14W/S0yK+L5bKBIG3F7ErMoi7bsRHltzs5Tf0nZD+Nyb4SnaxdgGhW7pVT
         A0ifrwWDyugFqkfgrH4ZzFhCdCX2+1Jg2n9nCA3BsipAmtKp0uwkJnHM8PLmZvoLOAit
         AL6L33oISJoOeFjxODs60L/88tZIzK5h7jH0h6cWeN9ZUjHJdLDTMFdRjvF35czXfL5w
         pOjNFKjgz7MZdX+B6C1V0zB5vmxmlhC4vUcPA4T8Z3nf2wh8gho/DWnWy00JKIN5Gmg8
         AIr6h+9ynN51sjx0NKbKMYu2gddPnKV1zw00aFP6R7bdnYfXc0LB9m0AnXX0FAiIuhHj
         eclg==
X-Forwarded-Encrypted: i=1; AL+hErG80tWGm+wHXPlHkoL56N9AP+KYpfnupEal2wsRYjQd27oZGlSngz+Qt+f2tEF9fp5saz/RIi+qHKrn@vger.kernel.org
X-Gm-Message-State: APuU4Z9W4VewTn825XWWeS89A8oxU2d6Y232Oi/hjY01vn0YSwih4sQt
	NRGtNbR72YOfom7O2zc+zyoAuhi/NtrnejCm94mcW+LQdy+0p/BsHB4wi5XArj3cEXWHT/a3r0H
	gEYj3Lq5a+Q==
X-Received: from qkoe8.prod.google.com ([2002:a05:620a:12a8:b0:946:279:8863])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a094:b0:94a:8bf:19b2
 with SMTP id af79cd13be357-94a08bf1c6dmr2537095885a.31.1796050235649; Mon, 30
 Nov 2026 06:50:35 -0800 (PST)
Date: Mon, 30 Nov 2026 09:50:34 -0500
In-Reply-To: <179545031306.3135.11482802242328622537@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261122160907.200727-4-krzysztof.kozlowski@oss.qualcomm.com> <179545031306.3135.11482802242328622537@kernel.org>
Message-ID: <willemb.3ade2fe24e53d@google.com>
Subject: Re: [PATCH net-next 2/2] dt-bindings: net: dsa: Flag unexpected
 ethernet ports
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, krzysztof.kozlowski@oss.qualcomm.com
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com, 
	UNGLinuxDriver@microchip.com, jensemil.schulzostergaard@microchip.com, 
	ansuelsmth@gmail.com, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	dqfext@gmail.com, sean.wang@mediatek.com, daniel@makrotopia.org, 
	marex@denx.de, john@phrozen.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDAgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhlIGZpeCBpcyBpbmNvbXBsZXRlIGJlY2F1c2UgaXQgc2tp
cHMgYSBzaWJsaW5nIERTQSBiaW5kaW5nDQo+ICAgIHRoYXQgaGFzIHRoZSBleGFjdCBkZWZlY3Qg
ZGVzY3JpYmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0KPiAtLQ0KDQo+IGR0LWJpbmRpbmdz
OiBuZXQ6IGRzYTogRmxhZyB1bmV4cGVjdGVkIGV0aGVybmV0IHBvcnRzDQoNCj4gU2V2ZXJhbCBE
U0EgYmluZGluZ3MgcmVmZXJlbmNlIGRzYS55YW1sIHBvcnRzLCB1c2UgImFkZGl0aW9uYWxQcm9w
ZXJ0aWVzOg0KPiB0cnVlIiwgYW5kIGxpbWl0IHRoZWlyIHBvcnQgbm9kZSBwYXR0ZXJuIHRvIGEg
c3Vic2V0IG9mIHVuaXQgYWRkcmVzc2VzLg0KPiBCZWNhdXNlIG9mIHRoYXQsIHBvcnQgbm9kZXMg
d2l0aCBhbnkgb3RoZXIgdW5pdCBhZGRyZXNzIHBhc3MgdmFsaWRhdGlvbg0KPiB3aXRob3V0IGEg
d2FybmluZy4gVGhlIHBhdGNoIGRyb3BzIHRoZSB1bml0IGFkZHJlc3MgZnJvbSB0aGUgcGF0dGVy
biBhbmQNCj4gbGltaXRzIHRoZSBwb3J0IHJlZyB2YWx1ZSB3aXRoIGEgbWF4aW11bSBpbnN0ZWFk
Lg0KDQo+IFsgLi4uIF0NCg0KPiA+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sICANCj4gYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gaW5kZXggMTY3Mzk4YWIyNTNh
YS4uMzg0MGIzMzZiZGI5MyAxMDA2NDQNCj4gPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbmV0L2RzYS9xY2E4ay55YW1sDQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9kc2EvcWNhOGsueWFtbA0KPiA+IEBAIC03NSwxMyArNzUs
MTUgQEAgcGF0dGVyblByb3BlcnRpZXM6DQo+ID4gICAgICB0eXBlOiBvYmplY3QNCj4gPiAgICAg
IGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlDQo+ID4gICAgICBwYXR0ZXJuUHJvcGVydGllczoN
Cj4gPiAtICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFswLTZdJCI6DQo+ID4gKyAgICAgICJeKGV0
aGVybmV0LSk/cG9ydEAiOg0KPiA+ICAgICAgICAgIHR5cGU6IG9iamVjdA0KPiA+ICAgICAgICAg
IGRlc2NyaXB0aW9uOiBFdGhlcm5ldCBzd2l0Y2ggcG9ydHMNCj4gPg0KPiA+ICAgICAgICAgICRy
ZWY6IGRzYS1wb3J0LnlhbWwjDQo+ID4NCj4gPiAgICAgICAgICBwcm9wZXJ0aWVzOg0KPiA+ICsg
ICAgICAgICAgcmVnOg0KPiA+ICsgICAgICAgICAgICBtYXhpbXVtOiA2DQoNCj4gW1NldmVyaXR5
OiBIaWdoXQ0KPiBXYXMgcmVuZXNhcyxyem4xLWE1cHN3LnlhbWwgbGVmdCBvdXQgb2YgdGhpcyBj
b252ZXJzaW9uIG9uIHB1cnBvc2U/IEl0DQo+IGxvb2tzIGxpa2UgaXQgaGFzIHRoZSBzYW1lIHBy
b2JsZW0gdGhlIGNvbW1pdCBtZXNzYWdlIGRlc2NyaWJlcy4gSXQNCj4gcmVmZXJlbmNlcyBkc2Eu
eWFtbCBwb3J0cywgaXRzIGV0aGVybmV0LXBvcnRzIG5vZGUgdXNlcw0KPiBhZGRpdGlvbmFsUHJv
cGVydGllczogdHJ1ZSwgYW5kIGl0cyBwb3J0IHBhdHRlcm4gc3RpbGwgbGltaXRzIHRoZSB1bml0
DQo+IGFkZHJlc3M6DQoNCj4gRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9k
c2EvcmVuZXNhcyxyem4xLWE1cHN3LnlhbWw6DQoNCj4gYWxsT2Y6DQo+ICAgIC0gJHJlZjogZHNh
LnlhbWwjLyRkZWZzL2V0aGVybmV0LXBvcnRzDQo+IC4uLg0KPiAgICBldGhlcm5ldC1wb3J0czoN
Cj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAgICBhZGRpdGlvbmFsUHJvcGVydGllczogdHJ1ZQ0K
PiAgICAgIHBhdHRlcm5Qcm9wZXJ0aWVzOg0KPiAgICAgICAgIl4oZXRoZXJuZXQtKT9wb3J0QFsw
LTRdJCI6DQoNCj4gVW5kZXIgYSByZW5lc2FzLHJ6bjEtYTVwc3cgc3dpdGNoLCBhIG5vZGUgc3Vj
aCBhcyBwb3J0QDUgb3IgcG9ydEA3IGRvZXMNCj4gbm90IG1hdGNoIHRoaXMgcGF0dGVybi4gSXQg
ZG9lcyBtYXRjaCB0aGUgZ2VuZXJpYw0KPiAiXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCIg
cGF0dGVybiBpbiBkc2EueWFtbCwgc28gb25seSB0aGUgZ2VuZXJpYw0KPiBkc2EtcG9ydC55YW1s
IGNoZWNrcyBhcHBseSBhbmQgaXQgcGFzc2VzIHZhbGlkYXRpb24uIFRoaXMgaGFyZHdhcmUgb25s
eQ0KPiBoYXMgcG9ydHMgMC00ICg0IHBvcnRzIHBsdXMgMSBDUFUgcG9ydCkuDQoNCj4gV291bGQg
dGhlIHNhbWUgY2hhbmdlIHVzZWQgaGVyZSBmb3IgcWNhOGsueWFtbCB3b3JrIGZvciB0aGF0IGZp
bGUgdG9vLA0KPiBpLmUuICJeKGV0aGVybmV0LSk/cG9ydEAiIHBsdXMgcmVnOiBtYXhpbXVtOiA0
Pw0KDQo+IG54cCxuZXRjLXN3aXRjaC55YW1sIGhhcyBhIHdlYWtlciBmb3JtIG9mIHRoZSBzYW1l
IGdhcDoNCg0KPiAgICBldGhlcm5ldC1wb3J0czoNCj4gICAgICB0eXBlOiBvYmplY3QNCj4gICAg
ICBwYXR0ZXJuUHJvcGVydGllczoNCj4gICAgICAgICJeZXRoZXJuZXQtcG9ydEBbMC05YS1mXSQi
Og0KPiAgICAgICAgICB0eXBlOiBvYmplY3QNCj4gICAgICAgICAgJHJlZjogZHNhLXBvcnQueWFt
bCMNCg0KPiBBIG5vZGUgbmFtZWQgcG9ydEAxIChubyBldGhlcm5ldC0gcHJlZml4KSBvciBldGhl
cm5ldC1wb3J0QDEwIGRvZXMgbm90DQo+IG1hdGNoIHRoaXMgcGF0dGVybi4gSW5zdGVhZCBpdCBt
YXRjaGVzIHRoZQ0KPiAnXihldGhlcm5ldC0pP3BvcnRAWzAtOWEtZl0rJCcgcGF0dGVybiBpbiBl
dGhlcm5ldC1zd2l0Y2gueWFtbCwgd2hpY2ggaXMNCj4gcmVhY2hlZCB0aHJvdWdoICRyZWY6IGRz
YS55YW1sIyBhbmQgb25seSBhcHBsaWVzIHR5cGU6IG9iamVjdC4NCg0KPiBTdWNoIGEgbm9kZSBz
a2lwcyB0aGUgTkVUQyBwb3J0IHNjaGVtYSwgaW5jbHVkaW5nIGRzYS1wb3J0LnlhbWwgYW5kIGl0
cw0KPiB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlLCBhbmQgcGFzc2VzIHdpdGhvdXQgYSB3
YXJuaW5nLg0KDQo+IFNob3VsZCB0aGlzIHBhdGNoIGNvdmVyIG54cCxuZXRjLXN3aXRjaC55YW1s
IGFzIHdlbGw/DQoNCkNvdWxkIHlvdSBhbnN3ZXIgdGhpcyBzYXNoaWtvIHF1ZXN0aW9uPw0K
