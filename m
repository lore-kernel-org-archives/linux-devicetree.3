Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036254;
	b=DM/LLa84KIH5/dYbLoTS+hTlghySu+p6sfU8vLCQWmIQA+V3sq4WLDQ0T7ENGBAuwfV9
	 gIlXUReUE7RuKnxGTAK3w0UyKAJLk7YwXDmfIxL3bLkuxCMZssgvzHJiH0CQ1+wqSrvbI
	 GvbWJgCK+EYQQ1j1mcwtSRIs0WoaPPILlHNoQpYJCcWQU6v0UvqOjPx9Xq8winZRU8Lng
	 cztPgnk2PguEBnVRaXUz9DWk3xmY0mrE+jzOVSuRyy4GaDN3AU6F/2IRTRBQYFL6Jvlp2
	 X2cWRITRXEdBAaBy5vDr1ctjKWtIrrepM7wtz2sY1hob7d2TDjmOikUsFVpCyClZQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3deScqyfyXzHr7HD3Lit8eAcW8v4eRwlBYdbwHUCqSI=;
	b=K69mIKzuRq/MCu/FDCUoLYx/S7jMb49vXjHGaqwi7kqpUuyUHclSGT90MxdqznQEJOTn
	 +93v+5Y/+ofn38XNdLrfmIc6pFlJkoEyAgyd3qSKQozXQIMgpOkMyn152Eozaqr/wd5vh
	 4hcoo8d8q1i7Ml4DMzSRxKihWN3JybdPElSGUxDkKeiUX7a93OiVcxC9Mzn16yJRjWrZT
	 L8Wvmi87DvYt5T5s+RiOTxUvmQmHohsbYcfz/OGQT0JiIYi/j6klWgCw78W6GBliLxUsI
	 q1HB+FDu6jhOyZO0PFJzMbyor9jx4qNN7oBc930Qkv8+tneEpwxOp1xkpqkr1Gab6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEFVBbV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF77606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEFVBbV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F75F1F0092F;
	Mon, 30 Nov 2026 10:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036254;
	bh=3deScqyfyXzHr7HD3Lit8eAcW8v4eRwlBYdbwHUCqSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SEFVBbV7Ul/3SaEtjzpW0PWlfJWltoyfhAH49NDstyxk8yrUjnvyOZODnAylcN1Si
	 LLO14hHMKteuvcw0wsoLXciXlo3DyEQQlv4t3wrE4Y9DgfXbn3FivQLXEgB4QZwyBn
	 Ha2/mvUloeyHQJFXtmowh3BnydVgASfZIi2zyt/9e1d56T9MjY7ImZ42u9U9mQzdxB
	 +imXKDwQ0Nv5kUCfItfZ8HqSKznEoSpwIR8TfByT2rDG/G8lpad0XQ08JHt+F064OS
	 0uyu5bYcCxCIWfbwMg+jXRtsYZtzpz+IEROxCERa1QV5/2lvE6pX6DBsdHZzicTQId
	 MOUFz9t+bMbuQ==
Message-ID: <sashiko-outbox-240902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:57:34 +0000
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
- [Low] dt-bindings: interconnect: qcom,sc7280-cam-icc: interrupts
  ordered before clocks
--

commit 23e9d26692a4a4352cf4772a0cfa3094a8ddd028
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID header
for the Qualcomm SC7280 Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-c=
am-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-ca=
m-icc.yaml
> new file mode 100644
> index 0000000000000..719b8e1ef5773
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.=
yaml
> @@ -0,0 +1,160 @@
[ ... ]
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sc7280-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock
> +      - description: camera slow AHB clock source
> +      - description: CPAS AHB clock
> +      - description: camera NoC AXI clock
> +      - description: camera NoC AXI clock source
> +
> +  clock-names:
> +    items:
> +      - const: gcc_axi_hf
> +      - const: gcc_axi_sf
> +      - const: slow_ahb_src
> +      - const: cpas_ahb
> +      - const: camnoc_axi
> +      - const: camnoc_axi_src

[Severity: Low]
This isn't a bug, but in DT bindings and example nodes the canonical
property order places interrupts after clocks and clock-names (compatible,
reg, clocks, clock-names, interrupts, power-domains, power-domain-names).
Could interrupts be moved after clock-names here, as well as in the
required list and the example node below?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104955.1288=
089-1-atanas.filipov@oss.qualcomm.com?part=3D2
