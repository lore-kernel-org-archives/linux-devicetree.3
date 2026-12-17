Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510422;
	b=c7yne6WfgVotLe5XsIbKI6JyqYkFH0p+Nq2rtQuUuWzOYLLP+5mjBnarDgcJQrdKdk3Y
	 VLxCq67++EeIrPpiQz7RCX/YUlQ14wxoXwvxndUMrOl2iJcFWpzaKpLM9cStF5b+O6+HL
	 lNVxXLFijpM/dYYc9kDxI1k2VAqYgDE8TwgjooHP43Nb2XUHr8u+AuaFJUTnuPiIw8yzt
	 QZWiaEuUDhE6MdULraY3d51e8dgGh/F2fCVqLro9K0VR9FCvjJaWxZGn6pqXybV2EYOqb
	 JnsS81IRxDAbZhV0B0gxCJcSQq6Y+Y3t9ifOEujy0o5AHRE/3OD/a3Ihx3C+mUmqFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f0PA/XeIFz02oTHxIbcYp+QYqxIADGeo6NQr3Iy9OGU=;
	b=XMA3daDBYe7Kh8NqJgAc/l4f2t0yegh0P9Kjuf5+2Bg8oZF5pabypJ1Cm5LvLd8o9KVP
	 CD2oJDX77CgRE9WINH+jddMLW0qn3ncPZdB7PsXV2gFUQu7nbYlLcumDIjto+vQ2SktRe
	 fbWTJdD6gPRVa2qTiRiTinoSxQpGfsBIQ6c+zDrYBI6bBfQjhtMjFAcCCmw26D2UKCLIk
	 LCHCNUblkiD3CHZm9Xbcgh9Yv9/yYvr+8OJCu+ItZzFM5Oqnkoabk7R9d/LZ/1Od8KGBG
	 glb/bkMZJc9X6vvnvVHKBoOS+ZwLe5iQzknyCLHdfB5y+/vvb92U8OFmyAkSYxXMMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU08fnzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED9606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU08fnzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1101F00936;
	Thu, 17 Dec 2026 12:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510421;
	bh=f0PA/XeIFz02oTHxIbcYp+QYqxIADGeo6NQr3Iy9OGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lU08fnzQWJu28t0o4B9D9CYGu922Xzx7coJwBlpl22t9IZRojmy8wqzr/a6C1aaDt
	 4HifT5Vts3KsRlh+QGYU8qk3tlinX+oiNAzPH5wk0Hr/ReoFp0zRdAAF67ad4/r1Hy
	 133hnwvyUOfKdQtPuzqfRfbHf5wdfNCynSV+gPAomyqkpdq014StxntO0w91oKOzO/
	 2bUtfg97xOHVIkP1fzmrFslG2yXcsgRvf6JJUgz4RCULBGuMeuE5sSUp2tBV3jNGLV
	 7rldEYgg+oukX9N2GGt4H2S1cDfdcX0omWEsGEeLZJxrWlrx7brcEedJLJpUwqPxLu
	 hDrmsQg7FnOmw==
Message-ID: <sashiko-outbox-275207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on
 Qualcomm SA8775P and QCS8300 SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: ptp: misuse of mutually exclusive pinctrl states
  for ETU slices
- [Low] dt-bindings: ptp: decoupled parallel arrays for ETU slice and
  event wiring
- [Low] dt-bindings: ptp: one-way allOf conditional allows orphan ETU
  properties
- [Low] dt-bindings: ptp: qcom,etu-slice interrupt description
  contradicts SA8775P
- [Low] dt-bindings: ptp: missing bounds and uniqueness on ETU
  slice/event arrays
--

commit e259530a5fa18592de10fc522108b0b07d725a7b
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

dt-bindings: ptp: Document the TSCSS on Qualcomm SA8775P and QCS8300 SoCs

This patch adds Devicetree bindings for the Qualcomm Timestamp Counter
Subsystem (TSCSS) on SA8775P and QCS8300 SoCs, along with a common
qcom,tscss.yaml schema for shared properties and constraints.

> diff --git a/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yam=
l b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
> new file mode 100644
> index 0000000000000..a0e50bf43f7fc
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml

[ ... ]

> +  qcom,etu-slice:
> +    minItems: 1
> +    maxItems: 16
> +
> +  qcom,etu-event-sel:
> +    minItems: 1
> +    maxItems: 16

[Severity: Low]
Should qcom,etu-slice and qcom,etu-event-sel constrain per-element values
and slice uniqueness?

Both qcom,tscss.yaml and qcom,sa8775p-tscss.yaml only bound the array
length, so out-of-range slice IDs, out-of-range event selectors, and
duplicate slice entries (such as <1 1>) pass dtbs_check.  The slice
indexing base is also ambiguous: pinctrl-names allows slice0 while the
example uses qcom,etu-slice =3D <1 2>.

Adding per-item minimum/maximum bounds, uniqueItems: true on
qcom,etu-slice, and documenting the slice indexing base and valid
event-selector range would let dtbs_check catch invalid configurations.

[ ... ]

> +        pinctrl-0 =3D <&cci_timer0>;
> +        pinctrl-1 =3D <&cci_timer1>;
> +        pinctrl-names =3D "slice1", "slice2";
> +
> +        qcom,etu-slice =3D <1 2>;
> +        qcom,etu-event-sel =3D <1 2>;

[Severity: Medium]
Can concurrent ETU slices safely use separate pinctrl-0 and pinctrl-1
states on the same device node?

In Linux pinctrl, pinctrl-0..pinctrl-n represent mutually exclusive
whole-device operating states.  When a second slice state is selected,
pinctrl_commit_state() releases pinmux ownership of the previous state
via pinctrl_cond_disable_mux_setting().

Because Qualcomm TLMM sets msm_pinmux_ops.strict =3D true, another consumer
can then claim and remux slice1's pins as GPIO while slice1 is still
active for timestamping.

Restricting pinctrl-names to ^slice[0-9]+$ in qcom,tscss.yaml also
forbids standard default, idle, and sleep states, preventing
pinctrl_bind_pins() from binding a default state at probe.  Concurrent
slice pins belong in one default state, or in per-slice child nodes.

> diff --git a/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml b/Docu=
mentation/devicetree/bindings/ptp/qcom,tscss.yaml
> new file mode 100644
> index 0000000000000..50b5e54f3db00
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml

[ ... ]

> +  qcom,etu-slice:
> +    description:
> +      ETU slice number for each entry in interrupts, interrupt-names,
> +      pinctrl-<n>, pinctrl-names and qcom,etu-event-sel.

[Severity: Low]
Does this description of qcom,etu-slice contradict qcom,sa8775p-tscss.yaml?

It states a one-to-one correspondence with interrupts and
interrupt-names, whereas SA8775P defines a single shared etu_summary
interrupt for up to 16 slices (its example pairs one interrupt with two
slices).  This claim should not be in the common schema.

[ ... ]

> +  qcom,etu-event-sel:
> +    description:
> +      External event selection value for each ETU slice listed in
> +      qcom,etu-slice.
> +    minItems: 1
> +    maxItems: 32
> +    $ref: /schemas/types.yaml#/definitions/uint32-array

[Severity: Low]
Should ETU slice wiring avoid decoupled parallel arrays for
qcom,etu-slice and qcom,etu-event-sel?

Because these are separate 1D arrays, dtschema cannot enforce equal
lengths, so mismatched arrays pass dtbs_check.  Repeating slice IDs in
pinctrl-names also allows conflicts and breaks positional mapping when a
slice needs no dedicated pinctrl entry.

In addition, the encoding of the raw integer values in qcom,etu-event-sel
is undocumented.  Using a 2-cell tuple matrix or per-slice child nodes
would structurally pair each slice with its event selector and remove the
redundant slice numbering.

[ ... ]

> +allOf:
> +  - if:
> +      required:
> +        - qcom,etu-slice
> +    then:
> +      required:
> +        - interrupts
> +        - interrupt-names
> +        - qcom,etu-event-sel

[Severity: Low]
Does this one-way conditional allow invalid partial ETU configurations?

When qcom,etu-slice is omitted, the rule does not trigger, so dtbs_check
accepts an orphan qcom,etu-event-sel, orphan slice pinctrl-names, or
unpaired interrupts and interrupt-names even though the description says
these properties only apply once a slice is connected.

Using dependentRequired to enforce mutual dependencies between these
properties would close these validation gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D1
