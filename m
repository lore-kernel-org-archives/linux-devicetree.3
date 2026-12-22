Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963061;
	b=nNFEffTGuDFfffpkYzf7dMPofoZRBD28hDnIPlK1BseVhJlNRdMW8L+CK+bg6tz65i5K
	 pU6YZbDTtAIqLbPdWkJgbqhgUPLndeG4x98+rGj3t2QO3txfFSupkERjssfJjYyrTMfpA
	 wQeIt/EHrmB62ukplX6W5nEcR1w9mFzhiuoufMNl7PnPdMhhOYrw4LiiEh0Mp7L9vF1PM
	 bB5zMZbbJWa3DKgvR8isvm+X0WIAfkcTgo7Z/WU1Qqo9WPT4mBT/zSrr6JjD7eL+X2Y08
	 A6z7YrKJLF5Tj+cuMemNZlyV7+qdYlDLrVvUn6wvU0zLK17asHiaLI4NFehhBYIegYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uigfpfuWLNqNoiHD/jvSA1hS6L4hQ38lEAt7dQ3P0lI=;
	b=Q32q02rA2xP6ZTlyfiH6/+iUNm9dYjehVVaYSOZaaNCNYMjf9BWZoVYgQnziCVBxhFzH
	 ePTkxDppZSaUMrZmk6/aWbkmcB+YeM+2icE9FEgCnXGjlWV8M3Yhao+MnHvymKA52oXuG
	 2N60TkfYxeul8uixOeKAN9e7tYOsDAjO+mOm1mWcwspUAv/xRQChWwPJreNnRmMT7TN9r
	 7TOw22qCOcFJXhm/yf/0QACqMkAGF/pq1KlWz5TqUHIrp78W1iVKPisCByeI2lyg7qV0h
	 p8dEykrTlHt7WUKMfG1dn70JNhH+q8yFjHxk4M1HPgiANN7eN0e6lLGcq48NoRWLmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWwLMfat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF75F606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWwLMfat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D201F000D9;
	Tue, 22 Dec 2026 18:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963060;
	bh=uigfpfuWLNqNoiHD/jvSA1hS6L4hQ38lEAt7dQ3P0lI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWwLMfatnpwH5TpUKYMVekIY8tUPcuj3X+KUKxLOz3WMIDMay6BR7YhI1Cjaim2m0
	 clwkRO2zzyfkUSyFq9jvYXFKje1Q3bEUF99HsADzODemCdt6B9K4+q6epKQi+6ICn4
	 zv4BwVOEd/X4fWHGzhMLcHWpksH0MhkY3/HPhelYDNhzLmljMw+w7nSd9a2N9XUgwb
	 frrCDXhA1yTOEfth1woT3CoVYX94Y2OfWW8sOvdSrkA77SnVZeVQo80VvZ0lLsXrBD
	 AXEkORzkNos2MOd+kkCNqQ/9RXqVUhH6eWo9vrqvmNKsyp4t9PtuN1F3ttBCJLIsap
	 TgvB1xyW57mkA==
Message-ID: <sashiko-outbox-284781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] dt-bindings: iio: adc: Add ADA4355
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marcelo Schmitt" <marcelo.schmitt@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
 <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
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
Date: Tue, 22 Dec 2026 18:10:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] iio: adc: ada4355_setup() requests adi,lfp instead of
  adi,fsel-gpios
- [Low] dt-bindings: iio: adc: missing maxItems: 1 on adi,fsel-gpios
- [Low] dt-bindings: iio: adc: inconsistent non-canonical property
  ordering
--

commit d804736911f394b094e1da7866f1dc6d10dde902
Author: Marcelo Schmitt <marcelo.schmitt@analog.com>

dt-bindings: iio: adc: Add ADA4355

This commit adds the Device Tree binding schema for the Analog Devices
ADA4355 and ADA4356 transimpedance current-to-bits receivers and adds a
corresponding entry to MAINTAINERS.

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
Should clocks be listed right after reg here to follow the canonical
Device Tree binding property order, and should properties, required, and
examples use a consistent order?

Both required and examples already place clocks after reg, while all three
sections disagree on the relative order of vcc-supply and the spi-*
properties.

[ ... ]

> +  adi,fsel-gpios:
> +    description:
> +      GPIO connected to FSEL for internal low pass filter bandwidth sele=
ction.

[Severity: Low]
Is maxItems: 1 missing from adi,fsel-gpios?

Without maxItems: 1, the phandle-array length for this single-pin GPIO
property is unconstrained (unlike adi,vld-en-gpios above it), which allows
multiple GPIOs to be specified and can fail dt_binding_check.

[Severity: High]
Does the driver still look up the old adi,lfp-gpios name instead of
adi,fsel-gpios?

In commit "iio: adc: Add support for ADA4355 and similar ADCs",
ada4355_setup() in drivers/iio/adc/ada4355.c still calls
devm_gpiod_get(dev, "adi,lfp", GPIOD_OUT_LOW).  Because that lookup is
mandatory, ada4355_probe() will fail with -ENOENT on any Device Tree node
conforming to this binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797961545.gi=
t.marcelo.schmitt@analog.com?part=3D4
