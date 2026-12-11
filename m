Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990110;
	b=khAGUCqvnzHPT329YeYJVlKFt+mAbgvx2AI/4OlL7yY5qS05nkfU+g2BEkQPrM8i4KN+
	 2RFJIWYI41RkWPUjTqgc9fFFUUpyj8LusQBCo+qMA0y/QBnWSUzyqzaKY2VSk587LBZpo
	 YFTdj95WbxjzHcEGjo8IGJID83JbxZ/tvvYZlpsJfM/PhelPycojupElYKbxhO6U6HTzJ
	 SXcC9tJCmVyZ+NZ9W8lBjjiUHwiIgV4oL78YqOaalYJaFlc6AFpNwwnrIwCaVz6O3CcCp
	 cLIFk8cvSKJJwwBicoluBZTuJ4hsC4wP6vLeSINL9lqsFCi1CStw14w6+XB3kx/OSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=egmy3spFT2kdxP0sqJEoxBhH1TwYBKjHxRCHIYRWwq4=;
	b=31WuYij8VBl6Z64/c/yW92+eygFhgzcPOiTF2ZsGls3La7dOMIHJp4pe2XlxFl6Cm0hK
	 CMdcAu5wcuTGLmuEbaDpbK+lvH17IEeqUh607QLwgA77uV9d3JEVjbhweYCae08wCp4x4
	 VbhHv+qB5kmHrzMRAEntzt56flyLEHQXbY5hsWz5E+KXyxcbIcMzp6RM9Teyqa+JIann5
	 uxCE3CBfwcMzLAVT0PvA7ms+Hpp1i+CCf2kfC0narvIT+/ElJQXM5k+LXesN8YUGwdrZh
	 dYFcRDpfj8JuF/m0hwAS/y6lH1BGkPE7zQF27PhnZhoH8C1bouN9AkoSJRh0SnleCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTFYAPyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9758606A32D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTFYAPyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395551F00A10;
	Fri, 11 Dec 2026 11:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990110;
	bh=egmy3spFT2kdxP0sqJEoxBhH1TwYBKjHxRCHIYRWwq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DTFYAPyMo0OtXpGtHqPRvY2+kLRgha4Cc9rePSemBij0xr4FU4Pl6i9nL32hn4SMI
	 /waBkeyYNfgNLFeRNw4DcWXLdy5sf74bFH1X0TmcP9p8J0GMTCigJi9ul1Yi9WBrcy
	 fd+X8DAqh73dMLfrf/4LPxJCotnL/Wa2+gWJRgyf3rC8YjUZGRIFzoNVsWJo874uaY
	 eJv5ykpyp3MLj61ZOIG+wH3NUArU7vOA8H2VEnXMWFX5cOl806fVT2Dp7S8aud18TZ
	 5XbUAZaFjjhf7Ohw5biJL4/MMvXok/UcC7cjq5Nb6e7jbPy1raYvY0Cz48vbXQbcKX
	 6NpOj9OXe9pnw==
Message-ID: <sashiko-outbox-263314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: mailbox: add Marvell MHU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211114750.102115-1-paul.cercueil@bootlin.com>
References: <20261211114750.102115-1-paul.cercueil@bootlin.com>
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
Date: Fri, 11 Dec 2026 11:55:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mailbox: place device_type before reg/ranges in
  pcie@0 example
--

commit ed8a1b6b6b233b5d1b160fdee758f71227215575
Author: George Cherian <gcherian@marvell.com>

dt-bindings: mailbox: add Marvell MHU

This commit adds the Device Tree binding schema for the Marvell Message
Handling Unit (MHU) mailbox controller and a corresponding MAINTAINERS
entry.

> diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b=
/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> new file mode 100644
> index 0000000000000..a87f4319c1069
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> @@ -0,0 +1,61 @@

[ ... ]

> +examples:
> +  - |
> +    pcie@0 {
> +        reg =3D <0x0 0x0>;
> +        ranges =3D <0x03000000 0x0 0x0 0x0 0x0 0x100000>;
> +        device_type =3D "pci";
> +        #address-cells =3D <3>;
> +        #size-cells =3D <2>;

[Severity: Low]
Should device_type be placed before reg and ranges in the pcie@0 example?

In canonical DTS property order, device_type comes before reg and ranges
(Documentation/devicetree/bindings/dts-coding-style.rst).  As written,
scripts/dtc/dt-check-style --mode=3Dstrict warns on this example, which new
bindings should pass cleanly per submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211114750.1021=
15-1-paul.cercueil@bootlin.com?part=3D1
