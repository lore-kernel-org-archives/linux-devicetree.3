Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740274;
	b=0KKrWBcksU3mEsZDpIlWeNZi0RNlOdNGPAtXFLzZo5NjB0TtjJEkZByA57B8E+/lrRD0
	 3GxaEq8ugAosQTa0wKHfeBTRKCo6phvo0JPNXh5Isi7R2nzGdOAfgOGUQRe+SaGlppFul
	 JTo7vWH81IK8nPb6M/UFLNLNpxH9PrkDDFczCfAD9tXZ66N+dQb2n+hwlF3JPFs2bUB81
	 aa0g0XT4V6jFXXVGBbz7wk9JzqlpmBl769lHNIRGNOhEWsmiaFgwaaYE1q/w0xbH7eOVO
	 D4JG6u90pEM2TGLAW2I+eecxN6omvmDLW8xT/9oi2hQWpxldRP2K1alEfdF29RHIKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VDzzOuNMSH9/NN+h06+fzELjHiuDENc9LtsevGqYZBU=;
	b=bCLPoMxMIyGVqBhMid6+DRZEtUxT+EoYtpTqGPEXdWajtjFkbyofd2ytovAHc6JuQ8nV
	 SbnsilZIGoHVbAU4tcchcDXTDYrMFoghCqgyoZuYDFQl3V/DwdQDyWMs+cPqiu2J+2Ynu
	 5KwDj88XB9Dmd9QDTq/Eo35bdrDliqRPoyTUGBox7kx7PmKnyp5PgZBZ0F2qwEdONH6Mf
	 eGwHk78RPoqDwC1rjCUWwIOx7rYuNN5+ov55yYNK3dMjmQW6jqxso4E1HIDgVviumqL/x
	 jz75chrZWQCLm2zUSuoOydMOeXa5ZhXRJEUo3c5/6EZeLHHRLnCQNs6rjdh4YMhM3kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1tgZgic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5F3606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1tgZgic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52191F0092B;
	Tue,  8 Dec 2026 14:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740274;
	bh=VDzzOuNMSH9/NN+h06+fzELjHiuDENc9LtsevGqYZBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E1tgZgicY3jH2v0dSmtY9XVb1uaATPT2LRthbsm+p6V89pLcLMEABDxfPpgv+k7F3
	 AL5S2ExaNQ7zZETUFrQ45n8gYrDC04v2VhBuPDhpivUHHb9f865jB9u895mXnfzLRc
	 x4FNbQE7UVK3QdMHK81Q0G3kuHmY3RdlubtSl8vHTCEwwxekW9HLanBcl3X8XhVOFr
	 fMTvdWp4EblLuDkt3GRV8a3a+poZw7WOtI94IyLpZq7Pn9BzCeZ4DMI/4T+qty/Yni
	 2IygC5FvFOdlsK4PCHSPkUXM+XgpgIDXTCVdQQJ9TyEzGxWLDv2TsjvPCLWLxHgrsJ
	 7RYLjuU3Lw2pA==
Message-ID: <sashiko-outbox-256753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] arm64: dts: st: add TAMP backup register in
 stm32mp251.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-8-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-8-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:31:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: st: use generic syscon node name for tamp@46010000
--

commit c703cfac77a4275f3cb24bbfe3658d9e67712675
Author: Simeon Marijon <simeon.marijon@foss.st.com>

arm64: dts: st: add TAMP backup register in stm32mp251.dtsi

This commit adds the TAMP syscon node and its nvram child with fixed-layout
backup register cells to stm32mp251.dtsi.

> diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts=
/st/stm32mp251.dtsi
> index dac3d2d23ff00..9748834ae9de9 100644
> --- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
> @@ -2242,6 +2242,37 @@ rtc: rtc@46000000 {
>  			status =3D "disabled";
>  		};
> =20
> +		tamp: tamp@46010000 {
> +			compatible =3D "st,stm32-tamp", "syscon", "simple-mfd";

[Severity: Low]
Should this node use the generic syscon@46010000 name (keeping the tamp:
label) instead of tamp@46010000?

Devicetree node names should be generic, matching the sibling
syscfg: syscon@44230000 node in this file and the example in
Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml.
stm32_tamp_nvram_probe() looks up its parent through dev->parent->of_node,
so the driver does not depend on the node being named tamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D8
