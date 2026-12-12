Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052475;
	b=cIKZimiu2AG5MpB0t9P6HEfNFQy1mO4KcCZYgiDPTpD0CKjL1TJewNhbfa+8Kogrd8Lz
	 1hyK6Eb2HCpOyMuX3Oi4wsSqimKtexJkZ+/mdcAz0Gsl76ASk/N2vjR1er/bBPHuFt55k
	 Uu5jjFpn6WRHT4AhJm+Ew4HXBfVP3xigMBHYISgi5Oas+UBveDfsR9WyvW3A18nuifISx
	 ai2yVKIWjQG26Ug5273q+u/9aUhhMbf4DElP2hIiaU6ME1ItVHiJloe1QmSGYi/8+mPFB
	 EciEiNtzngsSfy+6ADqYwmdEeXdlLMIbVYmfCuG0fbqlbhgs3yvXOj25wF/DOnmlXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yFzZRBa9uMf65iq7kllq2n0m8kUhZg6WLHQ+hov/o4M=;
	b=Aorqwxr+nnjk0GbwR2vJdQ8zX79ZZArzvGLaxTDfMAnAWL5nyBbtdCBfuF4Dt6x2bFx4
	 m74tO8xYKo3MpycgCliPGl3MoO+3ITlHcXNdLSy0fdmnWaovPWNfxzvaJkDJiy/KcUmZL
	 vy500emXRvX/q5XmaJa9EaD/TBYubLRi5Xm2eWdQs0FW9ybNJYP36JWGOw9D/lyvaYQTE
	 6kaulqYJc7tfXDvljKaaNCfkKrbc6ooxy8aBUkfhcJtEehNWVH1OYVEGIOTXMJGpg1sGd
	 UwJJK9lFR77qCrS2lO23w1ylxuYqFrl3wJGF1wGFtiLk3RvJocs5IgTlBva891fGzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW4DJISV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAE1606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 05:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW4DJISV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B291F00936;
	Sat, 12 Dec 2026 05:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052475;
	bh=yFzZRBa9uMf65iq7kllq2n0m8kUhZg6WLHQ+hov/o4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CW4DJISVNzaRlqbo32kXG+vLoImAdNf1+QGhHyQFbJpknuesQkS+Q5CKHIxYJ0Btk
	 pYU3AtNwnmVljg3zYoib8/lwLOBCUmnfoVA568n4hVwYZ/sHlwi0IhGl+O2SO5cJY+
	 1fdn1/AfKbjaNSDy5VLUw6PAMBoxZ64Sy0sNh+SN6scozrc6qXFad9Z8Uy7kzcIunr
	 /F7W20+Mvjtr4NSBjCUqZuVPOWDG1vjMO/Jk9KM5uetk0uOkMBHdxyjQmA5NZFf0wO
	 RebmEbV/dGdtcPljZj0jodfl4mK0u0Ax/LVSIuuIMGeL00Iq1R5wkWRb1H4ymIc53V
	 vxBEXQig1/ENA==
Message-ID: <sashiko-outbox-265059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261212045832.2974122-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261212045832.2974122-2-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sat, 12 Dec 2026 05:14:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: msm: widening resets loosens single-reset
  SoC schemas
--

commit 18f267f2cd32cb183e7c99584aa4dd245c80420c
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: display: msm: mdss-common: describe additional block resets

This commit widens the resets property in mdss-common.yaml from one to up to
two entries and updates the qcom,sm8750-mdss.yaml example to list a second
reset.

> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.ya=
ml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..116ce9cfae226 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
> =20
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: second MDSS core reset (DISP_CC_MDSS_CORE_INT2_BCR)

[Severity: Low]
Does widening resets in mdss-common.yaml loosen validation for the
single-reset qcom,*-mdss.yaml bindings?

None of the 30 platform schemas referencing mdss-common.yaml override
resets, so dtbs_check will now accept two resets on the roughly 20
platforms (such as sm8250 and sc8280xp) that only have one MDSS core
reset.

Following the convention used for clocks, interconnects, and
power-domains in commit 1c51cd5b7e5e ("dt-bindings: display: msm: Add
INT2 GDSC to Kaanapali DPU"), single-reset bindings should constrain
resets to maxItems: 1.

Also, the shared description hardcodes DISP_CC_MDSS_CORE_INT2_BCR, even
though sibling clock controllers such as drivers/clk/qcom/dispcc0-nord.c
use MDSS_DISP_CC_MDSS_CORE_INT2_BCR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212045832.2974=
122-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
