Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261687;
	b=n7+1Ls8L6XK1sLAPiawLrsLHnSjoSEqxRfbNuWIziYstLbEVJgiZBXOMzcrrbw0oplj2
	 KV6FbuWaP0nRKVR16gkIa94M2kub0VJ1YY8jqFu2gfF4j2VHmTejHFEx5XUQt4D1C0Bvy
	 yPZtw8YjJ+q9NoLVOtu4xtZnRs+5H4Hi1c/6hzB9WEl484sCY7tj8qP5hV40PasQpIbKV
	 Ys6Wlt0x6twVgbFpeKo5cddgpUwiyHbutZqggTY6ayEOhGxU5EMwXhG3byoqTBEK4ZewX
	 03fCVTtXuFcu6MYf9aXjLJ0S7NvytsmvCm/FFvCsSqqhOHFaA3p3FvpUP52vXko3M5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aO1nFeYQEImmmQr3fpAkbDfl/5Hk196403jRySoFALI=;
	b=jPA+wOPCnakVhTnA4HYqsJPa96tS0GvJLDAwFzbbz0lPsYthOXA2NWcCf6t9p1vpkt9t
	 45n6HWKgrdZe+eNQsHFebWBU5t/58ubAxSeofznrMowwKPm+j8c8QfcaLZDBXC2v5JVAF
	 rwHFJRqxK4lhF47glI2jCNoHErns5tngpMqJ5cWMHhxFWc9PvdhXJDzug4XzjmZ1KLemZ
	 0ghcM/OY21dakGTDJZPR26iUzCzyR8WMHCPalGe3xS31SNAw3Hgf7gV8Nn2cgnrON8CSk
	 a2xyAhuiDeRhTtElHnpIw77K80VD73+hpCDQrpNe1sqhEGSMS6nm0XPb14EpZtQhUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKCArs3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D1F606A323
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 05:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKCArs3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E2F1F000D9;
	Sat, 26 Dec 2026 05:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798261687;
	bh=aO1nFeYQEImmmQr3fpAkbDfl/5Hk196403jRySoFALI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKCArs3o2O6gLJ4c6eidnwDNrmEia7JXuRKl9TJOnAttEkcoIoHXOvjogIsO466xP
	 dv0yxXybbA4hmNdjxnpESB4G1aYp2trEHMog55/fKBEiqHxTNEJGVI7RRvrgT6rGvI
	 yPV7rXdi5iVmXlMjyGUv/ax9pG590f4FmGqct2INemSmBgVG3JXP1OcV7uVh4P5L3e
	 dZ4kVJTF0uZPL54Bu+3DzKRHDVZX5svFupuRJxWdmbhtzPi9VXe4Sq+SXZBGWdwOBL
	 HWt6zkLI+btQl8fkA1cq0d+x+8SGthrF9FukiIVZ2RpfKm6EXX7JzFEXXOSZ0ZKL1r
	 YFd16N+cIKnIA==
Message-ID: <sashiko-outbox-288658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] arm64: dts: rockchip: Enable USB-C sink role on
 Cool Pi CM5 GenBook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
 <20261226-b4-coolpi-genbook-dts-v3-4-b3988bb49215@vip.qq.com>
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
Date: Sat, 26 Dec 2026 05:08:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: missing pd-revision on usbc0 defaults
  HUSB311 to PD 3.0
--

commit 273d0abbb3bf2d2d63bd2f63496e4c3cd5aaf123
Author: Ruiqi Liu <Pnut@vip.qq.com>

arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook

This patch adds the HUSB311 USB Type-C controller on i2c4 in sink-only
power / dual-role data mode, wires its connector graph to usb_host0_xhci
and usbdp_phy0, and hogs GPIO0_PA0 low to keep VBUS sourcing disabled.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b=
/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> index 9a18cae5f17b5..922a26c1acbe5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts

[ ... ]

> @@ -278,6 +288,47 @@ &i2c4 {
>  	pinctrl-names =3D "default";
>  	pinctrl-0 =3D <&i2c4m3_xfer>;
> =20
> +	usbc0: typec-port@4e {
> +		compatible =3D "hynetek,husb311", "richtek,rt1711h";
> +		reg =3D <0x4e>;
> +		interrupt-parent =3D <&gpio0>;
> +		interrupts =3D <RK_PD5 IRQ_TYPE_LEVEL_LOW>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&usbc0_int>;
> +
> +		connector {
> +			compatible =3D "usb-c-connector";
> +			label =3D "USB-C";
> +			data-role =3D "dual";
> +			power-role =3D "sink";
> +			op-sink-microwatt =3D <1000000>;
> +			sink-pdos =3D <PDO_FIXED(5000, 1000,
> +					       PDO_FIXED_USB_COMM |
> +					       PDO_FIXED_DATA_SWAP)>;

[Severity: Medium]
Should this connector node specify pd-revision for the HUSB311?

HUSB311 is a PD 2.0-only RT1711H rebrand and rt1711h_init() leaves PD 3.0
extended messages disabled.  Without pd-revision, TCPM defaults to
PD_REV30 in tcpm_set_initial_negotiated_rev(), so a PD 3.0 partner's
Get_Sink_Cap_Extended makes TCPM send an unsupported extended message.

Adding pd-revision =3D /bits/ 8 <0x2 0x0 0x1 0x2>; caps TCPM to PD 2.0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-b4-coolpi-=
genbook-dts-v3-0-b3988bb49215@vip.qq.com?part=3D4
