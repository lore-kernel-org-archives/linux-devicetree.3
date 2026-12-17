Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510422;
	b=QoyLPxJLimyhfHSQ+yX95xp7/59FxAZPxsjUs/cVNViVE8zT+O2voyejsgqZyU63Jarq
	 IzMtl4V7RbvR14yhTnFIaMvJCU57zADATk6g7PXi66sW5hzT/kfO6Ak7v11FWpnPqugq8
	 nebVYK+SlIuGK80zaHTmMupEbw6DSIBSmEc2fJvvmrZyZ7oUsk6IXryM/ucYpqi5Mcm16
	 Lv0PMD48hasXf4QIUSdM+Tkv1kqekIZBQr/qunQqgvkK3XF1EiUTdmdqfSuaHH/QVPKn9
	 l8/20ytVIZzeCcOwe84zql9A/WLXRnsV/INXVn8ohjur50k1FdxKOWZPnGIzukc3uvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWywL1s1S19AvTpGh3AVqXknCZ18/FrO4nmurt4K938=;
	b=mDVvngNyP8f1QPzt326l7ves2rG2Lo/5xpkl8gotp6YSv4n9Cl/uY1rEohPSFh3mIX3L
	 2ejcSimhpntFthjsW1YR9lxHvoGVVIPmgg9arNOxIOJiDF0DGNwaIg9dW3lt0Uv1a8H2k
	 mGf4n0KfLzpDA8Wzo6GgFbVH4HzgplyItBiOQSYHBnkxM2/HtDncYPCSE99XCFgFjXovJ
	 QNUFT2eUjYV/UHinl/zX3KmH7Yj36k7LuSbl/N0TJgmthJeb4znz72Zdqtuz3QdssjV8s
	 oXtYqIbuS6p/UZHyzAi1ukh61StervPmj+h1Sh/Iw7o4jyrXSad6iQoy31UUuW2Bi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7QqfGhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE4F606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7QqfGhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF041F01564;
	Thu, 17 Dec 2026 12:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510422;
	bh=VWywL1s1S19AvTpGh3AVqXknCZ18/FrO4nmurt4K938=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7QqfGhPG/NyRiUzAF9rq6IeRSG+lK3cwPx58wJ/+PwiZYc3RWSjG2lGqCnF5jYce
	 Vf36U1WzcdFdvp8799PlhzEwn6WuI2Z7W10IlxVBIDnvVdWjOVI/2pyRIJpCfM8iIv
	 tpo8wIf7+071Lrf2TXGT9cbzH7g6NV3R7Rm9hVlSUGumwBqTD72Bxx3Hls3DTTZVOn
	 IqqZicLNImathdo8HZ+7Bs78KXXKLpR9GOeFI3zzhE+PvJHD6hb2Ga1z1X0U1wjwAC
	 Y7Th9LZXlbEuOk9+acClRzryf9ApN1Z37omUXMYscmlYb6h6ZLcgh+LQr7GIVNB3ei
	 gKOuCbXZKTwwQ==
Message-ID: <sashiko-outbox-275208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm QDU1000 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-2-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-2-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: ptp: misuse of mutually exclusive pinctrl states
  per ETU slice
- [Low] dt-bindings: ptp: missing bounds, uniqueness, and slice indexing
  on QDU1000
- [Low] dt-bindings: ptp: asymmetric ETU dependency rules allow orphaned
  properties
- [Low] dt-bindings: ptp: coupling fixed QDU1000 slice IRQs to
  board-level ETU subset
--

commit 460df7226d2d7b92c35c90a735a878302d3a5d91
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

dt-bindings: ptp: Document TSCSS hardware on Qualcomm QDU1000 SoC

This commit adds the Device Tree binding schema for the Timestamp Counter
Subsystem (TSCSS) on the Qualcomm QDU1000 SoC, defining its register region=
s,
per-slice ETU interrupts, pinctrl names, and ETU slice properties.

> diff --git a/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yam=
l b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
> new file mode 100644
> index 0000000000000..e0eccdec41de8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml

[ ... ]

> +  interrupts:
> +    minItems: 1
> +    maxItems: 16
> +    description:
> +      Per slice interrupt raised based on an external event mapped to
> +      that ETU slice.
> +
> +  interrupt-names:
> +    minItems: 1
> +    maxItems: 16
> +    items:
> +      pattern: "^slice[0-9]+$"

[Severity: Low]
Should the 16 hardwired QDU1000 ETU slice interrupts be declared in a fixed
order rather than as a variable-length subset coupled to qcom,etu-slice?

Because qcom,tscss.yaml pairs interrupts and interrupt-names 1:1 with
board-wired qcom,etu-slice entries, this prevents listing all 16 GIC SPI
lines in the SoC DTSI and forces SoC interrupt numbers into board DTS
files.  example-schema.yaml also discourages pattern-matched interrupt name=
s.

Declaring all 16 interrupts in fixed order in the schema and SoC DTSI would
decouple SoC interrupt wiring from board-level slice selection.

> +
> +  pinctrl-names:
> +    minItems: 1
> +    maxItems: 16

[Severity: Medium]
Can multiple ETU slice pin configurations stay active at the same time when
each slice is modeled as a separate pinctrl state?

pinctrl-names inherits the ^slice[0-9]+$ pattern from qcom,tscss.yaml, and
the example assigns separate states (pinctrl-0 through pinctrl-2) for slice=
1,
slice5, and slice6.  In drivers/pinctrl/core.c:pinctrl_commit_state(), each
pinctrl handle keeps only one active state and releases pinmux ownership of
the old state on every switch.

Because Qualcomm TLMM sets .strict =3D true in msm_pinmux_ops, releasing
ownership of an earlier slice's pins allows another consumer or GPIO request
to claim them.  Restricting pinctrl-names to ^slice[0-9]+$ also forbids the
standard "default" state looked up by pinctrl_bind_pins() before probe, as
well as power-management states like "sleep".

Placing all concurrently active slice pin phandles in a single "default"
state (pinctrl-0 =3D <&tod_pps>, <&gps_pps>, <&hardsync_pps>) avoids both
problems.

> +
> +  qcom,etu-slice:
> +    minItems: 1
> +    maxItems: 16
> +
> +  qcom,etu-event-sel:
> +    minItems: 1
> +    maxItems: 16

[Severity: Low]
Should qcom,etu-slice, qcom,etu-event-sel, and interrupt-names define value
bounds, uniqueness, and whether slice numbering is 0-based or 1-based?

Neither this schema nor qcom,tscss.yaml specifies whether QDU1000's 16 ETU
slices are indexed 0..15 or 1..16, and the example (qcom,etu-slice =3D <1 5=
 6>
with GIC SPIs 329, 333, 334) fits either convention.

Without per-item minimum/maximum bounds and uniqueItems: true on
qcom,etu-slice, out-of-range values and duplicate slice numbers pass
validation.  The unbounded ^slice[0-9]+$ pattern on interrupt-names similar=
ly
accepts out-of-range names, leading zeros like slice01, and duplicates.

qcom,etu-event-sel also lacks item bounds and any description of valid
QDU1000 event selector values.

> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names

[Severity: Low]
Can orphaned ETU properties such as interrupts without interrupt-names or
qcom,etu-slice pass schema validation here?

qcom,tscss.yaml only enforces a one-way rule from qcom,etu-slice to
interrupts, interrupt-names, and qcom,etu-event-sel, and this schema adds
no reverse checks.  With a variable 1..16 slice subset, orphaned interrupts,
interrupt-names, pinctrl-names, or qcom,etu-event-sel entries all validate.

Adding dependentRequired rules across these properties would catch incomple=
te
ETU configurations during validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D2
