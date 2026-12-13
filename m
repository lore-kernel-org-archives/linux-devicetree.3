Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151393;
	b=o9gqIP0icQoTqzINSLStyTFSCpau7p+d5PSnUyvFEfM+eEBDWaKnKn3ORsIcHP/FOc7k
	 hGjA68eNnay+60hPMYnYch60Fp1VG8DIUZyQ1MookifXgQtH6h3vK0W2RuaRxGaQiBy6K
	 6rsm23eL6jLz0Gyj4p8wQmJYp7jvo97UYBjNNBRFKvC4mY3lTZE9Gdb3gPnRc86rbU3gl
	 EVS8eN02kbsKg6ZCqy96KMGPe9wK1m9k45y2oqkFOj4VVD6yi0WafGTtQLw8dQvFi+a6V
	 ODA/N0D/JJSHUaXHe+Bs72STNlipQniVnEd70keuczSejxdppl1tetdtY9oYfw4dSKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+qh6yniu06XXteTgp5HVknNotF/JlF/SdDLCNZOJ04=;
	b=jWUtD0Qq7+NPiz3sYn1cKKm6u3XeuIwu/wpsb0IjKsPLuyBUwTmdMtcdebBnZ6uWR4Tb
	 AKdsIk+ZBZxCKy4AsP3yOBGvCy7nUSOmHuj8NaCNcHZ8WCHsJSI/IFZmRPNPxsBxD6URg
	 sw504xm0zE5mPQ1NpGDLVz4Hut81oBDnqetCUOf6BlhDpGOjMPvy/zN15euzRCdUTL0H+
	 cKu61VAweJ8PU2yH7w/em/emjoqfpzSE8bgsr+e59didTxCegq35+MTckKh7mbEfQXcUQ
	 8pugWFWGdH3YuADMRsxHqKCHMPn9RE6E0hCdGUW53AqH0k5wvhzQiQTKpaeFJosoJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwDKDj2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF82C606A331
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwDKDj2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D381F0156D;
	Sun, 13 Dec 2026 08:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151393;
	bh=B+qh6yniu06XXteTgp5HVknNotF/JlF/SdDLCNZOJ04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RwDKDj2ag5nqFdxhMh9L8n9x1T+Qbp23affT1C2HIvWMJaxuSEf4zevF5HtZDjfOU
	 NkIQNowf2DfwORM7F7E/T4Lh6TzE9s+gmDxOYPbe/qVccMiooa7oA2KKet8D6q+MuK
	 jveXo/QNdvPJ3Sf7EbuCKmwRVemsk4I69ISKzPyrvY31modr+LczlEo+oJq04cEnoV
	 v94CSNIejDa/6uwqaST8GwoWl2O3u7mwNofNh7lYqTLrbPgiMmrY8/DjM8/rQ3KQR6
	 iJiUFzsrDErOLEd3m/kE9iDOl/HdtxRO518UHbTZVuBeD5d+94E9m6CZZHDMhWfrrY
	 D0ll+nQWLExjg==
Message-ID: <sashiko-outbox-266451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: spmi: mtk,spmi-mtk-pmif: Add MT6983
 and the RCS interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-spmi-v1-2-1a034162f18d@yahoo.com>
References: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
 <20261213-aries-spmi-v1-2-1a034162f18d@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:43:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] dt-bindings: spmi: interrupt properties ordered before clocks in
  schema
- [Low] dt-bindings: spmi: wrong RCS acronym expansion in interrupts
  description
- [Low] dt-bindings: spmi: #interrupt-cells omits description of the
  three cells
- [Low] dt-bindings: spmi: missing else branch forbidding RCS IRQs on
  SPMI 1.x
--

commit bcbdd75d0b61ac935b187212d20033e7527ff08a
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: spmi: mtk,spmi-mtk-pmif: Add MT6983 and the RCS interrupt

This patch adds the mediatek,mt6983-spmi compatible and the RCS interrupt
controller properties to the MediaTek SPMI PMIF binding, requiring those
properties on MT6983.

> diff --git a/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yam=
l b/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml
> index dc61d88008a9c..8f61a3b7cd264 100644
> --- a/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml
> +++ b/Documentation/devicetree/bindings/spmi/mtk,spmi-mtk-pmif.yaml

[ ... ]

> @@ -37,6 +38,19 @@ properties:
>        - const: pmif
>        - const: spmimst
> =20
> +  interrupts:
> +    maxItems: 1
> +    description: Remote Control Slave (RCS) interrupt, only on SPMI 2.x =
controllers

[Severity: Low]
Should this say "Request Capable Slave (RCS)" rather than "Remote Control
Slave (RCS)"?  The commit message and the MIPI SPMI 2.0 specification expand
RCS as Request Capable Slave.

> +
> +  interrupt-names:
> +    items:
> +      - const: rcs
> +
> +  interrupt-controller: true
> +
> +  '#interrupt-cells':
> +    const: 3

[Severity: Low]
Should #interrupt-cells document the meaning of the three cells?  Neither
spmi.yaml nor this schema describes the 3-cell format from the commit
message (SID, slave interrupt number, sense type), unlike the sibling
mediatek,mt8196-spmi.yaml binding.

> +
>    clocks:
>      minItems: 3
>      maxItems: 3

[Severity: Low]
Can interrupts, interrupt-names, interrupt-controller, and #interrupt-cells
be moved after clock-names?  DT binding schemas follow the canonical proper=
ty
order with interrupts after clocks, as in mediatek,mt8196-spmi.yaml.

[ ... ]

> @@ -60,6 +74,18 @@ required:
>    - clocks
>    - clock-names
> =20
> +if:
> +  properties:
> +    compatible:
> +      contains:
> +        const: mediatek,mt6983-spmi
> +then:
> +  required:
> +    - interrupts
> +    - interrupt-names
> +    - interrupt-controller
> +    - '#interrupt-cells'

[Severity: Low]
Does this if/then block need an else branch setting interrupts,
interrupt-names, interrupt-controller, and #interrupt-cells to false?
mtk_spmi_irq_init() skips RCS setup for SPMI 1.x compatibles, so without an
else branch dtbs_check still allows those properties on SPMI 1.x nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-spmi=
-v1-0-1a034162f18d@yahoo.com?part=3D2
