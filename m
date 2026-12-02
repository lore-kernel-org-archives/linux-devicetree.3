Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203356;
	b=B35DE2Z4P7vDsfJEG11uh50Kvd7isg9ImJ+S0WScetTeiKXk/83viDbCyX1SgX5ZlgGB
	 bgppe17pXzZQUMqUygjWRKdk4cLXLr7HSmuG2M5ZxxSrUM1xNX34Ca0ZUPmWuEG0+gdK2
	 Q3VWRaJG04ZKWC7vlINNVRaDyK5kntSI/OY+JM10bwFfnX9OBUB0obyVDvumKl6sPKbYM
	 T5cxrQkVjOVBCs2nDFl5okJtGUsqizQ/b0lQgHJ1OoS1OEcWpfn8gFJ0oeHcosH7OJ657
	 v/fDDo17NqsKr0GBVyxWjZctDoNK6TEiBlXdzmtpqzW5CToCg61p1EaF/vWtH95qmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2Mvw0QnKf3FxxxK/1Wt3RqMEesD+T/3cBlaLo9saiQA=;
	b=hH4AB48t8kNd30LSamBMQA1O9tfNymtJPTK3vNCD0DFSJEjYBC24CVK4M2rxAqw/q32i
	 nDX15yLaR5x0HSY0EwSj+QrO+H+HlfO1kFz25ft1fupgD4gP/GS/lQrgdWWoqF4JfkBzs
	 Z9ExFQUpoQicU/oJcT1kQJCww5Ou303Pq2vEY/e/5dSBfiMGG3+2zg2bYDyA2VmO6d5z9
	 XoGMEZgEcdtY8aEtd20gLuSgI6yXo981Q+6PzrZxNojwFw0zbsvm/yTM36SDLGLj+HBD2
	 aTnDBwfHss5S/LgMza2z5rihXpMhqdVZ/VbT+1r84z5vL/H+FioZsh9qK69zcuq3x5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXyMvlem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766DB606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXyMvlem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9841F00925;
	Wed,  2 Dec 2026 09:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203355;
	bh=2Mvw0QnKf3FxxxK/1Wt3RqMEesD+T/3cBlaLo9saiQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XXyMvlemXI1llbDqMb6WzTJMga0bfQbSUTKMXbK0tFZVkbzZrxhGCaHxpgMPxGnlB
	 aFVg1/dNL7aMEuKDGv4eNdqUptrqG/h/uEYdlw0m7kNtSk/J7Y4VeXkFYtfnm3Yceu
	 nhmkkFMA/0A7XhX5U37vWnI7pB3QJyyq5l4mXQymRVhoO2nlo99nNZCtX+DvJoowh+
	 TTNxnm1e+xS4L0Y/c4LkdAMtL3RQeGHe9bXwipXDh1FYATM7JHM3i7EuPINPMFy35N
	 /sPIOw6DZk5eTIK0tGge0oVsyQ4tFgGQSXzDAfsGmq+2JI0rr9gDNej5RA1uKkaeOe
	 eu3bFulbt5nFw==
Message-ID: <sashiko-outbox-245292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:22:34 +0000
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
- [Low] dt-bindings: display: msm: misdescribed MDSS_CORE_INT2 reset in
  mdss-common
--

commit c267506a213b04f1a6f8cf4d3153a4fc5c38aee1
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

dt-bindings: display: msm: mdss-common: describe additional block resets

This commit updates the MDSS common Device Tree binding to allow a second
reset entry for the MDSS_CORE_INT2 domain and adds the second reset to the
SM8750 MDSS example.

> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.ya=
ml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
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
> +      - description: MDSS core INT2 interrupt controller reset

[Severity: Low]
Should the second reset item be described as the second MDSS core domain
reset rather than an interrupt controller reset?

As noted in the commit message and defined in
drivers/clk/qcom/dispcc-sm8750.c, DISP_CC_MDSS_CORE_INT2_BCR resets the
second internal MDSS core domain (paired with mdss_int2_gdsc and the
disp_cc_mdss_mdp1_clk / disp_cc_mdss_ahb1_clk clock branches), not an
interrupt controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202090933.3989=
092-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
