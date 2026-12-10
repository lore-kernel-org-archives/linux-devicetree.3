Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904895;
	b=AYtLW/V1Rkatkt0PTk5VVFIEaCvJ71awfZ6V2Y1r17vfJ/w02Z+ouBuomc+7w5isgGmG
	 uVNw++KetaZHobjLSVS4rf2COehZ9mf3sL9vhRDfZtN57zYJuK2O6sB3++Watv+hFKwbX
	 sWnYiGJVmnfdtafq5Du1BokS+JeL6BsjiZtfEiRTJWrthmmyuCkVvFsMTmnbe4K7qh9hW
	 VKJQyepsVqCM4UJzRF1bJj5PbFH1rLLODKOSDYx6OZHIaqNax2LxqZ8jt9KZaEJpa7PxI
	 mwXDnxKQZoakY08bZW8sw59LN4jLd43936N6R+aW1rqQG2zTOD9fQkKvNpL/PI4ibPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gp3Z7SWjEOOkM5Hhy/4zhR0Uqv6omyqtHc7aAQvQEwo=;
	b=rUAzIxp93RNl1sSX5VYsH3C5K5UlNcg5tINjwmItio2KLJrcWylJfPRLJ30wLQI3/gP8
	 ipcN7b3Tc+BXCC7SS2Xy6APsDFERsa5w4hmJ7CLR87DJYNfjAjb+Wel3Jp5PwLqw87v9s
	 iubJEyn2iZKqSvmlzCU8r0yQPyWM9JUtiOfDbfMXqZNIveDNRvZFKpfmjrianGTQU7o+C
	 vcG2xXfEAvYaDjNV5ne1xr9RzLT3OoAN+1Yy+6Oze1WT+/mBJZe9M3YvqKBbxSNN7+MpI
	 im2vTSGcss3oKnkICJMWY5LuOy0lTSD9yznQ4HFeh7VxWhUUO+yr9IfDad+ND7c0cPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFuzzY9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E736606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFuzzY9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D881F00A12;
	Thu, 10 Dec 2026 12:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904895;
	bh=gp3Z7SWjEOOkM5Hhy/4zhR0Uqv6omyqtHc7aAQvQEwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GFuzzY9N08jeT8IyUGG0g12IlyEP/ACYxWM1Y3gSycBOjjNdLgh/K3Cep6LupkcXv
	 ML5ou4h6LrEHDCDgfM54DI6r9c8FX3x6I4ww9jQwin/SZZQOLbQSczyU6cV9cpuMrO
	 JLl8BBLLmKZ3g7iKnZdJAmwh3HPgdyBeA2se4x7Ryd4PfZIX10+vtGB/fU2PTjiwDG
	 Wz543/PqGZ5Szak5jM0oYg7OXud+ZWDTQhvIya8D8eXNGnaeVyVAMPROgq6Seh9OPi
	 lILxj5CQaLN26cP4qNna5r7DeVvjvZW+qkmDL9CD5tIb1MsrsyIBiltVviGgDOdolx
	 swsNrgIOU2LzQ==
Message-ID: <sashiko-outbox-261004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller: Add MediaTek
 VDisp IRQ Crossbar
Reply-To: sashiko-reviews@lists.linux.dev
To: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210115750.120555-2-angelogioacchino.delregno@collabora.com>
References: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
 <20261210115750.120555-2-angelogioacchino.delregno@collabora.com>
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
Date: Thu, 10 Dec 2026 12:14:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: mediatek,mt8196-vdisp-irq omits parent interrupt
  line mapping
- [Medium] dt-bindings: mediatek,mt8196-vdisp-irq: missing power-domains
  property
--

commit 19cc9d52427e5daf6e61d9e3034a9d79eff368e7
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar

This patch adds the Devicetree binding schema for the MediaTek VDisp
Interrupt Crossbar used to mux multimedia interrupts onto the main
interrupt controller on MT8196.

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
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupt-controller
> +  - '#interrupt-cells'
> +
> +additionalProperties: false

[Severity: Medium]
Should this binding allow a power-domains property?

In commit "irqchip: Add support for the MediaTek VDisp Interrupt
Crossbar", irq_mtk_vdisp_probe_common() has no clocks or dev_pm_ops and
calls devm_pm_runtime_set_active_enabled() to keep the crossbar
registers accessible.

Without power-domains in DT, platform_probe() -> genpd_dev_pm_attach()
cannot attach the genpd, so genpd_power_off_unused() can power off the
domain and leave the registers inaccessible or reset.  Adding it to a
DTS node would fail dtbs_check under additionalProperties: false.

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
Should this binding describe which parent interrupt lines are wired to
the crossbar outputs?

Unlike a 1:1 passthrough controller, this crossbar routes inputs onto a
subset of parent GIC SPI lines (SPIs 450 through 475 on MT8196).
Because additionalProperties: false forbids any parent mapping property
(such as interrupts or interrupt-map), DT cannot represent that wiring.

This hides GIC SPI ownership from DT consumers and forces commit
"irqchip: Add support for the MediaTek VDisp Interrupt Crossbar" to
hardcode the parent SPI base and count per SoC in
irq_mtk_vdisp_probe_mt8196().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115750.1205=
55-1-angelogioacchino.delregno@collabora.com?part=3D1
