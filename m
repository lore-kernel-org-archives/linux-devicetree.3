Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036497;
	b=L7yXVgySiqfAOuaYZ41FhBXSMYCZwZyWH2pZg9FokQbwUcfpzKvJs2Jv55Wl5rPLS1Zq
	 S2WOAV+w4JtUpbqlVGZop5RqkaxqZFCHWuIJByX9XB4A2nn0sqAD43QIC7dT8QXN018N1
	 Unc8Ut/13acEE3duEfvFj1Y2QhAoIK1YcKGY6HpCaFQfVXB3Fshce8rapaFq5m4NtWuqC
	 o/rc0UmwDEaUsLOsHH6WihNEOLtOKGumBlRLA4udBnYHiwJm+c0rFo/Y/v8e7UsMlNF1e
	 augWIq1y1BNEHP+Ic7DqQULNEZL02oA+xFnI+JKFYDJ1zgS6gJnORkMoo8TVNuybmaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ldAa+2ECkMlR6+RdU84kwklWXUqiYTdtjzBRvR8+koc=;
	b=gcTHCERYYs8gBNgOR0N7ChcDhLb4MtOp7MzPjFmJZ7icUFBVp5ribrZYXjxzsKEeF+nz
	 clDGqjgBIob+gy+9BsnIO8/V1ctqYkoEoC2h6AzRiLioEvf+CyQDifzcM8MjqxE0t1HGH
	 OLFHU4b/1aJNIMLVeE+uoql/fEoAG6J9UrvkJSiMGmkGNMN+NTUtTQSr9fYWzU8amjDgG
	 X4yGUIGZMS5w9uIT7jon43vH51k+M9GkMwVGH3z84EDpjJJiFyU1nXZFiEMc3W5u6kp2T
	 r/y1FEK8pqTb7aM6axH1FcBRZhvS0AhvED4XCPRE5nuG8wt96VhTWNXkjDPaaBC5R4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpeSDJnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94171606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpeSDJnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3BC1F000C1;
	Mon, 30 Nov 2026 11:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036496;
	bh=ldAa+2ECkMlR6+RdU84kwklWXUqiYTdtjzBRvR8+koc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FpeSDJnUVBHXw/m/cuQyeelSwHp7sMaMfKQPQS0S3LwyXaCLyfjlI0DlnVLC98BQQ
	 3YxvDG8A1CRbSUdTqwbGfyAGkkiacGMaHVCZc+tKLQ7DhdZc+2W/YSKRU+fWrF5gVh
	 i/QuMh9vzFBDlKp9eVkHmBChfZ9qLzJm6vHxFpTGeoeivgTObA4L+TGOCwryl+CR+a
	 Z+CTIxJE7gHfywA15XS1/eB1KrUIjSNCXHPDuqrmEzqcFtVPQJjtp2xhSrwNr0geeY
	 JyAX3acSPgJ3F44kKVelLwX832ACt62RFY8st2A8zUWf/BXCbtYLxGC3QOiThs6MZR
	 f71Ets1MupMyw==
Message-ID: <sashiko-outbox-240907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] dt-bindings: interconnect: add the Qualcomm
 SM8250 Titan camera NoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261130104955.1288089-2-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <20261130104955.1288089-2-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:01:36 +0000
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
- [Low] dt-bindings: interconnect: interrupts listed before clocks in
  sm8250-cam-icc
--

commit 45e7588e3140917831841bec81efc0112c76c704
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC

This commit adds the Device Tree binding schema and interconnect ID header
for the Qualcomm SM8250 Titan camera NoC.

> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-c=
am-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-ca=
m-icc.yaml
> new file mode 100644
> index 0000000000000..a3d77e7e68862
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.=
yaml
> @@ -0,0 +1,149 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sm8250-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names

[ ... ]

> +    interconnect@ac42000 {
> +        compatible =3D "qcom,sm8250-cam-icc";
> +        reg =3D <0x0ac42000 0x8000>;
> +
> +        interrupts =3D <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
> +
> +        clocks =3D <&gcc GCC_CAMERA_AHB_CLK>,

[Severity: Low]
Should interrupts be placed after clock-names in properties, required, and
the example node to follow the standard DT binding property order
(compatible, reg, clocks, clock-names, interrupts, power-domains,
power-domain-names)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104955.1288=
089-1-atanas.filipov@oss.qualcomm.com?part=3D1
