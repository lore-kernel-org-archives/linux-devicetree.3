Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721125;
	b=5P0bU/sg6jsSGTRoCZBFDcdxtGnQsUNbXUXYQVvZZLBuBnOvROrVyej04f8G1R0s9W9K
	 VfITSWlZob0NKfzwp47VhJH+TAf7eXhx/ott4fzTBQHWSqmhAhm0uWDR77SKoMCfqeNks
	 JsnmB52G8dtkJ+JeMvn1CAOTeu5tG5vqT4Za/3VhGqhyEds7HqpeTM3ax5GBqplOls6KN
	 eOfTV0U5lq9iaw4oAOZvlR+78/qHVTA1rS97o4/BevJajzQwvTK+HM75unvOBsM5aEfq+
	 AVtWXomUezQXlntPsYpfGdzbQHxMjvmlqxbhBSX2V1//Vnou7fbwkSjlHTVD1RSAg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UtDFG5VzgvXHcZGnfXxD1KDiHuarkkh7L0dbVphMSUY=;
	b=NIKWY7QPvvk6jilm5m7gJLDjqGpLFuE0swYnSAi6BwuzV8NW0k6H5kyCVB5lBOYaZvrY
	 k/Vq6P6H5LpyfXP/QnV0bI/57tcTfGn4YnVs2CDVJ7IzD5c3Wk0efZWeB2gn2voyJPdUT
	 Zsd7+DaLisZImBB33CQhKomxn0bX7vyGEnNfInIGwhEwAJTH1Rm2bINCYluShmbOl1kHZ
	 ui8uMq6bDeXS39KbPSm2gG/SLcgn4JOlB4hNUaHrBPejWlcmwEA214jjvOjLqaEsLE59d
	 Ti3aVC0CideEDQK2W2V000FXbtU2kFtYBo1aF36ACi6/s7b5n5akJ4jkb8+3tnZNdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/3xs67Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEE1606A31F;
	Thu, 31 Dec 2026 12:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/3xs67Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C9C1F000DA;
	Thu, 31 Dec 2026 12:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721124;
	bh=UtDFG5VzgvXHcZGnfXxD1KDiHuarkkh7L0dbVphMSUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/3xs67Zc8Vcn23sqX5NLDGbston+DXWX8XOpRXeuNGO3BAwAxBwKUMHomCsewIcH
	 PkYCMycJfqHjn6lhdRLaJF7mhYuWJkRTfWc2RR2LwhyXh/KTarLSkYlZlxUm+tngZD
	 niT8yk22nxje06QIrTeYVnQDv345/6y+QqdT6Ev//7rZU3ujmHI8HgCdbFMtRwoWIA
	 6Z/cdlmojC6FKmrCDPlq1q9wecQ0W4gWyQt8Z4ZpfNXaeIttqsxltaMKU+IeQvBXAj
	 c4rsJKfWwY75lBVauXF9dYoxqQBJxkIXnyYiZ3G1kV3sENp8iu52cHNntkEWH4siM1
	 RBiZEI6Db8Pcw==
Message-ID: <sashiko-outbox-293932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] dt-bindings: mmc: Add dll-presets values for
 HS400 and HS200 modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
 <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 12:45:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: mmc: raw hardware register dumps embedded in
  qcom,dll-presets
- [Medium] dt-bindings: mmc: rigid 2x5 HS400/HS200 matrix layout in
  qcom,dll-presets
- [Low] dt-bindings: mmc: qcom,dll-presets not disallowed on
  qcom,sdhci-msm-v4
- [Low] dt-bindings: mmc: commit message names dll-presets instead of
  qcom,dll-presets
--

commit f5597d34e2592253c8b4419b207e4b32b9228ee9
Author: Monish Chunara <monish.chunara@oss.qualcomm.com>

> dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes
>
> Document the 'dll-presets' property for MMC device tree bindings.
> The 'dll-presets' property defines the DLL configurations for HS400
> and HS200 modes.
>
> QC SoCs can have 0 to 4 SDHCI instances, and each one may need
> different tuning.
>
> Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
> Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
> Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>

[Severity: Low]
Should the commit message name the vendor-prefixed qcom,dll-presets
property instead of a generic dll-presets property?

The diff adds qcom,dll-presets in qcom,sdhci-msm.yaml rather than a
generic MMC binding, and also scopes it to SDHC instances with the artanis
DLL where it overrides qcom,dll-config and qcom,ddr-config.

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
As reported by Krzysztof Kozlowski on v7 [1], should these SoC-specific
DLL register dumps live in the devicetree binding at all?

The commit message justifies this property by per-SoC SDHCI instance
differences, which belong in the driver keyed by compatible or hardware
version rather than as raw 32-bit register values in a permanent DT ABI.

In drivers/mmc/host/sdhci-msm.c, msm_init_cm_dll() computes fields in
DLL_CONFIG_2, DLL_CONFIG_3, and DLL_USER_CTRL from clock rates and
hardware revision.  Embedding raw register values without defining which
bits are honored versus overwritten couples DTs to driver masking logic.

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
Can this fixed 2x5 positional layout represent SD-only controllers or UHS
speed modes cleanly?

Because HS400 is required at row 0, 4-bit SD-only instances (such as
sdhc_2 in arch/arm64/boot/dts/qcom/eliza.dtsi) have to provide dummy HS400
entries.  sdhci_msm_is_tuning_needed() also tunes UHS SDR104 and SDR50,
which have no documented mapping here.

Row 1 also requires a DDR_CONFIG cell for SDR HS200 even though
sdhci_msm_cm_dll_sdc4_calibration() only writes core_ddr_config for HS400,
and a positional matrix without mode identifiers cannot be extended cleanly
for additional modes later.

[Severity: Low]
Should qcom,dll-presets be disallowed in the allOf branch for
qcom,sdhci-msm-v4?

In drivers/mmc/host/sdhci-msm.c, sdhci_msm_mci_offset used by v4
controllers lacks core_dll_config_3 and core_dll_usr_ctl (present only on
SDCC 5.1 onwards).  Setting qcom,dll-presets: false for qcom,sdhci-msm-v4
would keep dtbs_check from accepting artanis presets on v4 nodes.

[1] https://lore.kernel.org/r/20261228-resourceful-caracara-of-current-be0c=
a6@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-sdhci_dll_=
presets-v8-0-e74ed06bbc97@oss.qualcomm.com?part=3D1
