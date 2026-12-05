Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439146;
	b=mo1dhWknYaNIulfRwFRx4L2wJl7ycFH462SX90ywzMRJvkurCV1LX+7Uf0Jhgehfn0ok
	 3QowXLh5BftcC7YFHwgxeIOjniST93MVwvqRhBVcTBBS4PV6PS9MX+2UrvxH1Y9wtwJtH
	 P9zSuevljQIdZYZOA8kvbAl54q1wM0rYVvzGQ9CVSHcq2xS1FtoDyzofXoRz3+gQ8QesV
	 HGlN4TfjhTWbYjz42M6b/NhimsSopUdJ5Q9GiYy5tocba8ywypZV8ttSx0HEviTKel/28
	 TChcQa1UPLIe/ZBgcBF266wfF1gmExPNzMBfTfyptYpMPFV3zOVwfRi2FV9McCNkliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B7Rm0LHMqF418k9kR4PdeS/hg/k1zmFTzlOOcnNcxJk=;
	b=mjZYUtFWZrBOsQIsOg533KCybCQT+tn7B4bbj9D4ZQi6js02JJyFwAiL5UtJBRu6wZss
	 7O3fx8TOP1GMXFEL+rcO1zIwqxQQK+0iO4hl2d0Lf1lEFcXHiOnMr6PHy62/OJEMO5j48
	 XmhlqlHY83qOytJ07+ndheFF26X5bBdZdzGPHszlEeb9qvzPbn/yBOde72nPnv+/EE45t
	 qyKSHF7Y/uHVoT/MlmYdixXijSk0pp9KQRvJ2H7CJELCtNSItjmawHw2eksQBtjf8fenU
	 FDrn6l45w/mLwrYZNpCNdjOaYK0SscVvSU/AbOm4mgYxvACBm50Uau0o8YjwUL+k4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RajVW7V/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966BC606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RajVW7V/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA421F0092B;
	Sat,  5 Dec 2026 02:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439146;
	bh=B7Rm0LHMqF418k9kR4PdeS/hg/k1zmFTzlOOcnNcxJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RajVW7V/L16KyNitonpc8wqo+yREYVOdxLcy8aIAmnEUjpOBlqdNzSWjKqm0DXgBM
	 /Zfph63PPh21MKZLMqu76iPbKn9oZF9woU/7yJbQVLlP8xXM7zO7a+xobeVIWSyzqH
	 UpaWf6Fyxzy6jAl3ZJtbthAidDzbvZlhO0Dn8TM7rVV7ICAAY+8MlSszpQLXfadARr
	 EvcyVMBXecTkw8gjYG+2SA5DzT/J9e6PGsVOwZFvyQo+cZjch4w/yHh7VDAgquUkLR
	 NvZzPBjm+ANvyA/G9/2X3f31j97c+T8o6En8XrpTfFnCdhhjdaz8SU1jTxy/2nweat
	 wKSGBq1nQaKew==
Message-ID: <sashiko-outbox-250957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anjana Hari" <anjana.hari@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205023648.2984145-2-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
 <20261205023648.2984145-2-anjana.hari@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 02:52:25 +0000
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
- [Medium] dt-bindings: mmc: qcom,nord-sdhci collides with Nord Embedded
  vs SA8797P naming
--

commit caabe7ece28147a88eacad6ad182deda1cbb7343
Author: Anjana Hari <anjana.hari@oss.qualcomm.com>

dt-bindings: mmc: sdhci-msm: Document Nord SDCC

This commit adds a Device Tree binding schema for the SCMI firmware-managed
SDHCI controller on the Qualcomm Nord SoC.

> diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b=
/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
> new file mode 100644
> index 0000000000000..59f794ac47ec4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
> @@ -0,0 +1,88 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Nord SDHCI Controller
> +
> +maintainers:
> +  - Anjana Hari <anjana.hari@oss.qualcomm.com>
> +
> +description:
> +  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
> +  Clock and power resources are managed by firmware through an SCMI
> +  server, so no clock entries are required in the device tree node.
> +  This interface does not support command queuing (CQE/CQHCI).
> +
> +properties:
> +  compatible:
> +    const: qcom,nord-sdhci

[Severity: Medium]
Should this binding use qcom,sa8797p-sdhci (and filename
qcom,sa8797p-sdhci.yaml) instead of qcom,nord-sdhci?

This schema targets the SCMI-managed GearVM (SA8797P) variant, using
scmi34_pd and scmi34_dvfs from nord-gearvm.dtsi and disallowing clocks,
resets, and interconnects.  Bare-metal Nord Embedded already defines
OS-managed SDCC4 resources in qcom,nord-negcc.h and qcom,nord-rpmh.h.

Across other Nord peripherals, qcom,nord-* is reserved for OS-managed Nord
Embedded while qcom,sa8797p-* is used for SCMI-managed GearVM (such as
qcom,nord-ufshc in qcom,sm8650-ufshc.yaml versus qcom,sa8797p-ufshc in
qcom,sa8255p-ufshc.yaml).

Claiming qcom,nord-sdhci here creates a DT ABI collision that prevents
bare-metal Nord Embedded from using qcom,nord-sdhci in qcom,sdhci-msm.yaml
without conflicting schema validation failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205023648.2984=
145-1-anjana.hari@oss.qualcomm.com?part=3D1
