Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725122;
	b=N0mo2bTD1LD/oPkAk6nDYmwrPnT0iU43pB4GuR18PhxIzacTkh9q5XDK0qKHYhar2fZW
	 tIRDHBJ7hVzbeZ5kB2Rlnyfhhki4DxmbaFJgFXW6QG9Ql8nvslnbyVnlS/CWT7Q8Sq5MO
	 Xx6eXUgtXpDzD0xAI/IhjTqY+9Lp/vCFYcAiG2X+s34uziACsi/GDRQn4nr5OLOW1EwIJ
	 dnJdp3lubMNdFiBNOr0oOrQ4lSetI4HLyLhF8e/hqtuVbMl4qHk12KaVUfz3O5oL4OVvN
	 diUBYVPXzMIThFe3QhKdcSRoO8pZKVvTaGliUva4qyV6IaNVU4Je9AAMsybWSSMhS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qwzfXExVbLinSLpYX2KDlzRHZ89Nx3rl2J/x+9bP4kQ=;
	b=ksh+WMLpKsigWMQpIarvXYUvyIH3DA1GqhM3j+ufGt9TmBBk/bheYUO0w7SwnxMlzs0a
	 yVoHhD1LHy6DvUXD1WZ5oY6L6lcyoEoaa3u7N7BQ6iLUmHyOrgGydJ2UVpRvwOasR592A
	 KcAeNXHvPo+CQ8I7wcfCD2G/hLVzxjfxUc3zOZOjUNfIWx8lhFPDWwGiHzlDA7Y8f92Pr
	 tgDZ2vekh894I2nq04P28mWazvcxvHbjfzJvhu5XNzASxwKE0jSWr1PXOzAeWIkUIi4wh
	 Mkc6FBYRtEBjrDLBhYfvi5d8edB5cslx/mebsYo88t7cqQRTw254/5AmI8mgXg/l7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M+564U9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F92606A334
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+564U9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F721F00A10;
	Tue,  8 Dec 2026 10:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725121;
	bh=qwzfXExVbLinSLpYX2KDlzRHZ89Nx3rl2J/x+9bP4kQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M+564U9/okLYew49usomPwbug0WPS919AAdeWIt6JybwvRtvvQGwFM3Gf2mv3xfkJ
	 ERvbmMjZDLKFFjzyZZyliFzIyI60vO/fxcAnCn1p67CM3YV9Vre4vVQ7Un6fLH9P7y
	 d5gnvwA19mRQihiMniJXPOzd7RvPwJ1/LvxLo2r0yQqZS2QB9koX7jPhd6vYwbcsjU
	 6bsYGb88b/rF3OMfwROjgD+tlUSo9zRxOV83teWEqrUpo5a+kiGpiSrmDzrYA4YmJV
	 jbJz7UITbD7M7FsQfXy33H4cbUqlFp4XM8sJxk8wYtWNUSPiotP+oC1nh1Elw0GayA
	 vlrwcSEJQASNA==
Message-ID: <sashiko-outbox-256158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector
 for Wi-Fi/BT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zijun Hu" <zijun.hu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:18:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: glymur-crd: pcie-m2-e-connector breaks
  WCN7850 Bluetooth
- [Low] arm64: dts: qcom: glymur-m2-wifi-bt.dtsi uses brittle
  delete-node layering
--

commit 9d54a841fa6e4ffcc0b7cab834b6801b81c10df6
Author: Zijun Hu <zijun.hu@oss.qualcomm.com>

arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for Wi-Fi/BT

This commit adds glymur-m2-wifi-bt.dtsi and includes it from glymur-crd.dts
to replace the fixed wcn7850-pmu, Wi-Fi, and Bluetooth nodes with a
pcie-m2-e-connector node wired to pcie4_port0 and uart14.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64=
/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> new file mode 100644
> index 0000000000000..f1a6897619937
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> @@ -0,0 +1,75 @@
[ ... ]
> +/*
> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an =
M.2
> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu=
" to
> + * the dedicated "pcie-m2-e-connector". Include this file if more types =
of
> + * M.2 cards may be attached.
> + */
> +
> +/ {
> +	/delete-node/ wcn7850-pmu;
> +	/delete-node/ regulator-wcn-0p95;

[Severity: Low]
Can this switch be done directly in glymur-crd.dtsi instead of layering a
single-user override file with /delete-node/ directives?  Leaving
wcn7850-pmu in glymur-crd.dtsi splits the wiring across two files and leaves
glymur-sip-crd.dts, kalambo-crd.dts, and mahua-crd.dts on the old setup.

The header comment also claims this converts boards from "qcom,wcn*-pmu",
but /delete-node/ wcn7850-pmu hardcodes that literal node name.  On a board
with another PMU node name, dtc silently ignores the deletion and leaves
both nodes claiming the same GPIOs and pinctrl state.

> +
> +	wifi-bt-connector {
> +		compatible =3D "pcie-m2-e-connector";
> +		vpcie3v3-supply =3D <&vreg_wcn_3p3>;
> +		vpcie1v8-supply =3D <&vreg_l15b0>;
> +
> +		w-disable1-gpios =3D <&tlmm 117 GPIO_ACTIVE_LOW>;
> +		w-disable2-gpios =3D <&tlmm 116 GPIO_ACTIVE_LOW>;

[Severity: High]
Does moving TLMM GPIO 116 to w-disable2-gpios break WCN7850 Bluetooth
power-on on Glymur CRD?

pwrseq_pcie_m2_probe() requests w-disable2 with GPIOD_OUT_HIGH, driving
active-low GPIO 116 physically low until a consumer enables the "uart"
target.  pwrseq_pcie_m2_match() only matches the remote port parent
(uart14, i.e., &serdev->ctrl->dev) and only exposes "pcie" and "uart".

Even when pwrseq_pcie_m2_create_serdev_one() creates the bluetooth serdev
node, qca_serdev_probe() in drivers/bluetooth/hci_qca.c still only calls
devm_pwrseq_get(&serdev->dev, "bluetooth").  That returns -EPROBE_DEFER,
which hci_qca ignores by setting bt_power->pwrseq to NULL.

Because nothing enables the "uart" target on &serdev->ctrl->dev, GPIO 116
remains permanently low and WCN7850 Bluetooth cannot power on.  WCN7850
cards whose PCI subsystem ID is not in pwrseq_m2_pci_ids[] will also have
no Bluetooth serdev device created at all.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gly_cnss_d=
t-v1-1-c14a52af0a81@oss.qualcomm.com?part=3D1
