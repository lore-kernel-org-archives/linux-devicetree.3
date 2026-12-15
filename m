Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343292;
	b=M7xHZC18PvWiAf4Xja5RLLFcM4OBHApmQRehFVAC2v1qqS9iKIeHL7FJPOTdQnn4F1Q/
	 H/qG6/4DntviZ7pDAivQ3laJZ7WxgiTqYPbbbZlcRtyTBLN8tOE7EhwPp7ghUkJuG1xdI
	 TwDAo+9A/eXyv6tuKei51gPAiJ//4JuNETZnYb/nlT1GNt2sox5lOzWOt1d6hxltixKVB
	 crpMJ4tc3AjknPLAE4VRANGVAF8PdW3KbkfnCT5FzX86ejD6FskwAkujrR5ZlGNc6WTA0
	 IQXCBl8EOQUXRka3X7jV98oTdacaBgkQQ33wZ9zJENVfJ15taDC5LB6ky37bkaP19Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3bz/6sV9jSs337pOUJgAqVK9DqY94J7W0ER2NpEJIiI=;
	b=niCtqnU3D1la2hMj9YB8GhfO0BfvGEVU/S9VaNf9031BRPP6gh6ZRkM/cBJCPDYvey+/
	 XZZIv+LwbLc9NyvUNLsJpFrAuTJl8Fk1ni7rNE2KeONxzPz05y6eZjrhIi+1JZhHQ4ogt
	 Jg4xdbPmsPQ+fdau9FR182K7Q70oRBYP+IQSzarVCGvwwy86NWhoPhC1aAbe475fmuZNe
	 qDbkTttUvdwJ8XlEqy4r+zy0ZkU0z3ZH9q7msZyMlooFp0hGLgkyOn3MH+QwL5rzaF77O
	 Y1L9W6v7cJrVjeZpzQFhGJDJXglWpRpbZpVqNU3lBvE1WGu7wym0P3Dt+TzMydkxVHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5qp9DO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C08E606A32F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5qp9DO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40061F0156F;
	Tue, 15 Dec 2026 14:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343292;
	bh=3bz/6sV9jSs337pOUJgAqVK9DqY94J7W0ER2NpEJIiI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5qp9DO1jHFSoQuk7IV8abC9Pv1rMx6VXVwNK1aLNQb2ceAt/WT4raQtH3BzXK3Um
	 SWvoMURlG6COd/caM0GmimsTaa+IZkzVk6lEy2YQya0QGOF2XQTPxFTcogHeE3tBix
	 wm/vgpbIdPQKs/PEEwPWf4YT0MEIE0zk1Zqxb1xWjo92kAFPuZhrEr7n+UdxhYZdIx
	 YXX95irJYb12ME3M8nxs0ZTPDjSgRwKtBPBWGedhSrh+WzNFu8aSmtFllqc7swMRYs
	 uWq+V5usXwWrR2R5hlboPu/MXCyehwlncmuN2DZgzixK7QHp/FpHYVL4tQQH2FPMsT
	 yn0I0eMTsNc8Q==
Message-ID: <sashiko-outbox-270744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] dt-bindings: soc: ti: Document the
 ti,tda54-mcu-scm-conf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Moteen Shah" <m-shah@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215135147.1094419-2-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-2-m-shah@ti.com>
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
Date: Tue, 15 Dec 2026 14:01:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: soc: ti: vendor property ordered before
  #clock-cells in schema
--

commit 7e25258f24903cc3b9167dc6deeb17b22706115e
Author: Moteen Shah <m-shah@ti.com>

dt-bindings: soc: ti: Document the ti,tda54-mcu-scm-conf

This commit adds the Device Tree binding schema for the TI TDA54 SoC MCU
domain System Control Module configuration registers (scm_conf),
documenting the proxy window access model and ePWM time-base clock gate
provider properties.

> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-co=
nf.yaml b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.ya=
ml
> new file mode 100644
> index 0000000000000..8e6c5de90eb53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
> @@ -0,0 +1,93 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: ti,tda54-mcu-scm-conf
> +
> +  reg:
> +    maxItems: 1
> +    description:
> +      The 0x4000 byte proxy window of the register space used by this ho=
st.
> +      Window N starts at N * 0x4000 from the start of the register space.
> +
> +  ti,unclaimed-write-access:
> +    type: boolean
> +    description:
> +      Set when reg is the proxy-0 window. The claim bits of proxy-0 are =
tied
> +      low, so it cannot claim registers, and a register can only be writ=
ten
> +      through it while no other proxy has claimed that register. The oth=
er
> +      proxy windows have working claim bits and claim a register through
> +      their own CLAIM registers.
> +
> +  "#clock-cells":
> +    const: 1
> +    description:
> +      The cell selects the ePWM time-base clock gate. Values 0 to 12 sel=
ect
> +      ehrpwm_tbclk0 to ehrpwm_tbclk12, i.e. the gate for ePWM instance N=
 is
> +      specifier N.

[Severity: Low]
Should "#clock-cells" be listed before ti,unclaimed-write-access in
properties?

Per Documentation/devicetree/bindings/writing-schema.rst and
dts-coding-style.rst, standard properties without vendor prefixes belong
before vendor-specific properties.  Reordering them also matches the
required list and the example node in this binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215135147.1094=
419-1-m-shah@ti.com?part=3D1
