Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721196;
	b=Oe6ZiEAI0FyDUB9gZEXyl8NM+LINOYIF837HhahXqv7PJcwtx+vXXcXNJHOiUKaYwSlS
	 aJD+AgUP+VcTbK//+XGLJgBsljQowN6BEvEGqgLA8rvwWFsxlQRQaY5iyKYWqwdzcrVGZ
	 9lykUPhPqBqfh+b4Mj7nRsRKaq8E+JKGmueYHNRAnbVFRuAlRPTMDbY+cvRbyk/YXGQZa
	 UX9kUGJKAkgbOhljTbI5M3paG5PJC6gpD5XxkxjZUmYvDBYjD3O6xGIOcklqjbgZh6/7X
	 C1nv48IxrwxZFtzVDkttJOFQyZyUx3p+1Jjj5hnv1AWjLu9MYWl9cdwBvL5l7LQPLdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J2ievig+zqW+L6Y+vlyK6mczpmXXvTgSi5hM3cAX3ss=;
	b=4zO2kKO7L09j2xP6vNbk/Ia2J+MxvYIV2shS5YcnY6GC0fNBhshuAru5xMqV3gdnaHG1
	 nCg1RgQBvm9hnsAWlNAARsx5TwRU5VyOe8RG9fqb8MqfxZRi0buOQJGJ9p0NjViyJZxIk
	 U50CHkH5HEratId0gpNKh+PcNgfa8p/9ycgktNc0fK7fj/0mmM0Ab916GnRC7f6wxIeJD
	 bSmubB61kWwUDVCbH6YIqb0uCVX5zAmFbAY5AEsvAQ11SyLTBfAWnJ3QqY59z7Nkyuxzb
	 GZ65MVfpZI3KHHSaZ+Z49flx3iQ6KRLMDTqr3TSPDO3fkL29233OUkxzhrjM8h6vbvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4GyRfA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07375606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4GyRfA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6B01F000DC;
	Sat, 19 Dec 2026 22:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721195;
	bh=J2ievig+zqW+L6Y+vlyK6mczpmXXvTgSi5hM3cAX3ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B4GyRfA4sTOxkbn8MRw6jwPbI7G5AxFZAFbnUMN0zl/aa1PVOKtzn831Irg857VtF
	 u2SPQMVJTpLWBXif10ts6tfWPZ9N2p3/wrw0kxE5TTki4Iboqy/X4pTc2bjAFdwnPY
	 KI0WYFmG1VsXBdXvr8DPKxAlQW5VAdcWCr8SPT452H9yDTmSTYB/13ngKY3ElD17fx
	 BrmkfAETcPtZnlGFNdE0YSR8cQ03lPbA/sKPUk/u89ztZlSNLXxEKbbbzk2xDwwKlH
	 tuNjlJJQs/Za79lPmCSOs0f57Eyu+bdGT0VAIHhNYVL0F6uoHjbAJ+NMqjA4idjdPZ
	 QHEhCyFGrX8OA==
Message-ID: <sashiko-outbox-279899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218225925.63198-4-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
 <20261218225925.63198-4-arouhi@sitime.com>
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
Date: Sat, 19 Dec 2026 22:59:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: dpll: 32-bit supported-frequencies-hz forks
  shared dpll-pin ABI
- [Low] dt-bindings: dpll: missing minimum: 1 on input-pins
  supported-frequencies-hz
--

commit 68f61592d58fc6eb3e754ab4c5d7b84cf9948de4
Author: Ali Rouhi <arouhi@sitime.com>

dt-bindings: dpll: add SiTime SiT95316 clock generator

This commit adds the Device Tree binding schema and MAINTAINERS entry for
the SiTime SiT95316 and SiT95317 DPLL clock generators.

> diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml =
b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
> new file mode 100644
> index 0000000000000..658d7e1b38d51
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml

[ ... ]

> +  input-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          reg:
> +            maximum: 7
> +
> +          supported-frequencies-hz:
> +            maxItems: 1
> +            description:
> +              The rate wired to the input, in Hz, as a single entry.  An
> +              input runs at the rate the board feeds it and has no
> +              frequency to select, so that entry is what the pin reports
> +              as its frequency.  The rate is one 32-bit cell, as is each
> +              rate an output pin lists.

[Severity: Low]
Should supported-frequencies-hz under input-pins also require minimum: 1
like output-pins does below?  Without it, supported-frequencies-hz =3D <0>
passes dt_binding_check even though 0 Hz is invalid and
sit9531x_pin_props_get() rejects it with -EINVAL.

> +  output-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          supported-frequencies-hz:
> +            items:
> +              minimum: 1
> +            description:
> +              The rates the output may be set to, in Hz, one 32-bit cell
> +              each.  No rate is 0 Hz, so a list in 64-bit cells, which
> +              puts a zero cell ahead of each rate, does not validate.

[Severity: Medium]
As reported by Jakub Kicinski on v15 [1], does locking
supported-frequencies-hz to 32-bit cells on both input and output pins fork
the ABI of the shared dpll-pin.yaml property?

The existing in-tree DPLL binding, microchip,zl30731.yaml, encodes
supported-frequencies-hz as 64-bit cells (/bits/ 64), and
zl3073x_pin_props_get() parses it with fwnode_property_read_u64_array(),
matching the u64 fields in struct dpll_pin_frequency.

Merging this schema with 32-bit cells while rejecting 64-bit cells freezes
two mutually incompatible DT encodings for the same generic property,
preventing any shared DPLL-core fwnode helper from parsing it uniformly
without breaking existing DTBs.

[1] https://lore.kernel.org/r/20261117021806.2220034-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218225925.6319=
8-1-arouhi@sitime.com?part=3D3
