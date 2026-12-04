Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423752;
	b=rtcKlZ65Sx1491jUFuEj8HgRv/QJ2CAClYs56CqOO3xUsRCqv7k+iqZYRb1uPcJ76EJR
	 4cZ7EZ9QfQJGoAllPuoqb62lVbxrS60qg6H5v8+kGsG8Bne+uKhtYydyLKL+J+xax4pvz
	 F6t0I3nu3hOwTnYQ0MUgJ9w38+TlvrEhIt2dJNzTtnwCCw4QQbHhUre6GtmOxa9FdVTgW
	 uL1Rg+FKvxoHZk9qfmxaaD2Cl7T3w7AuQkh/xAmeJ3r2UCCev25KWBjk8WFk+f41t0SlM
	 MLsZ9cOk0XSJOysfGsgy60lgTI3MfSSFP6WTzo6+v6qSxlQd62q8jdIxV84VQnA6OiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yw7GEIbC56Qsa2fhwSXFIXvPUTprmf7Rk4x58e5QLQ0=;
	b=SKVz7XSnMboi/ySkj1+9bhd2tzuTKdv7MmCTUV61FCZL/jBPvJjwc9Q63BWDAAf1asIh
	 r8ijYZ9XYnJ4Fa/KAQTQjuAAkqq6lJpdL2xJcfsEbSWB9agLc/l5hJSP3kIeedh6/t7Hd
	 Cfb87bCydU+1T6/3wunigA+X4A1DZPyZn3hZ1Tdyz4TWR3maVd6n1gQqPuVoJH508KfMw
	 jKRfceQc/lsg4Vlr2VTGiyoTFxONCp3LYySJk8vcLb1RYlXM2OWSZUnAgEB1u7yIyl6LC
	 g5b3Bm468APPaGxgPCi2fpOmh0YkF54+Rs4/K7Ht3hmVFriCqbbO15JA7dxWUuwoU+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUjgHig+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE4C606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUjgHig+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274381F0093B;
	Fri,  4 Dec 2026 22:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423752;
	bh=Yw7GEIbC56Qsa2fhwSXFIXvPUTprmf7Rk4x58e5QLQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUjgHig+9pqa3OhrLjsYVHu1w1tLrJ5YvKA1BmHfXz/sIVgAO3+68s8KEGVY/Cppi
	 FNCt57zJd/44gZ8BPHQmleCwB5pRgvP1Ot5acWI8+4Qq+WP6IBPHPuomwpp0ekiJSP
	 QGyjK328zE8UYyvVJdlSRF13Ax/i6BtXEfcMc/dIhaPDRbALFPjviya5VV4mMENZk0
	 M5D/mT4Y5DxyNU+RN/JmPsSTyngcpcxZq4Jdr6rNhXJWnKQmokuhuOzqgTVOQj7Hji
	 3b2pnb4F4/3XXf5cVB9+9GnVi3bzF5OP0HeLWUSC78CPlRijZRkd/+U4JmBrTuQfzU
	 xn7pWgg5mO/rw==
Message-ID: <sashiko-outbox-250764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v12 1/5] dt-bindings: timer: econet: Update
 EN751627 for multi-IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Caleb James DeLisle" <cjd@cjdns.fr>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204222334.1085123-2-cjd@cjdns.fr>
References: <20261204222334.1085123-1-cjd@cjdns.fr>
 <20261204222334.1085123-2-cjd@cjdns.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:35:51 +0000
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
- [Low] dt-bindings: timer: econet: commit message omits breaking DT ABI
  change
--

commit 09b4f4eac3b7d9095be60333cf2ebeadc6547af2
Author: Caleb James DeLisle <cjd@cjdns.fr>

> dt-bindings: timer: econet: Update EN751627 for multi-IRQ
>
> This hardware is found in the EN751221 SoC family as well as the
> EN751627. The former uses a percpu IRQ for all timers while the
> latter uses an individual IRQ number per timer.
>
> Signed-off-by: Caleb James DeLisle <cjd@cjdns.fr>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

[Severity: Low]
Should the commit message mention and justify the DT ABI break?

This patch drops the econet,en751221-timer fallback compatible from
econet,en751627-timer and changes its interrupts constraint from maxItems: 1
to minItems: 4, which rejects device trees written against the schema
introduced in 30fddbd53254 ("dt-bindings: timer: Add EcoNet EN751221 "HPT"
CPU Timer").

Explaining why breaking compatibility is necessary and safe (for example,
that EN751627 cannot work with the single percpu IRQ model and has no
in-tree DTS or driver users) would help reviewers and downstream users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204222334.1085=
123-1-cjd@cjdns.fr?part=3D1
