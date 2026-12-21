Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871422;
	b=boCbVb/rwzErHsyUU5A/QNKlZO9nOpCxJN5rQZCwCC7dI/LlYVQzXIF0Ltjy/oG/Lovz
	 zq8VvLkCsIv8Z4VxyRU3o+iE4DGlzdahQCJngAjuFsBOP/2YwTkEGrcpXyp+KGZPl2cTz
	 NXon8TkxIKr0kyi7BdTBhxfZoy5pavXgSvfKlHmF7n0wGPPgbvExpd+k28ooEs+i093kd
	 xHyQr6L0O1hYPC/HW9+F5YWCHHke+7kLtqgTcKfgmJB2EiLLEw0gZU9M9R03H5UwFX3gR
	 rFo5J/qAvZ6L9+4K9bnFL7GK4Yoh+Gu6WyDxrpHjNzWXKV+sn8vyLufr1lxQP535hTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ENJGDQXnL2pJxAOAy4hxWb4HeCN//JN3zkbPSNOGqP8=;
	b=vjKwOdRiWpJ9yn9afuZxZFZdFbo8bBfo6aTmXdBX/4ZZbEfX9OuMehothJG4+/FMSLrc
	 Z8rLGl5mxc3baXMeBfCzK6bnrTqN25pmcycmofegE5n2wgK9J0yx2DAwg0guB02hEenDz
	 lHl46SJ2bStijiLYqwArJElALA9kbDjo/nentKCs7YrADf9onZiNe+ObXYnm3FwYqn4Es
	 CiKuBpjsu6SdAv3WrVYm9whp7HESS3nHmXo+f6WCrIx+OW/Z0ZSUMtXCHsHjzkzaKZT9P
	 W89iDEztFCh7XPJ0js9vjpDEE6cAOotc24ZFrn31wtotggI79DfTLDCkyMJAW9iUR8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvE60HKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF94D606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvE60HKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBBB1F000DE;
	Mon, 21 Dec 2026 16:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871421;
	bh=ENJGDQXnL2pJxAOAy4hxWb4HeCN//JN3zkbPSNOGqP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FvE60HKedbs1MHRPz4Y4Uf1KEBIRKD8ctECU/3nHjQ7cuklvyNCcZLAi7UqJZbIKN
	 NAbBXvhWjMIo44BTSatVvBhh9P+oRa9fyVI55QN/+zdH0JMZk2i6FyU6E+Uc5Yl4Iw
	 4XChDqA8JGgFGfl+8KfaILDuvTzEgpuc7S+v94r8vEG0V8aEJlsrDiNyCgeUTMiNqe
	 LA9lxjQaiTWeUIc9c8n1F7o1mwvN0dgJ10KCCzror9/x9eouLRRiaguH5CpavUTWbP
	 mIcVp57cKlam0v+JpDghuY+2Fg7arANlVgcf/pc/grDlnRCmKZoOKAFEcM8jZ4i3TA
	 QEaqmXkZMbohg==
Message-ID: <sashiko-outbox-281942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: thermal: marvell,dove-thermal: Convert to
 DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorena Tanase" <tanaselorena3@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221163857.15774-1-tanaselorena3@gmail.com>
References: <20261221163857.15774-1-tanaselorena3@gmail.com>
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
Date: Mon, 21 Dec 2026 16:43:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: thermal: 2-space indent in
  marvell,dove-thermal.yaml example
--

commit 909ffeddabf98e7a83dedec353483a7f3d02834d
Author: Lorena Tanase <tanaselorena3@gmail.com>

dt-bindings: thermal: marvell,dove-thermal: Convert to DT schema

This commit converts the Marvell Dove thermal sensor binding from
free-form text to a DT schema YAML file.

> diff --git a/Documentation/devicetree/bindings/thermal/marvell,dove-therm=
al.yaml b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.ya=
ml
> new file mode 100644
> index 0000000000000..cefb698bcfa53
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
> @@ -0,0 +1,34 @@

[ ... ]

> +examples:
> +  - |
> +    thermal@d001c {
> +      compatible =3D "marvell,dove-thermal";
> +      reg =3D <0xd001c 0x0c>, <0xd005c 0x08>;
> +    };

[Severity: Low]
Should the properties inside thermal@d001c be indented by 4 spaces instead
of 2?  scripts/dtc/dt-check-style in strict mode requires a 4-space indent
unit for DTS examples in YAML bindings and warns on 2-space indentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221163857.1577=
4-1-tanaselorena3@gmail.com?part=3D1
