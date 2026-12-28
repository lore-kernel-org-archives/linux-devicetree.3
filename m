Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457470;
	b=p8YpxJrAkWjP9HWyabmjVNhLVenZGEFl5Ou+RScDM2nwv3nygVoOVT90ASou8jGzG/J5
	 X0YFN5wECV8c0ex8BOH+2NHi0HcNyG1j5nhx8NLIJ38jwLymbKmPZ1BpEzgnZ3Ka6tGVY
	 Ho6/Xianr8lfd8zT85MTBZqEkadHg4jkvLKU2ZJDaxpQwMMuzLwEftmbX5jdwXm8s36Oc
	 wmOfVJEpUxk+7kUWlcVFRnnf7qcke/O+M9OzL5yULZVvbJrkeKA7d3HhNMxT9R5f3cc9t
	 nnBWvjvCM3E2cg/z8vZbzkOieb+R3JIrThrErUIab11N9nxWyk9l0UJCYyi98H40whQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0DkrjVKvotvad3yc2XkR/yHpeyxOF7ndS/odclDLXME=;
	b=iI/43s8cG+IwrL0lObj2I1zBDvwynasL2nySNZs+IjT2MmkgDb1G/Od4vXWJwp24vVt4
	 OYR83JMQhGGYCw1hRfz2852TsNGAFKg6DLqVDiGikbIy/udEHcDyEnuaGI/eVw3SQLCPw
	 RHBV6WlTLBFUZOX2kIFXbknh6gHB8DI6EOMMOsKbTAE7pnu8kflKsfyLPRMGWezIstWHK
	 gR2giFP9AzfgLr7Djdhh2Txg5pRoP5PG0mAV34C43xPhaP8jXnCcWDMqS0C+LL2XOw1Lu
	 +l4fzRcvj+p3YtKOEYlXmF7KHuFLYw2r8xe7/ckHTnCcf9Goev4Z0Pd4iw2IHMT4ZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia+kPUvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064B3606A691
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia+kPUvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683CE1F000DC;
	Mon, 28 Dec 2026 11:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457469;
	bh=0DkrjVKvotvad3yc2XkR/yHpeyxOF7ndS/odclDLXME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ia+kPUvJ9peo7xj268QodmUmlGhl0jncQczyJ1N0aJOwDaeo3wGiq0P5fsnylthNy
	 2txDzJweK3LWRSOGfdyqMa8Eo2nMVjxqj3Ikqq+RfOTBqb2/5FUNfTom4Ks+sfkyet
	 hOhyUGIwPp5gurEQwg6oP+D5Y8vLTY705iDo6l1a+Fp7AbSB0AdnaWKrB/uVt36SRa
	 2ynt7MC5fS2EVIl4AK9OBQg3BOriotcnNOVSbKUc+m3SYJnm3+GfB1WyzhSCnhJv3t
	 Qau5VoJVnCsJmh5IX9VhrqBtA8ipcz0dCXtcGpoD/c0TByB8GEpKX+TVOUcxSwVyTu
	 tr1cjo6BuaCvQ==
Message-ID: <sashiko-outbox-290308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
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
Date: Mon, 28 Dec 2026 11:31:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: panel: SPI reg hardcoded to const 0 instead of
  maxItems 1
- [Low] dt-bindings: panel: required list places port before reg
--

commit 836a536ba8435ce2711b77080d3ff2ae70ef9948
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: display: panel: Add panel for Epson Moverio BT-200

This commit adds a devicetree binding schema for the SPI-controlled DPI
panels in the Epson Moverio BT-200 head unit.

> diff --git a/Documentation/devicetree/bindings/display/panel/epson,panel-=
bt200.yaml b/Documentation/devicetree/bindings/display/panel/epson,panel-bt=
200.yaml
> new file mode 100644
> index 0000000000000..18d85001f8d55
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.y=
aml
> @@ -0,0 +1,52 @@

[ ... ]

> +allOf:
> +  - $ref: panel-common.yaml#
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +properties:
> +  compatible:
> +    const: epson,panel-bt200
> +
> +  reg:
> +    const: 0

[Severity: Low]
Should reg use maxItems: 1 instead of const: 0?  For SPI peripherals, reg
is the board-specific chip-select number rather than a fixed device
address, so const: 0 rejects valid devicetrees wiring the panel to any
other chip select.

> +
> +  nvmem-cells:
> +    items:
> +      - description: calibrated display init data
> +
> +required:
> +  - compatible
> +  - port
> +  - reg

[Severity: Low]
Per writing-schema.rst and dts-coding-style.rst, required should match
the canonical order used in properties, with reg directly after
compatible and child nodes like port listed last.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D1
