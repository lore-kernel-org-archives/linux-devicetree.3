Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001190;
	b=MY4N935asMzMWc08C6fcVzOyJYcwlVds+kp3dq7pT1cr/4RNb3/30KKTEas1PBolPtkO
	 hewB0MTTX0+FRutZz7o4Z3FGOLQMah7CjByZ013G3eVFk//Bxw2yQpBki+iNU+Gw17FT1
	 WGpTfpSunBQO6TJ4gtYnOjOM6MrftYki4sBvmv2001zHH7Ox21wnOLy25Fwvgi+Ux9zQi
	 yoTlMo7YwfIhg1sxk47xPFr6TBX4y3r7h6DWkQ2M/FgyJ/oHD8UBAWkyl+3DTpu1mfmO4
	 3vL8rGHp8MfyCVKu8vWZNPJkRK/M6bLqL79pBAfH84iyKjhvxJqmGzE5bihs+RVqpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WL6n0ot98nh11e6yFPWj0Q8GlMuSnJPe0q+4Von7gFI=;
	b=nISxgeaupkfDipc4AwtIGZLmd0x0X+ty+zsreMnQeTtaACBuJzYiDjO+icwtEKp2xz3V
	 dSaOmfFfuuYBX6wpoxfE4iMtdNt7JzhehCzr74D4gWvzZ717/LQchtRp+DlKzNLc5fYHY
	 uDAVaNetvhrsjKisADNnRojK27DRY16EOBH2ybJDf8r5ziOVOJpYh9nDFgQZFs1JiTv/q
	 7AePD+zAyoVHuAbjggi3vO1V/SB96B/S+7D5arH13lpWCU5nQhPG5ZAvb02BpYb4RGdXZ
	 YTweYRu6GN305I2GbcxeTTxqOi04izmEMFI2E+fSi2rNhofjhsxSPvn2VhGLlRCQkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+A5Zvl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E19C606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+A5Zvl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81ADD1F01562;
	Fri, 11 Dec 2026 14:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001189;
	bh=WL6n0ot98nh11e6yFPWj0Q8GlMuSnJPe0q+4Von7gFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C+A5Zvl9V/09kDriIjA5OKzwEeqe/daGPlZ8TsWlur+YfkCFoRDyVSMAuXSPNNtLx
	 BBpqqzIgpR5aOIyZau4B7cK+ESV1aGnD2jolx/3gO8tJ47qjW+FlFDSiq/G5kpVzZ5
	 HH5pSgcrzVu091Cx1Zn0eEsAVcwWH46mac7IXirH7BroWSFcbyOhbioBZ5UI7u07nx
	 1WtCnfoZZFksKVhISgPSFnwJGRJOGHE57uK2MusLlGFa1BkWxgdo45QcfDtSdNqHS4
	 Mr+aLcHM6wO4HCmTETrTK/aqZsBZGpLuszFcbK5e29BM8i0LM4W6pWjDDlLhIm/Abs
	 hyzydeK+9O6Mw==
Message-ID: <sashiko-outbox-263757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe
 WiFi/BT M.2 connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abel Vesa" <abel.vesa@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-xps13-m2-e-connector-v1-1-19e4a13d0574@oss.qualcomm.com>
References: <20261211-xps13-m2-e-connector-v1-1-19e4a13d0574@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 14:59:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: unverified WCN7850 PCI subsys ID for
  xps13-9345 BT pwrseq
--

commit 3667ba7f3a18a5356f69ea3b439b40999e6686a6
Author: Abel Vesa <abel.vesa@oss.qualcomm.com>

arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 connector

This commit replaces the qcom,wcn7850-pmu node, its internal LDO
regulators, and the static wifi and bluetooth child nodes on the Dell
XPS 13 9345 with a qcom,pcie-m2-1620-lga-connector node linked to
pcie4_port0 and uart14 via OF graph endpoints.

> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch=
/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> index bb7d91ed08ba4..7fe2a43444968 100644
> --- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts

[ ... ]

> @@ -1448,17 +1399,10 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  &uart14 {
>  	status =3D "okay";
> =20
> -	bluetooth {
> -		compatible =3D "qcom,wcn7850-bt";
> -		max-speed =3D <3200000>;
> -
> -		vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> -		vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> -		vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> -		vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> -		vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> -		vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> -		vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> +	port {
> +		uart14_ep: endpoint {
> +			remote-endpoint =3D <&m2_e_uart_ep>;
> +		};
>  	};
>  };

[Severity: Medium]
Does the XPS 13 9345 WCN7850 module expose a PCI subsystem ID that is
already in pwrseq_m2_pci_ids[]?

Removing the static bluetooth child node delegates Bluetooth serdev
creation to pwrseq-pcie-m2.  In drivers/power/sequencing/pwrseq-pcie-m2.c,
pwrseq_m2_pci_ids[] matches WCN7850 (0x17cb:0x1107) by subsystem ID and
currently only lists 17cb:337c, 17aa:e0e9, and 105b:e0ee.

If this board reports a different subsystem ID, pwrseq_pcie_m2_notify()
and pwrseq_pcie_m2_create_serdev() silently skip serdev creation without
logging an error, leaving Bluetooth absent on boot.  Confirming the PCI
subsystem ID and adding it to pwrseq_m2_pci_ids[] first would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-xps13-m2-e=
-connector-v1-1-19e4a13d0574@oss.qualcomm.com?part=3D1
