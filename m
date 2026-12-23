Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046561;
	b=DXeh/WwGvP71NpDUrX27jW+U6LSq+fqxcjM8m03AeHFhekFnenu7giPrRsDkrzF++mvD
	 iGI1ulXIZyeZnWW/yKGW83Blw6Pl7tqJsSPVXAXrSg4TVp31fBzJEVMkMC9+lbkGXziim
	 l9ZniR/QP8qg85deZXdVQBDZM+6mz6sn2gGtQX2RAcDUdcQ1IpjP2Kyb96VYTOiMBbhvE
	 RxYAeMKkOPn0MyyddcRWX5Fs0DkVsjHxOAPFsU4pGluiOsm4k2SVFILN3IzUj+r6YL6nM
	 kJaXeDHYn+x2RyKKhaJqkYlicOSyVdNn9RATmyEnAfA9+I7MXT6FPkI0v8VlHzXYJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FnhgQosKWB0spYg5j4AilUbQ/vsDrRnWSU25w/Llxs0=;
	b=iB447I3ED5JtXvfdxmRoMMt/tKUVZKPIBRk1+a/Qpc+Tqy2cfN4WCCqLWfDSYoFEiPeF
	 61oOf+7Hsq5VnopTjr24vYq/10Jjhukf7Pnx0YjqAv5s/Ro00rcrkDxnEYQJzJwQS+HyS
	 qXtInT3LAoyNulZoEXlZvTLEsMKmNrM8eEk619rjHyH6Z/wjRf+ebzlu6Uw0HhyFHJzNW
	 GU8t2WZwt9eMcSPg5OZqSib4pqwzlLWVKX4U2tw7SJLF7SR3JUcLMTeiuGwoeQV5E7xnI
	 GhZj2rgAkdaZMao6MPc8oT2ta3xnbPmDUJIuvGs7FTgDusMb+fqICnITRag5Ab58Lew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqUJc5Nv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC4C606A31A;
	Wed, 23 Dec 2026 17:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqUJc5Nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393BA1F000D9;
	Wed, 23 Dec 2026 17:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046561;
	bh=FnhgQosKWB0spYg5j4AilUbQ/vsDrRnWSU25w/Llxs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QqUJc5NvDqUZ4HHEV7seLLVS+1+HSR3dFlSF7f5omPY5p1sxyCUg6RvRix7getnfS
	 U2Kl4WvzYT0eMwgIPqENrkv4bDZhbVMy7hiuzfRcWL6HwAQt92cij6eRp6Y+B9zy9B
	 zrwxLXcjqNS98i1gd6pLuCIz7CMn1dEsgyA/nnwJRSHgmeB3ObbqeAoMEcEEqmV1qX
	 9aU0WBMqPeIimUkwWoY/rgtWWt0CMFLRFDWJIMJtRwPDL16vFB9v+HSf30HIklY/B7
	 72AW83HLOqB7tr7PIUr7cylfZcdQBoxHDc8esk4JXSvbwGRbrd2PB+f8cfV3H96v/T
	 ioXimUG9lUTbg==
Message-ID: <sashiko-outbox-286466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 01/11] dt-bindings: net: pcs: describe
 Qualcomm XPCS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-1-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: pcs: DTS examples use 2-space indentation
  instead of 4
--

commit c64f1ca55beaf1d4f1bbf5e9fbf3f1d7019fa455
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

dt-bindings: net: pcs: describe Qualcomm XPCS

This commit adds a Device Tree binding schema for the Qualcomm DesignWare
Ethernet XPCS, describing its register aperture, clocks, and power domain
for the Nord SoC.

> diff --git a/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.=
yaml b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml
> new file mode 100644
> index 0000000000000..4d19efa2ae40b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/pcs/qcom,nord-dw-xpcs.yaml

[ ... ]

> +examples:
> +  - |
> +    ethernet-pcs@1a14000 {
> +      compatible =3D "qcom,nord-dw-xpcs";
> +      reg =3D <0x01a14000 0x5100>;
> +      clocks =3D <&csr_clk>, <&eee_clk>;
> +      clock-names =3D "csr", "eee";
> +      power-domains =3D <&power_controller 0>;
> +    };
> +  - |
> +    ethernet-pcs@1a94000 {
> +      compatible =3D "qcom,nord-dw-xpcs";
> +      reg =3D <0x01a94000 0x5100>;
> +      clocks =3D <&csr_clk>;
> +      clock-names =3D "csr";
> +      power-domains =3D <&power_controller 0>;
> +    };

[Severity: Low]
Should the properties inside both DTS examples use 4-space indentation
instead of 2?  DT binding schemas expect 4-space indentation for DTS
examples, and 2-space indentation triggers indent-unit-strict warnings
under scripts/dtc/dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D1
