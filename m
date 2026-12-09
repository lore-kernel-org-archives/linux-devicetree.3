Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802749;
	b=eUwHhVu0aT4k2bxYJRsSm842ojZJ4kj2RBsaP/2f5BwzMQ3uXyJMDaR03PU385/3+9Kb
	 xEr6blggD5rerc6zR1cLggPVD/jajTidCSBpTkjxdKcmcR6O0M6OvKy2EIS32sidLSjFd
	 RZeOoQIRdiK6bJtOc46DB50O7yfqGPLlV8cfoZ3AlBzobHNMFnK1a8zGn1PF5r9UhXMQq
	 wZW5jmuzjkbJUM32EdeaAng9sEDl9/0ndydlksc6exfK/BShEGXonG0/fvMhG3t48khPu
	 ViE+ad4Qysp7H4I6totunyqalmNg0VkKMoCgfPqDcDM5ofUCDHBcRhM093iEVuihfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gYb+3AeB8BFyYwTWvQe4U5bouWmjFrjHwpRLZ/3MNjk=;
	b=iNzXo650kCyfqh0cIcze8SL6IgyZMTbSYHIP/QC7IWL0wifbk7dr/eL1FCgVG6WxTZxM
	 7S4zDyZZffCoH/ApR8zS5BuyJ2i07DhYPwFcvzbCgVjGyYk39z4pcF5Th+A9ZxrEjcuT3
	 dM8VHeE7eFApR2BEdya9mSSv/8gSJQX7SQmHRczCevf13QpgDj1pj3cVpU16I1b4q2Ceo
	 pcbPLz9T04Ngl05yS/9ypYIYZkal9s180xdW3PncySI52D3OeQ8TCWTOYmuRnkPv6sGvD
	 U1iRiS5cYNgQqp5C1W8WgPe4VXgELF8PK4JKdLn/TeW07MC2vbFmNPxRWYMxP8UkieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxqndrgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394DC606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxqndrgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6CC61F0092B;
	Wed,  9 Dec 2026 07:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802748;
	bh=gYb+3AeB8BFyYwTWvQe4U5bouWmjFrjHwpRLZ/3MNjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxqndrgzPE1sRK0Xn11ZN6luCxZTk9eczx0S1RnpEJhhhY0sNQmX2eleICguiyWG1
	 kRW+o3oLMZCb9KkFePKT1WqZ8bUshKTTDcB5k+0oP3pSIP+etqtDBbwv+ZtNV7n0nY
	 sSTnvPNGIFYyB7h6PmzXATVtY9svXF8wW5prgSE1zCMhlH6QgNMgy1wPrvxBZ4z1QO
	 rk/sLlhsAjxjtmtXrU0TEqTRCFIbPE8Kt03f1sdJtHNfmLrIpnC3hJNXwpOHp9moOF
	 oXS2N2k5h+STycGBcQKy2M+uwPHuJTCwjgJjT2GJh0HrrImIyb+ZGo+w+0Vk32qRYb
	 3pfbUnuBPyxHQ==
Message-ID: <sashiko-outbox-258293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add
 MA35D1 I2C controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi-Yu Chen" <zychennvt@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209074441.2726458-2-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
 <20261209074441.2726458-2-zychennvt@gmail.com>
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
Date: Wed, 09 Dec 2026 07:52:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: i2c: nuvoton,ma35d1-i2c lists interrupts before
  clocks
- [Low] dt-bindings: i2c: unused node label i2c0 in ma35d1 example
--

commit 914583defd1c72fd0bc837d19032a208b16a430f
Author: Zi-Yu Chen <zychennvt@gmail.com>

dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller

This commit adds the device tree binding schema for the Nuvoton MA35D1
I2C controller.

> diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
> new file mode 100644
> index 0000000000000..0713e1c1ecb8e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
> @@ -0,0 +1,63 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: nuvoton,ma35d1-i2c
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Should clocks be listed before interrupts here, as well as in required and
examples?  DT bindings follow the canonical property order of compatible,
reg, clocks, and then interrupts.

[ ... ]

> +    i2c0: i2c@40800000 {

[Severity: Low]
Is the i2c0 node label needed in this example?  Nothing in the example
references it, and Documentation/devicetree/bindings/writing-schema.rst
advises omitting unreferenced node labels from binding examples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209074441.2726=
458-1-zychennvt@gmail.com?part=3D1
