Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157176;
	b=o8pgrTudscO06n0BgbfHTPDmge9GT9gMPi7dl/VgqB8WyqfIhYHxH1HQOsLSU58QEd9A
	 j0tdAINd2bE2TKiKeb9L6lr4oJXOG5g8Q/lsEqQ++IFsl8pscOvFQE/429uNsJG05VXQ4
	 EM17vvrfnnoj56k3XsjMTszYNrnBKNnuZlwhNPFJzOGU0afc/lUzKkD9pS9u+MjT9Hlwa
	 TaL7QkUccEomxGvaUvk6FFpsdo5swwHpUFk75SiZnOmr6jk2nsi7NIyjhwScOBoLFBh1t
	 3V2xCjQBRfmqy1RXMj/nWM1nXhe4CLoF9hvYq2NXXwUA6McNB3FUzC80V4AK+tfLb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KDgoBuop+SxDfrwbKbjCT0T6nt2tP+8dn+Y42TOF8Sw=;
	b=FU2HLtqNQz6wUsUejl/ztijJp+qJGa9oJwPckaw1+UBYvR2UWEmAwgG21WncmVuWIa7c
	 SOkUKfFC25rFqaAKVqABDS+3a6cKZ9lItj4ITfH8y0WLVad4N7GzvtLxLFKeCi1n4JW5q
	 MaTFd8hyjoABsEpMJ9JOvPADioCU5EJlqv6vr5+jQEFulRiBp5OfaKqlGqnVvhee6ORIs
	 FIYPBV02K1dTh4xjtLMltpot4TVuCRet4vuw0jA6CHoT4wkfKkOx7p+85SwATSDOrHngd
	 nWmA+1PAaNpeKCiLan05Xk2qJJ9slZxI1py+/SHhsOtXpTKFTZYAYPW79QcmZYNgziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INT4HplM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D354606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INT4HplM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65301F00893;
	Tue,  1 Dec 2026 20:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157176;
	bh=KDgoBuop+SxDfrwbKbjCT0T6nt2tP+8dn+Y42TOF8Sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INT4HplM9N2NjqoxMtFoa/uYejgAQgR7FiRhG1qAWBHsiH/4btZNzAtHTYCUnFNkk
	 bL+yqLUE2etut6ukyrDbr1uXIq+x4nTIxVc2USp7DD+smElXcmiuqXN5ZuxtR7oiIr
	 AKb7Aykm9I5wUIPnyY1v/k1qv5rNxSL+f9PO5luw5BoR4p2nqAWzVdehlCThmpYs67
	 9azb7mpw2tce4TiF9WP/ROOs90fJ6Kx2ghyeu6n7wiXzXxQ//4NeBT/neW70fMc0fE
	 AzwTWRXUUbg7+OeP00uNB5t+L0vJravUzo//NEic4XykgRKptAY457MLY7H+RjFnA5
	 LOMKh3m8WSD8A==
Message-ID: <sashiko-outbox-244207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:32:55 +0000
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
- [Medium] arm64: dts: amlogic: commit message does not match actual DT
  changes for GXBB
--

commit fcf18238b263f550f0b3a77c5b8cea3949082c54
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> arm64: dts: amlogic: Add HDMI TX PHY node for GXBB
>
> Describe the HDMI TX PHY as a child of the HHI system controller, with
> the amlogic,meson-gxbb-hdmi-tx-phy compatible and reference
> it from the HDMI TX node through "phys".
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boo=
t/dts/amlogic/meson-gxbb.dtsi
> index 5c2fe9dc4f807..1e724958f4c57 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
> @@ -316,6 +316,7 @@ &hdmi_tx {
>  		 <&clkc CLKID_GCLK_VENCI_INT0>;
>  	clock-names =3D "isfr", "iahb", "venci";
>  	power-domains =3D <&pwrc PWRC_GXBB_VPU_ID>;
> +	phys =3D <&sysctrl>;
> =20
>  	assigned-clocks =3D <&clkc CLKID_HDMI_SEL>,
>  			  <&clkc CLKID_HDMI>;
> @@ -324,6 +325,8 @@ &hdmi_tx {
>  };
> =20
>  &sysctrl {
> +	compatible =3D "amlogic,meson-gxbb-hhi-sysctrl", "simple-mfd", "syscon";
> +
>  	clkc: clock-controller {
>  		compatible =3D "amlogic,gxbb-clkc";
>  		#clock-cells =3D <1>;

[Severity: Medium]
Does the commit title and message match the actual changes in the patch?

The patch sets the compatible of &sysctrl to
"amlogic,meson-gxbb-hhi-sysctrl" and points &hdmi_tx's phys property
directly at &sysctrl, rather than adding a child PHY node with the
"amlogic,meson-gxbb-hdmi-tx-phy" compatible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D12
