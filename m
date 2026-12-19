Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678753;
	b=sevd8uF6sfPhdwsiaO21nUb4PGv6e+8/yqR51+rz27zsRLaynLNHxLQQ5vKQtMCMS/sc
	 U68w5pW18pECfSoNgInhlUmnr8yHM6PdpKFbi/CKy88tw2cXuIs7HykUGcQ1IJEyIH7OX
	 R4Owr1QNyjD4KV9ptwHuvDbI7zRxgar/yiuWtFBXNxnwVu113uMQ+Z7flPOqCZqsnNbba
	 kk9HvRDOTeOYS+WJRVTX/CqeOazW+uMbOtD14RsX9Kb0E4wXcr2nr+h8JXqIZlPVH3m1C
	 +hsskR4RaK6mQB4TgZ6k/Q3P42ad8WH98Gp5LWp1+qCLq1UTnCwBn2Uq1f5sttkS+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vrpRo2gMy7f/biOOW63c8FSMYJaUCZtgWxq4rfgQy2k=;
	b=jnxkGhIORHNoiHktQUF+gUGFbDMzKKHyyv4ZGmp4tLc46iPIk8WVDORM5LZ/znxycu/P
	 VNf5PHzyyohqodPZ3Uy3ikwXRPkbiPtCL7RIjGaHj3F6f4pmClNjXNVk5vtIY7q8qM095
	 EUhAXPyvTnEiRBqdJve3TVXgvCPUdQBcsH+2Rjgvy8OpgFhGVMdHbjFaDn9CWrKpp7iMZ
	 b4sj+hSQqDhkTEiSHBh7lyBBioIFCahEweVce/WS2H2HzrVF++sALdpAezptHSE35UNje
	 zjIQpXrc9MsXV6WDzQ8W3Ap6dKamgNTNp8/WjcPe84UMClQEQKpZ4WdpK65Uaf+JnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="asH8ZPR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95153606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asH8ZPR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41601F000D9;
	Sat, 19 Dec 2026 11:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678753;
	bh=vrpRo2gMy7f/biOOW63c8FSMYJaUCZtgWxq4rfgQy2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=asH8ZPR/q1H53pc2dqkFqJOylKaBW2CAL5BH0KEX/+yzPAsWYjzPKIRIOx7IlLd5g
	 29YMMUtUp8xkgCw7B8EwtlKgsGQmcF7n11HFBcy6OY5trUT+qP80stZGTbHUpjNGJv
	 vUcDNZ0q8b6C9ps6TDbOsXopv7aU6hqs+GUCkW95NemCQ4QlCGS59eVRSTGOQCOwll
	 97NnqTpCm821oqIs/3Md00OmDVRD2VEf73OQgayEsW4qTDvusYocwbTm1okNlQ7z20
	 p56eEpxe5VS7awd5ew16p+ZP8sWtE8N6n+bt63H6sdluvcr8s0LHh8pcKDtzo5uJcw
	 f0RTvnPRbyS5A==
Message-ID: <sashiko-outbox-279377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
 <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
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
Date: Sat, 19 Dec 2026 11:12:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: power: sc2 compatible mismatches header name and
  convention
- [Low] dt-bindings: power: sc2 header uses disallowed GPL-2.0+ SPDX
  license tag
--

commit 03eeab4e3747d3b8952488dfc6ecfcb117a6e63c
Author: Mayank Raut <msingh2127@gmail.com>

dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2

This commit adds the compatible string and power domain index header for
the Amlogic SC2 (S905X4) secure power controller.

> diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pw=
rc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.ya=
ml
> index e608a0c759615..a289dbf680347 100644
> --- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> +++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> @@ -20,6 +20,7 @@ properties:
>      enum:
>        - amlogic,meson-a1-pwrc
>        - amlogic,meson-s4-pwrc
> +      - amlogic,meson-sc2-pwrc
>        - amlogic,a4-pwrc
>        - amlogic,a5-pwrc
>        - amlogic,a9-pwrc

[Severity: Low]
Should this compatible be amlogic,sc2-pwrc instead of
amlogic,meson-sc2-pwrc?

The new header is named amlogic,sc2-pwrc.h without the meson- prefix, and
all recent Amlogic SoCs in this binding (a4, a5, a9, c3, t7, s6, s7, s7d)
drop the legacy prefix to match their header name.  Aligning them now
avoids a permanent DT ABI naming mismatch once merged.

> diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bi=
ndings/power/amlogic,sc2-pwrc.h
> new file mode 100644
> index 0000000000000..b95e0b83f63c9
> --- /dev/null
> +++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */

[Severity: Low]
Can this SPDX tag use GPL-2.0-only instead of GPL-2.0+?

scripts/checkpatch.pl emits an SPDX_LICENSE_TAG warning for headers under
include/dt-bindings/ that do not match (GPL-2.0-only OR ...).  Sibling
Amlogic power headers use (GPL-2.0-only OR MIT), and DT binding guidelines
recommend (GPL-2.0-only OR BSD-2-Clause).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sc2-pmdoma=
in-v1-0-2f7aaddbde47@gmail.com?part=3D1
