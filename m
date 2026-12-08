Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696913;
	b=xuS/yeAXe4MvjWiZw/j2v5EZ5s+TSaHfe/J6uc5qv6JqrBeuMIfD5oor1cE2j1C8Qk4B
	 rWsDbUYGGsAeNYtcPjl8GAgar75nvz3OdmneTG1JijUw6vqCjbQBIdfpR9i7tKtP3qK8Z
	 fqQq4uYhHLgKmaJm41M4G1P5gY2NB7Fuaq0kNkMi6Uip55zXmaV9dhV7aTnEJV/8higra
	 lrhp/pB2IY+pg2M8rtST9YZPOnC6M0HvcsTqcZKpIsbggOB6i7sSGgKDxBZGh9WDUdtCM
	 RkacS3NjsUAn/HDQUd86Ey7cym6Z9gxB2LG75Ew4/2LHntmBK7Ygbk4R9C+y8Z9LvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=85uKx+P6WZFY9/I1q5fMTbVWP9JnKQQnupltzyoQ+Wo=;
	b=zzvi6PaHKeOaOUEnD2X5e2vX/lLvWH+ErDRzL4pO97KKo3wWeTcoU8XVxYKsLvqbm2np
	 Pz288DPK0EHD8ysyrn/e+ZsRGLFvi9burJhf2RNR7gnYTSoY1dSqCMLe/nqdW9wj3DvFA
	 +Yt8AJSGZZCYHfFUeznbwNj08zjUjURB3RhaULEw0kMvm8f1u4jZZPNoyWYNG5QaTYbSj
	 m2GSBrN0Z/5kg+VJ0LQVCALurhzK4wnXP1XFIzVMQj0Tpgz7oDIyJXy5n+3I0ocP2+hW+
	 BkhoGv/dnCK9hAojnTP58OSmlPxLuk8cKxAbJrhe0iadwU496rsUZtjAU+CNvJTkWDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHt5zkE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655C8606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHt5zkE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27B01F0092B;
	Tue,  8 Dec 2026 02:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696913;
	bh=85uKx+P6WZFY9/I1q5fMTbVWP9JnKQQnupltzyoQ+Wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kHt5zkE49qWnQG1IF645ba/p8lmSlPLq1qQzsOIqAp9aqJlKccztmOwPCZBC+Koy5
	 3Da5FEm7szod4AiU8ylQuhOFXqSd4YipMyTglRbNOzIldK3ajsqA1QKqxc1F1WFAs9
	 wIlHUgoJ73J5g+T2Q4eV71Y40W3iFtXBVxmRQSmlm0XsRXUfpVCpZ7iVstpWaX6pBo
	 nyqMjls54q6S183r27FbNxX6LRO8FITbzwVEIM9d6X+rk0rkuWNSWQ9XntZ+c9zYqn
	 dKcrWSOAx0VV6yB3OjmFgzTYQfFQFUMaJiVDTG0kXJUT8Rd6q/yMmg5e02tlrakBVZ
	 93oeSnFXtDf7g==
Message-ID: <sashiko-outbox-255636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208021548.1408492-2-gary.yang@cixtech.com>
References: <20261208021548.1408492-1-gary.yang@cixtech.com>
 <20261208021548.1408492-2-gary.yang@cixtech.com>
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
Date: Tue, 08 Dec 2026 02:28:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: cix,sky1-usbdp-phy omits x4 PHY reference
  clock
--

commit 9d8c277398d11bf212ebe8adbc39c6e5b8eea344
Author: Gary Yang <gary.yang@cixtech.com>

dt-bindings: phy: add CIX Sky1 USB/DP combo PHY

This commit adds the Devicetree binding schema for the CIX Sky1 USB/DP
combo PHY, describing its registers, clock, resets, S5 syscon reference,
and OF graph ports.

> diff --git a/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yam=
l b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> new file mode 100644
> index 0000000000000..20027e923b4e1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/cix,sky1-usbdp-phy.yaml
> @@ -0,0 +1,150 @@

[ ... ]

> +  clocks:
> +    maxItems: 1
> +    description: PHY APB clock.

[Severity: Medium]
Should clocks also describe the per-instance x4 PHY reference clock?

include/dt-bindings/clock/cix,sky1.h exposes four reference clock IDs
for the four combo PHY instances (CLK_TREE_USB3C_DRD_PHY_x4_REF and
CLK_TREE_USB3C_H0..H2_PHY_x4_REF).  Capping clocks at maxItems: 1 under
additionalProperties: false prevents DTS nodes from describing it.

Because scmi_clk_ops_init() registers SCMI clocks without
CLK_IGNORE_UNUSED, clk_disable_unused() can gate off an unreferenced
reference clock unless SCMI firmware explicitly forbids state control,
breaking USB3 and DisplayPort PHY operation.

Consider adding the reference clock alongside the APB clock with
clock-names (and updating the example), or documenting in the binding if
the reference clock is not OS-controllable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208021548.1408=
492-1-gary.yang@cixtech.com?part=3D1
