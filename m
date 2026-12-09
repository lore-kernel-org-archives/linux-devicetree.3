Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797771;
	b=t46hZpxFpEqdeU772rjhnPeb7R39wlDt7qcJXKrdwzk4oNvQVnZeKsQFtuGmaoLDsYcw
	 02B8e7Jco9SJI6jwKnwGQLUuts8/QuES9VjnnV+C4HcAp7vg+5NxM6Xza199lMRV2w+SD
	 7GuA0AdCAOsaqDwYC60ZRD+8gqeInYPEYNwmv2asHZ2DxDKosNe4WUYkGjUMNqEHg65Pb
	 i9IKqhSgOLQeRpgjroUChWp+ycZQyZ9Rn+4f65pKKGl/2Z3fZIJBk22fG9V7EjnvEXEYj
	 p5j0anudqMWK4QZZxYdKjh5afCGOK69vedt/7dkvSy6Z0FR0oSz7mueqRI+OOE32edQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797771;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jlELMz5YArjW1Bgz2E7xsr0dbmHQRpbLpe17rX6Dw44=;
	b=WYF+Fstf9CtxUn7BHqGO8HYbBZHn4UokwpN2MKUf98Y5oNSGNNmO0TlsSwFScfsvi1b+
	 avZMJAreoQBRWDrAbhSMuPEipoP6KtVktoUA00sOuFIlNmdYcDBZvJbg1WVHxIya2tm+N
	 AQPIVm6t4xkPwQQnYmbQi5vo/7pGoAhbSBLc7VA5Vb1eZK5kyDt0aodTiZZEw22lcpFdf
	 gND/HObCw9BD0Dg9wN1tIeMZJA+YPjHy4lZ+2MUluArKHsbjWlTUUNbB6rAdzovB+AAZj
	 l2TzSeWxkDlghbwpY/s3l4w6Vt25ZkiIjjjn15Wfx2RfQT4vHXPRM1d2+XzFIhQvXwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrjnqqGk;
	arc=none smtp.remote-ip=95.215.58.20
Received: from mta1.migadu.com (out-20.mta1.migadu.com [95.215.58.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110F3606A320
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 06:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrjnqqGk
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rh6Bj/+7XXMYgghyC+3bbF52f47/ZYNLrs46K0CNaLU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796797769; v=1; x=1797402569;
 b=XrjnqqGkJ/mP+TEqrLdmwM2SUiJXZzH6FLPXYys4zKr4kvLtUGN1mXCbQIICFzBrmmxs1xXj
 UclXDDbDkCzVYbMtMoPFDtWHAirnpyU5VlpkdZtBp8fD70186PEkHl2v0kN9QOTRU244PdvoS7o
 ax34NlIOqbpz4tSOItpzm6YM=
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2996b0020b96a200;
	Wed, 09 Dec 2026 06:29:28 +0000
X-Mizu-Trace-ID: 2996b0020b96a200
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:29:24 +0200
From: Matti Vaittinen <matti.vaittinen@linux.dev>
To: Matti Vaittinen <mazziesaccount@gmail.com>,
	Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Angelo Dureghello <adureghello@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/5] dt-bindings: iio: bd79703: Fix VFS explanation
Message-ID: <81a2be187ea2d3023b962620abd2dfe0827c75d5.1796797097.git.mazziesaccount@gmail.com>
Reply-To: Matti Vaittinen <mazziesaccount@gmail.com>
References: <cover.1796797097.git.mazziesaccount@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sHVEeB1//yL145T3"
Content-Disposition: inline
In-Reply-To: <cover.1796797097.git.mazziesaccount@gmail.com>

--sHVEeB1//yL145T3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

=46rom: Matti Vaittinen <mazziesaccount@gmail.com>

The BD79702 and BD79703 have a VFS-pin, which is used as a full-scale
voltage for part of the outputs. The binding document claims that this
voltage is used as full-scale voltage for all of the outputs.

Fix the binding document by listing the exact outputs and what is used
for full-scale voltage.

Fixes: f6ed0ca1d9c3 ("dt-bindings: Add ROHM BD79703")
Signed-off-by: Matti Vaittinen <mazziesaccount@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>

---
Revision history:
 v1 =3D> :
 - No changes
---
 .../devicetree/bindings/iio/dac/rohm,bd79703.yaml         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/=
Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
index c00fa50e42e8..1ec44e62f50b 100644
--- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
+++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
@@ -34,13 +34,15 @@ properties:
=20
   vfs-supply:
     description:
-      The regulator to use as a full scale voltage. The voltage should be
-      between 2.7V .. VCC. Not present on BD79700 and BD79701.
+      The regulator to use as a full scale voltage for outputs AO1 and AO2
+      on BD79702, and for AO1, AO2, and AO3 on the BD79703. The voltage
+      should be between 2.7V .. VCC. Not present on BD79700 and BD79701.
=20
   vcc-supply:
     description:
       The regulator supplying the operating voltage. Should be between
-      2.7V ... 5.5V. Is used also as a Vfs on BD79700 and BD79701.
+      2.7V ... 5.5V. Is used also as a Vfs for all outputs on BD79700 and
+      BD79701, for AO3 and AO4 on BD79702, and AO4, AO5, and AO6 on BD7970=
3.
=20
 required:
   - compatible
--=20
2.56.1


--sHVEeB1//yL145T3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCgAdFiEEIx+f8wZb28fLKEhTeFA3/03aocUFAmsY9UQACgkQeFA3/03a
ocXKzAf/SXlVFO+kFwshGnUtNuwfhGceNhwZWr8c8KX3aAvhrA3aQWBhBzsH5BAw
rn0l+BkM7R6NXonYOq2bRvR441SEDxejW19WN6mto96yERJEsbaTs9rC40e91T28
ocVFye1/+8H7Ic56DL6qNDdagpbR8JGYWU6Qgnf1B9QE+Xan58X0r7eI+Gvo1VaY
1N+8cQ5qndAkuuE84LfhTcYgwhCkrha6xZf0eZcP7yMeTQFRI1Bif0U+f8pNlY4j
eLnnCw6vqIMRilgl4ZTRdf5DruMjakvZgIiO0EVtpO0QvfAClErZVIf2Y1G3jhnG
UcvuoEFXgqhs1qV+szJNvVaZUJNz4g==
=nnEL
-----END PGP SIGNATURE-----

--sHVEeB1//yL145T3--
