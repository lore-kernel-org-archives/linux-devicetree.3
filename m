Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156626;
	b=XCR8zC7XL0sRKmJBeZRhSO9mN/22uUApnyMGbRlxrXG2DoGRX256MqjzyVN3u30y7OO1
	 CFYQcjWvNva3TiiJZ3tEzSxjzJjRudu8Qt4IGyzE0R1s/ZrwzSSoN5w+RgKVu17N/Yr2B
	 8y3PKlMlafuCji7QVmRGa2SbzQRg/yJFLjSTVdcblxOSRjG4TPHDVyKAnKFQUX72hVdPH
	 DIAy0ZWwEGRMaZMx6RAfCIrfro540bOCYXX8IPzZuu3nGiQv8oDINjpCzW19uJe/vWBvZ
	 w3kZyYk/F6eRF0rESoiCGtLApEzs6FzNiuV02U23NKgoXHSKB0UcPxEPjTXEgrItmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jFvAt8fESCLM/AQ9YDMM8VVPTUwSWIYteEa0sRhwx3M=;
	b=3yGXwCdFulhciFyewEnCwxwTHJd2xZuoXGo9MbPpg25yTkCcVzqCsdO+goSKY9fqFEKZ
	 0W00BO/tdD9/d6MS4dULo2qq+jhQWmFaYajlPIoUOZhh5Xn7SEBLa5sxcJAYBylqhf8oK
	 31DGd9npdulc2+5lI/joPwfliHSOCNZrlBEdktFzkp/Va+hUVw7PK2owKaM1hY9VuEb/s
	 LmTgWVWOnTinTiR38qPj2c7BxRdsBORQkR2fSNfdr7TdrsqYel2LCURbXETNuT25PXISE
	 37AwFszxWH61NIx7xbYyZeJcEUo9QcjPLQwQELCBvOjp9uETnQWZguCOcQ3CR1oCmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2XeSW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E679E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2XeSW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DAA31F008A0;
	Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156625;
	bh=jFvAt8fESCLM/AQ9YDMM8VVPTUwSWIYteEa0sRhwx3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oz2XeSW10IX1sD2Jds9nOglF3tqWNPiIze7TprnP9giAmX4wZeBP+6CsrwuVvR4ii
	 IfTqZVBWaCGik2HIV5jkVMUMgyUhKzD4g5Hl8mfafrQ11ZdnJQrPmfV6RguCpKuid0
	 FlHen1s2XFAFxYcUHPs7UWMf3RliPa/tILyrH1Q1YVVKw9/1NMahHuRIRG6nrA5prj
	 g00WiZkG0VAnVoh12XrV1R4Rftg643YSg7yYxokc6gDuORFcueLEMGW22hQ0Jipd0i
	 vD8sVw9+5UBDN+cFxq7WeyZTrQfy9YUk1rnyd/IiVDMP3EvSy7OdX+/lDQfjhm/+p9
	 cPsVEfKk4jpGw==
Message-ID: <sashiko-outbox-244185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:23:44 +0000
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
- [Low] arm64: dts: amlogic: commit message does not match
  meson-gxl.dtsi changes
--

commit 3490bf7a4edff94ae1e24c4db82e69d58e461eaa
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

> arm64: dts: amlogic: Add HDMI TX PHY node for GXL
>
> Describe the HDMI TX PHY as a child of the HHI system controller, with
> the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
> it from the HDMI TX node through "phys".
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

> diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot=
/dts/amlogic/meson-gxl.dtsi
> index f257fe3860f78..bff4fed29c537 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
> @@ -328,6 +328,7 @@ &hdmi_tx {
>  		 <&clkc CLKID_GCLK_VENCI_INT0>;
>  	clock-names =3D "isfr", "iahb", "venci";
>  	power-domains =3D <&pwrc PWRC_GXBB_VPU_ID>;
> +	phys =3D <&sysctrl>;
> =20
>  	assigned-clocks =3D <&clkc CLKID_HDMI_SEL>,
>  			  <&clkc CLKID_HDMI>;
> @@ -336,6 +337,8 @@ &hdmi_tx {
>  };
> =20
>  &sysctrl {
> +	compatible =3D "amlogic,meson-gxl-hhi-sysctrl", "simple-mfd", "syscon";
> +
>  	clkc: clock-controller {
>  		compatible =3D "amlogic,gxl-clkc";
>  		#clock-cells =3D <1>;

[Severity: Low]
This isn't a bug, but the commit title and message do not match the change.
Rather than adding a child node under &sysctrl with compatible
"amlogic,meson-gxl-hdmi-tx-phy", the patch updates &sysctrl to use
"amlogic,meson-gxl-hhi-sysctrl" and points &hdmi_tx's phys property directly
at &sysctrl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D13
