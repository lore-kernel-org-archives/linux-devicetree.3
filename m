Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382647;
	b=gBC1lO2p45Xsa3pfILXXPjSU8Vp6mQ7L88HRBmLhNf9nCDht6KC3vG9G+vVb9y34GxIE
	 SVtMKYHa70gbfpGjwZmtv7hgRVJ9TOhvdHI6Usi2sRMGbZd/VmgCfNnL+rqH+tV17veHp
	 qEC9q8f2s87hALcKTKOgXWtCA2C7WRWWKFQsst0MOHvH8bbNnlI1C0nMHyffWGqQdAUIB
	 j6mCfZsE+cHQUU+wN/bbSMnoFeMGTUs6I8bTr3cKpv149i3n6mlzNddb+7Ak4z+RoSJrW
	 updtmdUBEvUZ2E0wx/CrZEJlzN59rjIAlxlvW08tdF19xLa2BZUTzL5VF/BgVuswiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g2jnYKUEe0Sa4qL3EP6j0iOkYql62SWDkOwFR4bL2eQ=;
	b=FPoBGF/r1i0klpLXgZDV0z5pycmmdqxafZLHPPvITytOrT3u8TQTsQVKA9f9N4wFQiId
	 hTcvKMSCypyhqSc8wrmufqmHF4suMt1P48eMRtFL1TxB7mLGamwS9gtsxPid55O0GlQlo
	 /LJVaBKi/68qwwnBPiHgVudUPu6OZ43wVJQ/Ay896HmlinEwuSRosjyWcBwxdQ9jOwom7
	 +f4XHh/HeeHXJMlrO/kI3fnmdEtyqr0091jRi5mTDd0JaIzr95zhvBi0t8E/qUUGYMWHT
	 9GaDhU7egax7zAfdCmqqg0Zm3k7VEFUrx1WghRo2Ux4bbgmvzaToWpmk3Lpv46y1oQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeKmmwqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF8606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeKmmwqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05CFA1F000C2;
	Fri,  4 Dec 2026 11:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382647;
	bh=g2jnYKUEe0Sa4qL3EP6j0iOkYql62SWDkOwFR4bL2eQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YeKmmwqhQ5ak4GXQEBN2JZ5v12kL3tDmHm7E+KgXnUA6ZoimSrbVzTYnr3EJz29lP
	 O8mbJaB64Y6oUquiNKMgSX1/YrKAXgRSfE7EhpdR8x0ccx5ftcOztbggzTqAgAO9uR
	 lRLE9+Lhs3i4U4Pcq9zL8tDn5d/Q/6k1usd7C35A5+vZr0PsMvuSKiVPjOfQt8AhfI
	 uyf4JwJIY1zztqwDyIvpZ2jLv3i7ddvqvemtndm20TEYb49k9/xoitSzGzN0Qf5Pp4
	 4ouaJUXyhNezd4FQ8X83SPIwISkivsarySNEoVax5rxEWb0RC04O4dxiTTyaeHMAjm
	 2YmTZDhf6iOHA==
Message-ID: <sashiko-outbox-249659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204110214.40106-1-me@jakkapong.dev>
References: <20261204110214.40106-1-me@jakkapong.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 11:10:46 +0000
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
- [Low] dt-bindings: iio: adc: commit message misdescribes MCP3302/3304
  input type
--

commit ca568d66a54cdd7d36d534abf25b168c72c2e3a8
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304

This commit adds the microchip,mcp3302 and microchip,mcp3304 compatible
strings to the microchip,mcp3201 ADC binding.

> The MCP3302 and MCP3304 are 13-bit output (12 data bits plus sign)
> pseudo-differential ADCs sharing the channel configuration of the
> MCP3204 and MCP3208. Add their compatibles to the family binding.

[Severity: Low]
Should the commit message describe the MCP3302 and MCP3304 as
full-differential (and single-ended) rather than pseudo-differential ADCs?

Per the cited datasheet (DS21697F), the MCP3302 and MCP3304 have
full-differential inputs where IN+ - IN- spans -Vref to +Vref for the
13-bit signed output, whereas pseudo-differential applies to the 12-bit
unsigned MCP3204 and MCP3208.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204110214.4010=
6-1-me@jakkapong.dev?part=3D1
