Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008358;
	b=r0PxlJ9EShq1F0Z1l6vnX0n1T4g/9Bi2B9YE7bUFRga01uYCNYjzxjUjTMzL0L9izDXQ
	 8LdTfTo7eB03beiJezNxOuRLDeactv0GLl1YlSm49Vy+64Tq1YNSB4lWP0cOocqKf91/F
	 jYGrQGQDLhSYefaO6cnfIvj/TUF4IJ82uj3dllKRGhkpzCoJfS6XsqerbksLOHBw9iNnd
	 26motzC0IQ99ouV0eUEPOQOB2NJ3NVqLnGryXF8emOwUU6JrE+UA8p2Z8r6IKD6Krx4+P
	 bO+UkopJqZirNjf7cOu+qwxW5VM/XgRcR0itNt9NSgaH4alBvHOjhfA+np9ykuzMyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3fMMOZgG6c0PHfRM95DyquOrpDfELgFcSa6api050Ik=;
	b=sF07nzG0fNTkZL8u6A3JLy6uWauO0gfr0fyHxCqnlbzg0fgX5xeWUjdS5hseJm2LcDtG
	 r27eIpSqsXgIV2kVzHNcCyYW7n8z2asW5H5I/M6RDT1ylvEkCfyekM2rM7DUZsT7ux+7X
	 +TiWmBENr1eQY0pm6Phu3tx5ytwGxW4Ra3GG0g7sBD3gAPmhPFVPrASsOJl0f+sp6SH/W
	 rtT043D+LNH7d6RstRmlofaAFsxYxb7pe4REWxNH9VA85/BHa7Xt1cZpWUMsou3iAYsAF
	 eCZ0mK8nDVXup9K4mdl7oPj5WMwZMv1LXZRzsgY5AqZrTuXqoYofpN37Ks6X4YolyvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aj6sPTgv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1DB606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aj6sPTgv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0022C1F01564;
	Fri, 11 Dec 2026 16:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008358;
	bh=3fMMOZgG6c0PHfRM95DyquOrpDfELgFcSa6api050Ik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aj6sPTgvOVd1mshEbjafFU88IW1chZOdZdG/++TTqeaDHjoucR9iX2XBGv6Ei7GAf
	 FENWZ8FYujMyxiiTLOJN+ccpeKEevE6d+vd+HyZMHsCkwLGgs+NXf/jqlLgh7lHsOA
	 tbeOnNE67fy/vmNIC5RlBFJQI649xqjjzIHe2toRYM2u90v6ClbG60oOdATkMb/HD7
	 szlPGApVr83JNlWyxmU0XAIKcTbTUVBDPJGlSuqPfR5Qn88FgNYqzg5N+LkFMVTKJ4
	 F1z9w0jw5pV/v9lPk2+Cbl0OmOkis235KaSmgB22YlDJF98CByn2mySP5B0HMFJd0T
	 ssuOCzrySCnJA==
Message-ID: <sashiko-outbox-264034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: interrupt-controller: introduce
 toshiba,tc9564-msigen.yaml
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Elder" <elder@riscstar.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211165256.3050979-2-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
 <20261211165256.3050979-2-elder@riscstar.com>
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
Date: Fri, 11 Dec 2026 16:59:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: malformed maintainer email in
  toshiba,tc9564-msigen.yaml
--

commit 7dc676b83008b708c0cd976ea9428eb94a45bdf5
Author: Alex Elder <elder@kernel.org>

dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml

This commit adds the devicetree binding schema and MAINTAINERS entry for the
Toshiba TC9564 MSIGEN interrupt controller.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshi=
ba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-control=
ler/toshiba,tc9564-msigen.yaml
> new file mode 100644
> index 0000000000000..fa427a5b46709
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc95=
64-msigen.yaml
> @@ -0,0 +1,71 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-m=
sigen.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 MSIGEN Interrupt Controller
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Daniel Thompson < <danielt@kernel.org>

[Severity: Low]
There is a stray "< " before Daniel Thompson's email address here, which
can break email parsers and binding metadata tooling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211165256.3050=
979-1-elder@riscstar.com?part=3D1
