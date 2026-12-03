Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307182;
	b=eC9xmjBSqkcGQLhjMuNn95QLcBVaJwhNi9SrJ3S3G3IjmZbMNPBRKZNv9VIXDhwQKTYq
	 3ViITw3JFic66kSXnXVBWGHg1NzYaA2Jel5QGN85sFgweSNwQmUAg1u3uvcVxmixDih2n
	 JPI+CabMhj5BdD2Y+NvHC1tdEHuvvIE52C0VUpMTOHzSrIJ+sTUDl8cvAr/uEHPdnwSFG
	 lJfcyrxTdRx6UR+iBTHgtNs92qgoEnE2tUcSyn9QbQn5G7t5+k/AGLgP7VePD7nc4IRo8
	 IiL+YmpzScNWzUyvlTmCLj/wLZTne8ixhsjUl06YscMXryt/BTPm1KZtikH1mYwdQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307182;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:X-Amp-Original-Verdict:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wrk/FyvIkJOFUFon8EUNubCxjJ8Aqo2OZerHhO4/P2M=;
	b=N9F/52CDhqnhSUGHK7giRilakVQiqQOlA+kmxNFtyHLzFrxQP+9xI/hVVZLoN7Wp0cc8
	 uRUkcxmx7uP6oqK811H/L0MIrhEk6pSNYzcyjzZDggkM6sr0WVNCUkP8Ldz2Ekw3PeZcU
	 Y9LCAObN4p6B8mGhvIdWyrij40fQmMBeYVYZT8c4NqWw7cYUXAsRuXiAF1FGoqS7mnrwZ
	 BF9rN5hnX1TSEpC79MqgpHL8NmYPrCtOSj97CTRPaLP+osBpklQWhf7SPGtWkJSBtYbrE
	 kN36J1InMKlqZiYGekNwO+xy41sIwgnmBHNVWWlYli0wf83jD5ZafxS9h46TJ+vpAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MNflHWNd;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985F4606A330;
	Thu,  3 Dec 2026 14:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MNflHWNd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796307181; x=1827843181;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tM+5FwCGf5vx3tuYBpP9swDuQhzEHbCepCGdNwTo18Q=;
  b=MNflHWNdBfxOe0ktVkfnvKOynwYzYy3yiglgfJE4ykrfsBRu929zmMZP
   v3N2LaQP6GS6hPSJefQl3iMFluFhGTvZshhJtMGT5K+8dGvc3n8P56E9k
   PnrIXgaJY0FgbsBkz0pusYl1UqxTHEiORwdkv7enl2j+KppPCYsKmYHUh
   q4UIIDA3eJjfvSa/53A6N/yjxL9jfbSRFOc2vdfDECFpm7T/O5y3ocMVn
   muLHDnPU3QE6BefTY2eHRKs0L/g1IWYhQmLcrg39OCKP3QwF7PVFX/qqT
   jamgN8ZUK1zJ1JOoBp88Ipj83jfcf/iBJx7jaDjX6AfUpnzYQ7UjUM/Qw
   Q==;
X-CSE-ConnectionGUID: lJFUSAkIR1yI7c6jDrXU3Q==
X-CSE-MsgGUID: B4pkms6XSoukMmT2/piLmA==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="asc'?scan'208";a="234430376"
X-Amp-Result: UNKNOWN
X-Amp-Original-Verdict: FILE UNKNOWN
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:13:00 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 07:13:00 -0700
Received: from wendy (10.10.85.11) by chn-vm-ex02.mchp-main.com (10.10.85.144)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 3 Dec 2026 07:12:58 -0700
Date: Thu, 3 Dec 2026 14:12:51 +0000
From: Conor Dooley <conor.dooley@microchip.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>, Jonathan
 Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, <linux-arm-msm@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC on
 Seca
Message-ID: <20261203-famished-tacking-2be5db6a412c@wendy>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
 <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
 <179630630797.127483.15554865989425074560.b4-reply@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="b0UDfI0CjIzRtAAW"
Content-Disposition: inline
In-Reply-To: <179630630797.127483.15554865989425074560.b4-reply@b4>

--b0UDfI0CjIzRtAAW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 02:58:27PM +0100, Krzysztof Kozlowski wrote:
> On 2026-11-30 16:25 +0100, Bartosz Golaszewski wrote:
> > The LLCC on Qualcomm Seca has eight banks and the broadcast OR and AND
> > regions, the register layout already described for X1E80100. Add the
> > compatible to that list.
> >=20
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.co=
m>
> > ---
> >  Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> >=20
>=20
> Please organize your patches per patchsets targetting the same
> subsystem. This is qcom-soc, so should not be sent separately from other
> qcom-soc patches.

As far as I can tell, it may as well be qcom-soc. Since the cache subdir
was made, I reached out about the qcom llcc stuff but was ignored.
I decided that I didn't care since the driver was in soc and going to
stay in soc because it didn't match the role of the drivers in the cache
subdir, and this stuff going with the user was more straightforward than
splitting it.

>=20
>=20
> > diff --git a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml b/D=
ocumentation/devicetree/bindings/cache/qcom,llcc.yaml
> > index 3efe68b08d58a112cac2a1e7a669208b2dc98a44..eca0741a02b938806580b77=
c9db83d1097dd0201 100644
> > --- a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
> > +++ b/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
> > @@ -40,6 +40,7 @@ properties:
> >            - qcom,sc8280xp-llcc
> >            - qcom,sdm670-llcc
> >            - qcom,sdm845-llcc
> > +          - qcom,seca-llcc
>=20
> Same confusion about naming, though.
>=20
> Best regards,
> Krzysztof
>=20
> --=20
> Krzysztof Kozlowski <krzk@kernel.org>

--b0UDfI0CjIzRtAAW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxF44wAKCRB4tDGHoIJi
0uXJAP9L8VtOv9SuAxXB/rwrw0E+FfBcTE84wGS95pL+LLQsqQEAjIg6ARNuaEML
vE4KYMCdvLP82EypwqQAUvZRrftw2gk=
=pNuq
-----END PGP SIGNATURE-----

--b0UDfI0CjIzRtAAW--
