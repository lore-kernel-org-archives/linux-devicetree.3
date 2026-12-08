Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738857;
	b=TCS59UB2/MSqgGs2sJ82rQz9D/lhPAgz/1Xp4vPX+RKqcFHnwaYDC6VUfug3g6tQFqEo
	 pV6q10kzWbm+L2s9wOl2kU8Rs8Ju0HiT7Aa6PE/wRKyus+VKbOWCnM+r7zIaAu84ayW/K
	 tsDLGYthOIMy7AZkOde4I1h6axjetCkJ1KiPqPlnGlhx3H+h/MPc68Kn23zPfuWcx1gcs
	 sp0eTpy+sqr68jVyg6z6kQfR6PPp7mtjiLa1QzoBw4A5esWKhvmXnAPKchFaEZEVfueDK
	 7spwcjDdfj/Sts9A1iw+Vc76y3IzzAcidpH5SR3lqKX+kCQz6A5a5nNr77AtKr5/BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=plLV9o7qhQz+DT8zGMMlza7ayys8UXJfwVh02tnfEFU=;
	b=Tfr+kmmXrNWIilHKKCYX8RNazjNw6YG8wxGTFnqh3u13Ndk2v15Ox7ki1pC+eETu9T2R
	 FG2XB9DikNlQpXS/wVz89pPCaYM1TVJulMtKoEXVtMwbW83f/fILhTQzksBsZ33rrIz4S
	 rBqi9DhwK/wCP4JGU0Pw9h4rZMp6rdt+D7klReQ6J+NGfjPHCRKXmN1zGVLOn9KtyOxat
	 qnGla68cr37uncwIrUQBfve7CM/tvZ4z1kL4uCI2XpaUqDTX8PTW4tZLQuYvuRIquDVVj
	 K6OqkB5ZTI0f+verwT5+Sg4RR/VJ0bJLQrnns9DMxqu/wQyI1RIX4YXr9iDqRnM/NeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb2lSOJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1286B60A2637
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb2lSOJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CDC91F00A10;
	Tue,  8 Dec 2026 14:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738856;
	bh=plLV9o7qhQz+DT8zGMMlza7ayys8UXJfwVh02tnfEFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vb2lSOJLkNjCfRUsbwhXK/W9ZEDmO3OEpdpwrY3adgyach7w028jDBNASsF8BnuDB
	 d50jAHvKnSl/GocDkBpMregKiIriaS9dL4zYPcHszAbG7uQJzQQ1aPSluyOl+mj7Nd
	 gR0DxLunv18WLkgo1xGbXO13IHEnOwR/S8/SkV1wfITD+W8MzUMEr5gUVB/nsB9WpG
	 u0KzjlKsHht5VtwnGIJkS2aYoC5nUgI29WbP485P1ieJywQZvHcnROQfqIDcyUj+RD
	 tAIqMxUsfsXfi0iT2qm2UDpwTcRMM7UmPsQ+fxoTHlyvdoanEcNE9Nuodez5hk5K4M
	 Q/sX8jUyX/9tg==
Message-ID: <sashiko-outbox-256706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: ti: Add support for K3-am625
 byteENGINE on byteDEVKIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank Obergfell" <frank.obergfell@bytesatwork.ch>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208135307.595603-3-frank.obergfell@bytesatwork.ch>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
 <20261208135307.595603-3-frank.obergfell@bytesatwork.ch>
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
Date: Tue, 08 Dec 2026 14:07:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: ti: undocumented panel compatible on display0
  breaks tidss_probe()
- [Low] arm64: dts: ti: non-generic lpm-memory@9e700000 node name in
  byteengine dtsi
--

commit 112337dc4817a9b3f801be52e5c4d4ff02262e79
Author: Frank Obergfell <frank.obergfell@bytesatwork.ch>

arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

This commit adds devicetree support for the bytesatwork K3-AM625
byteENGINE SoM and the byteDEVKIT carrier board, and adds
k3-am625-bytedevkit.dtb to the TI dtb Makefile.

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts b/arch/arm64/=
boot/dts/ti/k3-am625-bytedevkit.dts
> new file mode 100644
> index 0000000000000..9eadb2a8bcaee
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts

[ ... ]

> +	display0: display {
> +		compatible =3D "youritech,et050wv05";
> +		backlight =3D <&lcd_bl>;
> +		status =3D "okay";
> +
> +		ports {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			port@0 {
> +				reg =3D <0>;
> +				lcd_in0: endpoint {
> +					remote-endpoint =3D <&oldi_0_out>;
> +				};
> +			};
> +		};
> +	};

[Severity: High]
Does the undocumented compatible "youritech,et050wv05" on display0 break
tidss_probe() and dtbs_check?

Neither the youritech vendor prefix nor a binding or DRM panel driver for
youritech,et050wv05 exists in-tree.  Because oldi0_port1 links to lcd_in0,
tidss_probe() -> tidss_oldi_init() -> devm_drm_of_get_bridge() returns
-EPROBE_DEFER indefinitely, leaving TI DSS unprobed.

In addition, display0 wraps its single endpoint in ports/port@0 instead of
a direct port node, and omits required panel properties (power-supply for
panel-simple, or data-mapping, width-mm, height-mm, and panel-timing for
panel-lvds), which also fails make dtbs_check.

[ ... ]

> diff --git a/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi b/arch/arm64=
/boot/dts/ti/k3-am625-byteengine.dtsi
> new file mode 100644
> index 0000000000000..695351922935c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

[ ... ]

> +		lpm_ctx_ddr: lpm-memory@9e700000 {
> +			reg =3D <0x00 0x9e700000 0x00 0x80000>;
> +			alignment =3D <0x1000>;
> +			no-map;
> +		};

[Severity: Low]
Should lpm-memory@9e700000 use the generic memory@9e700000 node name?

Devicetree conventions prefer generic node names, with the label conveying
the specific role, matching the other memory@<addr> reserved-memory nodes
in this file and in k3-am62-ti-ipc-firmware.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208135307.5956=
03-1-frank.obergfell@bytesatwork.ch?part=3D2
