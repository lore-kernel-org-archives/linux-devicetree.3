Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405745;
	b=R6AF2dcHpIdPeNmiw8z17sfavnG2k79rlH+5OiUMpAgf2+hTzlNSuasSpwZCkPtP3caG
	 RNWmExY7TvrNSBFDcQqzl3852En8i6sJJEGnzN6nKZ7BGPoCufK2WGjHlSf/s786KBbyA
	 39+fPn2zpE7ZXXaMOL1/10gXdSnOp/NgSiz/9BcJ1/M4DGmOs7eCGEcBh+/0V3NVIngbJ
	 go7qfLmoZzR8iiGrXSeVYX5oJ4hGZVNRVzIM/4VwwNFwkvUsnhfFB1iLlSa3/atTkdFVt
	 ckiGM4yXZa6Nk1GWRQyVl+MoTjyx4pU8rV2ayncH2fP84brfga4dq/BwYX84VANGYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tipu97hNJUqmPIohWAORKiXu/14dF2AlN0J/amRkq+s=;
	b=I/p9e9HwF2zvILUQz1Jz2N+jcBtQR4iYYZN4ye0LGX4I1pqhjE7p4w4c0K8Ae1k2LKTj
	 x9snrp2YxlaE50vH2UudJRP5c96BUx72Eymq6swFM4amb1OAu3EdbR8+ZQgGMBUcmuQ0q
	 3HBCRgcnbZxXJIhrMYsupKKvxy3xRAqsJjLxaqLgqeWj6QzB3ZsNfroMDI4TnoAmdC5Hw
	 lVqCsg4DoQhY+ynSMO/BCcgjZ4lS+tH/sVL/sdkbfY0E1U6e79pXBNiaRs3gs30juI68Y
	 HtEDmNqLOduI9uODdAAlAtVmQqIXIEwoHjxjD8gFTNWbHvuvGHu3L4RrTjQEFP4fBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0KGk9xU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087DF606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0KGk9xU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671151F01562;
	Wed, 16 Dec 2026 07:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405744;
	bh=Tipu97hNJUqmPIohWAORKiXu/14dF2AlN0J/amRkq+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P0KGk9xUQBlrWdEfOmp+RA1q5k/d0B+KcUJeqwVI9dtPIFS7e2iLdlgeiAm3LUNtF
	 aowdQe2vQhxPCNXZNlOo2oxsEruUKNZuAGEdB94CvgojPDGGuRf/g0mMBsexTmBtQj
	 qer28QQTsDuJNaVLWlkwvUd5/NvHHeA2M6lmgl6/fGss5ba0TfMMyNki3mC+jFmE1d
	 gT6dN464lW0Af5Y+RmHniTSElGzIyc50LAeVui/4FAAChs9fr0/WA4m5du4mKCPJfE
	 4zyDzm+zdWSVSxxtygE7J12b+rhHn4sYQSqxu9J1AYHPPKctmDFlN8SQl1WWxV/ufc
	 69JzNPD5XAMZQ==
Message-ID: <sashiko-outbox-272366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopikrishna Garmidi" <gopikrishna.garmidi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 07:22:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
  without qcom_eud
--

commit 4b21518dffbc4018c80ce403793cb580a3df0bd6
Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi,
enables it across the Glymur and Mahua board devicetrees, and re-routes
each board's primary USB Type-C connector high-speed endpoint through EUD
instead of directly to usb_0_dwc3_hs.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..357457ac20645 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -2550,6 +2550,43 @@ mdss_dp3_phy: phy@faac00 {
>  			status =3D "disabled";
>  		};
> =20
> +		eud: eud@fd0000 {
> +			compatible =3D "qcom,glymur-eud", "qcom,eud";
> +			reg =3D <0x0 0x00fd0000 0x0 0x2000>,
> +			      <0x0 0x00fd2000 0x0 0x1000>;
> +			interrupts-extended =3D <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
> +
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +
> +			status =3D "disabled";
> +
> +			eud-path@0 {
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
Does routing connector@0 through eud-path@0 regress all USB Type-C
connectors on these boards when qcom_eud is disabled or not loaded in time?

Previously, pmic_glink_hs_in pointed directly to usb_0_dwc3_hs, which is
backed by built-in CONFIG_USB_DWC3=3Dy.  With usb-role-switch on eud-path@0,
ucsi_register_port() -> fwnode_usb_role_switch_get() resolves to eud-path@0
and returns -EPROBE_DEFER until qcom_eud binds.

CONFIG_USB_QCOM_EUD is an optional tristate debugger driver (=3Dm in arm64
defconfig) not selected or implied by UCSI_PMIC_GLINK or USB_DWC3_QCOM.
Because pmic-glink and eud mutually reference each other via
remote-endpoint, __fw_devlink_relax_cycles() relaxes the fw_devlink order.

On -EPROBE_DEFER from connector@0, ucsi_init() aborts registration for all
connectors on the board, including unrelated connector@1 and connector@2.
After 10 seconds (UCSI_ROLE_SWITCH_WAIT_COUNT retries in ucsi_init_work()),
UCSI permanently gives up and leaves every Type-C port non-functional.

This also breaks booting the updated DTB on kernels predating b18b71f3f5f8
("usb: misc: qcom_eud: add per-path role switch support").  Would it be
better to keep EUD disabled on boards by default, or avoid making UCSI
depend on an optional debugger module?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-glymur-eud=
-support-v2-0-74c7dcad717c@oss.qualcomm.com?part=3D2
