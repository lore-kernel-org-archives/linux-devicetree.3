Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348411;
	b=LBtUHoxZBzCK2IAbrja3hz3Jog40SSIAOmGsPiB0M2oPcAumty7hVva7W6wFwVmg2L9L
	 5gTThxYbrhlmwXW5GwUDchL6DXvO+QdJnOc4EOMFavg0wEXdSQ70IxiONva6EI/rjZ86k
	 L2q12w6WsYgax4Ysm1sgIoU6Uv2RI+/Zym1i2vWNzHC/QwjqAytkUCIvJk0n752KjCnPv
	 bT3RKAo2szy715fljv6L4HlgLika3uC7oqjdXXxFFkRRSu/BE+fr7AIVFpFGt3rmqXhl4
	 rCmz+fKTbtN4ztl8VlrA+FHCbcT1h7lnWb4+nQiZiEq75olZ8BfPqVI13T877NLa0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Gpu1Xp4Su3oEzLamhVANb09DkNZO2sTfncQGMPA5uc=;
	b=eZVoGulSxV2mwjZHLUIYcGjT24XnOvYIPzWyxspzl+iIzxckODW5xyTEm9z6Ntqoy9YZ
	 U1gvF/BLRocvsHNMfHI9I5rtFuh6Q5mvxmQGhJET4Qy//G/SV1UactrmRaAONQvqIEp2Y
	 WII9/mU7IAUSo8g2T21YSYXob4BdhoZiFLpVgaBbf4n+0epzqmOWr8UTJIDLQXN5uJ8pj
	 8OoQzxDwoCP8Ijeruqtm90a8o75AxYi2DlEVqjXlPJ995TfL0uC2uj0+YsPq+acNZ3BR7
	 V8atTOXxSxHq+ZQlIeThQALFgLAe5jSvkRbtMqaZdurL7lnEYyT14cC+gJBz1VYU9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cm2uka52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE451606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cm2uka52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477E01F00936;
	Tue, 15 Dec 2026 15:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348411;
	bh=1Gpu1Xp4Su3oEzLamhVANb09DkNZO2sTfncQGMPA5uc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cm2uka52juk27jQehIxcU43eaVnE6DBWu8fnN4flP1qvee82eHXk87PFPdNhk9mDE
	 dhDuUfTIHDWNcJxrccNuPPiHlR2ybwQF70/GXC+ULFN3P3NpJsP6VgAw8xKONcEkKz
	 F4zsJoCVKfIRnb5ZouuAbidt6Jybcur8XH8+MoyXZWyNQL3DSdRZu4BfAjIXZhl3KC
	 S5TGBhfB+QUBK9A7GatZJFrR5YN3OjRqwayA3n8pdcWrwZ8NhbBHlotW+CiwvcuCXI
	 BshOO4A7rujVg3qpNhBwttauQgU5go7PcGv2cT+CCudHg3EoRBjLnJ4yCT8RT86mTN
	 r8aYNQeayFcAw==
Message-ID: <sashiko-outbox-270947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: soc: qcom: eud: document the Seca EUD
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
References: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 15:26:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: soc: qcom: eud: missing allOf path constraints for
  qcom,seca-eud
--

commit c7070f90806f63c1ef0bc960f260f5ce53675ad1
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

dt-bindings: soc: qcom: eud: document the Seca EUD

This commit adds the qcom,seca-eud compatible string to the Qualcomm
Embedded USB Debugger device tree binding.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/D=
ocumentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> index 03de2a542478c..721f7ff2a7798 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> @@ -19,6 +19,7 @@ properties:
>        - enum:
>            - qcom,qcm2290-eud
>            - qcom,sc7280-eud
> +          - qcom,seca-eud
>            - qcom,sm8350-eud
>        - const: qcom,eud

[Severity: Low]
Should qcom,seca-eud also be constrained in the allOf rules for UTMI paths?

The top-level required list only enforces compatible and reg, while the
allOf path rules only match qcom,sc7280-eud and qcom,sm8350-eud.  A
qcom,seca-eud node with no path child passes validation even though
eud_probe() in drivers/usb/misc/qcom_eud.c returns -ENODEV without one.

It also leaves the legacy top-level ports property allowed on this new
compatible, permits both ports and eud-path@0 together (which both map to
chip->paths[0] in eud_init_path(), silently overwriting it), and does not
require #address-cells and #size-cells for eud-path children.

Since include/dt-bindings/clock/qcom,seca-negcc.h defines both
NE_GCC_USB31_PRIM_EUD_AHB_CLK and NE_GCC_USB31_SEC_EUD_AHB_CLK, should
qcom,seca-eud be grouped with qcom,sm8350-eud to require eud-path@0,
eud-path@1, #address-cells, and #size-cells with ports disallowed?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-seca-eud-v=
1-1-d8ba3e2eaab3@oss.qualcomm.com?part=3D1
