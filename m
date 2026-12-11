Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991957;
	b=u0AgsCQlOgnrieP1Cg15WRBSsyB+aIQOlvUHEsCywXJE9Y6QboZ9oy5z0FfZ49LTXGWt
	 TyyqWlSAcAbyKolYqLeWxOVWvzb9D2WyKTzPPHMPP1kkSwXChi4bp80GgpuKjZpihip0k
	 qfaVkG/R9+qZMtqlBglm1k7EdkWSLcw/ZPne7IJvLSQp8wy7DFGrRHhRJX4LleT8+9Vxq
	 q0qUtTKFtwUxUn7FZuVbH0xlwKibMKus1xyzlfScQEX+h5bykkxDKB+EeVr3yg1OZTsmJ
	 kPV4nIc9ni8WU2dA6vXgb4mrrPrt21hOjatW0Ksg4b3Mfr34fFwXzCmTDPKcTkiE0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tPHL2JIxuXZqz6BNLDslnOU10d5obaom8gdLCIbR7u4=;
	b=SCVjy9CIu+NxCx0yErmQ4FyzrWxRZQ/VGHaMjAOLQ2vBH8dFA+q+vkswL0p0vwJ6LSuV
	 BJHRumKffYjf9ZYaYwDu+SO0oRgxiT6yYSWaxAEkp740p4yabBpCbTzCOTzYVmpwbgL8a
	 zmjcM0Ir0+8809xiZ4YDwxPkqGQJrcgRbZPXdsLIPTw2cQkGepy2heS+efwhXEWn5qTtL
	 kT8uSmFhtDuB/WbpNKJUL0FoxA2tYqT+HUQOgimsR3E+nu+7lv3Wbg9nZhS8iOI/YtDq4
	 Mb/21tyqovWBhPgM5OIX4KG1/st2kH+zM9PBWnC7NRdsraxzuRkMMLZ7CaDGCfyyXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGlordNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A5606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGlordNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB281F0092B;
	Fri, 11 Dec 2026 12:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991957;
	bh=tPHL2JIxuXZqz6BNLDslnOU10d5obaom8gdLCIbR7u4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jGlordNpGwUod6dc+zILGvcrdm4zRCx46MKFgrgIJ9Ci/UNQ0GmrH7qoXDXHykwKV
	 01SPq3ufeMuj5FUu6UPnskN+T25qXhT5TnYA+vngzjl9EezMTqFMIe5tSbGePqqdOw
	 OF6yotH1/x5VZ2OEJz05R/7lRVfaQAYstrswmVYA/xxzg/VQRWb0bSRSysC4agCycN
	 kVZU0dqxaw6QY33ORAhbxuUzvHwb7VCK4X4IaEKGCAclzTlvLGBBd1eW9GXQRI7wl7
	 Kx/2EpYRzehcIN+lr4XbaDFlC0o92WvWNATM1lHd6aHRRHmiOCuKBKOcVPWucUj7Ah
	 LZbmUc0PqvLkg==
Message-ID: <sashiko-outbox-263381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: i2c: img,scb-i2c: Convert to DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ankit Khushwaha" <ankitkhushwaha.linux@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211122116.279507-1-ankitkhushwaha.linux@gmail.com>
References: <20261211122116.279507-1-ankitkhushwaha.linux@gmail.com>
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
Date: Fri, 11 Dec 2026 12:25:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: img,scb-i2c: interrupts ordered before clocks
--

commit aba18764323fffef33550f7d0c1566945c240b69
Author: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>

dt-bindings: i2c: img,scb-i2c: Convert to DT schema

This commit converts the IMG Serial Control Bus (SCB) I2C controller
binding from legacy text format to DT schema YAML, and drops
clock-frequency from the required properties list.

> diff --git a/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml b/Doc=
umentation/devicetree/bindings/i2c/img,scb-i2c.yaml
> new file mode 100644
> index 0000000000000..64c2c8972d88f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/img,scb-i2c.yaml
> @@ -0,0 +1,60 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: img,scb-i2c
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: SCB core clock
> +      - description: System clock
> +
> +  clock-names:
> +    items:
> +      - const: scb
> +      - const: sys
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - '#address-cells'
> +  - '#size-cells'
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/mips-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c@18100000 {
> +        compatible =3D "img,scb-i2c";
> +        reg =3D <0x18100000 0x200>;
> +        interrupts =3D <GIC_SHARED 2 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&i2c0_clk>, <&system_clk>;
> +        clock-names =3D "scb", "sys";
> +        clock-frequency =3D <400000>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +    };

[Severity: Low]
Should clocks and clock-names be listed before interrupts in properties,
required, and the example node?  DT binding schemas and examples follow
the canonical property order (compatible, reg, clocks, clock-names,
interrupts).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211122116.2795=
07-1-ankitkhushwaha.linux@gmail.com?part=3D1
