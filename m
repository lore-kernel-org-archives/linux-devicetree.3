Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125839;
	b=E5anfyLH4DMOK5Ud7TxKcJCRLYgX9t7EDGSBAawvPSaTS1bq4YvCyQVm0+1IUeBJHAPd
	 gcApHdXACWPcgqN+ek5U/K2Oixb90ZvNw6YJrmHs97u+HdupU9qhVqGCayIDGum28pw0M
	 RdUmLy9H7XJ550GN1+zKzvv2t7DIqEmK6N1+hfa6PsVHIjtd9t/KPtlDsKILEqUrYXClq
	 bd/4PrFWfZ18/D1swut/OKBp/pPL0jPAEiKRhjLKemkJKfYlPwY1+tYWsluxt9W75LFPT
	 tO+3vj5sVQ/BxmkjZg5ec7Sy64KVOTVz+CIlHfoV12DeJN5zpoSYn1cwB+A+fzaoh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nPhQWW7qQn6GW9Mf0Mxk8KUwDazQ6qe5Ru4pIhh8nuM=;
	b=D4HOyQ/2mDGRUEfBVjUP296z26Egrz8Zx0qS9Cg0vYDIU959zOngoshFbzeGfmoi+j5N
	 CxXb1M3JNU85tOnOTGW0juforJPTG/bqTSv0gmuGBX3spEEFXFbLaMhT40gSGr2/GVTMx
	 drYjlnOzAXEvopPZSfWF46Iuyrx42hE/d+S2FSppi1NY0k6QTm1EWURJ05d5ddq5abwTP
	 eqtxPSYtE+3639aWh67HaTzVVRYPy2lss1Y8eXZLKabw8LfkSuNFo7RzU5S7R+IgqVqvs
	 BbZoW2m2NZp1K94cyxAE73Aj4sKLn4tJRv0kwc2h9Uw0tvKu88TYfcl+h7D5WfCMp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZOY1/NkP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01577606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOY1/NkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1371F00897;
	Tue,  1 Dec 2026 11:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125838;
	bh=nPhQWW7qQn6GW9Mf0Mxk8KUwDazQ6qe5Ru4pIhh8nuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZOY1/NkPWOnjxQzAHvC5mi3I+/tq3jw7hBZcALwMbBfFBNuIfMze4jgLULQdrZqIm
	 6sgen8oKFw2i5JF9Q3fPEgG/qVrC08TrWiuFCuq8APkzePU9unm7JrFtqCal6woOQC
	 N48+fj8tn0edVH/uyui/MkW1tPJZR0DYu42hzM1gJv6v05Gsp0WVkMAu8OdYcZ8cM4
	 yMYksJO07PehyvQ0X3SUEzVB3LqkJ1blx30bEQVYIGvdKFPDD0dp4UeG9eL0DC2Du+
	 sI2CPEV1mmP078cqTq/F3Nevr86tO0KQpwWF8SitBzgliJ8aweZALQtStDWjblVKXu
	 TM4rGhfNfzJaQ==
Message-ID: <sashiko-outbox-243218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add the ASUS ProArt PZ14
 (HT7407NA)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birk Skyum" <birk.skyum@pm.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
References: <20261201-qcom-asus-proart-pz14-v1-0-84d98e88d8d2@pm.me>
 <20261201-qcom-asus-proart-pz14-v1-2-84d98e88d8d2@pm.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 11:50:38 +0000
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
- [High] arm64: dts: qcom: unmatched pci17cb,1112 compatible on wifi@0
  defers pcie4 probe
- [Medium] arm64: dts: qcom: duplicated Glymur CoB power grid instead of
  glymur-cob.dtsi
- [Low] arm64: dts: qcom: obsolete 256 MiB linux,cma reserved-memory
  node retained
--

commit 31c9ee1e3820a93811d516e3faa81ca5119f6aa4
Author: Birk Skyum <birk.skyum@pm.me>

arm64: dts: qcom: Add the ASUS ProArt PZ14 (HT7407NA)

This commit adds the devicetree for the ASUS ProArt PZ14 (HT7407NA) tablet
based on the Qualcomm Snapdragon X2 Elite (Glymur) platform.

> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-proart-pz14-ht7407na.dt=
s b/arch/arm64/boot/dts/qcom/glymur-asus-proart-pz14-ht7407na.dts
> new file mode 100644
> index 0000000000000..f7bbc0fb9264a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-proart-pz14-ht7407na.dts
> @@ -0,0 +1,1017 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * Copyright (c) 2026, Birk Skyum <birk.skyum@pm.me>
> + */
> +/dts-v1/;
> +
> +#include "glymur.dtsi"
> +
> +#include "pmcx0102.dtsi"
> +#include "pmh0101.dtsi"
> +#include "pmh0110-glymur.dtsi"
> +#include "pmh0104-glymur.dtsi"
> +#include "pmk8850.dtsi"
> +#include "smb2370.dtsi"

[Severity: Medium]
Should this board include glymur-cob.dtsi instead of open-coding the PMIC
includes, the apps_rsc regulators, and the on-SoC peripheral supplies?

Commit 6fdce1f4a17b ("arm64: dts: qcom: Consolidate Glymur CoB power grid")
factored out the common Chip-on-Board power grid into glymur-cob.dtsi and
converted glymur-asus-zenbook-a14-ux3407na.dts to use it.  Open-coding an
older snapshot here omits regulator-boot-on from vreg_l4c1 (from commit
09096b4ea1bd ("arm64: dts: qcom: glymur-crd: Mark L4C regulator as boot-on
to save power")), leaving L4C1 enabled when usb_2 is disabled, and retains
pre-consolidation voltages on vreg_l2c1, vreg_l3c1, and vreg_l2f0.

[ ... ]

> +	reserved-memory {
> +		linux,cma {
> +			compatible =3D "shared-dma-pool";
> +			size =3D <0x0 0x10000000>;
> +			reusable;
> +			linux,cma-default;
> +		};
> +	};

[Severity: Low]
Can this linux,cma reserved-memory block be dropped?  Commit b7306b1cea38
("arm64: dts: qcom: glymur-asus-zenbook: Drop the CMA region") removed it
from the other Glymur ASUS boards because the PCIe SMMU is owned by Linux
and PCIe devices use translated IOMMU domains.

[ ... ]

> +&pcie4_port0 {
> +	reset-gpios =3D <&tlmm 146 GPIO_ACTIVE_LOW>;
> +	wake-gpios =3D <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	wifi@0 {
> +		compatible =3D "pci17cb,1112";
> +		reg =3D <0x10000 0 0 0 0>;
> +
> +		vddaon-supply =3D <&vreg_pmu_aon_0p59>;
> +		vddwlcx-supply =3D <&vreg_pmu_wlcx_0p8>;
> +		vddwlmx-supply =3D <&vreg_pmu_wlmx_0p85>;
> +		vddrfacmn-supply =3D <&vreg_pmu_rfa_cmn>;
> +		vddrfa0p8-supply =3D <&vreg_pmu_rfa_0p8>;
> +		vddrfa1p2-supply =3D <&vreg_pmu_rfa_1p2>;
> +		vddrfa1p8-supply =3D <&vreg_pmu_rfa_1p8>;
> +		vddpcie0p9-supply =3D <&vreg_pmu_pcie_0p9>;
> +		vddpcie1p8-supply =3D <&vreg_pmu_pcie_1p8>;
> +	};
> +};

[Severity: High]
Will compatible =3D "pci17cb,1112" on wifi@0 cause pcie4 probe to defer
indefinitely?

Because wifi@0 has a "pci..." compatible and vdd*-supply properties,
qcom_pcie_host_init() -> pci_pwrctrl_create_devices() creates a pwrctrl
platform device for it, and pci_pwrctrl_power_on_device() returns
-EPROBE_DEFER until a pwrctrl driver binds:

drivers/pci/pwrctrl/pci-pwrctrl-pwrseq.c:
static const struct of_device_id pwrseq_pwrctrl_of_match[] =3D {
	{
		/* ATH11K in QCA6390 package. */
		.compatible =3D "pci17cb,1101",
		.data =3D &pwrseq_pwrctrl_qcom_wcn_pdata,
	},
	{
		/* ATH11K in WCN6855 package. */
		.compatible =3D "pci17cb,1103",
		.data =3D &pwrseq_pwrctrl_qcom_wcn_pdata,
	},
	{
		/* ATH12K in WCN7850 package. */
		.compatible =3D "pci17cb,1107",
		.data =3D &pwrseq_pwrctrl_qcom_wcn_pdata,
	},
	{ }
};

No driver (or DT binding schema) matches "pci17cb,1112", so pcie4 never
completes probing and the Wi-Fi card is never powered on or enumerated.
Both glymur-asus-zenbook-a16-ux3607oa.dts and
glymur-asus-zenbook-a14-ux3407na.dts instead model this card through a
wlan-connector node with compatible =3D "pcie-m2-e-connector" linked via OF
graph endpoints to pcie4_port0 (which binds to pci-pwrctrl-slot) and
uart14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-qcom-asus-=
proart-pz14-v1-0-84d98e88d8d2@pm.me?part=3D2
