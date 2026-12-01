Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156875;
	b=A2bxthDhDz2A5hDvDMki2vuww2CmHSu8FWev1W4OOPo7bYJT+nMA68lLHXUjUigcuNUe
	 mi8UUQN+XhkGcagA4MmywjzW+yBBUZ/R8odmZX3ZA8qM9bvbyA4IhtLMFNq3TQa5/2pNM
	 uH7GHu0y5wm6EpSKJ7fmausTa+RTNPSbO0end9AUqcz3OYD+DDgH+V/yy4v3E9eLzg2Qx
	 dOTfkuf6vgKU4OQfnO+X+69vnfxbOF2nIssEg0cbXQdpIdifcxlK9TqKSUdwvfVrpQ4n+
	 mcdSCGmXPydzQ5wTE2m4zGBVvV34iuiQ/p7Tx/HZ0Qn4C8U9yP5pjAFfEuagun9ZYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NFUTR9pq76qcZvRby2NGMOP1Kw+P/A9AJ4MuMEMBAKI=;
	b=MiYNEuX+Eu87PtfmWiIFkeHK4uUZ/V8k7ZPPRy8oIieD8EIVaAOAuaU5noAKedQCukKx
	 0NwxfYDmovZzVfBg6oL0b80uZqLxo+2B6kARUtM6NL2VotlMhMd58Nr7ZtcPFA7e3jtJB
	 iKBKJdLcj1sMhS0wyA5Mo6lRBkUX33Yrj3xFJERqjzRLwyKUJIClCO44j+DLCh8BOh4Gz
	 wCDAi30WjTVOdEcna0xHojpwnns3/PP/w+KY23o7GVjrSwPKdv8vemvHtZmF15EL8A5+u
	 v1MM8JRU31Z1MR2x1rSFhfLc6MUuzsImc2BSVnVLUrfTDWNBNtGxqtP9uykSwCDDgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYbmrFcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BEA606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYbmrFcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7348C1F00893;
	Tue,  1 Dec 2026 20:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156874;
	bh=NFUTR9pq76qcZvRby2NGMOP1Kw+P/A9AJ4MuMEMBAKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYbmrFcEfBkMEpJ3IQtZxWmxwtVsuKjcRzQRn+4iYttvfww7pBmdJ3sLBYW2k/lcb
	 c2IuVlXuNnnNVX0wcobtmv/9fgSXtu0DOzns8s+6y68+BzJZjLgpProkIc3xnn5FiN
	 m8mUtGv6wvyjtnWfY0JPTPiyIKFnYTjJEVsrP8L4/D7WohoGr3cACcL3qz0uJS7T2g
	 efMXe0rub+3vRzPRFgSFqFGJqHvpXOfJiFQyyFQ8bIOgh/Fo7+NcKku7aaklSmVQKL
	 VlesfUZeQ9dzuyOyLvJFJLOXR02+G0i7r3zt2apJc9UVMvcTTXkJ1YedfoDHP1ALX/
	 duoNMlZP+2cUg==
Message-ID: <sashiko-outbox-244202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add #phy-cells
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:27:54 +0000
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
- [Low] dt-bindings: soc: amlogic: missing phy constraint for gxbb and
  gxl compatibles
--

commit ea6ad9b4381c3ce81b3b9f7c71af326d4010fd03
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Add #phy-cells

This commit adds the #phy-cells property and SoC-specific HHI system
controller compatibles for GXBB, GXL, and G12A so the system controller
can act as the HDMI TX PHY provider.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index 285edac4c0821..f277e22a98ffe 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml

[ ... ]

> @@ -80,12 +93,14 @@ allOf:
> =20
>          power-controller: false
>          phy: false
> +        "#phy-cells": false
> =20
>    - if:
>        properties:
>          compatible:
>            contains:
>              enum:
> +              - amlogic,meson-g12a-hhi-sysctrl
>                - amlogic,meson-gx-hhi-sysctrl
>      then:
>        properties:

[Severity: Low]
Should amlogic,meson-gxbb-hhi-sysctrl and amlogic,meson-gxl-hhi-sysctrl
also constrain the phy child node in allOf?

Top-level properties defines phy as a bare type: object, and every other
compatible either constrains it to a PHY schema or sets phy: false.
Leaving the new GXBB and GXL compatibles out of both rules allows
arbitrary unvalidated phy child nodes under those system controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D2
