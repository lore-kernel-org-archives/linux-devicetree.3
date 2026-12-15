Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341792;
	b=AjWKddOBe7n6p/jyA0pAUJNItJ+vZAI51X+MrRuN+ucXXrgpLUU/8Jq3X12qme1anGud
	 Vj0BsFBrtOf62v+/6Rx90wOKPcODNFP7Vw2rIGBGRGAce7ZIpfT1HSG7mgkJ/XCcWooom
	 sx5ibcGHeLyX5G/ZMuWkhNTs63IEoBsVH7aXGhxe6rm77JaCoDZeHTe07I2FmtZpsIvfK
	 L8IBaryJ9HVKpaedhUg2g/37DOzplNBI5Y0b5g6BCybaNV/smq+rnl86MibjpFJcx8Dfs
	 Mqo790SvOoTnHJMcbw6LYhwxcQ9aDk57QMyqMqPfS1+BxPSOtH7hiZHdEJu7OjFwbbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=busDAL7tmRA8vNfC4jbqLTC57/7ok4K5LJjY0kf7d6E=;
	b=S8z7szIFE6kYBWB0tk1PXeGLScmqBF1Ff/DMssp8XKtXT17QY4JJkU8MpWXqoTArOK7s
	 cFSqIb+RHh0mxkofD+fGNn0vawHikJYnrbw8F2xmT28hEtb+gWA5MfDHLQspRxxtOubFs
	 3WpINi8AM7gDEQgzUOILZNEZ63N0Nv+19+PfDod/lun2tZnvyvK6BcnnangGZI4+NBzZs
	 owydLPzgQet7XA/7Lb0FZ6DBEZqXTSZ0VTF4aBLLABlkQbIVSfyrHPmJXGFy8FOBEjcjC
	 HZ+qjh/atFXISYjpw+A0u05kRgdD1tghin0fvoNtGdfhJnF7mu5HdSQV1L3J+6awKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyVmOpwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD170606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZyVmOpwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802931F00936;
	Tue, 15 Dec 2026 13:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341792;
	bh=busDAL7tmRA8vNfC4jbqLTC57/7ok4K5LJjY0kf7d6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZyVmOpwJC8dQq2c0FYquENI70J8ap19kcQ3hKsQG9WX9gtomBa3bk90ytsRnrECvH
	 3fG8ZM6LArHVXsluVxsVm2bdcDkm7ORW9mBsw3fjzdDwFkunA2sAdwE7+8z1MZvz5W
	 +fYoDA8HYnuv2HBoszI8fzzorWgvoCQTeZUcuQ8QmrrLcyzbM32xt1UY5ZjH5PA5aT
	 q5hBBNzz84UArqmDDRuVvc19yx+6Rw2QqdQuQJfqTwZCBtDR3O8Nf1Ca3u4jTl2Kxr
	 ig7u7Z8lAioTaxh4AfZQxN6pyd/WKtE3gLlZW3jb1KbDAX7dRkoV4VjhHgJQRwJ91R
	 /GSqgFDL9NczA==
Message-ID: <sashiko-outbox-270686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/23] media: dt-bindings: Add Arm Mali-C720 ISP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anthony McGivern" <anthony.mcgivern@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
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
Date: Tue, 15 Dec 2026 13:36:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: media: non-canonical property ordering in
  arm,mali-c720.yaml
- [Low] dt-bindings: media: DTS example fails dt-check-style strict mode
--

commit 5afd2f0a8cf91553727e595f1f8869f9f159ea45
Author: Anthony McGivern <Anthony.McGivern@arm.com>

media: dt-bindings: Add Arm Mali-C720 ISP

This commit adds the Device Tree binding schema for the Arm Mali-C720 Image
Signal Processor.

> diff --git a/Documentation/devicetree/bindings/media/arm,mali-c720.yaml b=
/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
> new file mode 100644
> index 0000000000000..8cfc728f534a9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml

[ ... ]

> +  interrupts:
> +    description: |
> +      ISP main and fault interrupts. The fault interrupt is used for saf=
ety
> +      applications and may be omitted if it is not connected by the inte=
gration.
> +    minItems: 1
> +    items:
> +      - description: ISP main interrupt
> +      - description: ISP fault interrupt
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - const: isp
> +      - const: fault
> +
> +  iommus:
> +    items:
> +      - description: Input front-end stream
> +      - description: Output back-end stream
> +      - description: Configuration DMA stream
> +
> +  clocks:
> +    items:
> +      - description: ISP main processing clock
> +      - description: Timestamp reference clock
> +
> +  clock-names:
> +    items:
> +      - const: vclk
> +      - const: refclk

[Severity: Low]
Should clocks and clock-names be listed before interrupts and interrupt-nam=
es
in properties and required?  DT binding schemas conventionally follow the
sequence compatible, reg, clocks, clock-names, interrupts, interrupt-names,
power-domains, matching the order already used in the example node below.

[ ... ]

> +examples:
> +  - |
> +    isp@400000 {
> +      compatible =3D "arm,mali-c720";
> +      reg =3D <0x400000 0x200000>;
> +      clocks =3D <&clk 0>, <&clk 1>;
> +      clock-names =3D "vclk", "refclk";
> +      resets =3D <&resets 0>;
> +      memory-region =3D <&isp_reserved>;
> +      interrupts =3D <0>, <1>;
> +      interrupt-names =3D "isp", "fault";
> +      power-domains =3D <&power 0>;
> +
> +      ports {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        port@0 {
> +          reg =3D <0>;
> +          isp_in: endpoint {
> +            remote-endpoint =3D <&csi2_rx_out>;
> +          };
> +        };
> +      };
> +    };

[Severity: Low]
Does this example pass scripts/dtc/dt-check-style in strict mode?  It uses
2-space indentation instead of the 4-space indentation required for YAML
binding examples.

Inside port@0, there is also no blank line between reg =3D <0>; and the chi=
ld
endpoint node, and the isp_in label is unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-initial=
-upstream-candidate-v2-0-b8bde344bd84@arm.com?part=3D2
