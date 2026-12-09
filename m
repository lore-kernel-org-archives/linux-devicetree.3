Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781483;
	b=1xUx5vrlmFupzsubs3tsXa9/JxA3HIisu3mvK155u9qLwvxzyqxrTWwF5IAWzgES58X4
	 IADSyXJlT2AM3EgGnovwAkuCU+074LBRad75pGpAZkboCmN89I9QWQ4mGMlBqpRIziAbS
	 IOJ2aXGq3bCr420bHMhyf+WtcLEgdVML/TMkieYzctIsMoVx1sNukN4TO8ZEE9qVAWnjC
	 xsNnpldbVCLXtoLQPCnIjkr0BOZut+V/QxxnvybvfmzhcWp2rrEbQeobhoenwK2Vt8Ugm
	 Xf8A8AT++U92bu0cKTjnIKA7fGIbcyfu8YI+0c+rNVlyY1pUbp3MBa4o8zSSCsikE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rn/WYnsfdmpDMv0J7TF01y787DGdXTN661w2Bkz7ego=;
	b=K1aeoki6apGpMLo7McJCBh0tnuUQ+5vikftLqDVFDk14kJrpPe01+nvvrPZSn8DwBgOL
	 LbRddoqTq+VhnixccvDPJ75LCI+DXewzAEiv8rxK7yyAf0oJMMvGEkWrgcU3fOzF7h4nG
	 SLinqaYsQsUW85YgC+C6moQtiJC0W4lpldCGFonfCXhh37IdTHW4tn3lsCM9/q5dh0rQc
	 5G4zPphZdqjgISrfk/eT3TfJ5CkUmcTVqWWw17c702oAeCGk4Fx97uQS1kJuRJPQ4vF+e
	 FNsjTt8cBtlZOStu+Mt4x/Os7cNx/MAmf9BP3mLEl0Z7WxkC9ZmPJmuTRoDuAjS7CnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3704uYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913C5606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3704uYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0D51F00936;
	Wed,  9 Dec 2026 01:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781483;
	bh=Rn/WYnsfdmpDMv0J7TF01y787DGdXTN661w2Bkz7ego=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M3704uYLSjF/dYmBX6svakT4qAVZDijNzfAWRX7KXFGN/g27pOVVqUidLgcTur9sV
	 qfjS7LpeMw2HGZT6G/jvZpf2X7JE7o+MAHnY53yPjfGRPMw0COXO8ELR4El6T23rJk
	 X85m6IX6Sck83blS17LoUtd5zxcEiB377OIF3bcxeun+nLMcubYPnyS3OtnN5T1sGq
	 TsHW81qvKQpHtBN+zrMO/5K7jmWTiXOi14kgX8D+doeCcFpja+yko/7Mq9a96YrTCX
	 szLRYemztW4yAxJxKCJkrtAOCVgbIzDXyIvtCTX8YTD3uJGK4+DC4r/O369tm0Bsbi
	 5W+u42F3fJ2pw==
Message-ID: <sashiko-outbox-257822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net-next v7 2/7] dt-bindings: net: ftgmac100: Add
 AST2700 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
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
Date: Wed, 09 Dec 2026 01:58:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: net: ftgmac100: missing required clocks breaks
  faraday,ftgmac100
- [Low] dt-bindings: net: ftgmac100: examples list interrupts before
  clocks
--

commit dda4173bd610949320f3a515fa7d4cea70ef187b
Author: Jacky Chou <jacky_chou@aspeedtech.com>

dt-bindings: net: ftgmac100: Add AST2700 compatible

This commit adds the aspeed,ast2700-mac compatible to the FTGMAC100
binding, allows the reset line, requires one of phy-mode or use-ncsi,
and extends the clock validation rules to cover AST2700.

> diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml=
 b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> index 9d352e3686aaf..95f4993939cf6 100644
> --- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> +++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml

[ ... ]

> @@ -124,6 +138,7 @@ allOf:
>                  - aspeed,ast2400-mac
>                  - aspeed,ast2500-mac
>                  - aspeed,ast2600-mac
> +                - aspeed,ast2700-mac
>      then:
>        properties:
>          clocks: false

[Severity: Medium]
Does the clocks/clock-names rule right below this hunk make the schema
unsatisfiable for faraday,ftgmac100 nodes?

In Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml:allOf
(introduced in commit "dt-bindings: net: ftgmac100: Make Aspeed compatibles
standalone"):

  - if:
      properties:
        clocks:
          minItems: 2
    then:
      required:
        - clock-names

Because the if block omits required: [clocks], JSON Schema evaluates it as
true when clocks is absent.  For faraday,ftgmac100, the block above forbids
both clocks and clock-names, so this rule contradicts clock-names: false
and makes every faraday,ftgmac100 node fail dt-validate.

When two clocks are provided on AST2500/AST2600/AST2700, the then block also
omits clock-names minItems: 2, allowing an unnamed second clock that the
driver looks up as RCLK.  Adding required: [clocks] to the if block and
setting clock-names minItems: 2 in the then block would fix both.

[Severity: Low]
In the examples section of this file (updated in commit "dt-bindings: net:
ftgmac100: Make Aspeed compatibles standalone"), both ethernet@1e660000 and
ethernet@1e680000 list interrupts before clocks.  DT binding conventions
place clocks before interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-support_as=
t2700-v7-0-02c08cf464e5@aspeedtech.com?part=3D2
