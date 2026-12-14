Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261225;
	b=Iepp3rybZeQa3lIVwGe2cMznCch9iSEdZHcSTdROhmv/KxXre468YWhMG8FxI5yyJbxX
	 ZAA5lGhwxrKU7YhsEX/FLFusvBM22XVWibxTDRfkM9B0hYMHdyEAIdRea6+/9YAZ8Ag42
	 dfTEkAMlPuVtJTZrQpWA7ga/U2Zq9tBvsN/ISv9ITg1fP5XM/NP0ftICiuoA2GNfIR8EN
	 nwLgsukFbVxIGoQhBs18cIcaUZnPPNl6OzcWEAy+whXfnLssQTXtcC4aMFHTQobb1aeQI
	 J6xfUIT1sv3mbSVsjCNfx+BD8aqRStCyUz2ZAU3Ri6dec0EIlaMnAPQP4eBdH27zQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nyEgCWICbCOTby9H18aA3LrcPpXv1qj7EWoyQUGCYLw=;
	b=oXv4lE+9aLfFj+sx0ecEZ6U8pf/eq2AmwLypCPFqevSyuDJeFK9ILSesO/PwIRY9vNL3
	 xwIoaU8+1pUSMPTjZg0WSnKBnadXNPBEtDzdDkx36p+jZ9m3sAaf8VvX3JNJ6k1jW9akq
	 cJJ7lIfita1VXz1OEZGj+tEtyF6LXvXmwSp2JZQ6tjzV/IPNhhOKmAa6tqVUiZHznvR/R
	 UOvDuj4gIjWz9zydPD+eY3ryhW3bIG6NtPWjsIfzlA7HXNN78voxXrpVPYt08ifP/hSnF
	 9Q3desAmBFidnprJSESfmwFJVWYrju3eFFpmFNNP8KeIsfu2NcfNwufb2G3wxwgKfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOZBlYWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F033606A684
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOZBlYWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CA91F01564;
	Mon, 14 Dec 2026 15:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261225;
	bh=nyEgCWICbCOTby9H18aA3LrcPpXv1qj7EWoyQUGCYLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WOZBlYWO/bRkzRZ37D50wwZlNmKbzGVEzRcrXSxQIf7ovQrLraS5wK+io/GwA+4W6
	 pQfRoygnzSLIv0vyZq5NCm20VFzSgGm+Kin2rWIyrQDVqL406j7puOdLcweg4uUZs2
	 m0ayico1qcZNGCj/yjGaFeU0TIud78DuOspCCrXVOC/D6rj/eGOgYuVT6dLbUkJsKC
	 I/06hh3eoIFSmHE4pWmiQ+sGZIz+63xnbr2lOMPG6lH5kHu6F9RSNNtFg83a0Ig+KO
	 aU5toQf+Rkj9nqaTO1ECfjjb5xTalLcXA9GcE66fP/KTD2w+vZ3P9GOknZ/sRVXmid
	 PgjXHZVhMI14g==
Message-ID: <sashiko-outbox-268827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/6] dt-bindings: arm: Add Live Firmware Activation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andre Przywara" <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214150734.984329-2-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-2-andre.przywara@arm.com>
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
Date: Mon, 14 Dec 2026 15:13:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: arm,lfa.yaml uses outdated email for Sudeep
  Holla
--

commit ea73ced87c4d3d4f2bd8ec69acecbcd6ee267d80
Author: Andre Przywara <andre.przywara@arm.com>

dt-bindings: arm: Add Live Firmware Activation

This commit adds the Device Tree binding schema for Arm Live Firmware
Activation (LFA), defining the arm,lfa compatible string and a required
edge-triggered notification interrupt.

> diff --git a/Documentation/devicetree/bindings/arm/arm,lfa.yaml b/Documen=
tation/devicetree/bindings/arm/arm,lfa.yaml
> new file mode 100644
> index 0000000000000..de97dc88d0b15
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/arm,lfa.yaml
> @@ -0,0 +1,50 @@

[ ... ]

> +maintainers:
> +  - Andre Przywara <andre.przywara@arm.com>
> +  - Sudeep Holla <sudeep.holla@arm.com>

[Severity: Low]
Should this use Sudeep Holla's current email address
(sudeep.holla@kernel.org) instead of sudeep.holla@arm.com?

Commit 59e82a4237cf ("MAINTAINERS: Change Sudeep Holla's email address")
updated MAINTAINERS and .mailmap to sudeep.holla@kernel.org, and commit
1404bf347918 ("dt-bindings: update Sudeep Holla's email address")
updated the existing schemas under Documentation/devicetree/bindings/ to
match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214150734.9843=
29-1-andre.przywara@arm.com?part=3D1
