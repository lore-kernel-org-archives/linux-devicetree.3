Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218510;
	b=kkk38pnvP9x+FOaIfHSehc8Sn0eV2i9wnF11Ugkkv/UNDBcH5ytThjw0j/dvokZhpXDQ
	 X15m9mY0XLajEAYjaZJl8HHaJOwa0F4gY/ZnY78NOf0md3bhGtwo/1mqH6axjXf7rmt4S
	 ZKulSyTo7WdIvaLyw9OJzHqxT1MyYIFMC2XOKqwaTQokg2IjlGVjF+lANxnrcW1zPD+Q3
	 RKi7lHRxADOnewnI9P5fmMgamT62xRejYhpk52B6V4wF+EnH3DFp8lsTZBoJ2tCJ4uDSs
	 fyK2bZpfPgvXcNEBprW7I20S/yCq4sltDs7+AJDBYnhqKjNXM836lb6T0ltHoWyaVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8oYdxDgSTvApcFBLoUeqgU8h3Lgon2CD8UwH1QAuppA=;
	b=4eBTaUA74t2tVRX04We5C46STzfxSXJ4+2eLT9vx8dAwgDVt2TwJY/snukGewUANNap3
	 nslGoXy7d73+xniD/UVFmz1voB5YoZzmQIwHM4b7kn+rqLVQnQ9idD0NZPqS4uZqJS6iq
	 eZXxL9xRFz/4gBSSNcjHnihpFO/QUdwVeUcTBO0b88LAhUmcVoZHePqniAUY+25+Ql4pT
	 qNMZQj0SNyh6UmaOpIz78jtI3McCE0r4nAY2YZmP6AJWyPppwvvSgAUdpB21hGvvvY4Qg
	 bhNBhtVeQOtOCdgZLJ8JmSdGNXHVRFHKW59oRn7gbzS6KekqyyEBSPko92S3JS7+BjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BbDw/jDb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA7F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbDw/jDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59601F00936;
	Mon, 14 Dec 2026 03:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218509;
	bh=8oYdxDgSTvApcFBLoUeqgU8h3Lgon2CD8UwH1QAuppA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbDw/jDbjIS5Mg71Sm1l/saYyuwxNaaundjrQz7o79OesXcfaraShzGXrEw58UbDD
	 qPHZUpPfw/dm/GLW60ky7DuGnxDh6LNVVre9Vvf/U5Mlulvxzmw1OQPaUzOrZJPhQ+
	 44faivaSZsv1/aBBchtOl6FQ6XfvkRdzG9tMBM6NKzZ9r3NqkZOFgDuMxAO5V9bN11
	 V45z66MSjSArusX202FqkmsSA0WaO9qXX2VetFcccQgBCmjq1HSQYwXGc096lg3s/E
	 HYVXcdLh/eZwTWFLTGztI79pLWABVSaHdc8leSrDuygSDcx1nou/pPGrB8nKmpCRBD
	 mjxQ6OcgG/1Rg==
Message-ID: <sashiko-outbox-267730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: accel: add the Bosch BMA530 and
 BMA580
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-b4-bma530-v1-1-4fc743693cef@gmail.com>
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-1-4fc743693cef@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:21:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: bosch,bma530 missing SPI/I3C peripheral
  property support
--

commit 10409c396f9ed4e6a3d3f753790ffd74da4be76a
Author: Haipeng Lin <jimmie.lin@gmail.com>

dt-bindings: iio: accel: add the Bosch BMA530 and BMA580

This commit adds a Device Tree binding schema for the Bosch BMA530 and
BMA580 triaxial accelerometers.

> diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yam=
l b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> new file mode 100644
> index 0000000000000..67eadc98e7426
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> @@ -0,0 +1,65 @@

[ ... ]

> +description: |
> +  BMA5 family of 16-bit triaxial accelerometers with I2C, I3C, and SPI
> +  interfaces.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Will additionalProperties: false reject standard SPI and I3C device
properties when this binding advertises I2C, I3C, and SPI interfaces?

A DTS node attaching a BMA530 or BMA580 over SPI with spi-max-frequency,
or over I3C with assigned-address or mipi-i3c-static-method, will fail
dtbs_check because those properties are not allowed here.

Referencing /schemas/spi/spi-peripheral-props.yaml# under allOf with
unevaluatedProperties: false (as bosch,bma255.yaml does) and permitting
the I3C child properties would let SPI and I3C nodes validate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b4-bma530-=
v1-0-4fc743693cef@gmail.com?part=3D1
