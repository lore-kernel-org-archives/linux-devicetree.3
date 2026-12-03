Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287239;
	b=Ix3Ws4s8BCD0RaRby4RgYbArTn1/v/r6FrdGwm/FmgoFiU4SOY33RtbBREeuRy12TFib
	 blMJT2FbW1rkc9WjIslbhcSsYYXICaKbdFxlSTlJKkkN9JanzEpIg/1FQsKAiNJJ8IeJn
	 cfXKfxka5HU3mU5IM163iIcyC2pSAPdde2CqQf2bXGw+zbxCo6/+sZBRjLB3BHoIB2vkU
	 7xbezQvW9J10DSU2B5EySuUSlsPgYaQtDB1Y7DHDzq5gyh0oZCBAux3MvTxIMPXn2uZne
	 0mnHYAD8DJ5qnMLzHFoCkXXA3ijp3wC9V2YUonHnC1uFEz1slXZb/Kc6sOIuDwK08nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=omi/LjyEQF+6oFgW/M3ik1djA2wB8knUs7vlKyD+EK4=;
	b=JdXIz3vdKrGNIydb/9ep7Cq4BCuOOvSewh3jkktb/GALsUmi+BYrTVO8s4Ab3wjRAq6u
	 kx0/5UgLjvh2XzV3taR7F7QdAxR76j5tBZ5YK7RO90lahlrje0x6658Pxn0GR7Ly0cJpd
	 kqReqXohW5GU09SMB1LQWlFWK9DsdgQLPUqnImKG6MQq33sDJEY7EZ2bw99QEOlakMdt2
	 Yrlh8HZbPFw7wXhMxl8vxL+JTQVft35yjOBL5KqL0q5aTrP6JvjgEQvP9eqTan++BZ2w5
	 VgfMjtFfehHtZiEwNEK5VhKzGKq02e3X8PLArzOXB2eXU/2DELsFT3J14q4Fs3p3rzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i58GH5yk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C0D606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i58GH5yk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A504A1F0089B;
	Thu,  3 Dec 2026 08:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287238;
	bh=omi/LjyEQF+6oFgW/M3ik1djA2wB8knUs7vlKyD+EK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i58GH5ykV4VX7m232ue8Fad/HL8WnXmpPflqJEAThgJrX/gWl2zSoDrY7JzD7r/60
	 IUMqDYjP/lOwJM8HETjuQQvi+fNGYytesDrhWTpPBzDaPsvKR8abMrG7qGW0qm7t6P
	 jg+JhquRtnKCVKnIR1ypdF6dlf3oAH3hLIFNgheIUk71W77sTeWjNMF6lu75phsPi0
	 UfBsM6CmejdOb7LxM6nJAg7awKzxXqd5zP0M8BNZ5yN1LMui4Ce7joUqJLAJBJcJEA
	 F5OfLZJldEU+ge+gMNlso6J6ai660rqJCzdeCUbRj5wcMYeKzjfPx0ZK+HZIWf4wye
	 ADCcJdsw+LtfA==
Message-ID: <sashiko-outbox-247367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93
 devicetree bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Stoidner" <c.stoidner@phytec.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203083529.22273-1-c.stoidner@phytec.de>
References: <20261203083529.22273-1-c.stoidner@phytec.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 08:40:38 +0000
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
- [Low] dt-bindings: wrong subject prefix and redundant devicetree
  bindings
--

commit bdbdcf3f8aac81c15987eb51853062f3b8fbf1e3
Author: Christoph Stoidner <c.stoidner@phytec.de>

bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93 devicetree bindings

This commit adds compatible strings for the PHYTEC phyFLEX-i.MX 93 FPSC-Gam=
ma
SoM and Libra RDK to Documentation/devicetree/bindings/arm/fsl.yaml.

> bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93 devicetree bindings

[Severity: Low]
Per Documentation/devicetree/bindings/submitting-patches.rst, DT binding
patches should use the "dt-bindings: arm: fsl:" prefix and avoid repeating
"devicetree bindings" in the subject, for example:
"dt-bindings: arm: fsl: Add PHYTEC phyFLEX-i.MX 93 Libra RDK".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203083529.2227=
3-1-c.stoidner@phytec.de?part=3D1
