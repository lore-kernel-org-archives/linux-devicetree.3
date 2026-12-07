Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634479;
	b=sXn9AgPI+GKTF+wZDW35NK5ksB0KQG56Lzp7rSASY3yliyOIxCv70Xwbr5VJvLeI+sTp
	 FxKxyLDn/MII96XhZlG09eU1aB4QxJVwzcoaOhUsYHEt7USrUH0in2C6kydo5RwxsFgIV
	 n9Q21TueblhfBwoM2MYA/Qevoe3543G5XkkIZfZf7+8r2q318cJC3BFf8aVtD9b2BxRCQ
	 Tvlp9w958JLj3PHN2j6897AWmrr3rHfz5QsUxTymtWf6AKZ5Yn5s14AqUGiF3bhn5aL04
	 5fVrmPAILPFiAIykeR/slonn/7zNAhXeozpx7+JWhWLxfQw4RFH4rrI8YID4+k7Q/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1h3MA2VFT3JdUIYoH7TWrV+Gr1Hl0BLQCnFffE9E4bk=;
	b=mzD5jPBZXu6BuzdBDdi8s6hmtlLS+4m01qcKPAaQbKQrXNm8k/w4te/qH9OakYSlOI5U
	 EhM9n6ER+BqWdN+k3/JgKND9kO5Qk0zejXyHb4CzdlwdDqPNz8xl2EylCl4hdUbXQQpZR
	 bB9lCUjWQLoSrAe/NlRJAHxK/4R7crUgZIBPOR9vHe2lscFNzptm3S4/fgP+QKGxKdKeS
	 UeMdpbF1ANtuZKsg4+SjPUgbQEAiudmeOx4yxWotWEbPVHjyeMfGbio7A92HIU1TZt/XV
	 FixpBHsmpHULYlW8q0EfdRWIQdd1VwZ9TQ0H0DSGNC9gWbzFRFWJ+T5xPWQs0GrNAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBZDLfxx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925AA606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBZDLfxx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FFC1F00A07;
	Mon,  7 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634479;
	bh=1h3MA2VFT3JdUIYoH7TWrV+Gr1Hl0BLQCnFffE9E4bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VBZDLfxxsVyLN5iAz9EksLCUo1ytVg2GASBawGyYVLekQpKj81tYqKQnuk/uNEf0U
	 Klcp9I16Y5canCBG6t3Q1HZ3G2HrkBnpPexvFsJNX5uQ7sg+qRD01R1roHABb1P1ce
	 j4BeAIwggsddoK5kNmZIbUzqphxnyaAqQFrpxGauG/kMVUfInkbg+xI25yrMySZCFj
	 mPg+/fBD3QXXNSbn7LsVuVoNK38xeFi8xNbfKFXOXDqFh7JFJxd4qn9HSDPTqMTYI3
	 kSGpqZ9Sqo1IvKfU5MBLDbuRJayM2K6wQhcRCmesMC8KPqTYTeQR8HGM+iklln6JIQ
	 lqgnNZUJcXa1Q==
Message-ID: <sashiko-outbox-253655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2
 board compatible string
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Gaylard" <ag@ffroot.co.za>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085848.397481-3-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
 <20261207085848.397481-3-ag@ffroot.co.za>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:07:57 +0000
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
- [Low] dt-bindings: unexplained maintainer addition in
  sunplus,sp7021.yaml
--

commit d1515c491a254258b56a81cc61c93e520b06f96b
Author: Andrew Gaylard <ag@ffroot.co.za>

dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string

This commit adds the tibbo,ltpp3g2 compatible string and a new entry to the
maintainers list in the Sunplus SP7021 boards devicetree binding.

> diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/=
Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
> index def7d0cfeb31f..8ec006576f74a 100644
> --- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
> @@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
> =20
>  maintainers:
>    - qinjian <qinjian@cqplus1.com>
> +  - Andrew Gaylard <ag@ffroot.co.za>

[Severity: Low]
Should this commit add a new entry to the maintainers list?  The commit
message only describes adding the tibbo,ltpp3g2 board compatible string.

scripts/get_maintainer.pl parses the maintainers list in devicetree binding
schemas, so this changes patch routing for sunplus,sp7021.yaml while the
SP7021 entry in MAINTAINERS still lists only Qin Jian.  If this was intende=
d,
the commit message should explain why a co-maintainer is being added;
otherwise this line can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085848.3974=
81-1-ag@ffroot.co.za?part=3D2
