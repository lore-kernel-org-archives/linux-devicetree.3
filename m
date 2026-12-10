Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937929;
	b=5Y5TUGHhVgKwhLjPF8MPWtYXfcWEjnLwQvAzDx/4A5jxLqByI0pHizrBLVkYQ+8X+bMp
	 HbGAg0KXF24HeCZr5MEoLBUP48BvICGf3yiY4WNVqV2q74WUPxltAp5H+je/YlRfPDXFu
	 IEhaeenECgqHfXrehJjlypknpvw9Iz703zW+lJ7dAt0OtNx7gu8XrvvSMUb704M3yR902
	 yNZ9nmYrYCFeDrdLosvhIVgByJcHgIRMT/CriQcqEOyBzRsYPhv4vtUZK+FYcB+Tw3zWn
	 +1yVfNMbjCdEjt2hRR9jSJJ2q+9KgSAH1flR0xO7WYukoZDY7eC4BrhZd5TKrKznHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=33cHNFfN5aZM8uoZxdlMhtEExG/xqh3Sx9BSJtNQxXM=;
	b=cbkRW6sdENb/4uVJmdhwhyQzAswI3MswYdjvWy9nUVHTUsDT6GdHc/EVx9yCXccHkrOb
	 xlhvwYzmHlHd2emcCZx1WG8jfAYQmW8El5NqjwJiimg4RqyUwLK5RRN969HU4/kNdNIl5
	 cB3m/cftj2yplD2+l4oeSMAtyA+KfFS1yIpkjpk5P+YuUDE/W236x4TmKc/9umByVPRxN
	 rYFSB/4K47ktasUf6ZJalOVbC4hqYblexae1UymERzQoN861XZPub77Dqntw0GjywfbJV
	 KQTCxl7eDxc+QfiRkb9X2WWdh8P5Q8yPVWGLLFuWfIfe1V6acvhI1R0gm2eAAtb2pCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuOo2PBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81776606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuOo2PBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3313D1F0092B;
	Thu, 10 Dec 2026 21:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937929;
	bh=33cHNFfN5aZM8uoZxdlMhtEExG/xqh3Sx9BSJtNQxXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LuOo2PBh2G400zBt+uT9vfnkgsMFx1CLQ0v/ZFBctRHcAibfPPWFW4WED1Z/RhoV2
	 6jkAlQrB+Zr0OFLL/XQq8vrqnvzWsxf5YVfE0YfwsxG2lTC8VSU0RyvkADSOfnTYCO
	 onVNIHv1igLNm6hpFJg3adUbihx5SzdwONplc0YopLCVv9y2Hk0OvgQ20WvRhtcWVA
	 ndX+r6v+w9RLswLMaYUxRIckjmp2RPmYIo0UFFj/EO+rQtTxXr9zhfT6RlN0kc5Zmy
	 TlXuQfr/f7z8sGwluT3n4RPP6TP47Z+Sr+k74gWEVVSIkZ+Zw8XOG0hya3LOAbHlkm
	 vv3ub9EFNKZyw==
Message-ID: <sashiko-outbox-262089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: remoteproc: ti,keystone-rproc: Convert
 to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhargav Joshi" <j.bhargav.u@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-ti-keystone-rproc-v3-1-79a2d54db07c@gmail.com>
References: <20261211-ti-keystone-rproc-v3-1-79a2d54db07c@gmail.com>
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
Date: Thu, 10 Dec 2026 21:25:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: non-canonical property ordering in schema and
  example
- [Low] dt-bindings: fixed-entry reg and interrupts omit per-entry item
  descriptions
--

commit 498b9bfeed777ac3a45c6bb75691cd8663e1a905
Author: Bhargav Joshi <j.bhargav.u@gmail.com>

dt-bindings: remoteproc: ti,keystone-rproc: Convert to DT schema

This commit converts the TI Keystone DSP remoteproc binding from the
legacy text format to a DT schema YAML document.

> diff --git a/Documentation/devicetree/bindings/remoteproc/ti,keystone-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.ya=
ml
> new file mode 100644
> index 0000000000000..79510abae8ea7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/ti,keystone-rproc.yaml
> @@ -0,0 +1,126 @@

[ ... ]

> +  reg:
> +    minItems: 3
> +    maxItems: 3
> +
> +  reg-names:
> +    items:
> +      - const: l2sram
> +      - const: l1pram
> +      - const: l1dram
> +
> +  interrupts:
> +    minItems: 2
> +    maxItems: 2
> +
> +  interrupt-names:
> +    items:
> +      - const: vring
> +      - const: exception

[Severity: Low]
Should reg and interrupts use items lists with per-entry descriptions
instead of bare minItems/maxItems?  Both have a fixed set of entries, and
the per-interrupt descriptions from the legacy binding (vring for virtio
based IPC, exception for exception notification) were dropped here.

> +  ti,syscon-dev:
> +    description: Phandle and offset to syscon device
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to Keystone Device State Control node
> +          - description: offset of the DSP boot address register
> +
> +  resets:
> +    maxItems: 1
> +
> +  kick-gpios:
> +    maxItems: 1
> +    description:
> +      GPIO used by the virtio IPC stack to interrupt the remote processo=
r.
> +
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      Reserved memory node can be CMA memory node.
> +
> +  clocks:
> +    maxItems: 1
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - ti,syscon-dev
> +  - resets
> +  - kick-gpios

[ ... ]

> +examples:
> +  - |
> +    dsp@10800000 {
> +      compatible =3D "ti,k2g-dsp";
> +      reg =3D <0x10800000 0x00100000>,
> +            <0x10e00000 0x00008000>,
> +            <0x10f00000 0x00008000>;
> +      reg-names =3D "l2sram", "l1pram", "l1dram";
> +      power-domains =3D <&k2g_pds 0x0046>;
> +      ti,syscon-dev =3D <&devctrl 0x844>;
> +      resets =3D <&k2g_reset 0x0046 0x1>;
> +      interrupts =3D <0>, <8>;
> +      interrupt-names =3D "vring", "exception";
> +      kick-gpios =3D <&dspgpio0 27 0>;
> +      memory-region =3D <&dsp_common_memory>;
> +    };

[Severity: Low]
Could properties, required, and the example follow the canonical DT
binding property order?  Here interrupts precedes clocks in properties,
power-domains precedes interrupts in the example, and vendor-specific
ti,syscon-dev is placed before standard properties in all three.

The canonical order is compatible, reg, reg-names, clocks, interrupts,
interrupt-names, power-domains, remaining standard properties (resets,
kick-gpios, memory-region), and then ti,syscon-dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-ti-keyston=
e-rproc-v3-1-79a2d54db07c@gmail.com?part=3D1
