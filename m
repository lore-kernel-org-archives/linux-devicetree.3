Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243383;
	b=HtcDLrSI8Ws4TP0oyBT2H4bFtFuWUSmFpGjuJGyS2nP2VfrMhW8cWYvqkvsU7zqFft2s
	 JS60BCyJcOt5y/9mwvjcE2Dvm0+9+5BCu8oQjMCwcuJAZZ433F5psgkOO6fBfWuZ6uLCq
	 Khn7deSxmT2JmvIEGYRFhs/QkB/p9IkpZR12UcE0Q+XwYpE2i2hYguY76DUoyLE5lW6fy
	 rKSgJvheiE7HZMznFUgGut62H8vMXh2orHYZPIDBQ7iA3b1yWIeWnOZOgpLD03wuyyG1j
	 S1pc8xdgongU3i9XcWWV8Wc4GQJi5/+lzQZ9GeyoIJML5dYt8OjQA3JGjzpLGp3TPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W0SQtRBZ6CrILur4deAIaiPQOBeiLpgxgmfnXuX1UxU=;
	b=fMqnxFkjxK8DisUWbqg/RafiwfQcQQyy7ZUlrX53Umk0YUMlCQOZ6Jgr5Aom0VThmIdM
	 9DE+P3cSG9o67FBQbEkqMXb5sWcO/xJltxY8kONd4u9RN9TSMqhGq3T06JIpNYR/qx7z5
	 YKaf2qEDdDHkKDDKAafYGbTKaYQXhSYMAZ8bYFOfnovJLFVnLoIIDux5BujtKGUxv/mSG
	 O+gf1lGRMqHUEQebn5mEKpgK40q7hMNdRWSFHaowm/Az1JDRJ2zXKYTsLe2abkofixluF
	 l+9tnRURV6seMQ1obAhFO7G7PjVZ55v+izmlu4EOJIPpZ1ZDxDaAMONWX6utfY/fXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eymps1b0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A19D606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eymps1b0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0021F01564;
	Mon, 14 Dec 2026 10:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243383;
	bh=W0SQtRBZ6CrILur4deAIaiPQOBeiLpgxgmfnXuX1UxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eymps1b0SfgoQr4SYyogF1NfZqnvXmEK0pBeq+qo13BVRvDHXLwxDrOCtpYLDmsG9
	 hapxBwq/hwnTQg9gqdwqDVpRL1WPIf6yV0kzdKdfIvgBhjuIweC+1cWPUpBHzNHIhn
	 EUGVA11WC2/wl0sG/53dtvB+exvoLYWHXxMlYC5IeIkcY/AUhhnYTsp5n3HTYlrV5P
	 nmtFQZc1sXRVI2y3PxoXAgW9BfVsAj1RaiCQcpyQL3lu229TuzaghlCmr8GIA7t3qi
	 NAoOtYJNVVefcOxUMAzjjrEZe35/gWx9uc0Kub0wL4mNRmolhE8HH8Nre7MLWrzsuG
	 1SqdBRaOUm7VA==
Message-ID: <sashiko-outbox-268285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480
 USB-C protocol chip
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-4-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-4-dc_redstone@outlook.com>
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
Date: Mon, 14 Dec 2026 10:16:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] arm64: dts: qcom: sm8250-hdk: Author and Signed-off-by email
  mismatch
- [Medium] arm64: dts: qcom: sm8250-hdk: usb_1_qmpphy missing
  mode-switch for DP altmode
- [Medium] arm64: dts: qcom: sm8250-hdk: i2c15 enabled without gpi_dma2
  supplier
- [Medium] arm64: dts: qcom: sm8250-hdk: power-role source conflicts
  with dual-role PDO
- [Medium] arm64: dts: qcom: sm8250-hdk: unusual FSA4480 I2C address
  0x43 vs 0x42
- [Low] arm64: dts: qcom: sm8250-hdk: non-generic node name fsa4480@43
--

commit ba70eba6dbbda08bb497379646d2e81f4bf9b1e9
Author: ShiTou Hong <redstone.dcity@gmail.com>

> arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
>
> The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
> This is implemented with the FSA4480 chip,
> which hasn't been added in the dts file.
>
> Change the USB controller mode to OTG.
> Enable the i2c controller for the chip and the dp controller.
> Configure the PM8150b type-c module and vbus regulator.
>
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>

[Severity: High]
The Author email address (redstone.dcity@gmail.com) does not match the
Signed-off-by email address (dc_redstone@outlook.com), which triggers a
checkpatch FROM_SIGN_OFF_MISMATCH warning.  Should both use the same email
address?

> diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dt=
s/qcom/sm8250-hdk.dts
> index 9dd380fbebb6e..1efa9d53e3f1e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts

[ ... ]

> @@ -445,10 +446,42 @@ lt9611_out: endpoint {
>  	};
>  };
> =20
> +&i2c15 {
> +	clock-frequency =3D <400000>;
> +
> +	status =3D "okay";

[Severity: Medium]
Does i2c15 need gpi_dma2 enabled here, as gpi_dma0 is enabled for i2c1?
In sm8250.dtsi, i2c15 references gpi_dma2 in its dmas property while
gpi_dma2 is disabled by default.

If SE15 firmware sets FIFO_IF_DISABLE, geni_i2c_init() cannot fall back to
FIFO mode and setup_gpi_dma() will defer probe indefinitely, preventing
both fsa4480 and pm8150b_typec from probing.

> +
> +	fsa4480@43 {

[Severity: Low]
Should this node use the generic name typec-mux@43 instead of the chip
name fsa4480@43?  The fcs,fsa4480 binding and the other qcom board dts
files use typec-mux.

> +		compatible =3D "fcs,fsa4480";
> +		reg =3D <0x43>;

[Severity: Medium]
Is the FSA4480 strapped at I2C address 0x43 on SM8250-HDK?  Every other
fcs,fsa4480 node in the tree (including the other HDK boards) and the DT
binding example use 0x42.

If the address is wrong, fsa4480_probe() fails with -ENODEV on the
FSA4480_DEVICE_ID read and pm8150b_typec will defer probe indefinitely.

[ ... ]

> @@ -466,6 +499,68 @@ &mdss_dsi0_phy {
>  	status =3D "okay";
>  };
> =20
> +&pm8150b_typec {
> +	status =3D "okay";
> +
> +	vdd-pdphy-supply =3D <&vreg_l2a_3p1>;
> +
> +	connector {
> +		compatible =3D "usb-c-connector";
> +
> +		power-role =3D "source";
> +		data-role =3D "dual";
> +		self-powered;
> +
> +		vbus-supply =3D <&pm8150b_vbus>;
> +
> +		source-pdos =3D <PDO_FIXED(5000, 3000,PDO_FIXED_DUAL_ROLE |
> +					 PDO_FIXED_USB_COMM |
> +					 PDO_FIXED_DATA_SWAP)>;

[Severity: Medium]
Does power-role =3D "source" conflict with PDO_FIXED_DUAL_ROLE in
source-pdos?  TCPM advertises PDO_FIXED_DUAL_ROLE to the partner, but
tcpm_pd_ctrl_request() rejects PD_CTRL_PR_SWAP whenever port_type is not
TYPEC_PORT_DRP.

In addition, TYPEC_PORT_SRC puts PM8150B into EN_SRC_ONLY (Rp only) in
qcom_pmic_typec_port_start_toggling(), so switching usb_1_dwc3 to otg with
usb-role-switch prevents CC attachment to source-only USB hosts for
peripheral mode.  If the board cannot sink VBUS, drop PDO_FIXED_DUAL_ROLE
from source-pdos; otherwise configure dual power role.

[ ... ]

> @@ -587,28 +692,35 @@ &usb_1_qmpphy {
>  	vdda-pll-supply =3D <&vreg_l9a_1p2>;
>  };
> =20
> -&usb_2_qmpphy {
> -	status =3D "okay";
> -	vdda-phy-supply =3D <&vreg_l18a_0p92>;
> -	vdda-pll-supply =3D <&vreg_l9a_1p2>;
> +&usb_1_qmpphy_dp_in {
> +	remote-endpoint =3D <&mdss_dp_out>;
>  };
> =20
> -&usb_1 {
> -	status =3D "okay";
> +&usb_1_qmpphy_out {
> +	remote-endpoint =3D <&pm8150b_typec_mux_in>;
>  };

[Severity: Medium]
Does usb_1_qmpphy need mode-switch enabled for DP altmode to work?
sm8250.dtsi only sets orientation-switch on usb_1_qmpphy, and neither
sm8250.dtsi nor this patch adds mode-switch.

In drivers/usb/typec/mux.c, fwnode_typec_mux_get() matches remote endpoints
via typec_mux_match() with id "mode-switch", so usb_1_qmpphy is skipped.
As a result, qmp_combo_typec_mux_set() is never called and the PHY stays in
its default QMPPHY_MODE_USB3DP instead of switching to QMPPHY_MODE_DP_ONLY
or QMPPHY_MODE_USB3_ONLY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D3
