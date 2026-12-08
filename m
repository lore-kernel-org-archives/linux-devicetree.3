Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755725;
	b=QmYGDCBhVF8RpnnZh3CI9iHN1QfnAQaqYHRrLKxv0dNPegmGc5Cis0KBhVYv0UvEUt2Y
	 1z/2v3CyYi1yebH4LyBugaIr1VGt9qCPuFocZb3KiM6WHVc97JPFb0ijP+OeWbKpKPTjd
	 T9S8bAUw5yf+Mv2JvNdYIZ4Hb8ZffBWLnJHh9sFY0zblJ3rDSrAgVVX2eAF5TJ8kMi/9O
	 NeiPFcU7uYm+/xIRXPh0x/TbmOBS4Puei+JtkwGTo7EtYKG4iH7KlkJ+HcBtM3h97imRS
	 AbXgMcoqQeFlyhnuHIdS1WKxAI81Fn8kn0YnsJZ5MgnkbQ62jUJpuYGaAKOL8fxXQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ewNts9Z13pS9T6/enpoSi9eSC9POuCSuq2zoe9ozhts=;
	b=jyC+MQYjVGteD7EjblQaHGfGTaoYPcVjG3PUwitY30MhWU4pd1NVmd3w2YYVGG6DRsBe
	 /+Yibgg3O0hWyeyaWPsCWUMSMwJTA1EwzE2O6Sd1ZnMbHycxI4EZkbu1BUe8egdku0ki+
	 hPM8yVIY6aCjkM/gzeMQH5caNx+vyRYnvQmKPQbX/+Vxuu2qCnTQzblIKRCy3KQZcELou
	 +21cAGHoL8MyLo8wTXwglSP1d9GxhibsWAeLDqIfrX0vae1C2TunYh5SM+qNJADdLc319
	 tx0YTNhf4rEJOlZXuJvky+XruK1QegWWxQlRX4PN+h5PmxWUzyNq0bTS5TI2z5llppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkxbNMXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59884606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 18:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkxbNMXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC95B1F0092B;
	Tue,  8 Dec 2026 18:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755725;
	bh=ewNts9Z13pS9T6/enpoSi9eSC9POuCSuq2zoe9ozhts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkxbNMXQOfTEeqIh7Qmslgn2d+bGB4fcyfHFaajuM8ihsoDtF6xd6KpD4Oz9kRe3t
	 zc5zkaXqNRGvStGpSby0Bv1anN7wcEp1ThzY3jUDQ5lUnbszMaz9YUL7+oQwytyCl1
	 IxDXJUW8v3LIAY0Sr0a2X/dis0KRkn+wQkYkRR/XCOIpI2ZLUqmDcKah7En+MdCkY9
	 /NJaiAliOauawJM3iHIQivB846+CCmL30yvqtZJlzFvSxOPB07IoKGuq/HlpOYAgug
	 92ZnTjmrJ+ICvygLskAgpWAi7+a9lV4zZX6fpg07jcsD2cnRVX2AY8ZV3Yiz+id2ST
	 CcwpsgNSBu8zQ==
Message-ID: <sashiko-outbox-257271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 18:48:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: arm: qcom: bare qcom,maili SoC compatible lacks
  board compatible
- [Low] dt-bindings: arm: qcom: qcom,maili entry inserted out of
  alphabetical order
--

commit 71db929e7fd6c5510bacccba67bdc6677fa45b0e
Author: Yijie Yang <yijie.yang@oss.qualcomm.com>

dt-bindings: arm: qcom: Add Maili SoC compatible

This commit adds the qcom,maili SoC compatible string to the Qualcomm ARM
Devicetree root node binding schema.

> diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentat=
ion/devicetree/bindings/arm/qcom.yaml
> index 121ca557ce1ef..33d1796e644bc 100644
> --- a/Documentation/devicetree/bindings/arm/qcom.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom.yaml
> @@ -179,6 +179,9 @@ properties:
>                - qcom,kaanapali-qrd
>            - const: qcom,kaanapali
>=20
> +      - items:
> +          - const: qcom,maili
> +
>        - items:
>            - enum:
>                - qcom,kalambo-crd

[Severity: Medium]
Should this entry pair qcom,maili with at least one board compatible?

qcom.yaml validates the root node ("/"), where every entry pairs a board
compatible before the SoC compatible.  Because dtschema enforces exact leng=
th
on an items list, a single const: qcom,maili allows a boardless root node
while causing dtbs_check to reject any board-plus-SoC compatible list.

[Severity: Low]
Should this entry be placed between qcom,mahua and qcom,mdm9615?

Commit ea2f58d9ebb0 ("dt-bindings: arm: qcom: sort compatibles alphabetical=
ly
by base SoC") sorted the entries in qcom.yaml by base SoC compatible, where=
as
this inserts qcom,maili between qcom,kaanapali and qcom,kalambo.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208184155.3615=
314-1-prasad.kumpatla@oss.qualcomm.com?part=3D1
