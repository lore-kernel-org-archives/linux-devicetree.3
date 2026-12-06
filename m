Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567835;
	b=YJ0iWIsdbUSrbOyQmAVO9kIOazukSnkdR3joFdns9nHwPJGL5vLQABtT0e+tMDFPBgSD
	 4+GoLerWtdcksi1abUatt0Aj2XLEhrGu2JEDUTN+sQQMsKTbwq0ZHLGk0v7p/SexHF2S3
	 Gyb1ISDFHnayIHn163dLfBDhi45QQL/Yz8dJNjOOQxHusSLZGkPDdXHPkEKlqTVpE/EEm
	 owGK+d93A5/K4Y7IGGOeRdiOE8EsWiP2MBcsYouB+DM1YqOR9DYHvTwJJQYbo6uSKJIyK
	 zLhjNXykui93qLDsGwPDaGTpOA5jGN7WI0wr9sQWYg5tFEJK/DhojNk+vAtPufjZGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4Z5OBrUUiQR22anoqfGbb1lQBcdZ00lRoX2b3P94CEo=;
	b=R0RVAgBpPh6XQ6LxwOpK42stjuW7alwH4PYzw5+A6MKB79ftGKpXA3d+6Jo15cXf5UtE
	 LC/s4prCRoPCNvjvsieWKqfw6kqae8j24WQCiSKjKrHrhHL7NQurUfWDazq7sQ4RLre19
	 vh8WiYrLRTvwASFW9tjHneXWcPAeTFLQCnEjLGawIIb7Qa7h+ZlK0woNDnygRWez62s8f
	 q64VG5O+kSJUftiruDAfufW0pzJrknmacb3KiGZgDDJ/Lsmsnptwlea1+Uuigh3c6q+33
	 A1/A7LfF/gyjcMDm35Y7N+61J4Hy26/u/nnfBZEXSoFkuqGXoKeUzh49FhXzJqzJI4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLQcUagv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75609606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 14:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLQcUagv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDFE1F0092B;
	Sun,  6 Dec 2026 14:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567835;
	bh=4Z5OBrUUiQR22anoqfGbb1lQBcdZ00lRoX2b3P94CEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLQcUagvBJN4skKO+wXpx7y56rsDJbdov5K5KBPh9X4hODS3pQSruhdUdbuaTXAuz
	 OWMNxXD56poCBhz6Xj1dFNZbHkcUxWFAjsIAnCpSzdTlb7XsLMgvF50B1D3z3gb+0a
	 tSuil9/v8aKeP/IdT0B+L12ozeyD2qk4D+aGoGT8HC+/Jk89lWiP2SlZ7EPHUYpRHV
	 FrI76aqyHlMoM/5zq9l+FPbsKT3Hxff3VZBQpvPFSweF8WX1X97cqtfQjDMhcETSyw
	 sSwG8OBY7xOgBMsJzqpv9LgcrsX4df4/ghUP5FQ+55XbUdTkw0dOAUtp2T0V0GmRQ2
	 cJg4Pnv80FvBQ==
Message-ID: <sashiko-outbox-252483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:37:14 +0000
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
- [Low] net: mdio: incremental revision notes and review-bot tag in
  commit message
--

commit 379ac427eb9577dfa713c4d1c08ac4ee36e7a682
Author: Fil Dunsky <filipp.dunsky@gmail.com>

> net: mdio: Add Cortina CS7542 bus controller
>
> Support Clause 22 reads and writes through the CS7542 management
> interface. Retain the firmware-configured prescaler and unrelated
> configuration bits while enabling manual operation.
>
> Use sleepable polling for the bounded wait in the MDIO bus callbacks.
> Report timeout errors directly without tracking a pending transaction.
> Use managed bus allocation and registration to cover probe failures
> and removal.
>
> Acquire and enable the required APB input before accessing registers,
> and retain it for the lifetime of the registered bus. Managed bus teardown
> runs before the managed clock is disabled. The firmware MDC prescaler is
> preserved; no clock-rate or divisor programming is introduced.
>
> Allow a 6 to 20 us timer window between register checks instead of
> requesting usleep_range(1, 1). The first check remains immediate
> and the transaction timeout remains 10 ms.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

[Severity: Low]
Should this commit message be rewritten to describe the new driver
standalone?

Because mdio-cs75xx.c is a new driver, delta notes against earlier unmerged
revisions (such as replacing usleep_range(1, 1) with a 6 to 20 us window,
or not tracking a pending transaction) belong below the --- tearoff line
rather than in the permanent commit log.

Similarly, the Reported-by: and Link: trailers point to review feedback on
an earlier unmerged revision rather than an upstream bug report, and can
be dropped from the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-b4-cs7542-=
mdio-v6-0-228e312ff14b@gmail.com?part=3D2
