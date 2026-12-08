Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746876;
	b=nXFAw/Z9XdqEZ7w+95bdTx0F3sp+sVvL7TcnzN6Ho7d4sSm2V71QniV62ewvSjJWHafi
	 GIneS1hBQ6uYDLGAMd7YL8GDdhC7PFZ5rRt9sMxzJmaD6F0/YpQ5m3Ng+LlsyJ89p811+
	 bNN1QjEZZ/HpqSbF7XElRjcqPpkmRSbvuxYgfOHBsSaRVkfZAS1vyFgCp7KGza8X0/ctB
	 gMsuncIbKB8q1Mca1VRqKFZmkj8UPSlem8uepoXnPnokAWqC7N+y3WCOfyLWVytRIDLtS
	 phYjuH/VQE9DWQ9QWfeVjwxIV/yEFcdkZ4LdO3eq25wnMKu6e9Hso0hdRBSmHIAqWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=glVONRM9wI1fO2SjN/sdu38no5z0WpwCCgcqL3J8b5Q=;
	b=xB3WDOfzBIWukG6rt7t9Vlmk/ksrgbAHsNc/lKe6cnNd18TW7Qxei3osDVe20VnQ8exU
	 OdC2bxVPF4Nv8+fYoUHVoVEdoIuWY0sG/KXRHoFQDYcCiifyI8zb2UyNKQcazG5BiYiu7
	 Yn14LRguce65u8gPZ65Y0Au2C6E0zILRCNiYf2dXxfyBiUunHcwAL8pzXP73IN2B1FH/T
	 pK5ASIoGnupPEGiI1rwPFdGIS5P9irVOkf6SJleBTposDoi34tnuwvQKJu+X4r0Vq3LSe
	 4nv0ekXz7bO76UHkJyDlCDxmoayeiQPcRTTt3W3MyzsediEJOFkYYL0udLmkkh8502A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh7bpxrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D9C606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fh7bpxrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6CD1F0092B;
	Tue,  8 Dec 2026 16:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746876;
	bh=glVONRM9wI1fO2SjN/sdu38no5z0WpwCCgcqL3J8b5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fh7bpxrsu69cOmyCAa8B8Mr2MlnPW6MRq8fX9u+dvcGCiIlzNcgIr0bSzGWJl466B
	 xlANk/3sWs+r2YQUB+qn1NEFDrI/pxTGKjmxV/BeF4ZE0la3pjWqwmT3C5tlc60BJd
	 f4FdPElFqmKffzMEKLxQp1rN/zz/DrPfQkmsLa/kRXJr4wj692Ppqg7Mblh5tZRWAn
	 /V33ILAnAcq9SiHEHI3YVCZJiI9jYfPTCL2MuuUAbl7LcB5+CovpT29y1vvu/DlYan
	 E3m1yLCjwmDuILHn4V67ili+jAv03nnvFg7eLZ1UnwjGfIH3ImBWpYRNxTCSRn7if0
	 J4zVJnUHkXQ3A==
Message-ID: <sashiko-outbox-257015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Pardini" <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-3-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
 <20261208-rk3588-mixtile-blade3-v2-3-be24817106e1@pardini.net>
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
Date: Tue, 08 Dec 2026 16:21:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: rockchip: usbc1 fusb302 lacks status fail guard for
  PD input
--

commit d8f7c9351fe3ecb50ee6a043dd1347b5db288e3c
Author: Ricardo Pardini <ricardo@pardini.net>

arm64: dts: rockchip: Add Mixtile Blade 3

This commit adds the devicetree for the Rockchip RK3588-based Mixtile
Blade 3 single board computer and enables it in the rockchip Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts b/arc=
h/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts
> new file mode 100644
> index 0000000000000..6ba95303c7b8a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3.dts
> @@ -0,0 +1,1318 @@

[ ... ]

> +&i2c1 {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&i2c1m2_xfer>;
> +	status =3D "okay";
> +
> +	usbc1: usb-typec@22 {
> +		compatible =3D "fcs,fusb302";
> +		reg =3D <0x22>;
> +		interrupt-parent =3D <&gpio0>;
> +		interrupts =3D <RK_PC6 IRQ_TYPE_LEVEL_LOW>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&usbc1_int>;
> +		vbus-supply =3D <&vbus5v0_typec1>;
> +
> +		usb_con1: connector {
> +			compatible =3D "usb-c-connector";
> +			label =3D "USB-C1";
> +			data-role =3D "dual";
> +			op-sink-microwatt =3D <15000000>;
> +			pd-revision =3D /bits/ 8 <0x2 0x0 0x1 0x2>;
> +			power-role =3D "sink";
> +			sink-pdos =3D
> +				<PDO_FIXED(5000, 3000, PDO_FIXED_DATA_SWAP | PDO_FIXED_USB_COMM)>,
> +				<PDO_VAR(5000, 20000, 3000)>;

[Severity: High]
Should usbc1 set status =3D "fail" to avoid a USB-PD hard-reset boot loop
when the board is powered via USB-C1?

In arm64 defconfig, CONFIG_TYPEC_TCPM and CONFIG_TYPEC_FUSB302 are
modules, so without early bootloader PD negotiation fusb302 typically
probes more than 5 seconds after power-on, after a USB-PD supply has
stopped sending Source_Capabilities.

When tcpm's run_state_machine() gets no Source_Capabilities in
SNK_WAIT_CAPABILITIES, it sends a Soft_Reset and falls back to
HARD_RESET_SEND (or the supply itself issues a Hard Reset).  That drops
VBUS to vSafe0V, cutting vcc_dcin and resetting the board in a loop.

arch/arm64/boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi marks its USB-C
PD power-input fusb302 node with status =3D "fail" for this reason, leaving
it to a bootloader with early PD negotiation to enable it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-rk3588-mix=
tile-blade3-v2-0-be24817106e1@pardini.net?part=3D3
