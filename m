Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341280;
	b=HtmRZuYvC+tvt9cTlhynY9mAW8/2Krhszgf2+9/Ste7oTnWm5PL/lhDhxyrkbJh7pNYf
	 m5JuOtybk7kUt/EWuwwg3si0Dsn8uAgESaj9g8jGwYQkYqKecc0Z4HHe4WFJFIWu0AcfB
	 rvLYD+tD20xLNEGib7lNxqvvLq9AX8u7yOV0wgwVul+bJkslZYsUFZWcgY8UCqnDYWYta
	 QMFvABrzqsjKFXJxf9ef7P6OR//IuNAlWAJoThg9t007mLLuCj6tm29//t0HmiJ0WrvPP
	 DDaKFvgF5H8qtPrmD2+mBCkO/njiWlnBW7PQAm8/Au9XTdOu6g+fhi8qMIOTqpcmXyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Z5YiGiNYpymSmOP6Xv/LHn4sEq/ReUpmp3MY296+xc=;
	b=yHvGzI9ua1TDL1PUkii4hmtxcDw1O7qdcaT3kOPTcCLi+G+cShSEGYD5h2iUOB/OGBR7
	 RKrCOcNMn+vs52++m39FFvJtkPzAFo0olsVL3KD9iyGkSr+EZ63nmJeORqVf+HvGh7oWZ
	 2NpELXAOkF4IFqPWTZSIEZTlPm9RO+5oxrG2+1tShQJby/S5JfM0vLr2+KnNeTwQvxGxG
	 VxBJHfrexPTHXdPNepZ61lnRZP9w4TCgh7aBPKvOujlsVowLUVkXlXsZkovI3R6Bvo1+d
	 m7RnbhxZew158KXNaFg+ViZokOZOJfL5rNcTGcdk7DAj3KaJ5Tir7N3daotGE9fXzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khno4yyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701D3606A69F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khno4yyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78A21F01569;
	Tue, 15 Dec 2026 13:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341280;
	bh=9Z5YiGiNYpymSmOP6Xv/LHn4sEq/ReUpmp3MY296+xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=khno4yyvjQh7OVv5Kd7FQOf6oZnmovcwG9d98Fi5hv6MEo9wptH5FJgDOCpQJDr+o
	 TLtLwLX5xRxV7FBnRqeVPnsr6dPf5SSV+D0647UyV2BLQqkGaqP8s2b16tk5n/YMZE
	 C6QFP/Og8+1i1ThWw08Kq3d9VFLJkCajVO+KTeR8ZdoVgv0sjQc7HrcgEz3uksMIJb
	 Rtd8XsOBVJ/Z3JIDzHlcSHm34359LhoSf62nhz0fHg8msXK1ZstJznTDpfe9IFIiSL
	 4HC14am+7/pkKQBeCnnuFEGj0mXWDkMXixJbvxiEiJs2iWSL/tq/UCmgsC0EXorCkK
	 DaQFOJtJoYUxw==
Message-ID: <sashiko-outbox-270665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopikrishna Garmidi" <gopikrishna.garmidi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
 <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 13:27:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
  without qcom_eud
- [Medium] arm64: dts: qcom: eud@fd0000 lacks status disabled, failing
  probe on QCBs
--

commit 247ad1cb2eb3e5e80300950097ed3d9287a96839
Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi and
re-routes the primary USB-C connector high-speed endpoint through it on
Glymur and Mahua boards.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..23a4372e56fd5 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -2550,6 +2550,41 @@ mdss_dp3_phy: phy@faac00 {
>  			status =3D "disabled";
>  		};
> =20
> +		eud: eud@fd0000 {
> +			compatible =3D "qcom,glymur-eud", "qcom,eud";
> +			reg =3D <0x0 0x00fd0000 0x0 0x2000>,
> +			      <0x0 0x00fd2000 0x0 0x1000>;
> +			interrupts-extended =3D <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;

[Severity: Medium]
Should eud@fd0000 default to status =3D "disabled" in glymur.dtsi and be
enabled per board alongside usb_0?

Boards such as glymur-qcb and mahua-qcb inherit glymur.dtsi without
enabling usb_0 or connecting eud_con.  When eud_probe() runs there,
eud_init_path() calls of_graph_get_remote_node() on port@0, which returns
NULL because usb_0 is disabled, failing probe with -ENODEV.

[ ... ]

> +			eud0: eud-path@0 {
> +				reg =3D <0>;
> +				usb-role-switch;
> +
> +				ports {
> +					#address-cells =3D <1>;
> +					#size-cells =3D <0>;
> +
> +					port@0 {
> +						reg =3D <0>;
> +
> +						eud_usb: endpoint {
> +							remote-endpoint =3D <&usb_0_dwc3_hs>;
> +						};
> +					};
> +
> +					port@1 {
> +						reg =3D <1>;
> +
> +						eud_con: endpoint {
> +						};
> +					};
> +				};
> +			};
> +		};

[Severity: High]
Does routing connector@0 through eud_con break all USB Type-C ports on
systems where CONFIG_USB_QCOM_EUD is disabled or not loaded in time?

All modified board DTS files move pmic_glink_hs_in from usb_0_dwc3_hs to
eud_con, and eud-path@0 declares usb-role-switch.  During UCSI bringup,
ucsi_register_port() calls fwnode_usb_role_switch_get(), which matches
usb-role-switch on eud0 and returns -EPROBE_DEFER until qcom_eud binds.

If qcom_eud is disabled, or built as a module (as in arm64 defconfig) and
not loaded within 10 seconds, ucsi_init_work() stops retrying and aborts
UCSI initialization for the entire board, leaving connector@1 and
connector@2 uninitialized as well.

CONFIG_USB_QCOM_EUD is an optional debugger driver not selected or implied
by UCSI_PMIC_GLINK or USB_DWC3_QCOM.  This adds an undisclosed runtime
dependency and breaks DTB backwards compatibility with kernels lacking
per-path role switch support in qcom_eud.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-glymur-eud=
-support-v1-0-e451f2cf9d09@oss.qualcomm.com?part=3D2
