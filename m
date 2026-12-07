Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657788;
	b=DhBx86rFsTUtCNEaFIbS+h9hhW+cojnq1kRn9xU18ixQtXQCOlEWsKJiUEepA3TbBAaO
	 xRuIj8C7mlKxksoCu+1d0W6cepnMSZPltHb6wss2GXbVjxKBfRc514ICaRQzC3rVgh5yd
	 wY73oKg1gpJg5YE4RccPyuNaERGkSj5aL9MgOM0YuHEBi5SbispVLqbWYRVgJ6I7/FoIg
	 z6NMX6DpfeVn27XrVlhOYW0u6ZU7+i6CfuIvkl8DaxWzYyq3mmujFWFCREJBXUzykc1pl
	 bBvIwdD+Q8aVAg+MpOz6Pi6pYldhlxu4Lxayy4B0pnHkUKnPbrwKvf0pf1UR4wOtAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LKHT33otqJcDix82297IQfb+d+sKZ66gLW9AmdEwrlo=;
	b=oUH9juMKHPoDp14P9FDdVQsm1tAilTlm31WIvacVq+nJE3uZvbQjV9d0w/wPe5Efs9PU
	 X41KemE5FNsiYLCmRG61mL8LTGOsD/kCGIacohybAQu6S1Bf+ZuF7hJV9kQ7OCY6MzOn3
	 1m5OLYwBxt/FOKQEm1gt7Yc4T6rp6eloaNXF2D7tBIKo+wxVfbKhwmntKKOyJLatJ3w5q
	 UIdTGNZeXRch5VjSHbImrn3A0hbC+lnqxX1CiKJJqhld1pdvMlZJGkA/vJqdTQSKq9tmZ
	 XG+BCmbzRrXd1QlidNb9dAGoiEPcVxgvtRbeIuooJJ0cm/bO/Yw61h4L9Q41sYIDsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThLC0cM0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFABE606A683
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThLC0cM0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB861F00A12;
	Mon,  7 Dec 2026 15:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657788;
	bh=LKHT33otqJcDix82297IQfb+d+sKZ66gLW9AmdEwrlo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThLC0cM0Y+m8M5M3bsC2RXVLMGbE9IUa1UzB88/m891FegZPugHnGQEe/vB1iB+ty
	 XFda9vMPGLZq2D0737f7ZVOXs8VnmBMNRO/Mm4cjBurx7M9+alTvzKvvSNNtBg61xF
	 H8qHs4GblMCSE4UyPZ4yJ3uCawKOGQiG2HFuyf+PSeKlJaALkgo4oe0RWqJEBfyFsk
	 ZqSW3o0rzwU6wYjGuni4rkXfe4aDAEvKBMkDBiEFm4z2rlXlsRZnsBzHaRCHEkdLo2
	 dkBEBaYeV1dmNsdg0n5ccbgx1dO8EgoNlx8jE8kv8liEcW8Dse5iq9xIymhU5y6aEB
	 y3vB9iZIxuG+A==
Message-ID: <sashiko-outbox-254365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:36:27 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] arm64: dts: qcom: commit message cites M.2 Key M instead of Key
  E
- [Low] arm64: dts: qcom: redundant compatible and port anchors in t14s
  dtsi
- [Low] arm64: dts: qcom: pinctrl node wcn-wlan-en-state omits bt in
  name
--

commit 0b7a8f36fbbf0746cf523161a22f6774c3566970
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2 1620 LGA=
 connector

This commit adds the soldered-down PCIe M.2 1620 LGA connector node for
WLAN and Bluetooth on the Lenovo ThinkPad T14s, along with its power
regulator, pinctrl states, and PCIe/UART endpoint connections.

> Though, there is no 1620 LGA form factor defined in the M.2
> spec, it looks very similar to the M.2 Key M connector by supporting both
> WiFi and BT interfaces.
>
> Hence, add the M.2 1620 LGA connector node with fallback to Key E.

[Severity: Low]
Should "M.2 Key M connector" here be "M.2 Key E connector"?  Key M is for
storage devices, whereas Key E is for WiFi and BT and matches the Key E
fallback in the next sentence and the pcie-m2-e-connector compatible.

> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi =
b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 00b69124f35b6..4ef8f2534c470 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi

[ ... ]

> @@ -1279,8 +1338,16 @@ &pcie4_phy {
>  };
> =20
>  &pcie4_port0 {
> +	compatible =3D "pciclass,0604";
> +
>  	reset-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
>  	wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	port {
> +		pcie4_port0_ep: endpoint {
> +			remote-endpoint =3D <&m2_e_pcie_ep>;
> +		};
> +	};
>  };

[Severity: Low]
Can this drop the redundant compatible property and override
&pcie4_port0_ep directly?  hamoa.dtsi already defines
compatible =3D "pciclass,0604" and the port/pcie4_port0_ep node on
pcie4_port0.  The same applies to &uart14 below, where &uart14_ep is
already defined in hamoa.dtsi and can be overridden directly instead of
redeclaring the port and endpoint nodes.

[ ... ]

> +	wcn_wlan_bt_en: wcn-wlan-en-state {
> +		pins =3D "gpio117", "gpio116";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-disable;
> +	};

[Severity: Low]
Should this node be named wcn-wlan-bt-en-state instead of
wcn-wlan-en-state?  The label and pin list cover both WLAN (gpio117) and
BT (gpio116), and sibling Qualcomm board DTS files use
wcn-wlan-bt-en-state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-pci-m2-gly=
mur-dts-v1-0-adf125da736d@oss.qualcomm.com?part=3D2
