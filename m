Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294409;
	b=wdtkd5pykzdhbDeWnsKDpE22f2WDKcGAeuvqUs7pNNhIrdquGBvqArWQOSjGcS9U+Gjf
	 +YtpTc5ZVUN0PpbodItoy2agcQjmltdAWiIf22dtZ/PvhwFi0BJhtMATr1Qfto1SvXzTe
	 cq2oeaZLD1LS0p0OEsIZJOwZE6hCSl/ds9DGahF76O46jXdi5IFbaiQ+LBfT68ARRzit/
	 Y184nDdr/EB3IBPojmjKhHeD0KyWKeFZ2HZMekEKR7mM8Uou2n5jJuAaYCZzeC+i7v29E
	 F2IhiAoZkFP76Aiy8FGzoeRrhtgU/73bC9Frbxcyr2EJaSVjfAffw9mnfpnKfROxLXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X86XZYD8Ewaqr8FbVjVvtN6qRrhT4rlriYOfT//24cg=;
	b=yfOcBxaJex10LexFIDA3wRSMpnuoaVx8BvqRgxteSFI3WLomRakLgs8p3jkv6O31SlmO
	 n+0NuNsQy6r6o+h+7jx4ww60DzB/si4n3KaRYmRLpwLwZ/C7pfy+cu6qu9/MTWKwzoAHl
	 SX9IJgKlN4znCJciLusQkSjdt8n/Ei6b9GjJ+974RYitqP0BHUj81cHoQfW8OUL4WtB3C
	 XsA3/pIIc9dz3yusNYQC53I+Jp5A91zTbLhDekIl5/MuV7hKII7b4czdVbU6l/VlUQu8N
	 jJ2uyewKeAxb6X+0ZJfEtytgqMXheW6p09hgpBFm5mzrpYYBiKSxmEXmS22WlPiRV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx08cahG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDA2606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx08cahG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A83C1F01565;
	Tue, 15 Dec 2026 00:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294409;
	bh=X86XZYD8Ewaqr8FbVjVvtN6qRrhT4rlriYOfT//24cg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nx08cahG6rEi0wbgPa9ekqTG8B5lxIP88L5xqVqjHNiyJ4NNuiBIrCILuOZLgwOFf
	 ml/R9StgOx4KYPgmgeW9f20XUN56OBEEuWcNIqN2VSsHIyoieEtZX6AnuawaI15P1g
	 J3JBXyF1N3Vl0qRuh0j5lR5faxde5LEEXe95Km7fnaDoXJUUxStkTBZWz9eUaC1dfa
	 I+mzNB9w795mbK1oYgG7ObRWZ+NDMiv57WSO9Ojvw8DCEbiEakhEG7xyFywQ/kqz8F
	 YWG6iHgfaYmOhCbr/ffYjV7Ookb27Xb2US3tyJp6ywzD1E8+PgCmL2n2aHc1+ICotj
	 o8rAsYLpYHQcQ==
Message-ID: <sashiko-outbox-269709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: accel: add the Bosch BMA530
 and BMA580
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haipeng Lin" <jimmie.lin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
 <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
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
Date: Tue, 15 Dec 2026 00:26:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: bosch,bma530 omits spi-peripheral-props.yaml
  reference
--

commit 84d87856def029ce025b8471bd06b3060560c26a
Author: Haipeng Lin <jimmie.lin@gmail.com>

dt-bindings: iio: accel: add the Bosch BMA530 and BMA580

This commit adds the Device Tree binding schema and MAINTAINERS entry
for the Bosch BMA530 and BMA580 triaxial accelerometers.

> diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yam=
l b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> new file mode 100644
> index 0000000000000..df92d6a8be4b6
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/accel/bosch,bma530.yaml
> @@ -0,0 +1,66 @@

[ ... ]

> +description: |
> +  BMA5 family of 16-bit triaxial accelerometers with I2C, I3C, and SPI
> +  interfaces.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Should this binding reference /schemas/spi/spi-peripheral-props.yaml#
via allOf and use unevaluatedProperties: false?

The description lists SPI support, so additionalProperties: false
rejects standard SPI properties like spi-max-frequency and fails
dtbs_check for SPI nodes.  Sibling bindings such as bosch,bmi270.yaml
and invensense,icm42600.yaml reference spi-peripheral-props.yaml#.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-bma530-=
v2-0-b309a8948973@gmail.com?part=3D1
