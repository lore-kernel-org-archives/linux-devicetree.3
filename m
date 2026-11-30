Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036498;
	b=abzn2Yn81Cq0IMAMuQgpuiAfsBoc3HxG2KuboUh7D6c1fFiZ/wFb3dRRr/bAn8f3Qdyq
	 4dKuNaJFnY7LwVcaPnBtM/X0iWLk7u/AvbVax7IZqeIwKy3G4KH34E2UDtZZcKljZSSUy
	 dR4zJD2442YS+xECEIFvTaGuIXPua5zKBPWFGZz14a++75zYHoxLHhO5UK9VbdeUlf4Gx
	 5Y05MhOLsRhihwUu99Pmox3ZTJsuXUg+HqUl/LSqf5i1EyRYKM04kftN5JjOiuOqP5Mik
	 5Z90q1tsq4LOXVqMZf1Toq8mb5zeVxLbhtvBEi46nSQR3KdVK1A5tYLIWVCv5/S9MSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MIycsyOsgH36z3LeiF+qO/coMLZ7LmWEIRSNvu+X8WY=;
	b=Lcg4Exd7fnxw7c1QtFfwu8D2GteDTK1/Kt1Fhs97oAUHXxOWwk+fxHLMND315BjGrlBO
	 B1uu8Pxc6ksAHFgTTMHOkTFaRoyZZ1cjPn7cmIooaNH/q9fHFrwHn9wVWs+hMmiSMtIzq
	 IYAU+pjDQhgSQDyON/KeHt+WtJ3peynA8iSrtWBvjpyzWaRMCKkHaKwXVoc9QO4KMHdoY
	 dtMc9Y/mKRF2mA774YbUcmOkAs9auv22hs3B32kDNEVNY/k4hj3lYtgCTXhROcEUsl2/o
	 1S03W6IIIfc6Qk4J82bthdJOiTZymU7t8PFjByuNkEsbRcSZGoOij46SdwjCGUr+GZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7CgtSmY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AB9606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7CgtSmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD281F00896;
	Mon, 30 Nov 2026 11:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036497;
	bh=MIycsyOsgH36z3LeiF+qO/coMLZ7LmWEIRSNvu+X8WY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7CgtSmYGEe+1YgoMqVGDYN/RJ24+nL8dJeSnrpozwI769xUHy6eXxKs4a03E9JRU
	 ybvq+1JpI1M+t+htn7rNPa52DC+9g6ZHxPYc+YYz+1CpYk/5JiC/xmAQ54N7p08zMP
	 1/1XoriaxHhyW9j/7gkWXTUM5Z/0J5zAVDsB8TbJ2e5ZCZxKyZM0UoDnzJYof2P9XD
	 AtykYfnQx2WFUskf5sUz+EVMibjldqgHgWVBic0Au724ubI9sYmnmw7UWJ6Vsu9l52
	 1GH+W7KM+LuE+7KjAAR3X+1teZhPXxTtE2y65Nii+Q185e/nwqe4L5HpDT6Sd9BGaH
	 AhckVzgiXoajQ==
Message-ID: <sashiko-outbox-240908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera
 NoC node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:01:37 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: lemans: camnoc placed in lemans.dtsi instead
  of embedded
--

commit 7689c69cce14e149630a0e91c0a80ffce40e68b0
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

arm64: dts: qcom: sa8775p: add the Titan camera NoC node

This commit adds the Titan camera NoC interconnect provider node to
lemans.dtsi and removes it in lemans-gearvm.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boo=
t/dts/qcom/lemans-gearvm.dtsi
> index 91c97a55f2787..ad7463a701bab 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
> @@ -3,6 +3,11 @@
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
> =20
> +#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
> +#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
> +#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
> +#include <dt-bindings/power/qcom-rpmpd.h>
> +
>  #include "lemans.dtsi"
> =20
>  /delete-node/ &xbl_boot_mem;
> @@ -21,6 +26,7 @@
>  /delete-node/ &pil_video_mem;
>  /delete-node/ &scmi_mem;
>  /delete-node/ &firmware_reserved_mem;
> +/delete-node/ &camnoc;
> =20
>  / {
>  	clocks {
> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/q=
com/lemans.dtsi
> index e298747c06bc4..18148e1582e30 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
> @@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
>  			};
>  		};
> =20
> +		camnoc: interconnect@ac1a000 {
> +			compatible =3D "qcom,sa8775p-cam-icc";
> +			reg =3D <0x0 0x0ac1a000 0x0 0x9400>;
> +
> +			interrupts =3D <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
> +
> +			clocks =3D <&gcc GCC_CAMERA_AHB_CLK>,
> +				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
> +				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
> +				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +				 <&camcc CAM_CC_CORE_AHB_CLK>,
> +				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
> +				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
> +			clock-names =3D "iface",
> +				      "gcc_axi_hf",
> +				      "gcc_axi_sf",
> +				      "slow_ahb_src",
> +				      "cpas_ahb",
> +				      "core_ahb",
> +				      "fast_ahb_src",
> +				      "cpas_fast_ahb",
> +				      "camnoc_axi",
> +				      "camnoc_axi_src";
> +
> +			power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>,
> +					<&rpmhpd SA8775P_MMCX>,
> +					<&rpmhpd SA8775P_MXC>;
> +			power-domain-names =3D "top", "mmcx", "mxc";
> +
> +			operating-points-v2 =3D <&camnoc_opp_table>;
> +
> +			interconnects =3D <&gem_noc MASTER_APPSS_PROC 0
> +					 &config_noc SLAVE_CAMERA_CFG 0>,
> +					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
> +			interconnect-names =3D "cfg", "hf";

[Severity: Low]
Should camnoc (or its platform resource properties) live in
lemans-embedded.dtsi instead of lemans.dtsi?

Commit 1f90a2bab7f6 ("arm64: dts: qcom: lemans: Move platform resources
into lemans-embedded.dtsi") moved all Linux-managed clock controllers,
interconnect providers, and RPMh power domains out of lemans.dtsi so that
lemans.dtsi stays self-contained and shared with the SCMI-based
lemans-gearvm.dtsi.  Placing camnoc in lemans.dtsi references binding
macros and phandles (&gcc, &camcc, &rpmhpd, &gem_noc, &config_noc,
&mmss_noc, &mc_virt, &rpmhpd_opp_*) that are only included and defined in
lemans-embedded.dtsi, forcing lemans-gearvm.dtsi to include four unused
binding headers before lemans.dtsi and then delete &camnoc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104955.1288=
089-1-atanas.filipov@oss.qualcomm.com?part=3D10
