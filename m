Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479651;
	b=GwSV8YDcBfAZ+HRkRO3QBbTObbhmBrpb0GOVawFiocTqgq8IIF2AtXvpJtEjTgkwswQ1
	 QPAVaYvYGaBUql3VRaTetFolAIe6Elqos/MTdgJY+7lQJ8hioRaamfDi6FIi2LNPCsew/
	 MThYVViH3jg1sIyd7P9m13QJtvsZcxwc41VetlzayqdiRGbBpA2xVDTHlwS0HRN66j5eZ
	 ZctvsnVGqRzuDh1KIZhMy7S3hFVuFKAg+hd/n488tqSoCXSHyyhSlNukAEmffIv3J7tVu
	 iwwANYalpaCKpL9WdyEOlUuWWtGfR+a7oLurZULXYxWR9/8BX7vr2MQtgYpEEOoegUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c8ncD6sqfYgOoVA4kqd7+oyaUagkdIIKQwTo2sPHXo0=;
	b=2qiOjHrQoPsH0NYL2mdAQTYRLrJbPj7Kep5PY5GtT7kRiXl8/rMAUsRVWs0vW6EOnZO5
	 WWrKOySrr+ym5SSKvbSeTYfbEzT1mIckIyFT5Qakup/TU/Bs9HR0PqvNF+DkJJZbGwhJ7
	 N4qD98gMDJ+3JOhenl+qJbXJ3PfFRSHxngvDy3bTZ1zGgG/y4KXadnrKsHZpTGTaO9Gpm
	 RU9ku+MdhAKORF4lJwW0ke8bdpc0Kk8CKqcTQvIcDgl5MVp0n0Tss+3o5rcc5l3LEk0nB
	 aaEHqudr1PpIWsoRUUtnCX3k9y9Y5r9h9RhJNJm5X3iZYcP4p1yDZPC37F+KoaYwhHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyVD5SK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A99606A687
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyVD5SK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B081F000DE;
	Mon, 28 Dec 2026 17:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479651;
	bh=c8ncD6sqfYgOoVA4kqd7+oyaUagkdIIKQwTo2sPHXo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GyVD5SK8iVOay0yaBUkDGtFfTeZ+d1Ksu1UoKPEb4RN659oOX4Bi3NOuhV5PXDrwm
	 utLCYe+Di+BPx2QIBmRFDNkxzqfcg85eXb+Eiu6y8Y8WeESrDOUlm70vJhbDb+WN8F
	 0jTWAIsaeR86W65DIDKrczpC5Wp2NCOujLw65W78w07w3su1+d+qmZ9BR/OaYO49Qj
	 tY0Bt405WeeGe6OJBby1Bow7GTQMhjG6VEAVzftN2tqc/8WSjakTXr9lSwySTJZVYp
	 RZt4Ft/FF8M7SPtR9EvD9X4EqUyMnKRzGBJ22844ygYt69qgEtnkZmL9uxaj4F8FDD
	 2raBshPMvvzXw==
Message-ID: <sashiko-outbox-290682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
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
Date: Mon, 28 Dec 2026 17:40:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: removing clocks breaks Meson8 HDMI TX PHY
  ABI and probe
- [Medium] dt-bindings: phy: amlogic: child node kept despite
  parent-provider directive
- [Low] dt-bindings: phy: description omits amlogic,meson-gx-hhi-sysctrl
  parent
--

commit 2f765f3e5d0244f5aef787e166c76e048f1d3c77
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: phy: amlogic: add GXBB, GXL and G12A HDMI TX PHY

This commit renames the Amlogic Meson8 HDMI TX PHY binding to
amlogic,meson-hdmi-tx-phy.yaml, adds compatible strings for GXBB, GXL, and
G12A, and removes the clocks property from the schema and examples.

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx=
-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy=
.yaml
> similarity index 79%
> rename from Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-=
phy.yaml
> rename to Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy=
.yaml
> index 6f9fd1c953f02..0c9c5d8109055 100644
> --- a/Documentation/devicetree/bindings/phy/amlogic,meson8-hdmi-tx-phy.ya=
ml
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> @@ -1,10 +1,10 @@
>  # SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>  %YAML 1.2
>  ---
> -$id: http://devicetree.org/schemas/phy/amlogic,meson8-hdmi-tx-phy.yaml#
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: Amlogic Meson8, Meson8b and Meson8m2 HDMI TX PHY
> +title: Amlogic Meson HDMI TX PHY

[Severity: Low]
Should the binding description also be updated for the newly added SoCs?

The description still states that the parent syscon node requires
compatible =3D "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon", which
only applies to Meson8.  GXBB, GXL, and G12A use
amlogic,meson-gx-hhi-sysctrl in arch/arm64/boot/dts/amlogic/meson-gx.dtsi
and arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi.

[ ... ]

> @@ -29,16 +29,15 @@ properties:
>                - amlogic,meson8b-hdmi-tx-phy
>                - amlogic,meson8m2-hdmi-tx-phy
>            - const: amlogic,meson8-hdmi-tx-phy
> -      - const: amlogic,meson8-hdmi-tx-phy
> +      - enum:
> +          - amlogic,meson-gxbb-hdmi-tx-phy
> +          - amlogic,meson-gxl-hdmi-tx-phy
> +          - amlogic,meson-g12a-hdmi-tx-phy
> +          - amlogic,meson8-hdmi-tx-phy

[Severity: Medium]
As reported by Rob Herring on v5 [1], should the parent HHI node be made the
PHY provider instead of adding a child node with no driver-consumed DT
resources?

This patch drops clocks and leaves reg optional, while follow-up commit
"phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM and G12A support" drops
platform_get_resource() and uses hardcoded HHI offsets via the parent
syscon regmap, leaving GXBB, GXL, and G12A child nodes without resources.

Either make the parent HHI node the PHY provider or get explicit DT bindings
maintainer sign-off for keeping a child node with required reg.

>    reg:
>      maxItems: 1
> =20
> -  clocks:
> -    minItems: 1
> -    description:
> -      HDMI TMDS clock

[Severity: Medium]
Does removing the clocks property break Meson8, Meson8b, and Meson8m2 DT ABI
and driver probe?

The TMDS clock is managed by the VPU only on GXBB, GXL, and G12A.  With
additionalProperties: false kept in the schema, dtbs_check will reject any
Meson8/8b/8m2 node that provides the TMDS clock.

At the same time, phy_meson8_hdmi_tx_probe() (and meson_hdmi_phy_probe() at
the end of the series when has_tmds_clk is set) calls devm_clk_get() and
fails probe with -ENOENT if clocks is absent, so nodes matching the updated
binding and examples will fail to probe.

Keep clocks in properties and in the Meson8 examples, and restrict it per
compatible with allOf/if/then (for example, clocks: false for GXBB, GXL,
and G12A).

[1] https://lore.kernel.org/r/20261130143715.GA412731-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D2
