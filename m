Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350193;
	b=lRRXpjHbmRW1MuhELTJYRr0mrbOfPLJSO/Y4f3LJcO47QDDpLJIgRFqCO0STE05siexH
	 aS1r0ovPJhu90WiOHlfe1Gb4cia62m8mYCHfB0jM2bYapmzUVa8jrsD4+kyDvgBWSS0F+
	 DSU0H99AknzHqvqmU5Sg8PO/vCboUhAb4x372QUWWqDYcisXow2z6nAYCxxc9KaISj9kF
	 0iBZBwsnkncLMrwVEVeiGBFt6Ti1QR+G37msIKlSk102pKRq450xtRrDJku+xTOGuM7Ii
	 z0eXIDHQRMBmAU5pcvOBjEMEy+WEERU8D9ZpFdFY6/+zv6zIIt+aPB3mInI7Ij24N0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HiNN2X84z0WxtDMt7+vUpvMpXt0mF8t1G9k1Eyv/0Y0=;
	b=yBBmiIwIV4bPuo1V5aQsxVlWARt/tutLiJMHZqez8d5lw8D6HXm4N02cP37wFBbKYn0X
	 cYv3lL81j+ppobYIu3FE4249abK2d9mHsGeMQ+TasX/UOoqQR/60tHgesvBNq0icaWcNR
	 3U3+d3/vjPJI71wH//anEIWnwZgNKjF4P9Q+yzN0LNiVIyVjlwZVPYNSzvZbftfGvTv0r
	 Qa7Zy6EwzIoGr9LdJTsMaJ42IVdJ7yuhMzZrL2Kd00JtKeUyDSxLPPcvlsKnBqeZZL5a5
	 4B4wOwiy0jxwZWMTCoYwwdHJjijxleeU4AAvEzlee3My2Jqy9QNEvkXSTPzh3pQwhFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CuUP/ghQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDA3606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuUP/ghQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68291F01564;
	Tue, 15 Dec 2026 15:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350192;
	bh=HiNN2X84z0WxtDMt7+vUpvMpXt0mF8t1G9k1Eyv/0Y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuUP/ghQ1hTFq7DO49VO7xjfP9ITSzPs54uy2Yv3cOCdaU8oXVHuJT4wNLsyvpejJ
	 TQY9X6Nj+zuvcxVb82/GgOKkXuoccVb7LcbAjfxxrxQAxr4StWj4XgH7x30PbE9auv
	 zaD3UsDSaZAmaW8p3fJE3n20KOwna2jICc8Rnhyw98/ia2qlXzBT9iiA3lLaHJlPvm
	 1DLmuK8KcqvRe73W9/FEmAhmQxMHTxlxMzXhFw2BupLd2a5VwMOKvg/m2vxabaVng9
	 P7bwamSldGfKQEiOWFjhKBfs9SbUFUSZcNBhdtgVHtEuzB6yVCNTsD4P91q/o3qOEI
	 fujiapJW7lS7g==
Message-ID: <sashiko-outbox-271023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate
 defines
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
References: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 15:56:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: qcom,rpmhpd: deleting SM8250-SM8550 macros
  breaks source ABI
--

commit a35889bfa0ef7d001c51a8ed0bddfa4d29e54819
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: power: qcom,rpmhpd: drop duplicate defines

This commit removes the SoC-specific SM8250, SM8350, SM8450, and SM8550
power domain index macros from include/dt-bindings/power/qcom,rpmhpd.h.

> diff --git a/include/dt-bindings/power/qcom,rpmhpd.h b/include/dt-binding=
s/power/qcom,rpmhpd.h
> index 92c8408dbc57d..9f4f6100d7932 100644
> --- a/include/dt-bindings/power/qcom,rpmhpd.h
> +++ b/include/dt-bindings/power/qcom,rpmhpd.h
> @@ -164,64 +164,6 @@
>  #define SA8155P_MX	SM8150_MX
>  #define SA8155P_MX_AO	SM8150_MX_AO
> =20
> -/* SM8250 Power Domain Indexes */
> -#define SM8250_CX	0
> -#define SM8250_CX_AO	1
> -#define SM8250_EBI	2
> -#define SM8250_GFX	3
> -#define SM8250_LCX	4
> -#define SM8250_LMX	5
> -#define SM8250_MMCX	6
> -#define SM8250_MMCX_AO	7
> -#define SM8250_MX	8
> -#define SM8250_MX_AO	9
> -
> -/* SM8350 Power Domain Indexes */
> -#define SM8350_CX	0
> -#define SM8350_CX_AO	1
> -#define SM8350_EBI	2
> -#define SM8350_GFX	3
> -#define SM8350_LCX	4
> -#define SM8350_LMX	5
> -#define SM8350_MMCX	6
> -#define SM8350_MMCX_AO	7
> -#define SM8350_MX	8
> -#define SM8350_MX_AO	9
> -#define SM8350_MXC	10
> -#define SM8350_MXC_AO	11
> -#define SM8350_MSS	12
> -
> -/* SM8450 Power Domain Indexes */
> -#define SM8450_CX	0
> -#define SM8450_CX_AO	1
> -#define SM8450_EBI	2
> -#define SM8450_GFX	3
> -#define SM8450_LCX	4
> -#define SM8450_LMX	5
> -#define SM8450_MMCX	6
> -#define SM8450_MMCX_AO	7
> -#define SM8450_MX	8
> -#define SM8450_MX_AO	9
> -#define SM8450_MXC	10
> -#define SM8450_MXC_AO	11
> -#define SM8450_MSS	12
> -
> -/* SM8550 Power Domain Indexes */
> -#define SM8550_CX	0
> -#define SM8550_CX_AO	1
> -#define SM8550_EBI	2
> -#define SM8550_GFX	3
> -#define SM8550_LCX	4
> -#define SM8550_LMX	5
> -#define SM8550_MMCX	6
> -#define SM8550_MMCX_AO	7
> -#define SM8550_MX	8
> -#define SM8550_MX_AO	9
> -#define SM8550_MXC	10
> -#define SM8550_MXC_AO	11
> -#define SM8550_MSS	12
> -#define SM8550_NSP	13

[Severity: Medium]
Does deleting the SM8250 through SM8550 power domain macros break the
devicetree bindings source ABI for external consumers?

Out-of-tree device trees and other projects like U-Boot that sync
qcom,rpmhpd.h (or qcom-rpmpd.h, which includes it) will fail to compile if
they still reference these macros.

Documentation/devicetree/bindings/writing-bindings.rst requires an explicit
rationale and cross-project impact analysis for ABI-breaking changes, which
the commit message does not provide.

Keeping SM8250_* through SM8550_* as deprecated aliases to RPMHPD_*, as done
for SA8155P_* right above and for legacy SoCs in qcom-rpmpd.h, would clarify
the mapping without breaking external builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rpmhpd-dro=
p-v3-1-5926e23c4f8f@oss.qualcomm.com?part=3D1
