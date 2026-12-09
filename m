Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830879;
	b=B/LzhSSWSE8khj8x/6bE8JXT21if+GP011Wh3jImAUM5wXBy2xpBg1JnhLgqT4lxD4PA
	 inIak6csxFKiHoFn2uyA8nOZp2sBXI4pZaJ40U8zjS+S7Hyh/Lu4eCtalCeGJHr0w0qmc
	 FMgLQJMXyTynkHzNauMMNEOZw/3MqcOKJra10lKp8O2P0gMrcjyiIcTRf457H+E9B2hEr
	 M8HwI9GX0AwXiEy5/66BLRk9uQpvkJWM5oFio6slvWhuPJGT7rtWj5BWP0f93UyCQqsUl
	 GN24RQgkizMFXgG1Jc82AEeetQjR/WFOf7/+lxrc+TPqqlDXS4APnDt7XdvUOSbX9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wqu3H2+wzDuPuMSdlHK5IySQN6Bnxthd1k784GGxWgo=;
	b=uFNrMexkQxs0wFUMPgDyuAGpUI0MFxs/hpYlqqk3coE5aMAWBJVcxqgjuwTn0sEs7pMg
	 XB5STBxyrdl0AiGXzSosi5/mCCGZZGFlClax64/hm7NctUMxeDboB/srXWgkRb0OD47VN
	 UvHx+OddgwBSpuvwrLnayjdFyZDtxqtBLdBZ5wKwWkOW4DTNFB5iJ0V8Map4dnPq/XnvD
	 ZnkvBYIrAj75cYAIbpbiTDyczLaUfN5RseSA6pgLn/vlgjrFg6Ff72AxMAlC0ftJo3BdL
	 0iyMOf6cSkx7FH9Rp6j4tJf7kKWNrlKOLeraRaI+DWwBu19RK3VNx6hxNR2a1tjyqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrGLawit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E23606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrGLawit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4961F00A10;
	Wed,  9 Dec 2026 15:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830879;
	bh=wqu3H2+wzDuPuMSdlHK5IySQN6Bnxthd1k784GGxWgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jrGLawit4UDQc58S9QjhiK8Is8m79DIEHliLtehksSNZ/0DgNHRCuxsoFGAjiPBDy
	 mM4DJ/+xJWo6Mow/zycvJ3wCwNU1SfMdzWv7ZqW7p+xzWW8ZBHC4pAMtDneuaY6a0R
	 5wNq+6lao3rmUjmE7OFg2GHhELeprxf6bdU2k3DBKqXrNusVLu2MNAJG3mb/V+3pss
	 rs5Mg8KNoKOS1HyTztJ61+UQhy+5LAyVoYMZCHv98MMz4nFj3HDxNMZcMY4TSiQGNw
	 uHf3TiaDiEZfGisW66OVedVe9S1iJbvlp/2cDdHF/DsmYy5kjfgoa9gE8bX4esprDr
	 xguOZiSepNxag==
Message-ID: <sashiko-outbox-259081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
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
Date: Wed, 09 Dec 2026 15:41:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: reset: unregistered metanoia vendor prefix in
  compatible
--

commit eeb8a6508aaba33c2a65a98b4c2fd9b533939384
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: reset: add Metanoia MT2824

This commit adds a Devicetree binding schema documenting the reset
controller block in the Metanoia MT2824 SoC.

> diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-rese=
t.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> new file mode 100644
> index 0000000000000..a1cbc08299278
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> @@ -0,0 +1,40 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-reset

[Severity: Low]
Is the metanoia vendor prefix missing from
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a ^metanoia,.* entry, make dt_binding_check fails to validate this
binding and its example, and scripts/checkpatch.pl warns on users of
metanoia,mt2824-reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mt2824-res=
et-v1-0-7cf101ce9e1b@bootlin.com?part=3D1
