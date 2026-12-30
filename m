Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619377;
	b=ij61i170Ay4EgBS+3NQ77iDdnvi0oSQaVBQ7nE+Q8q2v+dy+sywt3qLh1wgM/Uhgqhgh
	 DBcvKabsEB5mxooJinwBmQ5xLj4SJopDPNhMjVySVekpAbrvcoAoK8KsSQrA5bHQgA3Yj
	 vRWfuF0ZElfqa3ZTHzGH0e3Q7WaK3LYtT1eoy8EvaxhXGYT/hzGUPrJmFoxmyFHXUM8XT
	 mGBTnJtyEhdWprSlvmis62oDZQyxKk+/jp+r6QbdJd8N37QFbJdr6Z3Sw4t5DBrNVX0iK
	 aKe8244vjKNzdSr1ULAb17gIVrqHpvnOZUxB/J1WO5YxMJ8YEHihA8nlQ6EanDcn5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OK3YkOzacTeKyhpJnhLwI9OkZ9Eu9/6Up9oUcPE0W1c=;
	b=BEUHdjm3xeaZyowpxRzFqGxIDsG7DzC3P4CfLrhAM/3W6gzFCo692I87GtwxTtb9a/XX
	 a365OQBYumkx/w86cLYdFc7ZyIohyLZ9v94x40Wkrdd+lMHZZ/n9bicQAwlTGkygBG1wu
	 egOTbfhy8Aj/QdF86tYwG1YGMQzHTd5QGjAzgsPfNPt/YVOHh8XktUqPnaWTHeLIN+IHG
	 xMMe840cDHA4fCwWJ8n0lQfOLUnJ2PVngxVq9souOK+c9qclRUO0Z8yOCzGHDyFWPaqQo
	 oTBUKDJHEH3zkplKyY31zHtdqrTkTBjTpdtgGKaSTc4Tgt5SC/ZVYnQTH2P6ja6/lFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VViELOLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0060606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VViELOLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565781F000D9;
	Wed, 30 Dec 2026 08:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619377;
	bh=OK3YkOzacTeKyhpJnhLwI9OkZ9Eu9/6Up9oUcPE0W1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VViELOLWWHcgaqleErlW3qUzH/wPKJIKbgHHIVHGukfTWxrHX5+mipKLWkhyGwHsI
	 aKHGXxssKigDVgMoEpYNoOEgetR2kCI+ijLzoD2JCuZKI+G6QLb7QB9vedBG34g7rb
	 v4kKxtqKRBl5+bfcqw16r6kB+hK9pz7+pKmA+IB28FxH7wkk7MannHCx/9mx2l4zfe
	 sDAbM+YFsweUZHchbb1wbg+1Oji1pAQ4J1zjQ0Niemk/fqvH6x9qZLEjhFFDfr0SZ7
	 vJt/1g29vnBFDGcfgVlru8uqctA6FXJ04SZfQIvzdHyJeKO8Xy3e+U/yNpQy61PZ87
	 gWYCVQs044Vzw==
Message-ID: <sashiko-outbox-292487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow
 falling-edge interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-8-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-8-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:29:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: bosch,bmg160: Fixes tag cites yaml conversion
  commit
--

commit ab3389cc6b3fc15a9774bc692d435ddb1fe99ee4
Author: Jun Yan <jerrysteve1101@gmail.com>

> dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge interrupts
>
> The BMG160 interrupt pin polarity is selected by the LVL bits in
> INT_EN_1: active high corresponds to a rising edge on the interrupt
> controller, and active low corresponds to a falling edge.  The binding
> only allowed IRQ_TYPE_EDGE_RISING, so active-low wiring could not be
> described.
>
> Update the interrupt description to allow IRQ_TYPE_EDGE_FALLING.
>
> Fixes: 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml form=
at conversion.")
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

[Severity: Low]
Commit 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format
conversion.") only converted the existing bmg160.txt binding, which already
required IRQ_TYPE_EDGE_RISING.  Should the Fixes tag cite the commit that
originally introduced that requirement instead?

  Fixes: e8379e05e811 ("dt-bindings: iio: add Bosch BMG160 gyroscope sensor=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D7
