Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419115;
	b=eBGdobnree7KlNq7xQE2Wv1pYOuKWAs9BtG7N1ExtkmWaffNTmnmf39Od7lhFG41oDJY
	 ZW43UKhHcNP0GuWbDAwdIfcBLszlURJ0lpic/9xl4Q06s6XyhB1UZl8VqHfoVo6aWoq7p
	 BtSu+ZJyahgMW4XimiMUpyNubIi+KeVr2cKHxOmImsBo5+B70UpKQNxB9mVF60KA29e/6
	 o3uTdnihdsa9P4k+FSVf1WpvPktApTAFZmLB7iCHwEz1LQATI4/1YPfGfMX47ccFDA3n0
	 fKv5FvBF3TtouDr2J/WHYTHWsLelpRkRdFwfBneac0eJuz0RihbLJbI+pVB7tX0i7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HSAmaLxzIFaE/wyZlMuDHVKnHxAKJJ1rgLrzcVjOT90=;
	b=0FGos6a+dn9GHco8S9NnwLIO0tm9ZMY7XNDje6dH2ZMqop3utyBocOyb16+RIem/0e+8
	 Qm1fXvWTTjWib+AT+WPqW0iKIeAtZnb6zNPJVE6uiZXhPXNV+ooZQGb/0KnWeOiED3SbV
	 nTBHSLySXU1QNj5XQR34KaB1cr6/pbvC6q9fOtXVy8MHqKOlUvN7B6p/udyQKIhwQwqXu
	 eYZOlrLAsMu5H+b1lZLtTRvT28P8awSDpYjB/BXupWmnxv0VjaSn94mNtODW64nKywH7H
	 shgImr9g64aVmPyTJ3+SuvquMyCisroFtQ+9S4TNmS9pq0ANvaodcxIhNLacKGfTu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErTKWdtx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2C4606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErTKWdtx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337271F00936;
	Wed, 16 Dec 2026 11:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419115;
	bh=HSAmaLxzIFaE/wyZlMuDHVKnHxAKJJ1rgLrzcVjOT90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ErTKWdtxcHyJH8WVi5jpEwHJzyd8agYSlOJb6dnW7+qZWcXivhrwY4t11aUnbL62z
	 Y5ykfaViaWMosABwDC0ohwCv1tf/Hb3QNdcdc4NBe+1vUmqg1cfbDFkcexu2DmLZS8
	 MAPbMZS5PO/SbvEzvj/IGN/Af7N+wpP76OAS8gqZ0j+0PGuIm97exLNHnrlyeNSsF6
	 6897ZFzpMtN4xCHbt7pJx5xc8J4OB1lENoYeiDQb46PEpdcK3z/+GZ6X3bncFCHmJi
	 S0KSHUNpEyNgwJaHoQrzuKYD7p+rU8k/3tRswqRUnWbOXaB5+p1iWU9eNQF/GhXZM4
	 6Eq2/vanaInsQ==
Message-ID: <sashiko-outbox-272839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
References: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 11:05:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: remoteproc: undocumented qcom,nord-adsp1-pas
  fallback
- [Medium] dt-bindings: remoteproc: allOf power-domains omits
  qcom,seca-adsp1-pas
- [Low] dt-bindings: remoteproc: commit message omits v2 second ADSP
  addition
--

commit 748f8b618645f18c581653ab81a096f41f36d04a
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

dt-bindings: remoteproc: qcom,nord-pas: document the Seca DSPs

This commit adds Qualcomm Seca ADSP and CDSP compatible pairs with Nord
fallbacks to the qcom,nord-pas binding schema and updates the allOf
compatible check to use contains.

> Seca keeps the Nord ADSP and the first two NSPs with the same registers,
> interrupts, power domains and memory regions.
>
> Document them with the Nord compatibles as fallback.

[Severity: Low]
Should the commit message also mention the second ADSP added in v2?  The
body only describes a single Nord ADSP and implies all fallbacks are
existing Nord compatibles, while the v2 note sits below the --- separator
and will be stripped when applied.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.y=
aml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
> index e90d2953ba692..80fe9fc9da741 100644
> --- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
> @@ -15,12 +15,25 @@ description:
> =20
>  properties:
>    compatible:
> -    enum:
> -      - qcom,nord-adsp-pas
> -      - qcom,nord-cdsp0-pas
> -      - qcom,nord-cdsp1-pas
> -      - qcom,nord-cdsp2-pas
> -      - qcom,nord-cdsp3-pas
> +    oneOf:
> +      - enum:
> +          - qcom,nord-adsp-pas
> +          - qcom,nord-cdsp0-pas
> +          - qcom,nord-cdsp1-pas
> +          - qcom,nord-cdsp2-pas
> +          - qcom,nord-cdsp3-pas
> +      - items:
> +          - const: qcom,seca-adsp-pas
> +          - const: qcom,nord-adsp-pas
> +      - items:
> +          - const: qcom,seca-adsp1-pas
> +          - const: qcom,nord-adsp1-pas

[Severity: Medium]
Should qcom,nord-adsp1-pas also be listed in the standalone Nord enum?

Right now it is only allowed as a fallback for qcom,seca-adsp1-pas, and
neither string is in qcom_pas_of_match (drivers/remoteproc/qcom_q6v5_pas.c),
so a Seca ADSP1 node cannot bind to the PAS driver via its fallback.

[ ... ]

> @@ -99,8 +112,8 @@ allOf:
>    - if:
>        properties:
>          compatible:
> -          enum:
> -            - qcom,nord-adsp-pas
> +          contains:
> +            const: qcom,nord-adsp-pas
>      then:
>        properties:
>          power-domains:

[Severity: Medium]
Does this allOf condition push qcom,seca-adsp1-pas into the else branch?

Because contains only matches qcom,nord-adsp-pas, a node with
qcom,seca-adsp1-pas and qcom,nord-adsp1-pas will be required to provide
three power domains (including the CDSP-only nsp domain) instead of cx and
mx, causing dtbs_check to fail on valid Seca ADSP1 nodes.

Matching both qcom,nord-adsp-pas and qcom,nord-adsp1-pas with an enum under
contains would keep both ADSPs on the two-domain branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-seca-dsp-v=
2-1-25b78e85a4a7@oss.qualcomm.com?part=3D1
