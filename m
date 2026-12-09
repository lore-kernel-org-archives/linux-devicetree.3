Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854357;
	b=me2xKGhxfbFAqpDqLa4mwE3cIUthQU54gHl0a2Ajmo0CDgVF4CGc6p/drNGurG2z6S3L
	 q7Oot9Upf/40K6PXsKCv7vMKu6OEfkuep2igOQ6DUCF4aCxpPeZPIeDUDewPdJMHW80w0
	 Y74M3Iy/hFzL1nC1pI/QYPcg11ZR0mHRNxEdn/1y+urxjdDLWNnOMfHS+SZXGziUGxVQU
	 3ZSTwiJ0zv7Uv8ozwOz6vOVdhsGPU+0yTSTh567ife1beaFvuUKt7238dhSVLwdxnnwcj
	 Oc1SrL34MR+IpSj1KUGOmsrXdZjMJhhBtMQrQHwjfHdrjL9MvvtXWbsID82blWfSPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1LirvCJCdkKcfoR1jRl0u/56Wnh5pe97E86BpNd44mI=;
	b=0hYpRPfEOdmgdcZ8SLdrSNBySQScjaLCaqvQGC5AhiiHUbGhaoHAVv0bnss2qOSbHP4D
	 wXr86g9L2dgfCkLb7vThI4pUXLha8fTN/Eyhv0FJhzjc/5WErPUA4YIYBRov0ixPpHYCC
	 Acob9k1IJFbN+6V3q1hskPI0Dp4vRAGSqv+jfmcgBe9zcEpUhD6sVB9JKgE+okUFkZDef
	 /uKQWtCZ3hmELGzmYA4IK/wm8lv/PluO46rzZi48I85KndvWIseRQUlSYMoJm/iY9XLfd
	 3EBWeP4JqXKb8hbA+gXC7396Vu+v2ONy/HapxYBEHwgOQGlFS5MYobQYciez9NTRPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmikO+i3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08481606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmikO+i3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4661F00936;
	Wed,  9 Dec 2026 22:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854356;
	bh=1LirvCJCdkKcfoR1jRl0u/56Wnh5pe97E86BpNd44mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmikO+i327EMeR87tDKiIG0SrcNFtnG3uzjVVNkI4GABG2YpP1LNmfPAA2j001a2Z
	 0VmE6ozMtSkIcfnGHBLtOl/9PxbEiL+l2y3vhDe6uFfZfSl24H9UU/Kl2MxrPxX3bX
	 oS52YZuHbgUzKB83/P8fWTqObEH1byKPuljxx7WHoWHjnIlKV8KvsfgCFmIhsTrPGm
	 hHu1VfSQ0Zn1zR1WgMBqA51O70E4T9lwuW4ub4Rklhw++DBmxwa71Za1kDYlQFmB54
	 GuozCqwmYOXKDsfBrjwszbvTgQCjIQuzhUUqxcdLs8tPefRIRr+/skwNfxOzRKyXly
	 TUmnGAYAzLOdg==
Message-ID: <sashiko-outbox-259773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] dt-bindings: remoteproc: document SC7180 CDSP
 PAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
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
Date: Wed, 09 Dec 2026 22:12:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: remoteproc: missing contains in CDSP power-domains
  rule
--

commit df845fa0e6c35a2f755d5cddaabe51eba8660d09
Author: Erikas Bitovtas <erikas99876@gmail.com>

dt-bindings: remoteproc: document SC7180 CDSP PAS

This commit documents the qcom,sc7180-cdsp-pas compatible with
qcom,sm6350-cdsp-pas as its fallback, and updates the interrupts
conditional in qcom,sm6350-pas.yaml to use contains so the two-item
compatible still matches.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas=
.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
> index 42e02c64347a0..63d55274006b9 100644
> --- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
> @@ -15,10 +15,14 @@ description:
> =20
>  properties:
>    compatible:
> -    enum:
> -      - qcom,sm6350-adsp-pas
> -      - qcom,sm6350-cdsp-pas
> -      - qcom,sm6350-mpss-pas
> +    oneOf:
> +      - enum:
> +          - qcom,sm6350-adsp-pas
> +          - qcom,sm6350-cdsp-pas
> +          - qcom,sm6350-mpss-pas
> +      - items:
> +          - const: qcom,sc7180-cdsp-pas
> +          - const: qcom,sm6350-cdsp-pas
> =20
>    reg:
>      maxItems: 1
> @@ -83,9 +87,10 @@ allOf:
>    - if:
>        properties:
>          compatible:
> -          enum:
> -            - qcom,sm6350-adsp-pas
> -            - qcom,sm6350-cdsp-pas
> +          contains:
> +            enum:
> +              - qcom,sm6350-adsp-pas
> +              - qcom,sm6350-cdsp-pas
>      then:
>        properties:
>          interrupts:

[Severity: Low]
Should the qcom,sm6350-cdsp-pas power-domains conditional further down in
allOf also use contains?

That rule still matches compatible with a bare enum, so a node listing
both qcom,sc7180-cdsp-pas and qcom,sm6350-cdsp-pas skips it. Because
qcom,pas-common.yaml only checks the 1..3 item count, dtbs_check will not
enforce the cx and mx power domains required by sm6350_cdsp_resource.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sm7125-sam=
sung-remoteprocs-v3-0-1362e367ffa3@gmail.com?part=3D5
