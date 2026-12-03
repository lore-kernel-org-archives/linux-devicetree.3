Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334980;
	b=pdaT0UR6IotEmVYnE+GIduZKZ+XkvPPrlv16hg4khbAHUUqDJiBbb/qIj+HJVynrW+sC
	 Nl6SjNde7RXoVOCemnqKPaE1qZXSH3ZwdR5ADWMwnZhSExfQW+n1JeDVPDzxvfHTeXay0
	 Xg9JmsMx+9gRNxCbslysxidPHUZbg8Kyw71K/2egQFxy+Aq5lNxyZ1UrZU5465fVFo/Mb
	 D2QH9Pep40a+EX70Z+U6qhKXt+qJBfHtPWNc1Z1u97ObX4HUaA6OyNBLNc9DwfQmwQ2gf
	 MPUymCMpjEsdnNo5PVp34rpWMeGa5K4JfatjX2WypKtFpynM3LaqQsDVzmOD8WGDm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BAWY3lsf20RVUdVj+6bXh3+uuWygE7nAiqNc8b8XIa0=;
	b=3Le8NnnbScSeCBfuJ7syGDE36a7THqstsINoHELWjKsaHVB5XmpxJ26W9ERIB6WSX3QW
	 qZ+JUlHAV0VkqU5izItUNd/l8ykRQl6nprriq95vZMMkRQiQs49ThMVUw71VBQlGOKD32
	 ulqWuY29g54ypzcwYrnH+vom1WObQ0F5v8DKTJ7IJUny+kGkP02KMpT8S8kgnwVCPJUqV
	 N+Rg/HsklXTpV46yK0DGJxcNQS5fbpaezSMvSmNBOMExZC4cSTJzWbmszjpYbSwdNe5lq
	 +hYvIYtUErgNIqqA8IjFknT2+ebqFFSNYlN5Ok5P2P/wL3JUYfBEHgCUnsue69p4c1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGN4pf3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F45606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 21:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGN4pf3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7EB1F000C2;
	Thu,  3 Dec 2026 21:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334980;
	bh=BAWY3lsf20RVUdVj+6bXh3+uuWygE7nAiqNc8b8XIa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eGN4pf3casnv1kV9OVk0SLLToPZ2Z4PNAVvIs7+2ZlMFmPJTMphXCPZl/4DyzIRsO
	 tQ9Yq926nxb5y+M4ASo8lcL1JzyzbDPYIos0WymwI4TM4z5KMcfjVtkmsrp9lOuBlu
	 ha94M/CLnFz3YOzuRh8ZYv9jHx4QQaYhWxEV6NNORyhW6IfISx+r0C7ALvhyJzbAs5
	 jTlAOlV/iFCLNo6FD1Mw7EnyB0kPLjwoaN7xlwWvERkxguMWTt/0ElsWucav5OCrEI
	 KtNqSIBlTuHRYALgwbv5appd4WV+0RY/2oxUH5eA8oOQYF1mwWQti7w9BhfBCIxdKr
	 j5AlY/+RorgiA==
Message-ID: <sashiko-outbox-248713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm: dts: xilinx: add ethernet LEDs on Paralella board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aleksander Jan Bajkowski" <olek2@wp.pl>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203213702.179996-1-olek2@wp.pl>
References: <20261203213702.179996-1-olek2@wp.pl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:56:19 +0000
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
- [Medium] ARM: dts: xilinx: netdev trigger on led@0 clobbers mode 0xe
  to OFF
- [Low] ARM: dts: xilinx: unused gpio.h include in zynq-parallella.dts
--

commit 8106eb16ff931bffb2299a9e6b2e761e1c36c71f
Author: Aleksander Jan Bajkowski <olek2@wp.pl>

arm: dts: xilinx: add ethernet LEDs on Paralella board

This commit describes the two Ethernet PHY LEDs on the Adapteva Parallella
board in devicetree and removes the deprecated marvell,reg-init write that
configured their polarity, keeping the register write for default triggers.

> diff --git a/arch/arm/boot/dts/xilinx/zynq-parallella.dts b/arch/arm/boot=
/dts/xilinx/zynq-parallella.dts
> index 1b2501098e883..3e7c9209fe3ff 100644
> --- a/arch/arm/boot/dts/xilinx/zynq-parallella.dts
> +++ b/arch/arm/boot/dts/xilinx/zynq-parallella.dts
> @@ -11,6 +11,9 @@
>  /dts-v1/;
>  /include/ "zynq-7000.dtsi"
> =20
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/leds/common.h>

[Severity: Low]
Is the dt-bindings/gpio/gpio.h include needed?  Nothing in
zynq-parallella.dts references any GPIO constants from it.

[ ... ]

> @@ -46,8 +49,34 @@ ethernet_phy: ethernet-phy@0 {
>  		compatible =3D "ethernet-phy-id0141.0e90",
>  			     "ethernet-phy-ieee802.3-c22";
>  		reg =3D <0>;
> -		marvell,reg-init =3D <0x3 0x10 0xff00 0x1e>,
> -				   <0x3 0x11 0xfff0 0xa>;
> +
> +		/* Configure LEDs default behaviour */
> +		marvell,reg-init =3D <0x3 0x10 0xff00 0x1e>;
> +
> +		leds {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			led@0 {
> +				reg =3D <0>;
> +				active-low;
> +				inactive-high-impedance;
> +				color =3D <LED_COLOR_ID_GREEN>;
> +				function =3D LED_FUNCTION_LAN;
> +				linux,default-trigger =3D "netdev";
> +				default-state =3D "keep";
> +			};

[Severity: Medium]
Will the netdev trigger on led@0 overwrite the 0xe hardware mode set by
marvell,reg-init and turn the green LED off?

In drivers/net/phy/marvell.c, marvell_led0[] omits mode 0xe, so
m88e1318_led_hw_control_get() returns -EOPNOTSUPP.  When
CONFIG_LEDS_TRIGGER_NETDEV is a module and netdev_trig_activate() runs
after macb_open() attaches eth0, hw_control stays true with mode left at 0.

On the next NETDEV_UP event, netdev_trig_notify() -> set_baseline_state()
calls m88e1318_led_hw_control_set(phydev, 0, 0), writing mode 0x8
(MII_88E1318S_PHY_LED_FUNC_OFF) to LED0.  default-state =3D "keep" is not
handled by of_phy_led(), so the green LED stays dark.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203213702.1799=
96-1-olek2@wp.pl?part=3D1
