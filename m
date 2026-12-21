Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814066;
	b=cUIXAPB9BHelJC7Tku0QR1fE7Yhm37fpIkFfXb/AiH2DlmHIOOgVA47VqbHGHomKrIAU
	 1G3VMuX6LCKLIJYu6clhXtcSdPuSqWthA/5APH3fCVkUD7WE7wtZmChPuOsmozQAaN9wZ
	 Zjg44TgYHl79yD4vbkM0jvUfnglOUfQVMxqgJA5aAVuF5RKTX9CE5N5pqfy7mDUPje/BN
	 NPNctVISktGEAMSit1VdpPnBrwRtKK6Z1dJIKum6aYp6nCL0LXhjgBvyrnJtOXtoJ54CW
	 UFcVHaDwY4mFw6Fv+yMSmUW9VZKGV41ng5zFnMOibcAC+ZFBELGSpuiNgMyLoqJohiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+e1jg24TjJxx2Ax+q9cUKuDhVTN3kuZ+bOHWte2hFVA=;
	b=BHZLt+UnMWGZt00vUoc7hIvWL3Bxv6cqYkmqhazPEXi5LddDKRyCmF3We3+ADkjSfeca
	 M/boBpjQ6+sdJjwO9ytbdYqh3zkN1bzSXj+AUt1amgz25zuDCyNxQzAnlZgNhHs2ae86+
	 aykbWqMl8NUfYnbzl66MbvlSdlisv+g4rME0tm5kE1EnHd7hGOWu8M2nAo5UHrEuBSc12
	 FPHqlyWIg3ahe4+tJJ3c7W1FD0Ibe37tK9xRllVJUqvyFKfnA7QSR+tICkkg+uGEBRMOj
	 vunNDhJKy8tkr+AlCmsvr5SzRu08elLoDAfsecz/QkJVMlhR91ft4Xsj364hJv9WhlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHxzPUbq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD2B606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHxzPUbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455921F000DA;
	Mon, 21 Dec 2026 00:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814065;
	bh=+e1jg24TjJxx2Ax+q9cUKuDhVTN3kuZ+bOHWte2hFVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cHxzPUbqsdNugtBYrE+VapWRnZJA5Nplh0Mxpn3obqnjfTX0DnbCMly/V6fNGzCNi
	 F5ERfk9coZefdehpuqJR7ic2vThg64q6M4+8ZDDa7qCYTNRU3o99Tw+eeOqegVn6SH
	 LHx4VrJ5dobMOdz2pHZd5+mQowYyfrpn5khySaOMHceEX1btyiJtuNtgnTiGNmFDRt
	 rM5jobUDQX48tFKRRKerUa9x1aD+qZ+oDPehd52YSo8WOVnPMcQEJFvWbBlHOgMH5m
	 CWLtIp0wbEzra8tgtfkBweYA34hugCBPMNv3ct7oVOu0kIfOYDFdbv/jxlPjlaJZ5a
	 +iaO3pcE46yUA==
Message-ID: <sashiko-outbox-280781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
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
Date: Mon, 21 Dec 2026 00:47:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: Exynos7420 host and bridge clocks placed on
  PHY binding
--

commit bfff4d3d8565513f7b4f491029431e7c8d3807cc
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC

This patch adds the samsung,exynos7420-usb2-phy compatible and defines a
nine-clock interface for the Exynos7420 HSIC PHY while keeping the
two-clock interface for older SoCs.

> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml =
b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605a82e21..0caf417dd8393 100644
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
> +      - description: PHY reference clock (12 MHz on Exynos7420)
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
Do the ahb, ahb2axi, axius, and usbhost clocks belong on the USB 2.0 host
controller binding rather than samsung,exynos7420-usb2-phy?

The HSIC PHY is a register block with its own phy gate clock, whereas the
AHB/AXI bridges (ahb, ahb2axi, axius) and 48 MHz host clock (usbhost) belong
to the host controller.  In the same Exynos7420 CMU_FSYS0 block, exynos7.dt=
si
places usbdrd30_axius_clk on the usbdrd controller rather than usbdrd_phy.

The Exynos EHCI/OHCI drivers already enable their clocks before phy_power_o=
n()
and disable them after phy_power_off().  Extending samsung,exynos-usb2.yaml
and the host drivers to own these clocks keeps them active across the PHY
power sequence without baking host clocks into the permanent PHY DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-phy-samsun=
g-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com?part=3D1
