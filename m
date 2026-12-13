Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198824;
	b=pM+nKxp4kH+AEH9eFdALTSpo1nQySqS1xZQGdFJ/Z+GomUaitmBq0t4qT4DhMnFYOgZp
	 Rmlj8y9qapXgBwb9jdAMF0WLKaI03xZ1or5bG4AuZlzdDpLJVpkZ22L2JBib3WTELJl8a
	 nSog85STgnpCNU2dIrlXhKzdURw4140Y7y0hkxSyJIC7KEzau7KI2uy8zrs0bdo8eWkDd
	 Fp5VQ8aXiJwDffV1QLG0D7I/qNkudujUluhb1LbzcTXNKBiZ7VbU4M78bzCyi+kMphj8w
	 1vDESu4fpHneusdEyE59KmHByUisHmXwONiAxG8sWEbys1BHliSjrQi72EX347egjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8sEIxdyzOkXoO+6rGTBhD90D57zJt4TSJWrypCCOZa4=;
	b=iRNQMRUi9aKoiVado9QP2+V/r24w8jWorOZJV9l0qgVFuOuYm1l+4AUd6SCSq5gJvr15
	 AxWqaqTbzQJ+oeZBy/3frB3OfT7iyKWA6jQDvfR9tDUb7LyueUd1vuah6/s01T72yDNYh
	 4rbrgN2ZnYaCUC9DwE/2wnBzXCyn3cyW7gf0CqLNUPjXn4LP/9I4oHhhlT3pJNk1naPi2
	 ANdHssjoloicvqx/Y3Zl4E32EECzHx7o92jgs05K6rcSfaDpjmTNyhOkepnR78VZYRLAw
	 dMmSJGibQc5Hsgo8RtaUAv26OtyzpSLG4pHbvA4OBuAKlKKlyQGH/cAcEVXoAAp86Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cC2p9GB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55608606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cC2p9GB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87531F00936;
	Sun, 13 Dec 2026 21:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198824;
	bh=8sEIxdyzOkXoO+6rGTBhD90D57zJt4TSJWrypCCOZa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cC2p9GB/fTV3kalk3r8HZx7Di9XYVydZ6E7O9Osli/fcDvgQZhU/Wd2EyvgsVck4w
	 p1SpZpqNF3wZoiB+MuFtXfl386YXnddler3ffA0/43fHHl65W38H//yh5SkaHd9QHl
	 6kMIZRaSSMxEraSmM8VwD0SIoVeHvly5m9nimSQ+2G0j2OVF5DR77cIoZtJ5EOFLXI
	 ZEnUhDwqc6HdRfmdUu+JzNeWvQJBMnqg2SCTEfcc6Uflbjv16uCYYnjaYRmgoCjVhM
	 L1cVgpfyCDvbF3tB4sZ0YBe2JDm7kpCu3OfDbXsIQbffPKPaoOvVSNiOpq4i7GKwyJ
	 s6CbOhU0MiHwQ==
Message-ID: <sashiko-outbox-267328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: display/msm: dsi-controller: allow
 runtime reparenting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213214403.18376-1-zy349931@163.com>
References: <20261213214403.18376-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 21:53:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: display/msm: maxItems with items list breaks
  dt_binding_check
- [Low] dt-bindings: display/msm: clock-names outside oneOf allows
  mismatched counts
--

commit 1b615347df3f266ae70edcc769bd0d6c82229ddc
Author: Yong Zhang <zy349931@163.com>

dt-bindings: display/msm: dsi-controller: allow runtime reparenting

This commit moves qcom,sar2130p-dsi-ctrl, qcom,sm8550-dsi-ctrl, and
qcom,sm8650-dsi-ctrl into a separate allOf block that permits either the
legacy six-clock form with assigned-clocks and assigned-clock-parents or
a ten-clock form for runtime clock reparenting.

> diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller=
-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-m=
ain.yaml
> index e01569eb35d3b..96459f74ced09 100644
> --- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> +++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml

[ ... ]

> @@ -385,6 +382,43 @@ allOf:
>          - assigned-clocks
>          - assigned-clock-parents
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,sar2130p-dsi-ctrl
> +              - qcom,sm8550-dsi-ctrl
> +              - qcom,sm8650-dsi-ctrl
> +    then:
> +      oneOf:
> +        - properties:
> +            clocks:
> +              minItems: 6
> +              maxItems: 6
> +          required:
> +            - assigned-clocks
> +            - assigned-clock-parents
> +        - properties:
> +            clocks:
> +              minItems: 10
> +              maxItems: 10
> +      properties:
> +        clock-names:
> +          minItems: 6
> +          maxItems: 10

[Severity: Low]
Does leaving clock-names outside oneOf allow mismatched clocks and
clock-names counts?

Because sibling properties are validated independently, a node with 10
clocks and only 6 to 9 clock-names still passes dtbs_check.

dsi_clk_init_6g_v2_9() looks up byte_src, dsi_pll_byte, pixel_src, and
dsi_pll_pixel by name and fails probe if any is missing.  Constraining
clock-names inside each oneOf branch would keep the two counts coupled.

> +          items:
> +            - const: byte
> +            - const: byte_intf
> +            - const: pixel
> +            - const: core
> +            - const: iface
> +            - const: bus
> +            - const: dsi_pll_pixel
> +            - const: dsi_pll_byte
> +            - const: byte_src
> +            - const: pixel_src

[Severity: Medium]
Will specifying maxItems: 10 alongside a 10-element items list fail
make dt_binding_check?

dtschema derives maxItems from the items array length, and
meta-schemas/items.yaml rejects maxItems next to an items list unless
additionalItems: true is set.  Dropping maxItems: 10 here fixes the
meta-schema check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213214403.1837=
6-1-zy349931@163.com?part=3D1
