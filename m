Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282422;
	b=VsAiMwbXLhLKbwNj17Dyqp21bdbc60bDsS+3dPr8z21GlNqwR1DFQGc7GR4DE7RJa6gQ
	 MdsFTohritSIkBos0kF3by0Kv/ab0m9xDU+W20Vm2/VW0OSeKMTBu+hLjeal91pHQvmWC
	 VEra6IkYsOF3R9iBzo2i72XgWXIFunAY5xoaFW+Et4yyaSgkTGxZ8xgyC1bIvraqY0O/2
	 R7fQnsPQ87uJlNM4y6UQ0Ofin3NCCGel0DUABYwJU4m8+J2dcKuYwCwGSw76Dk4XHbqv1
	 iPVBv7ns0S+xbjnNeNwdHTOEuvOcZVVX22sf4De2QeBNtScoE082emB0fm5xCBqDqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dVPXoJQnJDKLA6fBSlWEI1K79uiQLaQZy993vBTIzbQ=;
	b=BSUfoMduk+4bHKekxjnjlJ0K/ZlwSkP9LvIONIxOiTSANqgOeh4TmPTK3HYT3sclFj1F
	 8n/X4WIeFXb9xHnFGyxIuQDCleaoTcL0JK9nXWW0tbjq9cVccKZAQ3HcvYkmW46223tGT
	 7jfra86PEB9TMAHGZvEkQVZJ6QwWxV3EqbWDNCO9bjo8Ud+6MYecYbQJQf3ftFjnzF4SI
	 SQ0FkSHRcMjwrTCSJksydNoeu+GligVYFsB2dngXg5xnYyxE2JRYQQkz5Kj5Lzlw0j5Lz
	 V0gQ7vGT6O/4M98snEMfSdqdzrPSXANTgE2qZrysN93vCHjOLPSZ6ESR917Vt3sOFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne8MnzAx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787F8606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 07:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne8MnzAx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63331F00893;
	Thu,  3 Dec 2026 07:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282422;
	bh=dVPXoJQnJDKLA6fBSlWEI1K79uiQLaQZy993vBTIzbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ne8MnzAxuGCGUvVdaVR9OHKiDypiBvLvgoyVnq3eel85gIY/0hszFqWKRTuWeTiSm
	 +6puiriQSHNn/RM7PZdsGatq+PjV1USrQ3dzKWkv5Ad9ceknV582k+9TMb7WqAKf2X
	 uZ2XcRccMZRXHuiSZPj7ht27cabp/XluS/V/k1TwddQNxM9d5MIQdPUJ1kvQXFa+DK
	 O7RxwMYloOnk7LZTYWW1InHJmwhuQitxwkulNbT9ti/+5UqrJYzk3XEEOde7EfJ8/g
	 eqEa9G5KrBOyjAM5H5Y2gPt3zAZDf5DuGOYSxeXCAR+6u6MibWAi/82jPmHSEZhNKn
	 LuPivxci4cNUQ==
Message-ID: <sashiko-outbox-247281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/17] dt-bindings: net: wireless: cc33xx: Add
 ti,cc33xx.yaml
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Ramalingam" <r-ramalingam@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203070906.1294171-2-r-ramalingam@ti.com>
References: <20261203070906.1294171-1-r-ramalingam@ti.com>
 <20261203070906.1294171-2-r-ramalingam@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:20:21 +0000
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
- [Low] dt-bindings: net: wireless: subject repeats cc33xx and includes
  .yaml
--

commit 430185d1e3f122c525bb2d504fad8043c9b15616
Author: Michael Nemanov <michael.nemanov@ti.com>

dt-bindings: net: wireless: cc33xx: Add ti,cc33xx.yaml

This commit adds the devicetree binding schema for the Texas Instruments
CC33xx SDIO wireless LAN controller family.

> dt-bindings: net: wireless: cc33xx: Add ti,cc33xx.yaml

[Severity: Low]
Could the subject drop the redundant ".yaml" suffix and repeated "cc33xx"?
Documentation/devicetree/bindings/submitting-patches.rst recommends
omitting YAML references since the prefix implies it, so a subject like
"dt-bindings: net: wireless: Add TI CC33xx" would match the convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203070906.1294=
171-1-r-ramalingam@ti.com?part=3D1
