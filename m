Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228544;
	b=VgkxwwG1cnsKVp24yd3+wZmBwZJdk8luq7pryJ9dGcp3tI93IUdH47rZUflEi8FTWa5A
	 LJq/i178xprBqZRc7hf6uTIYU/ALZTCB2i9YP8j+vrzaDIg/rL48b39hcotbUhCagbWP7
	 TdGOmdzuMHOssn2q1ojR5Tb5Rbwa9fIwqpM0hTmfQIja02oTJ40i6j+5D+Gn2sHkd58Sn
	 LFXRR8D+M5OUP6hKyg9lK18nYWZVYj+E+dAE7mHnDp2xdQUospewBwKJMbo8a0NioJDBy
	 45952eDOzwJkUM6zRW9RhnqebfHZ5mO4+gyhrGSd0pPDrUIbR+tHyk+2yvr0v607QXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VIM4eVEhMY60Iqojy/TkaM7kmsv9kxwCLtR8XIr1eTQ=;
	b=nq0uCeA+kgX3ObE6D1vUJlWiwGPsbKtVAvEOwlCY9Au86zlvb0VvqPxM8aCGXzkmVSex
	 UsCY6KZ81Sff8oim0LAJszkWTwTUzDNy7fmh4D36D75OskcgyigrqS2F6+VouiIxp9h8j
	 tIRfjaCFYT/1GMY4T3TEPwgaBGY7NR20KJavZdh46KP2nT88BNkarTUWJgCOszfHGyhK9
	 jJfK183G2an8niE0ZGWJjZVeFUvqknpc8BCsqkl2imd9RgHbguduVLPjgBczdL0atZnc6
	 gir3ivota4qM1G9QTw4q7SrIcZuR2rzzB3hT3aT4TEmpPE4/6COLFIqYpCo80+G67jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/KrZFVF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B141D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/KrZFVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5397B1F000C1;
	Wed,  2 Dec 2026 16:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228544;
	bh=VIM4eVEhMY60Iqojy/TkaM7kmsv9kxwCLtR8XIr1eTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/KrZFVF2GGJRcn6kqhW7lE0yv43g6lY6NkxeeaZvkmxKVMr6V7HFgbGw+F32YFhz
	 9NtSEdhuhN8AJaJ3A4eqkF0AGID4diPgR6gclwx+IW2bIs9uSRj+bOS3cXSoln1WZH
	 NWN9pajJu/MSrqGYbvnY47j71Y199QdytUy/g5FO5dxSbv5bo3mFz97c8Mips7WLer
	 5Lwzz/MMNengdp3iwIozc61OsqXKqMpJh7zDMmro2iwTi3b6Nxi5QgCVbAXnO9u+oT
	 HPqApuWizjyRsSv4p/Rgw4WtQyaYEZnJ6gZ/DDM5cmxoJUWAxZC9yq+WwN+nXOxcdm
	 tSL0ivrK6j2/Q==
Message-ID: <sashiko-outbox-246203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] dt-bindings: arm: novatek: Add NA51089 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Zane" <evan.zean@fastmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <5a6937ccf3c1e10a1dec7e80347545867b66a3b4.1796227386.git.evan.zean@fastmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <5a6937ccf3c1e10a1dec7e80347545867b66a3b4.1796227386.git.evan.zean@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:22:23 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: arm: novatek: root compatible uses contains
  without board items
--

commit 1ff0d5d16f8c995386e6b5b45a93fb9a6570bdc2
Author: Evan Zane <evan.zean@fastmail.com>

dt-bindings: arm: novatek: Add NA51089 SoC

This commit adds the root-node Device Tree binding schema for the Novatek
NA51089 SoC and its MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/arm/novatek.yaml b/Documen=
tation/devicetree/bindings/arm/novatek.yaml
> new file mode 100644
> index 0000000000000..6a50c5d7b10a8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/novatek.yaml
> @@ -0,0 +1,27 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/arm/novatek.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Novatek NA51089 SoC
> +
> +maintainers:
> +  - Evan Zane <evan.zean@fastmail.com>
> +
> +description:
> +  The Novatek NA51089 SoC combines an ARM Cortex-A9 processor with integ=
rated
> +  peripheral controllers.
> +
> +properties:
> +  $nodename:
> +    const: '/'
> +
> +  compatible:
> +    contains:
> +      const: novatek,na51089

[Severity: Medium]
Should properties.compatible define an ordered items list pairing the
board compatible string(s) with novatek,na51089 instead of using contains?

Using contains only checks that novatek,na51089 appears somewhere in the
root node's compatible list without bounding its length or order.  As a
result, dtbs_check does not validate board compatibles and silently
accepts undocumented board strings, reversed board/SoC ordering, or a bare
SoC compatible on the root node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796227386.gi=
t.evan.zean@fastmail.com?part=3D1
