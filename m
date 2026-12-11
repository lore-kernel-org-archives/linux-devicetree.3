Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017954;
	b=bILL5bWNlwSCN1tDnwkRqJNI76z2DhmeLZTbX6p+Giv+tFQqikPpzJz69lU/GtIX8Hhn
	 S+NcHDjkKEBrck9YlSCpdXFOacxoK4PfZmNsVRWAADIx3W/3xrkIPFc37Ckjwwtal8wO7
	 729GRvG98EWadltQY3OnLbHmJSzkFelgnvJxrQTDO3VP7+k4BwAv154jv2b6i7MduouAh
	 htSmSO7A/R15+VLh/W7VH05j7U9AwA//jUDA0H53gBI+OWvRy2PL4hZD2ENEg+s6X8Vvd
	 FRriVxY6JthS2Z6Nsn5Lh31ttOQjLx5AFMvccSjDtfCnfLOrXDTKNFAybFJ0MI3pZ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sQv+L7UMVz9IsQtjMbP4lYcwqhOzI/cSbDuLidr1e5M=;
	b=uV8EAYCQm9xdAbt0ywey4C2GmaIFal97Grzo59ivnIQ2mqRzUoLnmCldaxwWVLIPH+Wl
	 BrMhF8BGosetOyOoz52fGiM3+Kqcp9fBe8KD32LrY1Ojg7wY+hnj6BGEkqjrHpT3biR1c
	 IWD0P8DvTzXgXlVYGOiim+AuJYbYv6b5UsDdCaqP+RN7UgAxZLRjtLh0n0rIC74b1GBN2
	 I4wvyMYD6s2ELxf80awDYuLRYVH/1pwQ6L0Ny2/8cM/onEOkNS8MpSstDLR2raVZWYbEu
	 YT4wGSbIUq+CAGo29z077ZcPt5dVcNZPJa80Tk1buiZjl2CGcmz2ijeKsHN9fJfSjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdK9bVHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F166B606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdK9bVHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613671F01563;
	Fri, 11 Dec 2026 19:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017953;
	bh=sQv+L7UMVz9IsQtjMbP4lYcwqhOzI/cSbDuLidr1e5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DdK9bVHd6bh8m2vzH9VaiPLXnta5EG8oZzIOZO2bpXfW1TQRLl0cyZ2/FojiCaaXv
	 fAyT8tsOpm8wIyNKbwY07f9Cwj//AKZ2lJwL5Qyba2r3ZXisF6p4iPKjK8E4Co94MP
	 SR2k5sZvtQYzIVdei9Uhp5rKcUUzclKZWKPWvp35PotlPG0Wk/Lh038GCfSBOfZzRW
	 2BT0HXs/eqgZ77LUWOENpyih4o4mqsX92OIsrq3MaTjmqw+7Dnwy7IcDX1LSSAO9rP
	 2VuWaRtUDABEoXKP10dcql4OpE0xdYpi3sRMnMU1kSpVpGQobmuqCmD35dLAFiULoF
	 YH/6dS39bwoEg==
Message-ID: <sashiko-outbox-264437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Til Kaiser" <mail@tk154.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-2-mail@tk154.de>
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
Date: Fri, 11 Dec 2026 19:39:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: qcom,ipq9574-ppe: ports/port@ names bypass
  port schema
--

commit 22f7d3f82246ae267cd183e0477fc41f5f96696d
Author: Til Kaiser <mail@tk154.de>

dt-bindings: net: qcom,ipq9574-ppe: Add IPQ5332 support

This commit adds the qcom,ipq5332-ppe compatible to the Qualcomm PPE
binding and adds per-SoC constraints for clocks, interconnects, EDMA
interrupts, and switch port nodes.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml =
b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892b..f3708a33ce47f 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml

[ ... ]

> @@ -233,6 +245,49 @@ required:
> =20
>  allOf:
>    - $ref: ethernet-switch.yaml
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,ipq5332-ppe
> +    then:

[ ... ]

> +      patternProperties:
> +        "^(ethernet-)?ports$":
> +          patternProperties:
> +            "^(ethernet-)?port@[0-9a-f]+$":
> +              properties:
> +                reg:
> +                  minimum: 1
> +                  maximum: 2

[Severity: Low]
Do ports and port@<hex> nodes bypass the rest of the PPE port schema?

ethernet-switch.yaml permits ports and port@<hex> as bare objects, while
the top-level port schema here only matches ethernet-ports and
ethernet-port@<hex>.  An IPQ5332 node using ports or port@<hex> therefore
passes dtbs_check without validating ethernet-switch-port.yaml#,
unevaluatedProperties: false, clocks, resets, or required properties
(including reg).

The top-level port schema and the qcom,ipq5424-ppe branch also only match
ethernet-ports and ethernet-port@<hex>, so ports and port@<hex> bypass
both the port-count limits and port constraints on IPQ9574 and IPQ5424 as
well.

Either convert the top-level port schema and the qcom,ipq5424-ppe branch
to patternProperties matching both naming forms, or require ethernet-ports
and restrict child nodes to ethernet-port@<hex> uniformly across all
compatibles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210193823.1419=
650-1-mail@tk154.de?part=3D1
