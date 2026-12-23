Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046564;
	b=5TXm3yQHOOi+SexIjrzCX+Ls0Nc2OrT64xzPgQzpSyqoxrdPs0c2oHC8izYu0DGtXrYC
	 KSRhdkrVOt4Iys8UbjemYJTxWZBrS7pXh7uKRLF2D6CfTrVHs9QRLZUz8zP3y5/MLezVa
	 cYKrzZ5kiffE0aD4ty2Ih3Z4HQ3s9dNjTh5HSFjxOAU661jiwTCFz8FB0t95tPj44tvB6
	 6EW74JX8f8w8pDDzPFmUQOjJIcFBWxnjFuCNngy84ZpEYWB43totyUXM9LX0TKzxpuGRm
	 PD/SM7ynAqLfC0lgs7QqGaMC5xSt35VVadot9YtILhHZYYafciN7SgNDrgQa/wOAm7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mcSOgF1ADsDUcUyLCQE8jcci/W21+nsUb3YCpY1O/lo=;
	b=ZDLFBOeG15F4gqgvMrxe6e5UjzKgWLHXNRae9GFRvmsGLmsXaciIUk+cpVSnV2whadrm
	 d5YYiBMHwJezUrh7VCV9Z3Zt2oqPDj5DAoaGcJxXqwN3TQYC4jpVUGOHMcMs4HNGovHwI
	 C5QcW7M1at3z31L0iRmNKQObIYtyotwpCr99Annupd8T9pXzHaE7V35a3Z4zANux6QwGs
	 oKrb/1xhPJkhOrJ9D0wVdxzM3P+JvgBFj4N5o9TuyRUrgOjMaiN0tsqt5Hi6KRE8JRKPD
	 9XYuxgkqS1htG7hdSFMdJglQ/qFjiGB26hdtuqfV+R6ermrjikMjxx2tX5XNi2h+kxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7+CJSZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4063B606A681;
	Wed, 23 Dec 2026 17:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7+CJSZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E167F1F000DD;
	Wed, 23 Dec 2026 17:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046564;
	bh=mcSOgF1ADsDUcUyLCQE8jcci/W21+nsUb3YCpY1O/lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e7+CJSZUdK93GyTyu2DGIPaUQX7mcZLILmCUhOI9aRpkECH97jjYMbl8E4/4vhes6
	 +pl0MvbPW7nhZgSO2XYR8dfUjs86XTil/tQrSzvLJVqv6HopHfebOvoGBAi2NUSIkB
	 JlpDOUNjyq+d7Vn1QwSV/CFjn96isHVqj1LJeCTAlbpFuLIoiL0gMqAmOdsblMVMTq
	 Yj/J/LnRr+M804FKMWp5uTuq8bnU8m1rDRjMXt2FFRivpBljewVs67c/VntIyV8lEp
	 cqzN+tEAt64UvLGP+Kv/Nbku/WhQbF7kq+HoVBq6uiaoFsC7rOLoabE0wQwTu9Nfc3
	 bw06ZUT/cl1/Q==
Message-ID: <sashiko-outbox-286473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 08/11] dt-bindings: net: qcom,ethqos:
 Add Qualcomm Nord ETHQOS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: qcom,ethqos: missing pcs-handle maxItems and
  else rule
--

commit 37814a35b2f9c5066ec605e82d72e685b72ea59d
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

dt-bindings: net: qcom,ethqos: Add Qualcomm Nord ETHQOS

This commit adds the qcom,nord-ethqos compatible to the Qualcomm ETHQOS
and Synopsys DWMAC DT bindings, along with its phyaux clock, external
PCS, SerDes PHY, power domain, and ten-entry IOMMU constraints.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Doc=
umentation/devicetree/bindings/net/qcom,ethqos.yaml
> index ef520f8105773..03bbb7922d0f0 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> @@ -17,6 +17,30 @@ description:
>  allOf:
>    - $ref: snps,dwmac.yaml#
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          const: qcom,nord-ethqos
> +    then:
> +      properties:
> +        clock-names:
> +          contains:
> +            const: phyaux
> +        phys:
> +          maxItems: 1
> +        iommus:
> +          minItems: 10
> +          maxItems: 10
> +      required:
> +        - pcs-handle
> +        - phys
> +        - phy-names
> +        - power-domains
> +    else:
> +      properties:
> +        iommus:
> +          maxItems: 1

[Severity: Low]
Should pcs-handle be constrained to maxItems: 1 in the then branch and
disallowed with pcs-handle: false in the else branch?

In Documentation/devicetree/bindings/net/ethernet-controller.yaml,
pcs-handle only sets items: maxItems: 1, which bounds cells per entry but
not the number of phandles.  Without maxItems: 1 here, dtbs_check will
accept multiple pcs-handle entries on qcom,nord-ethqos.

Without pcs-handle: false in the else branch, dtbs_check will also allow
pcs-handle on the older Qualcomm ETHQOS compatibles that have no external
PCS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D8
