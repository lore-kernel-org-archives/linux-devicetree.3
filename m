Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120297;
	b=0aiJkorfMwEr0xQRI7et5ztKpPsPW+843UvgU4VthCWXPCWqigVm3GT5QX3o7qs6KOch
	 0ldaMsZ4Dk7VN/vm+HtOpYrloy3laPZFzPFDFqQGVdIbiwyHdSSGYZ42FKwei7EpCuyqU
	 XTcYMwSFmPRBUDmHtcr+QJauqrBvhh9njymtLYy25h4rqHeH5gb2NqvlIBgbBCmSZ/Qkh
	 YZVY6CxaAOGnh64WWtcLvEdPy3JH82S16ypokH0lWVYQc2hTF+ge4nJYg1OshXIpQjjgf
	 Y2AfzeKVJwGWSQzwzMXT9CmUwq7KQ5T2i14naWzOBgaUuAZtA1mfNOY10bsA5Rzccyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DJH/x7EAsMZH0BKhEv6ikeBVQTCCtBIztrpfnAAVUqk=;
	b=WbjkHN7FTK74W+TYCpSI/UCgKman6W+AbLmMwra2a3FKyl5b5WW0ql8IJD0JiohroFrr
	 KiJyuSHB96eRNvWVTGup3gw/HzNRoYp2ygGGMcoJ2TOPHRnkJ06kTIYPWd03+prw/0BTZ
	 ZABI6+KI3WMYBvTHSqprXIt5QFZlDRRHNoeHSj/lEEXap4Hme1957ciNMgnqGRQ6TDMVJ
	 42vCwHdt1jVmuvnsDGYkf0Xki5QZmwFB5MqG0vQVcjFk4iS52uZ7YWE1qVEgCnsBYplxQ
	 JnkeGzSFKCg4xHQZLy66RUYbCY1otRxO9l2mfpQ60Cs+aj93Rm5qgq71mQtcKGzj/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYjKuFCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08930606A31A;
	Thu, 24 Dec 2026 13:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYjKuFCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67BEF1F000D9;
	Thu, 24 Dec 2026 13:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120296;
	bh=DJH/x7EAsMZH0BKhEv6ikeBVQTCCtBIztrpfnAAVUqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MYjKuFCcHibvNqb+kdc4EKnTPbWg/jJ+yvMQA/DeuEx5Qq0F9wGUlMxfTzh6ulb3A
	 73lgQxsDU5vnDL1SzTR9zpmsWmpOMZfYqOpxRd1SBwh2yhXKG3lfTT3YO3aFRIRsgS
	 o43CSDvBDtyD4gIaoStaBhRZYE4SLNhZzv/HUHrUElMNNeHeRBknmQgfUVxI4o2Y8m
	 OezyecoJzVBgmNLfR9qN/7dBhny7j8z9Xv/VNNvHhSoeUWz8A/WcXPz1F8RGxwfSbN
	 a8opVOhnVr1m5QmDNh4gy7q7GErkgvca/t98OjfXcZpXq1W23QRnkb/m/7jzkmc9UB
	 TYeVrSU75+gjQ==
Message-ID: <sashiko-outbox-287398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Dell Inspiron 14
 Plus 5441
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adam Szyma" <adamszyma@wp.pl>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224134354.37472-2-adamszyma@wp.pl>
References: <20261224134354.37472-1-adamszyma@wp.pl>
 <20261224134354.37472-2-adamszyma@wp.pl>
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
Date: Thu, 24 Dec 2026 13:51:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: qcom: misnamed dell,inspiron-14-plus-5441
  board compatible
--

commit 518dd21b2acc0b8f76ebc1b9ba6689c37b31e71d
Author: Adam Szyma <adamszyma@wp.pl>

dt-bindings: arm: qcom: Add Dell Inspiron 14 Plus 5441

This commit adds the Devicetree root compatible binding for the Dell
Inspiron 14 Plus 5441 laptop based on the X1P64100 SoC.

> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentat=
ion/devicetree/bindings/arm/qcom.yaml
> index d659fb0000365..6841bb2fa7fb6 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -1299,6 +1299,12 @@ properties:
>            - const: qcom,x1e78100
>            - const: qcom,x1e80100
> =20
> +      - items:
> +          - enum:
> +              - dell,inspiron-14-plus-5441
> +          - const: qcom,x1p64100
> +          - const: qcom,x1e80100

[Severity: Low]
Should this compatible be dell,inspiron-14-5441 instead of
dell,inspiron-14-plus-5441?

In Dell's Snapdragon lineup, the Plus model is the 7000-series Inspiron 14
Plus 7441 (documented as dell,inspiron-14-plus-7441), while the 5441 is the
non-Plus Inspiron 14 5441.  Root board compatibles are long-term ABI, so
both the compatible and commit message should match the actual model name.

Because the Inspiron 14 5441 ships in both 10-core Hamoa (X1P64100) and
8-core Purwa (X1P42100, without the qcom,x1e80100 fallback) SKUs, is the
target hardware confirmed to be an X1P64100 SKU?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224134354.3747=
2-1-adamszyma@wp.pl?part=3D1
