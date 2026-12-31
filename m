Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683663;
	b=EdQxjaPxn8+sgPMtAvkoNm7n4OKbas6K2kHgGuW3zVD9I+SWSpaFQ+6In68eCepn12Fq
	 xobuSU2SlR0fDpYKCxGp1gUDg054k/hEDqINuiqKDEB8KhLyyb1/N6mLJLvMoTsDbeInT
	 tQhMSfG0RZReYOqHGeXejlw+/yEJW0heQ/jiYaYG837Bpw9uxnm6uyGLm8sUM4H65O7uo
	 FJuKoc4pyP87SqgGTxjRti5/7l1Wfn37uvHTRHqo0MJP80GuBp56Z2TO22hly2ECkZEmG
	 EQQJBLRU0nDKFWp3V+IdQBSxdAqNIinMaFV69SOLZQFc7TbYbcMqnJ+wIpMzsxwdkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PUq6m799hUV0YZ3oz80rZx6XmPddmhs+k+pSXgH8Osw=;
	b=cbdhjiAT29GoLtDFlV0+qcZN08fJQVyC+dj88DTJM1PzIRqtjue9Pa1MCrgpr9GvLnnR
	 j+IkwQ5EsI1VjJRGopBMbioFC4ECgBWfOxuSlTO+afZ5WGbjr9JsLRAtzAP2+xmFNLaIJ
	 7eSQSfAWEgbpjB/j8nlNIpx8aIEHnsaLFnxrsBIjLjz75Nx0IC9yMpsll+lJ8L1K7VC9u
	 BpQGdBvYl6i1ZzR4YRO7W7heXkh4/uO5qNhakp2CH1dJz+T4wMbh5lHerwfUDByL4JDGH
	 nQkz9HMxSZCe/Zoaym0AWzw2eVoX+JU2wHWpoGk9CZnK/C/g1i/ZMEKiWyPFulNMNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4o4qh+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C21606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4o4qh+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583AF1F000DA;
	Thu, 31 Dec 2026 02:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683663;
	bh=PUq6m799hUV0YZ3oz80rZx6XmPddmhs+k+pSXgH8Osw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D4o4qh+2i6qf7lp4mxSt8+xtC5E2GsOVKKUM6eeG5r+nXqjN+mHI+eMRaE62k1qOG
	 EIlVD/uUULPHXWcxIBfErFBxDG7ekNkyUBFivvToKPIVDNrPpJXm2bLjGc47qn+2kK
	 EAfb7/4UAHzIZQRtD6ZMUvOspTmEjlWAbm9qWzUyiYX//IpAuAr69RQo1aFRfcOA0j
	 3Kri7TpxusMWawfSRpwAsrkYKyUAjvQXJ5cLznkfJFYxn490t5SniuTeYQ2lknNpu3
	 Vy5me5Enh95B+KRas6Z1zb2NdyJSYOtXW5yNOcLtRfwQjrUltPd6W4Ygq0CmAgAu4p
	 l7ggPImfy4NpQ==
Message-ID: <sashiko-outbox-293491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231021325.365078-2-trijalsaha2012@gmail.com>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
 <20261231021325.365078-2-trijalsaha2012@gmail.com>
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
Date: Thu, 31 Dec 2026 02:21:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: spmi: spmi-gpio duplicates common spmi.yaml bus
  schema
- [Low] dt-bindings: spmi: child node schema omits additionalProperties:
  true
--

commit 7e11598af6c1513aa1db91856e26ccfa5c29ad25
Author: Trijal Saha <trijalsaha2012@gmail.com>

dt-bindings: spmi: Describe an SPMI bus on GPIOs

This commit adds a Device Tree binding schema for a GPIO bit-banged SPMI
bus controller.

> diff --git a/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml b/Docu=
mentation/devicetree/bindings/spmi/spmi-gpio.yaml
> new file mode 100644
> index 0000000000000..77e8c75269a1c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spmi/spmi-gpio.yaml

[ ... ]

> +properties:
> +  $nodename:
> +    pattern: "^spmi(-[0-9]+)?$"
> +
> +  compatible:
> +    const: spmi-gpio
> +
> +  "#address-cells":
> +    const: 2
> +
> +  "#size-cells":
> +    const: 0

[Severity: Low]
Can this binding reference spmi.yaml# via allOf with
unevaluatedProperties: false instead of duplicating $nodename,
#address-cells, #size-cells, and the child patternProperties?

Every other SPMI controller binding references spmi.yaml.  Duplicating the
bus schema means future updates to spmi.yaml will not apply here, and the
child reg schema already omits minItems: 1 from spmi.yaml.

Relaxing $nodename in spmi.yaml for non-MMIO controllers and moving its
required reg property into the three Qualcomm SPMI schemas that still
inherit it would let spmi-gpio.yaml reuse spmi.yaml directly.

[ ... ]

> +patternProperties:
> +  "@[0-9a-f]$":
> +    type: object
> +    properties:
> +      reg:
> +        items:
> +          - items:
> +              - maximum: 15
> +              - const: 0
> +    required:
> +      - reg

[Severity: Low]
Is the nested child node schema under "@[0-9a-f]$" missing
additionalProperties: true?

Documentation/devicetree/bindings/writing-schema.rst requires nested
object node schemas to declare additionalProperties or
unevaluatedProperties, using additionalProperties: true for bus child
nodes whose device-specific properties are validated by separate bindings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231021325.3650=
78-1-trijalsaha2012@gmail.com?part=3D1
