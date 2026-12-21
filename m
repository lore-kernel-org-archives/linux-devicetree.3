Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860456;
	b=30E89BuVO7KdD1VW+rRoMU8gr5EELhrHF1XhCLV43o9GkDT/99z8WpW1Runv2y/T66dI
	 ukSsC06Bg0lv/TLcUyLbMvABbcDcxAF0gNpdoOFdpP2NHgBqDgrs38yC6auXyiA/cbYvm
	 oYFdchnzaeZmeqoYP2cHd0uJek1LyLHb6zCfk1Bq+DnrugS0gFsrTtzLKnChlRMnCWG4H
	 45BB2LcO0JjIpGnhjrYfgPV6MuptlJxoN9GjJF11+ZMF+D7xefSQsa222jYPuc5Cb3aw7
	 3cYwYtZ9IqyyRpIYFhZzyduGZ5ScmpZMOPnuRCjLwGpz3We/Px9qbhfasN5xKy6YoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o/+rYRXHbsiTgXjSeCD5FtvSb7GJK7VpQkiwM4bnyYY=;
	b=g4JIULVjpuQrT++L8mTDUhwHTarXIkGShZdXw7qle2F024AQAyuifdUmzkPVTpxf+CvG
	 bGxHGpSKFyq3qILuic+9wkEG1ntlWeVII/09azRyeg9CKDap1vazp2vOY0fxuhtaJdMah
	 SNvLvltvGBJ1MALfz05/+y86OlGS8lazD3Liay2fMS+XzbrhJ9E5Bb9hbkOnf1/f3GRHY
	 gGUMTmh8oaVUWZ/IBql6B8SO+6ZeXtCcEsdQQjTE+Il8+dFm7gMBmatxdyYRrgmtqQcgN
	 YCY80bYxaz2WPp6LR9gj7/iipdbYUB4JipliSvzgvuRy251vNYzgzDfrBNdePBuPPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvBDtoSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF485606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvBDtoSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275BE1F000DA;
	Mon, 21 Dec 2026 13:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860456;
	bh=o/+rYRXHbsiTgXjSeCD5FtvSb7GJK7VpQkiwM4bnyYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jvBDtoSzj5H9z7mVDsQ3YHhFt4O23HlBDPOyzsiSqN/GHO0xt6PmRLxCjKtGWCCc6
	 0aeo87O1lixtu9N2dSulwWAm9qM8bL30BDbr8kcv692JCoydScPttlX/HwWBdsvYuk
	 7xL93HFh1I/WygolbeYP5hOhKWxf+7GgsyApQnZaB1S9X5qLW+TSu1nIDa0zmKyzES
	 sFZp2kjK3siWiPMPIljCzyQ2hnNN36r4qA/nSY4S+RSKTjHlW342O6uXJdsTaEvsOu
	 BVvagpKqWxKMnAMdeNP9vg+nDKP27Wt1JjM9YSlECKVBBOzrv/G7Q+LarY+Fv7Ns1h
	 htv3bpwhOeDmw==
Message-ID: <sashiko-outbox-281728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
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
Date: Mon, 21 Dec 2026 13:40:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: Exynos7420 host and bridge clocks placed on
  PHY binding
--

commit 99332b42f6df728e0c8121de0dfed186db7a5a28
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC

This commit adds the samsung,exynos7420-usb2-phy compatible to the Samsung
USB 2.0 PHY binding with nine clocks for the Exynos7420 HSIC PHY, while
disallowing samsung,sysreg-phandle and vbus-supply on that SoC.

> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml =
b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605a82e21..8c7e20ef802de 100644
> --- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml

[ ... ]

> @@ -32,17 +33,34 @@ properties:
>        - samsung,exynos4x12-usb2-phy
>        - samsung,exynos5250-usb2-phy
>        - samsung,exynos5420-usb2-phy
> +      - samsung,exynos7420-usb2-phy
>        - samsung,s5pv210-usb2-phy
> =20
>    clocks:
> +    minItems: 2
>      items:
> -      - description: PHY module gate clock.
> -      - description: Reference rate clock of PHY module.
> +      - description: PHY module gate clock
> +      - description: PHY reference clock
> +      - description: USB high speed AHB bus clock
> +      - description: USB high speed AHB to AXI bridge clock
> +      - description: USB high speed AXI upsizer clock
> +      - description: HSIC PLL output gate at 480 MHz
> +      - description: USB host clock at 48 MHz
> +      - description: HSIC free-running clock at 60 MHz
> +      - description: HSIC PHY clock at 60 MHz
> =20
>    clock-names:
> +    minItems: 2
>      items:
>        - const: phy
>        - const: ref
> +      - const: ahb
> +      - const: ahb2axi
> +      - const: axius
> +      - const: hsic
> +      - const: usbhost
> +      - const: free
> +      - const: hsic_phy

[Severity: Medium]
As reported by Krzysztof Kozlowski on v3 [1], are ahb, ahb2axi, axius,
and usbhost actually clock inputs to the HSIC PHY block?  Requiring them
in samsung,exynos7420-usb2-phy locks host-controller bus bridges and a
host functional clock into the permanent PHY DT ABI.

The ahb, ahb2axi, and axius gates are bus-interconnect bridges for the
USB 2.0 host controller, and usbhost is the 48 MHz host clock.  On the
same Exynos7 SoC, the analogous AXI upsizer clock (usbdrd30_axius_clk)
belongs to the samsung,exynos7-dwusb3 node in exynos7.dtsi, not the PHY.

Commit "phy: samsung-usb2: Add Exynos7420 HSIC support" only touches the
PHY's own register space and PMU isolation, not the EHCI block.  Both
ehci-exynos.c and ohci-exynos.c already enable host clocks before
phy_power_on() and disable them only after phy_power_off().

Should ahb, ahb2axi, axius, and usbhost instead be described in
Documentation/devicetree/bindings/usb/samsung,exynos-usb2.yaml and
managed by the host controller driver?

[1] https://lore.kernel.org/r/20261221-educational-stirring-meerkat-a06aea@=
quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-phy-samsun=
g-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com?part=3D1
