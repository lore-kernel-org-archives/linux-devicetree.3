Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382950;
	b=JlPNGHfGgCpRRPyleWTC7NVhGFJkD0q41HDsxACuWAZ9WHMOOINotbCR3t6UHq8gHLWi
	 tmCQFIniuHs9UsthsCgkmOvB5RfZfF3LlOlcrFuBqgXfAEqJyqOtGXPHRacbKfaEQwjyk
	 JaJgIqHP4kJm2ctEDYcfMCc5fJe6RBvG7QelaqNrEiuG+iLLxIG1XeTbRaMd9XfSZbNla
	 owCX6RIBWrpD2Oz2XZ68STodmBz3SioY7sf9TBnrUNNi4z38hyDizBpFMldM/8sER7CRI
	 Dx+eWTzga6lxEEQ/O9tkOZ6XVd9cK2gD8AAkCaixj7DCyW+JFn7UTw0MoNiOrayMs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3cU89PuVXIbgfuU+9+B6Okhm27QKtqIuvg/c91bgEik=;
	b=pNL0AKK4aSARy23FPVS+N999ZERovfns28ZnAOvYRxwNLxh3znfqHHUIqLuo+39mSxPa
	 tsiQXiqAMUoZbP8CEOUit5EDDi7zSPngRGp6A/Y51IfJ3y97dvd4HXae/r/1/7ueXZ0y6
	 8+WtO5/IQRmJMivgRg4mmi52uGRKsCs8XshKCtU64dfDg+XB+m0Y12rNPdcm94yxWz08Y
	 5tFFaFEjtJhnDpvjpB/O/19oQv78HkTt/3y87wnkgPMEga2mblEXAnwS+rJwcAc6Alq0U
	 53RGJ6JBb6po2o2n9cmbc6hVYtrt5gMvJBx9Bu3WneC2VzqLULMvXXZBHNczmpSyMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE747iDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A4B606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE747iDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BA31F000CE;
	Fri,  4 Dec 2026 11:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382949;
	bh=3cU89PuVXIbgfuU+9+B6Okhm27QKtqIuvg/c91bgEik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gE747iDllVkJSR9lefc7MIU3qOdaOGnyIId1Q2xCs8wc9/Mc54GM1JCI10PDM6V+w
	 yXZswbPLnA7l4sFrLpqulUZY2BG97SaMcQ4h8xJgphjrN3kFPuDAg1zgZleaAUsTkT
	 JUzgO+LpS21lHT82kj9Z8RVKBb/PcRmcXCCPZH+uHr4T4Qh0hysDD2G1hIxwfenAZg
	 lYopd1bY2TkSw5Ht0Qc7LA/P+dUouC7//UxLfgpmrFZ7fPIBOVGHU4stJi1LXH2sGi
	 SeJaIsx7BzxBu5NPGFFFGPUbbzfsr3YbJXQBwxL2AV8nOXEZ01pIUZ9K7iCAA+FFzr
	 Av90EE/CbMbEw==
Message-ID: <sashiko-outbox-249665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204110214.40106-2-me@jakkapong.dev>
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204110214.40106-2-me@jakkapong.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 11:15:49 +0000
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
- [Low] iio: adc: mcp320x: Commit message mischaracterizes MCP3302/04
  inputs
--

commit c3f3e8270719c63e13a60d55f723f36a385f372f
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

iio: adc: mcp320x: Add support for MCP3302 and MCP3304

This commit adds support for the MCP3302 and MCP3304 ADCs to the mcp320x
driver.

> The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
> inputs.

[Severity: Low]
Should this describe the MCP3302 and MCP3304 as full differential (or
differential and single-ended) rather than pseudo-differential?

Unlike the unsigned MCP3204 and MCP3208, the MCP3302 and MCP3304 support
full differential inputs measuring negative voltages down to -Vref, which
is why the driver decodes a signed 13-bit result with sign_extend32().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204110214.4010=
6-1-me@jakkapong.dev?part=3D2
