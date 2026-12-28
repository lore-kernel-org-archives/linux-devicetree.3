Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479552;
	b=FVqheubngDqPmuXM5GkSlBWD7q+JDDPQ47Yu9K+RsBW7RgsgCBpQQAVXGkXXpZXCEVum
	 GXVbXLM3ThpEp4Jtcf/ZCsbe323Ct0+2Qqug6/dH2KEBuixj48dTYRLHa8yhDCOaSSokT
	 sGykFrJrcAZY1aysIaxA/HpluwIT/7ljhBuK5AaQS6SqOxXWJu2J6NsdHPKDl7R+dk2Yd
	 KvGNH7nGaHF7vF+jbtsyyQ2/VpZtWlfyGIn0WKK4rQYSsObOFeziAK5tP0BT+KW9Lebv4
	 iv+rXgp3g0z8DCqT16fTzo51tRwwK5/dd/+A90cqFSS0jhbWJQOqaRosHJegnYXYgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7lyLUd9g3Gy/iE3JvnPk3//rUkL0UxA/qLa3AyXCsbY=;
	b=vJbrneJWGtI/LbYy4XfRFIk+w19+8+aKf3zW4pXdhpA+zpR0ZQppmyhdbrQxjHElxjit
	 j5xMQhzfhePj1LULf3KAs3ZH9Ow141ibuyzZym860M/Y4l0AStM6HD6hP2xU2FpAJ2CbA
	 50RlqI6wJRZ9NhO/9vpr+bUcomCwFcGCNcBgzRLU3vPwh/r8ldGJvXIckcIN/jB2p4/V/
	 GL5IoDdwv3P8JUtGa4qPbfklKN3RPtowKUnFVv2iPi0GCF7G531t3sVQ0wmFcJeisNzXY
	 DirKiIMbQvIBhpZDXo5/JhEYtVSYu6+BjlMnqySjkYt5UeTDwUtrmTxa8mJm55MzFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmgrAoqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9F7606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmgrAoqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65021F000D9;
	Mon, 28 Dec 2026 17:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479552;
	bh=7lyLUd9g3Gy/iE3JvnPk3//rUkL0UxA/qLa3AyXCsbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GmgrAoqRVzAI5X8CndLWBf9iSWo3+famtCwN8MWtN/uzIaUWiNrYewM+akXZcrkjS
	 ENkJCIaSlQKWuYjTyB4B3s1Ef+iHYxR6LpXCW0oM/XgiUCVvm6O/ZtkFody4CKFH/2
	 upQ+5jDoLQXvCBnKU7+vYX2Bf3cnUc6GO+ZsvLVY0JyVYUuqoKKrVpBR9VLxTv6lEu
	 i4RawZg9Zq9o5Brrc04xRxdZFTM1rJYuAHy/rjo+w4wNcA1I6qG2KFjWwPO49zm9pB
	 0EM3wpuPEokT+BudevxmwZZo4/v06tVmrLXPl1ARPofqjcBuXtvlzovVJjgzNLC+xg
	 RnyWVfI25kpFg==
Message-ID: <sashiko-outbox-290681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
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
Date: Mon, 28 Dec 2026 17:39:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: soc: amlogic: allow addr/size-cells on variants
  forbidding hdmi-phy
- [Low] dt-bindings: soc: amlogic: GXBB example mixes G12A hdmi-phy
  compatible and size
--

commit c24206658768db5f6673ab978694bcd78b192d7a
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Add hdmi-phy child node

This commit adds an optional hdmi-phy child node along with #address-cells
and #size-cells to the Amlogic Meson HHI system controller binding, while
forbidding hdmi-phy on the AO and AXG variants.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index 285edac4c0821..137d3b6aad9f8 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml

[ ... ]

> @@ -80,6 +91,8 @@ allOf:
>
>          power-controller: false
>          phy: false
> +      patternProperties:
> +        "^hdmi-phy@[0-9a-f]+$": false
>
>    - if:
>        properties:
> @@ -104,6 +117,8 @@ allOf:
>            oneOf:
>              - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
>              - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
> +      patternProperties:
> +        "^hdmi-phy@[0-9a-f]+$": false

[Severity: Low]
Should these two blocks also set "#address-cells": false and
"#size-cells": false?

None of the remaining allowed children on the AO or AXG variants have a
reg property, so a DTS specifying #address-cells and #size-cells on those
nodes triggers a dtc warning (check_avoid_unnecessary_addr_size()).
Forbidding both properties here would keep the schema from accepting
invalid nodes.

[ ... ]

> @@ -155,6 +172,12 @@ examples:
>                  clocks =3D <&clk_vpu>, <&clk_vapb>;
>                  clock-names =3D "vpu", "vapb";
>              };
> +
> +            hdmi-phy@3a0 {
> +                compatible =3D "amlogic,meson-g12a-hdmi-tx-phy";
> +                reg =3D <0x3a0 0x1c>;
> +                #phy-cells =3D <0>;
> +            };
>          };
>      };

[Severity: Low]
Should this example node use compatible =3D "amlogic,meson-gxbb-hdmi-tx-phy"
and reg =3D <0x3a0 0x10> instead?

The enclosing system-controller example models a GXBB SoC (using
amlogic,gxbb-clkc and amlogic,meson-gxbb-pwrc), where the HDMI PHY
register block spans 0x10 bytes rather than G12A's 0x1c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D3
