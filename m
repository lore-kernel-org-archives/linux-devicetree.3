Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273193;
	b=oEd8FbVPL+0fJKEDsqJVjhK9S7ihyQhOwg0cbDQyHZJ84qhApqhNXYsDdhyCFcrmwzob
	 fqpcCTJsMtgFaHwPO6ZYDHF/lNWNFBxwJkeYivYCHiycOwD7arFV4lEwyWz3gEtuyyXAF
	 5s+TlpvsflDuCEdVFhAUtvKK5JvzI1ZSJM1SmGYjyP1CUuo172sPTLfkrGrEPs0e5RzBP
	 eDGkc65nrspx8A7l3PoPfGBW6S2I2H58/XrFA6p0N3Q1n9vaDnxfUca7hhKZ1pklePhB8
	 2DkmO3KnL9Mvxv8AZvNCRu4Mi800QBaKwlGINquf4R5o94ynomIUW6k3ZTVG1LaP1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v9odYrnnmh3EDaL+irC+31Q/dnZvxy7YxtQA+vZkB7I=;
	b=vn0Q80R9CkEU105PgnWU+lXRNRKMLKTBSv7LfPfjQOHasK97/7mvYX1iSrbi81dBQOm5
	 BujQLOD8VwrrPpaI+p29YJjZmUR5Tay59GBi+17piqjccJYjOOhg84t7cezPV76i6EUJv
	 s15D+EK2RVo97Uqx0vjEyNVa8eT5XtoblhkxGE0oLzHpILxukzTPR1483X6lCQgXq8Dq4
	 cLChLoFb0RG2bSe26TvIMKWJ4EHvkQmjxkXf/BiLD3RVrddG82UiFHYwtIWlcAsNumJ3n
	 4hdI19Q7/6P9yNAI9fXsC9BhSB6odxEoSobLaKIzd2nr7tl7kYb3PSgdxIVn1vWuKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc5MTkYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721B9606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 04:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mc5MTkYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7C91F00896;
	Thu,  3 Dec 2026 04:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273193;
	bh=v9odYrnnmh3EDaL+irC+31Q/dnZvxy7YxtQA+vZkB7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mc5MTkYlpZUT4qe5/qhRbJTuDPyO2lsq9IYG100bFsyK+ILMfKrbxLBiBN4jo/yBY
	 lk9u853FlVN5QlhudX9Ezad9cstTuUGB1ZdgRNU3mQvHE8UGRvYimGQ7UX/iR3XO2m
	 IZMTsV2pqj9xTzhvd5rKNOQWF8Y8TUyBQNtnDxUyae8vucgrWEE1hPC8rIDchrNIuH
	 hsMvDD962SZdYYgkIp3vudwNnQu20EUUwlNPCK0iVOt7dtpqxuZyMblceWWdLac64o
	 ukMNF6wUPUI/zf9TCCgSNXBMyqj2IrWQBCeYyzairrnd0GcPLhZv4deBLB5XgesUEQ
	 q7yaslGQU32ig==
Message-ID: <sashiko-outbox-247163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: i2c: add Ambarella IDC controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Zhao" <longzhao@ambarella.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-cv75-i2c-v2-1-8ed4bb03c85d@ambarella.com>
References: <20261203-cv75-i2c-v2-0-8ed4bb03c85d@ambarella.com>
 <20261203-cv75-i2c-v2-1-8ed4bb03c85d@ambarella.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 04:46:32 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: i2c: ambarella,cv75-i2c: unregistered ambarella
  vendor prefix
- [Low] dt-bindings: i2c: unexplained IDC acronym in commit subject
--

commit 8f70adc8f4f5689368da986214a3ac38b668dc63
Author: Long Zhao <longzhao@ambarella.com>

dt-bindings: i2c: add Ambarella IDC controller

This commit adds the devicetree binding schema for the Ambarella I2C
master controller on the CV75 SoC.

> dt-bindings: i2c: add Ambarella IDC controller

[Severity: Low]
The subject refers to an "IDC controller", while the commit body and the
binding schema only mention "I2C" without defining IDC.  Should the
subject say "I2C" for consistency, or explain what IDC stands for in the
commit message and binding description?

> diff --git a/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml
> new file mode 100644
> index 0000000000000..d65befcf8ae30
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/ambarella,cv75-i2c.yaml

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - ambarella,cv75-i2c

[Severity: Low]
Is the "ambarella" vendor prefix registered in
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without an "^ambarella,.*" entry there, make dt_binding_check fails
vendor-prefix validation on this schema and scripts/checkpatch.pl warns
about an undocumented DT compatible vendor string.  Adding the vendor
prefix in a preceding patch would keep dt_binding_check passing across
the series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-cv75-i2c-v=
2-0-8ed4bb03c85d@ambarella.com?part=3D1
