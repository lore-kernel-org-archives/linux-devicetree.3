Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683645;
	b=3kkKSkOraa0uKn+qaMORemcSH6HQ805CGYVJzxthh7+28+FqzomolxsdbdgpxG0KYIh1
	 yrMbDSW4MK1VsXiBNRa1fZMKy2CHDuP54SbUw+uF8eTac8gMS0ZapDECSoNddouFgLKSL
	 1kfzR1PW1V25TijTuX30s4x1VMDi+1xvoVinHpF3jww+tfJ+YT8bFenvBkQbWG+9ytNxz
	 G2L7O9z3KdB2UMCvWUsmxa12KynAedVWGNYMoaYh+1N95AJf6ISb1+mNJaTh46y+VZL6z
	 nXh6gll7WF/X/yu0i7vnPgly3o5Q8818uWT2AzhhT7jQqjEvC3gJcfYmtNJzKlmdQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CsOv72n0XB6YFi6gwNr2xETOtPIy0Ov/PNDCZF2srM8=;
	b=yV6TCjM+sGLYkMojjRF7KArxPdyAkhW9q365EsqIenhqAWwv1aTBDhxFF407m1yPsc0n
	 H494BP4sM0wExjmy7wnU6lBtZGCnbOmeckgxBkurCU6Ev3CYYyDackvWSp6s3JE81fWmH
	 KBVlKx/oDEFzZPCq5n1iM7arQkWirZfTIxSYBnsgxbhUa5U/0R3nFgDYzwNherFqC5fIw
	 Y91mTqsrpMEDXnQNtjoIwJpRAqLHmhtcMejM1BaJzDIOyEiXipsk7v8kgBuiau+NNxuVM
	 v3+n0keakM6yZtxQd764zva3eq22jg4qg70zYY0vKPN2PSDE/gF2JxMqYUtZRNJVWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FruQRI9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1404F606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FruQRI9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4EA1F00936;
	Mon,  7 Dec 2026 22:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683644;
	bh=CsOv72n0XB6YFi6gwNr2xETOtPIy0Ov/PNDCZF2srM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FruQRI9KcMiJruv57IMkFfylxZ8rpllUQoM0cUqWvN4Dcl/dqUQ0v8ueiscFYGcT5
	 QonbO4IGusb5+7CDR5hGDhSn567N8A8sZ7B/9HJFjHx6tzx+2Fnwh4mFNI38B2glez
	 luqTD7/m8AAYwcWampqUxbGjIb0qhus/sVpLzYXvCRpnNqXuw0d5MoJi2K8sPQwsBh
	 PnndS6Q0BbzCual8u0UqLzJJpdiZAsUvdoONj1ZKd0AM+Cmo3A1rRsj+pM/ipDJvgW
	 NGoMogQqhyI+fNh9u4sEMs1J5keqTNloFejJyTos6ARBlEj4dr4Bs/BEvMkSKJNfKI
	 FZT3u+FIZfsRQ==
Message-ID: <sashiko-outbox-255327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Douglas Anderson" <dianders@chromium.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:47:24 +0000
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
- [Low] dt-bindings: mailbox: commit subject repeats bindings and uses
  stale goog-mba
- [Low] dt-bindings: mailbox: required list orders ranges before reg
--

commit e0a69bc17d933a09c539fe9f51386b26480ba7ff
Author: Douglas Anderson <dianders@chromium.org>

dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings

This commit adds the Device Tree binding schema for the Google Laguna
MailBox Array (MBA) IP block and registers it in MAINTAINERS.

> dt-bindings: mailbox: goog-mba: Add goog-mba mailbox bindings

[Severity: Low]
Should the subject drop the redundant "bindings" and the "goog-mba" name?

Per Documentation/devicetree/bindings/submitting-patches.rst, the
dt-bindings: prefix already indicates a binding, and "goog-mba" does not
appear in the schema.  "dt-bindings: mailbox: Add Google Laguna MailBox
Array" would match the binding title and subsystem conventions.

> diff --git a/Documentation/devicetree/bindings/mailbox/google,lga-mailbox=
-array.yaml b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-=
array.yaml
> new file mode 100644
> index 0000000000000..2d91c34e93afe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.=
yaml

[ ... ]

> +required:
> +  - compatible
> +  - ranges
> +  - reg
> +  - "#address-cells"
> +  - "#size-cells"

[Severity: Low]
Should reg be listed before ranges here?

Documentation/devicetree/bindings/dts-coding-style.rst and
writing-schema.rst place reg ahead of ranges in the canonical property
order, which the properties block and example node in this file already
follow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207221902.1761=
867-1-dianders@chromium.org?part=3D3
