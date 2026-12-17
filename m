Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537239;
	b=KHmH15qoiRG+Q8ttMiowsUmstTWSpASKeuuqwMDctGC1qCiFXJ6/KuoYT1KzQtRHjwHt
	 qXO/VS1EikMLWgIxT0gG3gHNtey9iHzRz1M7gjQyW0ATiHSp6OYjJHIVEsl7+CA6YmYv6
	 aMrvTaXTwXpox0YZOfAmETNtQMal0Sc2kcz1O/Zuk0tSc1P3CKw/OusXkhEqcdSMcxi1V
	 ORVTmlenfOnbkQ2ddXzbOUkpvprmUWInR7h27tyVZaud1UIAW20UWClyInGmswdw12/C6
	 TKAb8/+lLG0NcTWi2He6O0uS00iTOymiT7XbcWRrCdnv6eMhtlhiuu5X64IxusyP09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DL9AKoJDqpW3vjg0KjJpG4fabcqSs/oSYaawYVsT/xM=;
	b=uK4K7s6LG6inxF5v2vODjYzmuMM/5SS2HxMtJtd4O3OqOlOXMsAaP/+QkOPkVDNk8yRP
	 j68Alm3Eo6hHdoZwna3OWnKWlfLqgs3auUwRYbFRDAc1hLzyjnzjKceJgpDcZ8S5aPgRW
	 b/aFffYVMgSB/QEKdEYd8spkUFGNdmk2Bt0vMSvtCz9DI972FntO8hHPB5SNtaI7McY1p
	 YApdrhp/nvOzvXjKac+Nzr5nDyGoswK6aMbV6giCJv4luNIvlimDKJQx4+11DYNBGD71H
	 aQu6amA5/IgECBzLYnB27xCI8z7LcxYc58mvy0vCbAxrTi1H1uDC7lyz1UnOYsT6xZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CafrsAbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AD9606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CafrsAbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77871F000D9;
	Thu, 17 Dec 2026 19:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537238;
	bh=DL9AKoJDqpW3vjg0KjJpG4fabcqSs/oSYaawYVsT/xM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CafrsAbxlEOAxVhry9CXUAqd9BPsVz7zvv6V9u2uqxq/uJIO6P7BS140T4ap3248E
	 eEjQfveMCNeMpkM+Tu5xZKPG2M3Cb/Ap0zV5ORcwcvZT03u9N4E73IfZd9Vgc+MxeZ
	 LPA3T291+xNhgt95AaYUS3MlQE6sk+DrH7fVbWadW7408OzZTwWVFAo7ODc54fykXo
	 yksDtHqDthA43/efCEut1l9Ac5vjTYus3q29NzhdhXkeNJd2xLrfNT+pywY0W7KYCg
	 mFXJbLUpI07raXx3P+n6ezZD5IxNR3rKNNo/KeZZ4wtLlzAu9Lp4JsyyzKwilUzXv1
	 KoNfTB7h4avWQ==
Message-ID: <sashiko-outbox-276087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:53:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: remoteproc: allOf SLPI rule lacks contains for
  SC8180X fallback
--

commit 5a3c42bda24f5f22af0a2fb35fea1c443d9a1e96
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X S=
LPI

This commit moves qcom,sc8180x-slpi-pas from a standalone compatible
string to a two-element list with qcom,sm8150-slpi-pas as its fallback.

> diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas=
.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
> index 5a7c5f8c92d17..e97059f525852 100644
> --- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
> +++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
> @@ -24,10 +24,13 @@ properties:
>            - enum:
>                - qcom,qcs615-cdsp-pas
>            - const: qcom,sm8150-cdsp-pas
> +      - items:
> +          - enum:
> +              - qcom,sc8180x-slpi-pas
> +          - const: qcom,sm8150-slpi-pas
>        - enum:
>            - qcom,sc8180x-adsp-pas
>            - qcom,sc8180x-cdsp-pas
> -          - qcom,sc8180x-slpi-pas
>            - qcom,sm8150-adsp-pas
>            - qcom,sm8150-cdsp-pas
>            - qcom,sm8150-mpss-pas

[Severity: Medium]
Does this break the allOf power-domains conditional for SC8180X SLPI?

The allOf rule enforcing lcx and lmx power-domains and power-domain-names
matches compatible with a bare enum without contains.  With a two-element
compatible list, that condition evaluates to false, so dtbs_check skips
lcx/lmx validation and falls back to the 1..3 bounds in qcom,pas-common.yam=
l.

The qcom,sc8180x-slpi-pas entry in that enum also becomes unreachable.
Wrapping that enum in contains (like the earlier allOf rules in this file)
restores validation and lets the redundant qcom,sc8180x-slpi-pas entries
be dropped since the qcom,sm8150-slpi-pas fallback already matches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sdm845-slp=
i-v2-0-f1c3ef227739@oss.qualcomm.com?part=3D3
