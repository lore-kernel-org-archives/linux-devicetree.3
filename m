Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314522;
	b=EJxJRqAcbL3W9pysO6o4Qbg21DZKJGszl8tNtdVm1KO92bYGEO8veg9xOhkw7G8CWWzE
	 Kjo7zVDfdU712EZQQlCwMg7POscGrXdyqnygj/ZKgmt+Pjtv6NVr1dZVSIMrp8rHqVb+z
	 XwS50vBW/6Oz3q8FdIDLQozu3EiZuUdzY3Nda87WYf1jjX+2AGDYXpVVXDtcgTyQk2PbN
	 IK+RXgvfXYqlhnqlrXvR8Xy6Ih8NBksCjVD0pxpDkph41onqQHPp5LzupMG0biiD0zLqk
	 Z4dGBcJ16qwt59glS/D/gnBQr78a8s+abgRUK7DmVwO8dibp+baa1opLo7NJZb6v6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xKK0DkKyiOwFizUzsQNViBS1TkQq1dEIUU95D3U0Xv4=;
	b=2b+VYgkqVy0fccn9Brnqd00Vhlyb96FI1Qsb8kb6rVCCGxDVKC7ubVdlNdGR6okGMvvK
	 6CHNBzEqEl6SSLZ1jFFfwHHqoKkZdjfZyTZd6j7+ouWoHlGn/oVdhJbzpeuKY/mUXCCVS
	 6uVdqZkAUIID/pyCaLEtDvV/l1D3hduQ25DbkJeeSwOwVBgMpXmaSFb/UiES5xO6wTNQp
	 tcqj6s1Ju0X8jJ9TPnbDa51jPU0NVzpwFhkdr3NwgO2ZQRGNCJYQ6y5dbLIrlGA1I41BQ
	 Dx16M54kbEzZL+bUnkWXR6kjAlvFYXnPNE5qxFpnGyRv0aXxW1DoCV8aSab8tTRHkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVHHoNn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45994606A31A;
	Sat, 26 Dec 2026 19:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVHHoNn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67801F000D9;
	Sat, 26 Dec 2026 19:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314521;
	bh=xKK0DkKyiOwFizUzsQNViBS1TkQq1dEIUU95D3U0Xv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WVHHoNn3fhVhP+mIGQ+lI/DTSqpiBtf5BZtpKMxTt+JiIIIGaWhSgpHD023g2UEWV
	 7hTg0hm0zJJYUBH60G/g5Sgj0Gb44ZO6dXTBTdRsDLxWO7iNNwxFF9M96DuyNUuBu4
	 hj+c1nlFPk0EFz0RTNkoAZg0jjZ3R/wYfZHZEhwktJAriNfwvEbPyClBC99UGge8gk
	 HJjp1nPYrL0j2HGWMsDpjlBj4DRGQv7HobC/ZgD02axkGuEc/kGapWokySGEpt1J6j
	 c5enL6MJYLvRcYy1T37fvgkbEE2gZ/WWFwJNjgN+f2JSc++GXxd1FAqLuSNxqIIX7+
	 HGl4Pxj7Xi1mA==
Message-ID: <sashiko-outbox-289219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for
 HS400 and HS200 modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 19:48:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: mmc: raw hardware register dumps embedded in
  qcom,dll-presets
- [Medium] dt-bindings: mmc: rigid 2-row HS400/HS200 matrix layout in
  qcom,dll-presets
- [Low] dt-bindings: mmc: qcom,dll-presets not disallowed on
  qcom,sdhci-msm-v4
- [Low] dt-bindings: mmc: commit message names dll-presets instead of
  qcom,dll-presets
--

commit 80c8a06cfc079f39bca30c1353bbba30514c0d55
Author: Monish Chunara <monish.chunara@oss.qualcomm.com>

dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes

This commit adds the qcom,dll-presets property to the Qualcomm SDHCI
devicetree binding to specify HS400 and HS200 DLL register presets.

> dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes
>
> Document the 'dll-presets' property for MMC device tree bindings.
> The 'dll-presets' property defines the DLL configurations for HS400
> and HS200 modes.

[Severity: Low]
The subject and commit message refer to a generic 'dll-presets' property
for MMC bindings, while the diff adds the vendor-prefixed qcom,dll-presets
property in qcom,sdhci-msm.yaml.  Should the subject and body name
qcom,dll-presets and the Qualcomm SDHCI binding?

> diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/=
Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> index cc43a3ea1d41e..798c2ea4582c1 100644
> --- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> +++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> @@ -153,6 +153,28 @@ properties:
>      description:
>        phandle to the Inline Crypto Engine (ICE) hardware block for this =
controller.
> =20
> +  qcom,dll-presets:
> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +    description:
> +      Per bus speed mode DLL register presets for SDHC instances with the
> +      artanis DLL. When present, these are used instead of
> +      qcom,dll-config and qcom,ddr-config.

[Severity: Medium]
Should qcom,dll-presets encode raw 32-bit hardware register dumps in the
devicetree ABI?

In drivers/mmc/host/sdhci-msm.c, msm_init_cm_dll() mixes static bits with
runtime control and frequency-dependent fields across DLL_CONFIG,
DLL_CONFIG_2, DLL_CONFIG_3, and DLL_USER_CTRL.  Putting full register
values in DT ties DTBs to undocumented bitfields and driver masking.

Could these values instead be derived from SoC compatibles or hardware
version registers (as sdhci-msm.c does for uses_tassadar_dll), or
expressed as semantic tuning parameters?

> +    items:
> +      - description: HS400 mode presets
> +        items:
> +          - description: DLL_CONFIG register value
> +          - description: DLL_CONFIG_2 register value
> +          - description: DLL_CONFIG_3 register value
> +          - description: DLL_USER_CTRL register value
> +          - description: DDR_CONFIG register value
> +      - description: HS200 mode presets
> +        items:
> +          - description: DLL_CONFIG register value
> +          - description: DLL_CONFIG_2 register value
> +          - description: DLL_CONFIG_3 register value
> +          - description: DLL_USER_CTRL register value
> +          - description: DDR_CONFIG register value

[Severity: Medium]
Does this fixed two-row layout prevent SD/SDIO-only controllers from using
qcom,dll-presets without dummy HS400 entries?

Because items defines two entries without minItems, dtschema enforces a
fixed 2x5 matrix with HS400 at index 0.  Four-bit SD-only controllers
(such as sdhc_2 in arch/arm64/boot/dts/qcom/eliza.dtsi) do not support
eMMC HS400 and would have to provide placeholder values for row 0.

In addition, sdhci_msm_is_tuning_needed() in drivers/mmc/host/sdhci-msm.c
uses the DLL for UHS SDR104 and SDR50, which are not covered or mapped by
the schema.  Row 1 also requires a DDR_CONFIG value for HS200 even though
HS200 is an SDR mode, without stating what value is expected there.

[Severity: Low]
Should the existing qcom,sdhci-msm-v4 conditional under allOf set
qcom,dll-presets: false?

In drivers/mmc/host/sdhci-msm.c, sdhci_msm_mci_offset (used for v4) has
no core_dll_config_3 or core_dll_usr_ctl offsets, as those registers only
exist on SDCC 5.1+ hardware.  Disallowing qcom,dll-presets on v4 nodes
keeps dtbs_check from accepting artanis DLL presets there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdhci_dll_=
presets-v7-0-d1dce62f3ddd@oss.qualcomm.com?part=3D1
