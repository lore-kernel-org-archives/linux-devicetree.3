Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925995;
	b=l8CjTOOLKzkW+lsQd121uC3W6Si4w5V18YymseRrM6M0eN8vAY4Y8++QvWNIr2pCDo+K
	 6vXcs0it00ptRtph48TwH/aAl0MBdWyoyp0/3N4QWD+vzp6QbC95wyYICZDJn49mMfFkZ
	 XS0TK0iB69XPaZx+AOJSS9ST2ZX2zDyN5jV2Q9menp/LUqugUJWxmQ4fAhm0Mkf0vCPK5
	 iZVld5D3Nzw7BEa7jvCHJ4k7e7Botp4aePHBEt3xnApg/dHg1JUkzkRsERdAnqfDeT0p6
	 Y6tpOQwKVhDOGyI9ly9ounhRP8CxdGOsYDDtXOGSfhpTdZGo/caccYe/PtALJlPX+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AfBlLtMlfwGpvAV6oiSEXL5MR8x8AgXdajmecmOML8s=;
	b=B7DzWKKhwdNP7pQTFlu21RhtCbhYtO3W2+HsdhZa8xkcstwGZIwlPKsiKfPnd2IDISgd
	 pEK1qt1wTKfqsrpalYY4/KTehxnAVTt991PgA1+YVsZbeUb6eeGftHhxUp3fn2bdmHOQY
	 2kfZtegoytRYCOSSoLGptHG+lBBJydqI3Wiw1rS+J2YZCBcC6wVupi2SWwBJsPawIkVJa
	 QgGJRtSTGNQAJMa6d+6Esei3vDEJBcaOq48JFH1/u7cN5Nwc1Entsy7P5GKfPin4DNtf+
	 Wkq0TqifW1QpVHUOU0x1ESVBzkrVLtvknDceXA514YmLEV7AvmEMbjLksEgXpp720aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7WwP9ps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE1D606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7WwP9ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5BD1F000D9;
	Tue, 22 Dec 2026 07:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925994;
	bh=AfBlLtMlfwGpvAV6oiSEXL5MR8x8AgXdajmecmOML8s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K7WwP9psmMAdCKPWW6Qv4Acp+xDDoNK3sGcaqLP/M45G0xwJ7moH6zqUzQynxu5cf
	 4iRUq2Z2L4zEsCeNvdz7QFvdNOfiUbHN7i5VMxtojljKrC3AQcQxlZ9bXltgEpxIF7
	 8dUjMtV3ybNW0Iilv2PCPkN9k+h630eWh3kOM2XZPP+fJ9HUruiTfmgQJiTq/rkDbR
	 pNHviNfAb2U1r6ow/f0TysBHDsnageaB8SQ8oAJAw3XBuopwEYzO7NCEudt8nJqf3P
	 DsEDHtHSQngUcutYpioJr/eyAiCVVKisNBDb0dL79FNqFrsAzpmqONpmB2earj6Fm3
	 UbxXVuoXqTFGA==
Message-ID: <sashiko-outbox-283937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 09/13] dt-bindings: mfd: syscon: Add MT8196 JPEG
 SMMU compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222074704.2813744-10-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-10-kyrie.wu@mediatek.com>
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
Date: Tue, 22 Dec 2026 07:53:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mfd: syscon: unrelated and undisclosed MAINTAINERS
  change
--

commit 9dc403ed8f7b22885e88606731aa115707d3a3a4
Author: Kyrie Wu <kyrie.wu@mediatek.com>

dt-bindings: mfd: syscon: Add MT8196 JPEG SMMU compatible

This commit adds the mediatek,mt8196-jpeg-smmu compatible to the common
syscon binding and adds a media JPEG binding pattern to MAINTAINERS.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 108f16c465a42..a4760d57e67a3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17099,6 +17099,7 @@ F:	include/dt-bindings/memory/mt*-port.h
>  MEDIATEK JPEG DRIVER
>  M:	Bin Liu <bin.liu@mediatek.com>
>  S:	Supported
> +F:	Documentation/devicetree/bindings/media/mediatek,mt8195-jpeg*.yaml
>  F:	Documentation/devicetree/bindings/media/mediatek-jpeg-*.yaml
>  F:	drivers/media/platform/mediatek/jpeg/

[Severity: Low]
Does this MAINTAINERS addition belong in a separate patch?

The commit message only describes adding mediatek,mt8196-jpeg-smmu to
mfd/syscon.yaml, and the mediatek,mt8195-jpeg*.yaml bindings already
exist and are not touched here.

Mixing an undisclosed media MAINTAINERS change into an MFD syscon
binding patch obscures git history and risks cross-tree merge
conflicts.  Moving this to its own patch or to the patch that updates
those media bindings would keep the commits cleanly scoped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074704.2813=
744-1-kyrie.wu@mediatek.com?part=3D9
