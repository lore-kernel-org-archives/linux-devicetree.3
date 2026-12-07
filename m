Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665410;
	b=O9krvSep9Y+2v1bLG6odrJlJnDCPaYRKG81eK/YK74arBJGoma3Hg6VIAr+FEqmVT8ih
	 nH4kllCH3MtTuR/6UnThFROOlHJegXY8RYjvB30aSR96kHSP9duolqkGBN5itiEv/kee+
	 8AUeszZPNpIca7crkGi8lpXbMJ94RbcCEyoXCsT9Cg9yMIxwV9i4xkmofLL0MoCKGuqxM
	 cufKQ+TcDzJ50qRJXsNsyZmFB44n6HMW5YenOfNGdBLZA1MAHOH+p2hcOuPLf1q+UmDnO
	 QYTIWYhHqhGyWzR16JrZAvcYLGoVX73hVh07+gl3w88ajjCrpKKxlt0WHVuK4HHNI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665410;
	h=DMARC-Filter:DKIM-Signature:X-secureTransport-forwarded:From:
	 Complaints-To:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=;
	b=35klIPZRuEf46wxCCy3K4+5gr/O1W79h8xx9TVxSJ8+PFWrJXGJRLJsg7p+smDCLh4z2
	 XGfNPKycGil5Gh0mZZtzcRWB/tTRFn5/i80uTEz3IAvq3VyX1QsjsbpvCA7ckJMf8ngs1
	 /EkGvDdJJq4QJKLAvyDhzyr1POCUdEmECpUXT/dTxKnPFKHAt+MZtu9zZc+uQrSNXMGe7
	 wn+qiP0l/3ZbiTsPGGAnHIMEQeMclF3hRPx3+w+m8SfjkGUSrGRj5KEKgHZA8LRBG8o5O
	 0PqW0kWRx7RlQpH06DUgxEt7gptEsg62PzePbdP+V519GyO5RWFOpAn6wtXH/Nqkpew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dh-electronics.com;
	spf=pass smtp.mailfrom=dh-electronics.com;
	dkim=pass header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=UXdKROVP;
	arc=none smtp.remote-ip=116.203.31.6
Received: from mx3.securetransport.de (mx3.securetransport.de [116.203.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EA2606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=UXdKROVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dh-electronics.com;
	s=dhelectronicscom; t=1796665356;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=UXdKROVPEGTLUy2tw0lGKb8OBSHfWo/Zvk/KYnuyEtCvuf/tnpxAsc5ARGJD/yx6R
	 03sOZcbfJKFk/NtirH04IN2hl40G3ZPwciST4CcleLzmUYrcTTkVqVFszQJ18nhYQ4
	 1Ji9T6si6VepJgFNqxNiyfQSzOWgRDY+U/OH2UeHEvxNvm05Q8SOqlSqCX5ag16qg7
	 QNprCNI4mlsfPycunM54nplEKJ2stj9mxL2UYHT0JDmUVSkLwgOQFptqS9HKoX//3k
	 6fA7mbfFrBJ7QMRkdm+/HyARVpi17pgTjfncmURtGtauiSaK6IPWzf4ggG0yuzrAmw
	 tVwJIJgWKN2Iw==
X-secureTransport-forwarded: yes
From: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Complaints-To: abuse@cubewerk.de
To: Marek Vasut <marex@nabladev.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
CC: Pascal Zimmermann <pzimmermann@dh-electronics.com>, Conor Dooley
	<conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>, Frank Li
	<Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring
	<robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, kernel
	<kernel@dh-electronics.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>
Subject: RE: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
Thread-Topic: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin
 configuration
Thread-Index: AQHdfNxvka56chsGIUmKS9A5oSlWCbc+vxUAgAFGNICAAAaZYP//+gAAgBHkgnA=
Date: Mon, 7 Dec 2026 17:42:34 +0000
Message-ID: <81a68047accd4ef58e0912922551befc@dh-electronics.com>
References: <20261125125621.6734-1-cniedermaier@dh-electronics.com>
 <a57373f2-dfb2-4344-8e2c-6621a623d170@nabladev.com>
 <4ef4ff8128b049d59a0ab23bea906468@dh-electronics.com>
 <5e607c068ea54d5a859e1de82c1574b7@dh-electronics.com>
 <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
In-Reply-To: <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

RnJvbTogTWFyZWsgVmFzdXQgPG1hcmV4QG5hYmxhZGV2LmNvbT4NClNlbnQ6IFRodXJzZGF5LCBO
b3ZlbWJlciAyNiwgMjAyNiAxMDoyNiBBTQ0KPiBPbiAxMS8yNi8yNiA5OjUxIEFNLCBDaHJpc3Rv
cGggTmllZGVybWFpZXIgd3JvdGU6DQo+PiBGcm9tOiBDaHJpc3RvcGggTmllZGVybWFpZXIgPGNu
aWVkZXJtYWllckBkaC1lbGVjdHJvbmljcy5jb20+DQo+PiBTZW50OiBUaHVyc2RheSwgTm92ZW1i
ZXIgMjYsIDIwMjYgOToyNSBBTQ0KPj4+PiBPbiAxMS8yNS8yNiAxOjU2IFBNLCBDaHJpc3RvcGgg
TmllZGVybWFpZXIgd3JvdGU6DQo+Pj4+PiBGcm9tOiBQYXNjYWwgWmltbWVybWFubiA8cHppbW1l
cm1hbm5AZGgtZWxlY3Ryb25pY3MuY29tPg0KPj4+Pj4NCj4+Pj4+IFRlc3RzIGhhdmUgc2hvd24g
dGhhdCwgd2l0aCB0aGUgY3VycmVudCBwaW4gY29uZmlndXJhdGlvbiBvZiB0aGUNCj4+Pj4+IGVN
TUMgKHVzZGhjMiBpbnRlcmZhY2UpIHJlYWQgZXJyb3JzIGNhbiBvY2N1ciB3aXRoIGEgY2VydGFp
bg0KPj4+Pj4gdHlwZSBvZiBlTU1DIGNoaXBzLg0KPj4+Pg0KPj4+PiBXaGljaCBjaGlwcyBhcmUg
dGhvc2UgPw0KPj4+DQo+Pj4gVGhlIHByb2JsZW1zIG9jY3VycmVkIHdpdGggY2hpcHMgZnJvbSBN
YWNyb25peC4NCj4+DQo+PiBUbyBiZSBtb3JlIHNwZWNpZmljLCB0aGUgbW9kZWwgdGhhdCdzIGNh
dXNpbmcgcHJvYmxlbXMgaXMgY2FsbGVkDQo+PiB0aGUgTWFjcm9uaXggTVg1MkxNMDRBMTFYVlcu
DQo+IFRoaXMgd291bGQgYmUgZ29vZCB0byBoYXZlIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0K
V2lsbCBhZGQgdGhlIHR5cGUgaW4gdmVyc2lvbiAzLg0KDQpSZWdhcmRzDQpDaHJpc3RvcGgNCg==
