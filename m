Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356618;
	b=YwCLlB529Isc2O95sqCSV1RrbtDcbnq09UMQ36yN83Zm8VP7wLI9u714ZhovKS5lpSN0
	 hGYEJwsrOGRkG4ymAPG4RXqlg4tMhLLngLjAAPXfLT/kCI211JxiA//FoLIfN7vh9OL8h
	 I8cusfZCk23JEleZ8nbFTcyngBywKJkumU+2nq/gFBrmIUxmH+1WTLZhoeFb6BlFQA7K7
	 tjLNNe190YiDcm4xil31UP1aD4ll30YN9+7nqzmFVJ9psiOIZd4pyHSDhBYVbwfhZrx3e
	 YnFKMOpHbNBygRFvz1MtvyluWTs0wMHKVGzJYdlOvto4aWU6xnvz3joakhDrQ5IwReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DUTpDUMCejtMXPbMoclHl5lpPERzi7LfVVACwodwH74=;
	b=4jjaqGcaOprVk1SuAfgh1j6Y6tS7SGNrUZ4d0OD3DC50fQO2sWyD6cctgW6n6UYuVSFR
	 PisOCvK7p/AKFs8rHG5KksXtVUG+F7eDIY1vKGii1Dd3Ojlj+jB7Sb3pHT2M9U5nYc5m/
	 6KaTuU0an7etJQZjn/c8xQ+3MJIoDEWVJe0RgOOXcqlOr7evO7DJUdMaRvIcfwaxPQrk/
	 fxsqH4KAggweN3EWdLzMlajNldn/x5TzqJT4h1zeANsEmnc6UxkN6W+/gBwSOViiPiO0T
	 xltyyWZuyBgfWtv0FW3ge60dA4Q89ktphhL6ktk3soacZKXWJWNT92AMD58gujr54ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNOYSNt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7D9606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNOYSNt5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47201F00936;
	Tue, 15 Dec 2026 17:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356618;
	bh=DUTpDUMCejtMXPbMoclHl5lpPERzi7LfVVACwodwH74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNOYSNt5dkWU2CM9KrxYqF50J2g5csI+CVYBps4i1S7uMgrbjocYCEYimDLcy4GVZ
	 ebgxLdaR90DhFx+YdSL4sV9fFtpeQm//nDjVybbYm/H2IZrcsgFWizQVzWderROMMG
	 7SWd5huiEVsFXZZz3WRkYMdo4C4Hp0M7KTx8NFvqlKUY7PgHvhKT+oAjeJufwdHI5m
	 IQcOX7CMbrijvwa8RV9zfNhNkyuu/ygbqkVfy6mBXxUOeeK7NsSsurThcH6ChxFQP4
	 kTvi9Hfh8gIombntQqOIiDvKewp2ZLCxlGcYtncTJvSINbtouNhQVg32ckJnU+bjeT
	 EeKYurGcV3WHA==
Message-ID: <sashiko-outbox-271182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/14] ARM: dts: qcom: apq8074-dragonboard: enable
 the USB3 host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 17:43:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: qcom: apq8074-dragonboard: USB 3.0 devices placed
  under hub_2_0
- [Low] ARM: dts: qcom: apq8074-dragonboard: undescribed hub ports
  marked unused
--

commit e1c13b690157dae0d7dcc609a2f1b893ff8c13bd
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

This commit enables the USB3 DWC3 controller in host mode with both PHYs
and describes the onboard TUSB8040A hub, PL2775 USB-SATA bridge, AX88179
GbE controller, and their 3.3V fixed regulator in DT.

> diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/a=
rm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> index d3ae6c6a6f83e..083fd8fa0aea2 100644
> --- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
> +++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts

[ ... ]

> @@ -477,3 +486,55 @@ &usb_hs2_phy {
>  	extcon =3D <&smbb>;
>  	qcom,init-seq =3D /bits/ 8 <0x1 0x63>;
>  };
> +
> +&usb3 {
> +	dr_mode =3D "host";
> +
> +	#address-cells =3D <1>;
> +	#size-cells =3D <0>;
> +
> +	status =3D "okay";
> +
> +	/* TI TUSB8040A four port hub */
> +	hub_2_0: hub@1 {
> +		compatible =3D "usb451,8043";
> +		reg =3D <1>;
> +		peer-hub =3D <&hub_3_0>;
> +		reset-gpios =3D <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
> +		vdd-supply =3D <&pwr_c_3p3>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
> +		device@1 {
> +			compatible =3D "usb67b,2775";
> +			reg =3D <1>;
> +			reset-gpios =3D <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
> +			vdd-supply =3D <&pwr_c_3p3>;
> +		};
> +
> +		/* ASIX AX88179 USB-GbE controller on the DN2 port */
> +		ethernet@3 {
> +			compatible =3D "usbb95,1790";
> +			reg =3D <3>;
> +			reset-gpios =3D <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
> +			vdd-supply =3D <&pwr_c_3p3>;
> +		};
> +	};

[Severity: Low]
Will adding child device nodes for ports 1 and 3 without a ports OF graph
cause USB core to treat ports 2 and 4 of this four-port hub as unused?

Once any child node has a reg property, usb_of_has_devices_or_graph()
returns true and usb_of_get_connect_type() defaults undescribed ports to
USB_PORT_NOT_USED.  set_usb_port_removable() then marks external devices
plugged into ports 2 or 4 as DEVICE_FIXED instead of DEVICE_REMOVABLE.

Describing external downstream ports with a ports OF graph on whichever
hub node holds these child devices avoids this.

> +
> +	hub_3_0: hub@2 {
> +		compatible =3D "usb451,8041";
> +		reg =3D <2>;
> +		peer-hub =3D <&hub_2_0>;
> +		reset-gpios =3D <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
> +		vdd-supply =3D <&pwr_c_3p3>;
> +	};
> +};

[Severity: Medium]
Should device@1 and ethernet@3 be children of hub_3_0 instead of hub_2_0?

Both the PL2775 SATA bridge and the AX88179 GbE controller are SuperSpeed
devices and enumerate under hub_3_0 with usb3_ss_phy enabled.  Because
usb_of_get_device_node() only checks direct children of the parent hub,
both get dev.of_node =3D=3D NULL and onboard_dev_usbdev_driver never binds.

Because hub_2_0 owns their platform devices with an empty udev_list,
unbinding or disconnecting hub_2_0 runs onboard_dev_power_off() and
asserts reset on the active SuperSpeed devices without unbinding them.
ax88179_get_mac_addr() also cannot read a DT MAC address without of_node.

Moving device@1 and ethernet@3 (with #address-cells and #size-cells) under
hub_3_0 attaches them to the hub they actually enumerate on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b3-v2-0-355309fd8af2@oss.qualcomm.com?part=3D14
