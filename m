Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588204;
	b=zzY3buYLCETKtXvtImD4W2JRSWx6kb1haAEXu1HkKqAGESTXPKWGPGCdXsCCfB8+vWZS
	 sdY57Pav7YCd+Ab29Qv1KxOodINqu+48UjRevDmSjoTbwXP65OrhB2+bmyq4c3LQdx1po
	 bWr9EM2K+r1j5tey6m0pW2zZmc57Z2oEIbDf2EpEIsWKng9hBdAOWPdoqTeaRUAczHug9
	 CDqgvwOZAPGlk9ZTu3iJikrZR0q/yaEWcF1y/MGormWfYWYBDyE5LA2WWN9yzi6zZ18g9
	 rYWUSPNNcXNBcQ9beDGCrK9GCaMsANkOJg6/ZoEX3xf/2Mn8FktNsMlxfXllmGxDxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ui6U2igmfH9gU03vlxQUSy38WA2Dmrootj5AsfUBPuw=;
	b=FiTtsfZ0FtErZpgayHXIOE9r+ah5b2rQv75gxRrKbkPkK+LTR9MX3R6I4qK30EnHqxNe
	 SbOoyorfIpFbHG3LDbs1HyalsQhJyZTQ2q8Vz7lQvLlcXs5jtprTpNlC2H9ArRjv81mi5
	 0LT/3aNI0xjr97vxoIIu8LM85DogU2kSTD0NlJv5rieY7nL5lv1DQ7Plqua8zRBaSk59e
	 0O004Dxec6DIFRxGnIS9TLh/Dy2d86TcETPEd+N7V5/xtmbhuJ1z9HUtBiH9QTS0l2zKn
	 Kg6LfjnMoqfqeqqzL2cWQR2fgVLu7mLxtLFYpVrfe2+KlZSypShdrcAv9FoNb5FXbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELZgOr5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AB3606A335;
	Tue, 29 Dec 2026 23:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELZgOr5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4D31F000D9;
	Tue, 29 Dec 2026 23:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588203;
	bh=ui6U2igmfH9gU03vlxQUSy38WA2Dmrootj5AsfUBPuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELZgOr5FGNEcxmrINPRSials6IS3qPK8fS2bJEZISjkmRMLQTsgQiODUoCNk9r0YJ
	 z2cO+D8rtRa2L7AP9xgnsjPp0f0tuKPB/2SM+liWWz23FLq/7GzyRBYYhynIJOfvH6
	 47UwIwRrmjLxoubWpF2hi0+KWE184nq9+Lw1G8u10y8gqkaJQ9In8rqtPkAxhJrK9G
	 eBhXvT5/FQKerrn8VsR5ngZhBo76bwKnP7YefFszK4fQiIRgOtbRNyjlENkiRkWf/W
	 VucY7sTU02iqooPZt3hutCC37u4a4Hqum/hdcLTaOFLwIa57wyecAXA5vavYo6CFGM
	 xCWCka+JP7V5Q==
Message-ID: <sashiko-outbox-292183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
Reply-To: sashiko-reviews@lists.linux.dev
To: "Asdlerto Korry" <korryasdlerto@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-m52xq-dts-v4-2-2ed9f7066ec3@gmail.com>
References: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
 <20261230-m52xq-dts-v4-2-2ed9f7066ec3@gmail.com>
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
Date: Tue, 29 Dec 2026 23:50:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] arm64: dts: qcom: sm7325-m52xq: unnecessary rmtfs_mem deletion
  and comment mismatch
- [Low] arm64: dts: qcom: sm7325-m52xq: reserved-memory nodes not sorted
  by unit address
- [Low] arm64: dts: qcom: sm7325-m52xq: vreg_l12c_1p65 name mismatches
  1.8V-2.0V range
- [Low] arm64: dts: qcom: sm7325-m52xq: peripheral-only usb_1 inherits
  usb-role-switch
- [Low] arm64: dts: qcom: missing parent supplies for pmr735a and pm7325
  ldo3
--

commit f4e41dedaa1ea202cf8e6261e39ffaf2ba6a1d8f
Author: Asdlerto Korry <korryasdlerto@gmail.com>

arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G

This commit adds the devicetree source for the SM7325-based Samsung Galaxy
M52 5G smartphone and wires it into the Qualcomm arm64 dts Makefile with
symbol generation enabled for ABL's Gunyah overlay.

> diff --git a/arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts b/arch/arm=
64/boot/dts/qcom/sm7325-samsung-m52xq.dts
> new file mode 100644
> index 0000000000000..69c897e81c06d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7325-samsung-m52xq.dts
> @@ -0,0 +1,889 @@

[ ... ]

> +/* The following reserved memory regions have different addresses or siz=
es */
> +/delete-node/ &adsp_mem;
> +/delete-node/ &ipa_fw_mem;
> +/delete-node/ &rmtfs_mem;

[ ... ]

> +		rmtfs_mem: rmtfs@9c900000 {
> +			compatible =3D "qcom,rmtfs-mem";
> +			reg =3D <0x0 0x9c900000 0x0 0x280000>;
> +			no-map;
> +
> +			qcom,client-id =3D <1>;
> +			qcom,vmid =3D <QCOM_SCM_VMID_MSS_MSA>,
> +				    <QCOM_SCM_VMID_NAV>;
> +		};

[Severity: Low]
Does rmtfs_mem need to be deleted and redefined here?  kodiak.dtsi already
defines it at 0x9c900000 with size 0x280000 and the same properties except
qcom,vmid, so the comment above is inaccurate.  Overriding qcom,vmid direct=
ly
on &rmtfs_mem would avoid duplicating the node.

[ ... ]

> +		ramoops@f0b00000 {
> +			compatible =3D "ramoops";
> +			reg =3D <0x0 0xf0b00000 0x0 0x100000>;
> +			record-size =3D <0x40000>;
> +			console-size =3D <0x40000>;
> +			ftrace-size =3D <0x40000>;
> +			pmsg-size =3D <0x40000>;
> +		};
> +
> +		/* ABL looks this node up by name to update the splash region */
> +		splash_mem: splash_region@e1000000 {
> +			reg =3D <0x0 0xe1000000 0x0 0x2300000>;
> +			no-map;
> +		};
> +
> +		dfps_data_mem: dfps-data@e3300000 {
> +			reg =3D <0x0 0xe3300000 0x0 0x100000>;
> +			no-map;
> +		};

[Severity: Low]
Should ramoops@f0b00000 be moved after dfps-data@e3300000?  The DTS coding
style expects child nodes with unit addresses to be sorted in ascending ord=
er,
which also makes it easier to check reserved-memory regions for overlaps.

[ ... ]

> +		/* Sensors behind the ADSP (accelerometer, light, proximity) */
> +		vreg_l12c_1p65: ldo12 {
> +			regulator-name =3D "vreg_l12c_1p65";
> +			regulator-min-microvolt =3D <1800000>;
> +			regulator-max-microvolt =3D <2000000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			regulator-always-on;
> +		};

[Severity: Low]
Does the vreg_l12c_1p65 name contradict its 1800000..2000000 uV range?  If
the rail actually needs 1.65 V, regulator-min-microvolt =3D <1800000> preve=
nts
setting it; otherwise the label and regulator-name should be vreg_l12c_1p8 =
to
match the configured minimum.

[ ... ]

> +	regulators-2 {
> +		compatible =3D "qcom,pmr735a-rpmh-regulators";
> +		qcom,pmic-id =3D "e";
> +
> +		vreg_l2e_1p2: ldo2 {
> +			regulator-name =3D "vreg_l2e_1p2";
> +			regulator-min-microvolt =3D <1200000>;
> +			regulator-max-microvolt =3D <1200000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Low]
Is regulators-2 missing its parent supply properties (vdd-l1-l2-supply,
vdd-l3-supply, vdd-l4-supply, and vdd-l5-l6-supply) for ldo2 through ldo6?

Without them, regulator_resolve_supply() binds these LDOs to
dummy_regulator_rdev instead of their upstream SMPS rails.  Once consumers
are attached, parent enable and refcount propagation will not work, and
regulator_late_cleanup() can disable an otherwise unreferenced parent SMPS.

regulators-0 also defines vreg_l3b_0p504 (ldo3) without vdd-l3-supply.

[ ... ]

> +&usb_1 {
> +	dr_mode =3D "peripheral";
> +	maximum-speed =3D "high-speed";
> +	phys =3D <&usb_1_hsphy>;
> +	phy-names =3D "usb2-phy";
> +	qcom,select-utmi-as-pipe-clk;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Should &usb_1 drop the usb-role-switch property inherited from kodiak.dtsi?
The node is fixed to dr_mode =3D "peripheral" with no connector attached, w=
hich
contradicts usb-role-switch per usb-drd.yaml; adding /delete-property/
usb-role-switch would keep the hardware description consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-m52xq-dts-=
v4-0-2ed9f7066ec3@gmail.com?part=3D2
