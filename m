Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849024;
	b=KfSt3CxYI8CpQbQoUOzvuMlktMiPblDIfuE3mXYpeMOe2BsaMariPScxn3cNd3E4QAeN
	 veJgssJupb1jceEaEuVArwsSC4nwdwbo6k8MuqQKPICHYEHkj5niHOanssj8XGxZR8kOi
	 IiwmXEHSokinpB4/4OwTYy2Q1XBlJTncIj07qI/NcpRaJA43LSPvkqfsrEi3W5qE4tZ6M
	 rpY1wiJrIbmze4ozYUnw4sD0vF1jcOuatR1gdlQI/TUnURbnNZFYZzvBuBVCDrhbu2Qzf
	 zE3E4FCmJ2bAH0pep760/jVxA0JbR51+yAqgTddVCgg59B1b6FbgXdw4Mwo17Ca1Cjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4LqGEfoCWBIcoYIPD7OCdvQB9833/5FX7zTwzYsaF+0=;
	b=SZ2d4ykXvKLgtSL2sEo3SYM+uIanI6A4375UutcOkbygL8gSv0mJeOXGWHZxvndc9Cyx
	 +lq5PURzAXWRrRvgsua0PVXkGckOfGTbxg8LFw0TYRpq4IO0CxZZGxMWLBz39t10cHr8D
	 i/WTlgwRiPba5OeF/jVGIefemd/Ogt77XUvyPpLCRjX29nS/h1QhTUThMqdkvsdJItfY7
	 ePw751mTImW9AHBNhJCZq0Nds28Tw7b6C2wugnjh8zMJAMGuvuHqoGv6XCL/QBs7cnmpJ
	 jj8hwyToJaNY22wuqbktd6jSo1dQmmSoj9bPV+NJ5MNNX6heYHsOLs0Wx8kkC45O6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCrz7Qc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9D3606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCrz7Qc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913A41F000D9;
	Mon, 21 Dec 2026 10:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849023;
	bh=4LqGEfoCWBIcoYIPD7OCdvQB9833/5FX7zTwzYsaF+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCrz7Qc0G/hdkluaUaDCayP6l71pdNk6IKyw7TWK0FVIc2wfshv+amr4MKRkjpj0q
	 2CQJ3yJXDdOLY8UyDulH0lBDr/G1ZiTaoYLN+yYnTlf5q4lvpZR3Voo6Th0svb2o37
	 HkvKoCSdjaa84k8ABf/cF7oRnSXG93Qo7fajGWWaijWNIgizfUE7EKSF6QnHLgaK/C
	 0gCr215hw+UCtsoA55dLruyDDH788Se228WzXOFBkoMwBvHkQuYu0wvXC6C7ui8j6e
	 7VkBsfgXtV31bvdl7ThFDr1gtM/iDUxYT5d/p4x5IpbC6SCEnxoxrKDikX0wEjY+zg
	 +X61Vb+w9OnHA==
Message-ID: <sashiko-outbox-281476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/11] dt-bindings: iio: frequency: add adi,admv1355
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rodrigo Alencar" <rodrigo.alencar@analog.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-admv1355-driver-v2-1-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
 <20261221-admv1355-driver-v2-1-c8e081967204@analog.com>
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
Date: Mon, 21 Dec 2026 10:30:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: iio: spi-device-addr maxItems blocks shared-CS
  multi-device use
- [Medium] dt-bindings: iio: spi-device-addr default 0 conflicts with
  pull-up address 3
- [Low] dt-bindings: iio: missing dependency pairing optional clocks and
  clock-names
--

commit 8d6ef87b3f2211b56aad16da5091f53d9cb23285
Author: Rodrigo Alencar <rodrigo.alencar@analog.com>

dt-bindings: iio: frequency: add adi,admv1355

This commit adds the devicetree binding schema and MAINTAINERS entry for
the Analog Devices ADMV1355 microwave upconverter.

> diff --git a/Documentation/devicetree/bindings/iio/frequency/adi,admv1355=
.yaml b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> new file mode 100644
> index 0000000000000..f30f1ee6974a7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  spi-device-addr:
> +    maxItems: 1
> +    items:
> +      enum: [0, 1, 2, 3]

[Severity: Medium]
Does constraining spi-device-addr to maxItems: 1 prevent describing multiple
devices on a shared SPI chip select?

spi_dev_check_cs() rejects sibling nodes sharing a chip select with -EBUSY,
so spi-peripheral-props.yaml defines spi-device-addr as an array to cover
multiple physical devices in one node.

As written, this schema only models one device per chip select, which
contradicts the commit message and description.  Either allow multiple
addresses or clarify that only one device per chip select is supported.

> +    default: 0
> +    description:
> +      Chip address selected by the CHIP_ADD0 and CHIP_ADD1 balls, allowi=
ng up
> +      to four devices to share a single SPI chip select. A ball left flo=
ating
> +      reads as 1 due to its internal pull-up.

[Severity: Medium]
Does default: 0 conflict with the internal pull-ups on CHIP_ADD0 and
CHIP_ADD1?

With both balls left floating, the hardware responds at address 3 rather
than 0.  A board with unstrapped pins that omits this optional property
will target address 0 and fail SPI communication.  Setting default: 3 or
omitting the default would avoid this mismatch.

> +  clocks:
> +    description:
> +      LO input clock. When absent, the LO input is driven by a source th=
at is
> +      not described as a clock, such as a synthesizer controlled by anot=
her
> +      driver, or a test instrument. In frequency hopping systems, extern=
al
> +      hardware, such as an FPGA, switches the LO frequency and selects t=
he
> +      matching filter settings through the ADD_F balls.
> +    maxItems: 1
> +
> +  clock-names:
> +    items:
> +      - const: lo-input

[Severity: Low]
Should clocks and clock-names be paired with a dependencies constraint?

Both properties are optional, so a node with clocks but no clock-names
passes validation.  When a driver looks up the optional clock by name,
of_parse_clkspec() fails to match clock-names and
devm_clk_get_optional_enabled() silently returns NULL, ignoring the clock.

Adding a dependencies block pairing clocks and clock-names, or dropping
clock-names for this single clock, would let schema validation catch this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-admv1355-d=
river-v2-0-c8e081967204@analog.com?part=3D1
