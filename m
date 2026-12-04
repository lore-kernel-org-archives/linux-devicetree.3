Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359304;
	b=MxPa4WkrD5WFpewUS6BFOBs8FeuR4oENGmaW3frpdD1zuf2wR7o4KRSO+UgtQr+VTpx6
	 LncAEAd+ShZedNK6tmr4CCIY8swWtW4S1K7d6pLsTkZElmd9G1ZGkQ3Vydm0pmaY5Gsxr
	 C5b044MHpkj5FpKtmGi8jfFMF93t2JWFrMGuLny3jIoEC+yGe6VDfkh/Qa8zQQf3Kvgup
	 j0Pz8inXQsJsbaGiW5ueU5dtBXvc+usE7HHSwpl45kTDA9mdlG1HLHysnFNanzEjUuu8r
	 sduYGv8qBZR5fvwwpCO511rb/TXpzlfUl+SHa6JtUfNDW0w9F8e/t8uj1dkaZdP1IIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1Fn08F5y5TvFtJj/eyGSAJTKQuyVVybuWH01OKS3uHk=;
	b=CF7vBndr4p6fX0v32BFlyyU5seUkZV5K3WfJLrHsZslvujp5o76cygcHL5Pe8cAmk+C8
	 rmxS0HdFyctOipsQkHaFKZI8XYqnJohnr4ZuyCd3duXTyowLRDUycB5MvpDiFVafmdP6X
	 0e2ACKaWHUsZI6BngnUFxXmCszp9HLUGX0QYQ+UZsB4as6UGiAWGxQkJdIoCdc2TW/dnQ
	 drNlZleQWICs+TFV1nvBI5ZnSrPIPHere14NvuxGXH+8ZN9vymNYN1ZiGJ61/IW4BL5cg
	 H7PEYSTX4rHVbKiFbBI5vom22ulzJLkJBjHJrRwxhYf2olF80hGeXJpE+Dzpz+fgpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLNI75ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DD6606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLNI75ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9ABC1F000CE;
	Fri,  4 Dec 2026 04:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359303;
	bh=1Fn08F5y5TvFtJj/eyGSAJTKQuyVVybuWH01OKS3uHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RLNI75uxKKQKoG+3kaLUiDCnjnf5NFgsy6lD95QCi+H1sME+WYZBY6lLzuEk8krXg
	 tL6AnMwDLv7R+GX/EeWf1DvcZkk6j9oYz9+ilPmWl2NVPA2U2JFIT4Z1NIWAsSRGKW
	 W7jiYE6zeZdxWcc1PbmY8ULZkebgTybjL6HBDgcn7QACmAyqO3UEa5Mk1/Z5Adwp+B
	 tTO/6ZTtnq53j1+NZspHrcZtCMNTLNHbUE4/KNixgFW0soug1JKTaGcUTIDx+XDm2x
	 88lNSK3xjUlOCywbswyUpeOSb4nK/THCvmNbtxseqiMS3uzeoBnzEDtUVnif8LzAKe
	 k8iOMxodjRsVw==
Message-ID: <sashiko-outbox-249101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/13] riscv: dts: spacemit: Add K3 eSPI pin group
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wang Yang" <yang.wang@deepcomputing.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204042112.2985112-11-yang.wang@deepcomputing.io>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-11-yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 04:41:43 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] riscv: dts: spacemit: espi0_2_cfg missing /omit-if-no-ref/ in
  k3-pinctrl.dtsi
- [Low] riscv: dts: spacemit: commit message omits hardware context for
  eSPI pin group
--

commit 573b76a43a83fcb0efa8f4f16e5cf89723836fe3
Author: Wang Yang <yang.wang@deepcomputing.io>

> riscv: dts: spacemit: Add K3 eSPI pin group
>
> Use normal pull-up explicitly and describe 25 mA drive as DS10 at 1.8 V.
>
> Prepared with OpenAI Codex assistance.
>
> Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>

[Severity: Low]
The commit message reads like a patch revision note rather than a
standalone changelog.  Should it describe the espi0_2_cfg group being
added (pads 91-98 in alt function 4, pull-down on clk vs pull-up on the
other pins, and why 1.8 V power-source is fixed at the SoC level)?

> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/bo=
ot/dts/spacemit/k3-pinctrl.dtsi
> index cb4f4f4e33aff..90f2de7a5c07c 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -11,6 +11,30 @@
>  #define K3_GPIO(x)	(x / 32) (x % 32)
> =20
>  &pinctrl {
> +	espi0_2_cfg: espi0-2-cfg {

[Severity: Low]
Should espi0_2_cfg be marked with /omit-if-no-ref/ like the other
optional peripheral pin groups in k3-pinctrl.dtsi?  Without it, dtc
emits espi0-2-cfg and both pin subnodes into every K3 board DTB, even on
boards such as k3-pico-itx.dts that do not use eSPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204042112.2985=
112-1-yang.wang@deepcomputing.io?part=3D10
