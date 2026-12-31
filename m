Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687368;
	b=s/X9ncZ0cBium95fXkJU9Cla6TJwqxwPkI7lN5zPRYhm2GtFTufSlXZ0fCHIJCoWTrPX
	 uvV3Oy5Qlx1N0y+zo0COY56VGnI6BAUG1RYX8tUmqgr4UrUqi3DDUoW2R3HPFpsXpVWW3
	 KOvWCUVZIlyWG4GuB1lv4gij8Ao3VuQt8Jve7oNuqRYp6s29UT/jyhBG7bGQ7xCXUlhyh
	 dPzrSIVegNvrgdQi4nrGdLYTkTz152Bkhv+b5ARmMH83LSUrxsQVIJvgSV8VnMqFc+Ypi
	 R1mscisFXBNQg+wdWjKwxjaY307tgBPoLd12m7vfNkUYMHxtRKXe7KpWroO/iqFlDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u/5NUDUwgcdH6W2LGlUWN5b4SaSG40TzRYrBE1J71Ow=;
	b=WdFOl+humtJqDniVlHT4vKNXER03vltwJ6tAFBcd8a9kcJJA1n+vDbNIIFwWCnvAKaoW
	 D250cQoOqNqQhP2A+sCAhdb/6LZl96WJlilskr4aZxWg3uXg9RBowl/RdRnSOfeLxnuja
	 8ev/jkd0JzjtZhqJy2DZc5ocCzWJa6OHgG8Siz7k/Pn4VsRm6cN6tdNzdRpe8X5/6+RXx
	 5CnRUGjay8/T1jFMDRCHfFUExYtGhJHLXcvTGy/sqhqwXG0bNZOGX8drucc6fATdVhWGH
	 b0dwlEhMNK/ys15PjQ/KZqolWYWzu8UNtMqbu79iAY+jaEQqyP9ubyii06j4KA8zOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbWrtaCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7816D606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbWrtaCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D688D1F000DA;
	Thu, 31 Dec 2026 03:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687368;
	bh=u/5NUDUwgcdH6W2LGlUWN5b4SaSG40TzRYrBE1J71Ow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GbWrtaCnOJ/uh4kZTgNAJG7EhHT33TQ3vYNEl8syhc8ZUOsm+tBZ0rauz75IjxcUq
	 3A6lY1rEgssG6mtl+lOoaw8VgT/nqavSyJga8xq/C6E45tKs2aFSp3j/QR749j5rxh
	 /iEevCULZN+f6ObQxxD3YKrrz7Wy71QLP/03rGCJCs/MBGfc+/E0YtfxAm1r4lBPqW
	 MRqJPvw7nwomHt/RRHc2kWFOLBjwYHS10UabpDwajX5jW2KRYZ+xP++rvdbhR8SCA9
	 DQkZjWtvslvsO4+2PAG6vaLzh6MosFl17J+7X58D2BiU11lWjPYAhTdrJwsQWE8HdT
	 4NeVOpSNJzH7A==
Message-ID: <sashiko-outbox-293528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] dt-bindings: iio: adc: ti,twl6030-gpadc:
 Describe input 4 voltage
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231031457.56-2-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
 <20261231031457.56-2-carsonwhite060@gmail.com>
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
Date: Thu, 31 Dec 2026 03:22:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: iio: ti,twl6030-gpadc: encodes Linux array index
  15 in DT ABI
--

commit d02915d8a1dfbdb56e9b266d9e7dbb4414cf266a
Author: Carson White <carsonwhite060@gmail.com>

dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage

This commit adds a description to the #io-channel-cells property in the
TI TWL6030/TWL6032 GPADC binding, defining selector 4 as the raw
temperature reading and selector 15 as the calibrated voltage reading for
TWL6032 input 4.

> diff --git a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.y=
aml b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
> index e779a8986e0b8..4f9aa8293f2a4 100644
> --- a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
> @@ -25,6 +25,11 @@ properties:
> =20
>    "#io-channel-cells":
>      const: 1
> +    description: |
> +      The cell selects a logical ADC channel. On the TWL6032, selector 4
> +      provides the raw temperature reading for input 4 and selector 15
> +      provides the calibrated voltage for the same input when used as a
> +      general-purpose analog input.

[Severity: Medium]
Does defining selector 15 for TWL6032 input 4 voltage leak Linux driver
internals into the DT ABI and collide with hardware channel 15?

The TWL6032 has a 19-input multiplexer (0..18) where channel 15 is already
an internal test network input.  Selector 15 only comes from
twl6032_gpadc_iio_channels[] compacting 15 inputs into indices 0..14 while
__fwnode_iio_simple_xlate() indexes indio_dev->channels[] directly.

Freezing that compacted array layout into the binding blocks exposing the
omitted hardware channels and leaves the other non-1:1 logical mappings
undocumented (for example, index 14 currently selects hardware input 18).

The only in-tree consumer of TWL6032 input 4 (gp2a_shunt in
omap4-samsung-espresso-common.dtsi) already uses <&gpadc 4>.  Keeping the
specifier tied to physical input 4 and handling voltage calibration in the
driver or via channel subnodes would avoid encoding array indices in DT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031457.56-1=
-carsonwhite060@gmail.com?part=3D1
