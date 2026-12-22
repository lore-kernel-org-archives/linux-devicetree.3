Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948836;
	b=z4BxeZcqXPd23eY047fmwa2kCJX6N04453BZ+53KjQQDG9ufPQt6iS92RPALRK7CG/zQ
	 K49x5hwjaEXKlktbviopu4xWtZRjYrroSMM6oCjjDnRGKzZC37wTISL4/lL+uQZL3ouDi
	 P78dE6C1mBESbwB9cu545Pv0lyP6+jzVPBGq8VcfSlAEECW5TEPmuURYOMiyILeSTTwHN
	 JmQYxvbc5oITOlbvhXoaxwHkia+KjOUn2PU4wfbuPah9Hwyso10l5al67SYnxiuCPJoyG
	 WH0k6GJg+QXRNUQ5hJ/f1tWmvVhuovYnLG7rx4uZ2UcdGqF2aweS5/9Gz8Y5yGA7wIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OEFRiO4vDX8Rbw73/INo7fSsLZV0RbRf67kkNucBysA=;
	b=TxwL2AP9R4deYQLMKTeUI6PlUcGT70vDDFW6rxAVYUxyJ+wcUcvn0hFuSsVUN9m6JhKD
	 LqMqAOnBFyClHQH/3Lg+eqkOdZZIGsmt436Pjb/t9WiWV4VnszgrMuZKQZE78AW5DQKET
	 wuecWoKOJytVTfKN09ZC3BBNbelSno5X9O280nTaHtaeOxKXPZjvq2wtvClReD/MVk7Yl
	 Qn3j90j66HZWsXtkIYMTgXE4roEo9rV9waYeSW2quG4kGep83QeiFIVIgY5veKksuieVE
	 EIfXylC5g4tUv1fMwjuRdb2GdUMkL4aD0yKBFjalnp+g+UTn2MHASV7+/r6Rhj4x9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS7LqTgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D927606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS7LqTgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56A01F000DE;
	Tue, 22 Dec 2026 14:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948835;
	bh=OEFRiO4vDX8Rbw73/INo7fSsLZV0RbRf67kkNucBysA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nS7LqTgi2QLS+KiYXYz69LFZYobZSz00R0hMVRhK2v4x7pEBpl+Iz5Z7mHNQDh9Oz
	 GP9DFbSKOEhCI3fdj3brQ+1CsigIgzX8npX1/9FGDttv9tfttAe4dV54joUYs+Yx1c
	 iaGJrOwN+C9U4Fkb1dIwDYNWfl2cZpyblpYBvYkQh7Dk+rdMHKF2JlnzpmGOzGwyI2
	 rabFmo1dCWXALkWeaVw1aWEddIObDJdQjO+5BwPPxKsBWpLmBZRmhE92ASNC+cCNBq
	 hHTzQ+zB23WZD6GOkAJYCmWhd2GZ73k8ixo7mpS8/G8mpTjl4CmqKsrhMMOp0OsUFs
	 ghQWrulSSEq2A==
Message-ID: <sashiko-outbox-284449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: magnetometer: Add Bosch BMM350
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
References: <cover.1797947225.git.me@jakkapong.dev>
 <70715da7ca47cc7e530257effd1f0da98d715149.1797947225.git.me@jakkapong.dev>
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
Date: Tue, 22 Dec 2026 14:13:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MAINTAINERS: F: entry references non-existent bmm350.c in
  dt-bindings commit
- [Low] MAINTAINERS: redundant linux-iio mailing list in BMM350 driver
  entry
--

commit 881432eb4d93795dbe3a33e81173517df94943d8
Author: Jakkapong Saksrisuwan <me@jakkapong.dev>

dt-bindings: iio: magnetometer: Add Bosch BMM350

This commit adds the devicetree binding schema for the Bosch BMM350
three-axis I2C magnetometer and registers a MAINTAINERS entry for it.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index db097828036f9..ff1ab117b02ef 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4953,6 +4953,13 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
>  F:	drivers/iio/imu/bmi323/
> =20
> +BOSCH SENSORTEC BMM350 MAGNETOMETER DRIVER
> +M:	Jakkapong Saksrisuwan <me@jakkapong.dev>
> +L:	linux-iio@vger.kernel.org

[Severity: Low]
Should this L: linux-iio@vger.kernel.org line be dropped?  Both file
patterns are already covered by the IIO subsystem entry, and commit
17b43afc6bae ("iio: MAINTAINERS: Drop redundant iio list from drivers")
removed redundant linux-iio lists from individual driver entries.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/magnetometer/bosch,bmm350.yaml
> +F:	drivers/iio/magnetometer/bmm350.c

[Severity: Low]
Does this F: entry reference drivers/iio/magnetometer/bmm350.c before
it exists in the tree?  Running scripts/get_maintainer.pl --self-test
at this commit warns that no file matches the pattern.

Although the file is added later in commit "iio: magnetometer: Add
Bosch BMM350 driver", adding this F: line in that commit instead keeps
each patch self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797947225.gi=
t.me@jakkapong.dev?part=3D1
