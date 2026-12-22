Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967533;
	b=zeXlY8oq4ZTWZksjm4vYMGjrafqmQhx8iMA9Q6T+uES4M4HsiYUqeFRQbnOblHuaeZ7N
	 6Hv1auwNhEYDrTPYdZQ0oqTVexAwCNuKQY4015cRAM1lBB9K9M0KtkA/rKVVnuFR0sBNu
	 wLVtV5Mn/bb1bQmeH4U+v/gJhn/9nRgvl5AoYKBLLsH0nY8Ht72gUiqZpdJ6hfsLKBos6
	 mtbESyb3S+pXukKYL2xHcEOIEveyCjW6F4GiLzByDwwpdhgIrUhXTRp1UsbcEgi753s6w
	 mbLggHKoZ9eTOuy54tyHPNUHbCRHnku+cjNWhX7L1vzTm1JlgNn6724NeCb0095EVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=42SW/j9/n3NPpIBJVoIqgj9g1qfhXr3mcW9gmTaqntQ=;
	b=G/wikXDD/+5H2hnC5u7ntGrWEw5QNahGWyskU2NI1DTV+ciRZqNTl9YM+uCGW2ujS7ui
	 S8f+Bx66KhyWdqnlTtQCRIrO+ybkmSVwO9AvdbtaGpiyS2YKkhASfQ6b5Lz5HMEg9oDvn
	 7GxoRRx1AMPBeGHf09mBq1zeK2Td27+OJNbnKfzRRiFRMlOJCOCqjM4I1ykrbMNlYzFGZ
	 EP8sn9h/CV7sMRv2tbuePnJGiYM1Nsx3aygnETO34oWED2Oqxr7U9Mq3YAjIFPaiPrB6d
	 udxK91zLBOkAH/VSlO/CvR8kEWF2Kq5xXyefwV3iSEJOU7BMr/rfO6R5EtYlbkMKfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SscLpZq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E85606A333;
	Tue, 22 Dec 2026 19:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SscLpZq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8258B1F000D9;
	Tue, 22 Dec 2026 19:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797967533;
	bh=42SW/j9/n3NPpIBJVoIqgj9g1qfhXr3mcW9gmTaqntQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SscLpZq9Z448Z0aQ5A1zU3JZEdGC0GZq/OO6jNsVvxUkvpz3BOPJ57gAKoQCr3YQN
	 Ol6Pqu7FXIefAM+SdLQHRiWLwTf0oNI2iY8buaxjTQBz6mxdEeXi76vMtp7fGqaVsN
	 mFoYQV7SwtooKot7mSINSGaZoOrOvwaMr4NM3wp1VIi70otY2U9rxL9uAqIbiSu5fX
	 c14AQVTtf9TUbFYH2Wzw1OdmMIv4mena9uUb/S4Nnd/5uodafd2tlYFVfOMCG3E6BN
	 ZijTDSqH5uOXIcWavtLbX7ndmNiBu7pMpXEbH8+QsHnWAFT5dNCxcBOx1PxjJREKmm
	 ew5cJ9gTxfzHA==
Message-ID: <sashiko-outbox-284877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: power: document Qualcomm CPRv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Marko" <robimarko@gmail.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222191825.1086039-2-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-2-robimarko@gmail.com>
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
Date: Tue, 22 Dec 2026 19:25:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: power: single-domain qcom,cpr4 uses undocumented
  1-cell specifier
- [Low] dt-bindings: power: non-canonical property ordering in
  qcom,cpr4.yaml
--

commit f97129a85f822cb30bf7bbd406273f6728cd3dee
Author: Robert Marko <robimarko@gmail.com>

dt-bindings: power: document Qualcomm CPRv4

This commit adds a Device Tree binding schema for the Qualcomm IPQ8074
CPRv4 voltage controller and its APSS power domain, including calibration
fuse nvmem cells, APCS array power mux control, and the optional TCSR CPR
mode register.

> diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b=
/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
> new file mode 100644
> index 0000000000000..953dd75fd2650
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
> @@ -0,0 +1,148 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  vdd-supply: true
> +
> +  qcom,apm-ctrl:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: APCS global block containing the APSS array power mux
> +
> +  qcom,cpr-mode:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array

[Severity: Low]
Should clocks come before interrupts here, and should qcom,apm-ctrl and
qcom,cpr-mode move after the standard properties?

DT binding conventions put clocks before interrupts and standard
properties (#power-domain-cells, operating-points-v2, nvmem-cells,
nvmem-cell-names) before vendor-specific ones.  The same ordering
appears in required and in the example node.

[ ... ]

> +  '#power-domain-cells':
> +    const: 1

[Severity: Low]
Should #power-domain-cells be 0 for this single-domain controller, or
document the cell specifier?

The description states the IPQ8074 APSS controller provides one power
domain, and power-domain.yaml expects 0 cells for a single PM domain.
Fixing #power-domain-cells to 1 without defining its meaning or valid
domain IDs locks in an undocumented DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222191825.1086=
039-1-robimarko@gmail.com?part=3D1
