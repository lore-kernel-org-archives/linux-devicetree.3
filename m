Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394809;
	b=tjha7dwfFpkdQJXgh94av1k8N+JFunNkNwXhB1rLW3u9Yfo2REc8Rit7Fwud1LXvgL3n
	 VJN5y30ndFh4/RbfXaPNuC9lDsaoRSwvBfkjD03kNjIvxQ2iKoXRejWr7mETlLhRa9cpw
	 FN79j2qpoK88R3M64r8/t/6lu/G+t90SJL1Oj5g8ZFsVXg0POZyCiSnMgMxoowffvR+jn
	 jz5PK7oFuv97AZU6cx40Ugn64A03pKvbSY9oxVE6+msXV3OyNA+5R0RxbxtZxMZriMOwu
	 JS+rllaxZYyHDuJsvFKpewpomAr02oeJeAgSXHpIN4iH5O/G8u4V4l0nRBpt2ZaehNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+clWTyOcaN1+r9BI3WSVcfhbddqLWudtbf8MePnNvzM=;
	b=WsCmEIhR13Y21kDtIHTweAQLg/V5aKFJW4um2bZ45yshPw+9FG675GY61NJe8YvOCT7L
	 C9HhzIg3OMrXRM67ldCsPGYAeo6wEUokIBqvcS6XO3bnXntxRCwmfWcP4p/AXhGTht1f+
	 Hvwrg4iYGEVwKrzvBDfuz5JvZUfCVefIrwPT3Wc7ZhlCoROt0ErbNvpXCsNTw4CEr3pCH
	 H9hfOWYdBQMjNz9s2GwO3HlTkUui05mfQ+DIp/vF8C/zCqcbLWkebV5Ws5rPN03bCPrhF
	 vt2YEcpFf5vHHim/VNAHbTw6as9evddq4AU3EDIO3VFg9iMbnErf4itY2KzETiOZg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8BdlvUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA7D606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8BdlvUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3243F1F000CE;
	Fri,  4 Dec 2026 14:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394809;
	bh=+clWTyOcaN1+r9BI3WSVcfhbddqLWudtbf8MePnNvzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g8BdlvUb/5vrtHk2HsgFwznhVt336WLcQsRsZ0bL6/JIcFfMqDVAM+goBpE3xYzN8
	 WwFnxs3Yfa1+XhGRgCkiLg3B8yyoxTMvOCLbmlb1DAFQpAEPpQvkzaFx53+vovOG1m
	 awNFgUEl2LdXJee7L5u/73jtdWQuUs5gaWUkUCIOsZ0X9r0uawjy5HsFdz3obGiZHs
	 K9QLLycKgv1NwBLrkoi9x1aCdSQfDBR1wCAK7ANf0LFhNXnZBZ1SDtXKuNt1oDq+gW
	 Uk0sxkNUJ972808A+WiH7ou+L/DPMISMeXEZRocCJFJggdjC/m496VpyfvYDtrf3ax
	 UEydbEIYfCBcg==
Message-ID: <sashiko-outbox-249982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayu Du" <duge1256@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204142313.137015-2-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:33:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: thermal: single-cell interrupt specifier in K3
  binding example
--

commit d445d2d037cfe6e5e916d0e1b0155fe7c3e75680
Author: Jiayu Du <duge1256@gmail.com>

dt-bindings: thermal: Add SpacemiT K3 temperature sensor

This commit adds the Device Tree binding schema for the SpacemiT K3
on-die temperature sensor and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsenso=
r.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
> new file mode 100644
> index 0000000000000..9eb72512bdd6e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/spacemit,k3-clocks.h>
> +    #include <dt-bindings/reset/spacemit,k3-resets.h>
> +
> +    thermal@d4018000 {
> +        compatible =3D "spacemit,k3-tsensor";
> +        reg =3D <0xd4018000 0x100>;
> +        clocks =3D <&syscon_apbc CLK_APBC_TSEN>,
> +                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
> +        clock-names =3D "core", "bus";
> +        interrupts =3D <61>;

[Severity: Low]
Should this example use a two-cell interrupt specifier instead of <61>?

SpacemiT K3 uses the RISC-V APLIC interrupt controller (saplic in
arch/riscv/boot/dts/spacemit/k3.dtsi), which requires #interrupt-cells =3D =
<2>
per riscv,aplic.yaml.  Copying this single-cell example into a K3 DTS fails
dtbs_check and interrupt parsing.

Including dt-bindings/interrupt-controller/irq.h and using a two-cell
specifier such as <61 IRQ_TYPE_LEVEL_HIGH> would match the K3 hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142313.1370=
15-1-duge1256@gmail.com?part=3D1
