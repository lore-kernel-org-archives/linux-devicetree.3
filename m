Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573907;
	b=3mgV+YPLz8URHUv+c1Ciw0E/uH/8K6eOKj3JqeoE0sfZH0aIIaMuGWWaUuItIWtepPHl
	 L2evdSzqnyoNaeKkmCrAjOAb4gRcJmKLtusDLw97PFAOSXhWpcNPoifqnKTn/pohuB2/T
	 tfvSs4Y0U1+1M315WjQ9lNh3Jugy7HW7ri4j94bTHY2OJi0sQXD1S56T+U7pmEJOkp5MS
	 LesgANQhyp3ra/l/s6DGfY1SKybj3K4uBkzUI5RAat2zSIBhKeclgdDwdMnjH6XMWHkuk
	 yExZ2+UoJLmt7zcfkOlecr5mHvacCauKgPml2OLH/DH+qz1N8tbjo3TR8azpIOlOR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vOnUNYdUYiGmtuTkVdJaTiXK1rKial4b2jy7k5djJmc=;
	b=B0UrtSBh/gsiJRecIfbo5Vkzi0SHZ+Wu/q7FxJUX9WMbIrufWtjnDxdCWNKUoRsrYvyD
	 n4y72Wc533tLa1/YRyyxl9ONJruNj3PwltYNBnRdysZcWnvYOEm/Kx4U6FdobQ9luAHiA
	 3r7X3dfsyoLmDkKzU46X5IDEQObVudGNjFXWikRH89YvnG8Lk7zoDLpGDqEmnFt7MyXy9
	 ULLe7osSH8XjO7SylQRi/0/N89h5dWhkQBiQWgXZYqB1GBLhgRVWAC3ZCxDp+G9CKGaGk
	 vp8KkANTycqATAeGYsE5KFkuSZi9zo8NPj3N6LSvnL1cZL0KeqjdYQ8yUEUesNZgk3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhCy+Mos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6469C606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhCy+Mos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155791F000DA;
	Tue, 29 Dec 2026 19:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573907;
	bh=vOnUNYdUYiGmtuTkVdJaTiXK1rKial4b2jy7k5djJmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RhCy+Mos7DrY1g/Y4akN161/tG8wwoBvD8/uN513/d3cHi5mN5DqtdRcDZia3lHdX
	 Lx1NAfjdHgHFesc4FugYcbAuPb4Y8jTThZmW2UDkqYZkxkQv2csGklG+HqfBJf6UEk
	 VojEouZJNpVc3HO4NjkLbwhKuCUOdPcpztsiBakHggCme7Cq63fafKH/Xz/qbyWzl5
	 8WzKUhdyCoXeKrBWYjyRVneolurzlRDx7NkG6XB8Eas7gx2MfcU3AA2MmX7pc4PTgs
	 x0Zevl88uAubExkwUui/UMMr4Te7RivWBFrC3evOyE0OW+iFgOUpv5LG3qmGdVq4K+
	 r3JBtngLCh+0Q==
Message-ID: <sashiko-outbox-292030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] dt-bindings: iio: adc: Add ADA4355
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <e40e8736bfedd58e07e24078a2e93ebf3c760bca.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
 <e40e8736bfedd58e07e24078a2e93ebf3c760bca.1798572990.git.marcelo.schmitt@analog.com>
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
Date: Tue, 29 Dec 2026 19:51:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: iio: adc: missing maxItems: 1 on adi,fsel-gpios
- [Low] dt-bindings: iio: adc: non-canonical and inconsistent property
  ordering
--

commit 62db3188ab9fc58c1d6cc4f24fae8294d4891ebf
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

dt-bindings: iio: adc: Add ADA4355

This commit adds the devicetree binding schema for the Analog Devices ADA43=
55
and ADA4356 transimpedance receivers, along with a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml b=
/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
> new file mode 100644
> index 0000000000000..fc6ebc1bfe158
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
> @@ -0,0 +1,106 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - adi,ada4355
> +      - adi,ada4356
> +
> +  reg:
> +    maxItems: 1
> +
> +  spi-max-frequency:
> +    maximum: 50000000
> +
> +  spi-3wire: true
> +
> +  spi-cpha: true
> +
> +  vcc-supply:
> +    description: 3.3V power supply.
> +
> +  vea-supply:
> +    description: 1.8V analog power supply to ADC.
> +
> +  ved-supply:
> +    description: 1.8V digital power supply to ADC.
> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Should clocks be placed right after reg here to follow the canonical
devicetree property order (compatible, reg, clocks, ...)?

The relative order of the spi-* properties and vcc-supply also differs
across properties, required, and examples, whereas writing-schema.rst
expects properties and required to use the same order.

[ ... ]

> +  adi,fsel-gpios:
> +    description:
> +      GPIO connected to FSEL for internal low pass filter bandwidth sele=
ction.

[Severity: Low]
Should adi,fsel-gpios specify maxItems: 1?  Without it, the phandle-array
length is unconstrained, allowing device tree nodes with multiple entries
for this single pin to pass schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798572990.gi=
t.marcelo.schmitt@analog.com?part=3D4
