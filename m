Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250254;
	b=O4UyXdczWod0wAXcRgmALaxAh5urqC5aOv63dO0NaFkdFE/L0LNfUtFLtD77XCN6Tdo+
	 MTDUt4jft6JC92ZgeMgBaWRzZeTS5uzc6BPQoVjxMcnVPfO2rS/p0p5m52RPxD39atkGS
	 /foKt/2GXnqXEl0cS4+syrU13jIjziLARvXAAzI3oFwH4+FswNt4rFTv4rY24zbDGte55
	 zDsxKbJBOr481G9Tyzy31NE5GamSCdZ4ICaB7IIFzAYS9qz0Ln33o7Esf4AcIedj2EP3m
	 uk5SOqRaOeIvJisPETOA8sMbd/EbV8f7p9rWoQxgtDY6c2dUjtWhya8YoJmWdDYt+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gGqUJPOPyCEh265peTswLJl8e3dUtvf/otP1KTVeuls=;
	b=3GJYjF3VZm3ilrVNbKLg5heHI5x6Aapj6EBHaSklggVOB3JuLdUUaaDYUaUlucdZ5rzk
	 7l9WWmESFhxM/98fj4bbXnjLyUMD7rCDM7axQ3l6vduYKZZBHeg9uF2yeB5/kyXfmh97/
	 EQYPFjB7DMnUyu3IhfYUe1rxGNkLlhuSRpi3SktbtGodhVkogSabETq2dGF+wr5uqcqte
	 C912WASASb9XvWIwqO9ewhDVhjkiun9yXnPcboTuysS4WILFr+CAsEeRKFLiuMharndCy
	 ICXXxxAN0p/gUqK+aS8mln9Y8HrA3r2EY6XjsUmh+oi85vktjOGKDyN0R4jSuJsmWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gmv/EUAe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B739606A6AA
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmv/EUAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CF31F00936;
	Mon, 14 Dec 2026 12:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250253;
	bh=gGqUJPOPyCEh265peTswLJl8e3dUtvf/otP1KTVeuls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gmv/EUAeIoc+89kPRsGiCOwDdfhIY36ZitTJs34/uJEDbqmFzssaG6IMrg++sf+dX
	 QIomUF+1CU3cMC/iSRIt+ofouudGIO/D7E8S5/yxFEQIld77dqxvg3I4SadLkdMvXx
	 ZtsJM+0AHkymsGw5hx8tAfpIpo2yp8bLhdOu0ktS+/Qd8IMbVIasvpEbGB/HS8DKI2
	 f0AfancFStWVCt3Rncv8oKNQC3nAcgxKlKzBx4nidr+9Ndj0j+AjQ4dGBk/TG4uGOw
	 7sHU+EydfFJRyp211C8HcM1/6c5aw57J2nrhC10LKd0KYp0HJbqmlBQ+saJZjdGjvS
	 4kTZAbXVOcMrw==
Message-ID: <sashiko-outbox-268512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MediaTek
 VDisp IRQ Crossbar
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214115902.1974147-2-angelogioacchino.delregno@collabora.com>
References: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
 <20261214115902.1974147-2-angelogioacchino.delregno@collabora.com>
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
Date: Mon, 14 Dec 2026 12:10:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mediatek,mt8196-vdisp-irq omits parent interrupt
  line mapping
- [Medium] dt-bindings: mediatek,mt8196-vdisp-irq omits required
  power-domains property
- [Low] dt-bindings: mediatek,mt8196-vdisp-irq leaves #interrupt-cells
  undocumented
--

commit 9a332b4bffbf018f3fc9f78d894a1c07b7a1ac10
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar

This commit adds a Device Tree binding schema for the MediaTek VDisp
Interrupt Crossbar on MT8196, which routes multimedia hardware interrupts to
the main interrupt controller.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/media=
tek,mt8196-vdisp-irq.yaml b/Documentation/devicetree/bindings/interrupt-con=
troller/mediatek,mt8196-vdisp-irq.yaml
> new file mode 100644
> index 0000000000000..c41f8ed5efb6d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8=
196-vdisp-irq.yaml
> @@ -0,0 +1,55 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: mediatek,mt8196-vdisp-irq
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  '#interrupt-cells':
> +    const: 2

[Severity: Low]
Should '#interrupt-cells' document the meaning of both specifier cells?

For a crossbar, a 2-cell specifier is not self-evident because other mux
bindings use cell 1 for either trigger flags or an output channel index.

In commit "irqchip: Add support for the MediaTek VDisp Interrupt Crossbar",
irq_mtk_vdisp_domain_alloc() expects cell 0 to be the 8-bit hardware source=
 ID
(1..255, rejecting 0 as unrouted) and cell 1 to be standard IRQ trigger fla=
gs.
Documenting both cells and the valid source ID range avoids ABI ambiguity.

> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupt-controller
> +  - '#interrupt-cells'
> +
> +additionalProperties: false

[Severity: Medium]
Does omitting power-domains with additionalProperties: false break runtime =
PM
for the crossbar?

In commit "irqchip: Add support for the MediaTek VDisp Interrupt Crossbar",
irq_mtk_vdisp_probe() calls devm_pm_runtime_set_active_enabled() to keep the
crossbar registers accessible, and irq_mtk_vdisp_resume() notes that cutting
power resets them to defaults.

Because MT8196 display and multimedia power domains are switchable, a DTS n=
ode
without power-domains will not attach a genpd in genpd_dev_pm_attach(), so
genpd_power_off() can power down the domain.  Meanwhile, a DTS node that
declares power-domains will fail dtbs_check.

Adding power-domains to the schema (and clocks if the crossbar MMIO block a=
lso
requires a gated clock) would match the driver's runtime PM design.

> +
> +examples:
> +  - |
> +    interrupt-controller@3e800000 {
> +        compatible =3D "mediatek,mt8196-vdisp-irq";
> +        reg =3D <0x3e800000 0x100>;
> +        interrupt-parent =3D <&gic>;
> +        interrupt-controller;
> +        #interrupt-cells =3D <2>;
> +    };

[Severity: Medium]
Can this binding describe which parent GIC SPI lines are wired to the cross=
bar
outputs?

The example links the crossbar to the parent GIC via interrupt-parent, but =
the
schema enforces additionalProperties: false without any property (such as
interrupts, interrupt-map, or an interrupt-ranges property) describing the
upstream parent interrupt lines.

Because this is an M-to-N crossbar rather than a 1:1 passthrough, omitting =
the
parent wiring hides GIC SPI ownership (SPIs 450 through 475 on MT8196) from=
 DT
consumers and forces irq_mtk_vdisp_mt8196 in the companion driver to hardco=
de
the parent GIC SPI count and starting offset per SoC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214115902.1974=
147-1-angelogioacchino.delregno@collabora.com?part=3D1
