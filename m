Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715698;
	b=LHgpVxyUvoRrWExu4bwLMhhJjZcW8O38nvfYRK+YM4tviyXyjjpCrtqgIfGPOysN0lzL
	 FokmMNK6NQbwRbstaqHVtp6r56NODRrEum+yBBKxQXUye0gSLQu4cyhyjzvv1UHsy+l4K
	 U3WS0JMi9k0iKmlRsiRZz8d8oYIJHyHLl378qq3h2BWZFqV88SkDVJKKi94pTLSMZnGeP
	 RZuSWKYFQNQqMblYefpG9itsW4H90yVomXo7LqhQf/SbL/OaK5oa3pxRk01HzfK/nks07
	 qs/YjJa9Za3fdyJkTJDuYoPyHl/N9hRrhCPrH987gbAwrsJaMj+8EQ6kN5QzUH5CM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CKaqci7u4h3X93Cu0eLq1jm8pUwBYRq671Z8shNXBCU=;
	b=UXjgBhdS3nYQ9HwxlTNnm4I/7A9lVU2XIn6oWoik690uIBQZ/ttRM9ZIo0A1tnZsRaNP
	 pGKcIXRDSXbSSoHSIkKkVhxaE0NdTVKp7S2ZdK4RqjKIZJuT+tDdS/+DzyvYJ3nX7TOIg
	 ZJ5YO9qiQGg63x+f0zgIJNTT+G6j7/WSRx9Jsa6hIxjTMz/73mhRKPhLjRr9NUyUt5wW8
	 +8ZEkCtHhFOXxKWXXNWKAiAXf6GTCvyRE30sxuruuGoeaU2Bu/0lbQcDkTfzk62ydVN6m
	 jzoaC/2MzjHOzPmVToYcppWp675w/ISa3Sk6IWg7BtNKKOLQYZ3sKVXMrnIwWmedo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERHibP9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73BB606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERHibP9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388551F0092B;
	Tue,  8 Dec 2026 07:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715698;
	bh=CKaqci7u4h3X93Cu0eLq1jm8pUwBYRq671Z8shNXBCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ERHibP9QMJQILSSGgHSESt+DBoGALroNrTEm9U2b8nNR6IPjWyhBwLUNwNeT0x7G/
	 pajmm4WkB5r0FQMlLtHmNoXm0NCYswB/YJtj1UbhJpy3Kbz4gUWht2Ko7vtv+j21Sr
	 ebbg5qisLCCoSaGZgUUwjbOAF3JwHUHyiQwYsIkVg2W9I+p29KEhGvV7SA2SKiVf1e
	 tjVAWzUAbRO9VSBuuwlHfoMc1S6SNab1y+ERInb9eKbWRjT5xMQyh+X3zLXgRhnH4E
	 5CIMs9uUjbAuIgL77GCXzShXKt+eMj9KVKQHdfJpHXIw1DkbrplAweu8j2iPKSigWI
	 gLgtzJlm/7uLg==
Message-ID: <sashiko-outbox-255934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: mstar: add the FFALCON 65S535D Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208073144.2257688-5-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-5-emfox@debian.org>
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
Date: Tue, 08 Dec 2026 07:41:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: mstar: misplaced board DTB rule breaks dtbs
  bisectability
- [Low] arm64: dts: mstar: board uart0 status okay is a no-op with
  m7642.dtsi
--

commit 9fd1b3a8c7eb7d8256619f1d3c639d0ff320478a
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the FFALCON 65S535D Pro

This commit adds the devicetree for the FFALCON 65S535D Pro television
based on the MStar M7642 SoC, describing its three discontiguous memory
windows and enabling uart0 as the serial console.

> diff --git a/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts b/ar=
ch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
> new file mode 100644
> index 0000000000000..866d9db24c332
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)

[Severity: Medium]
Should the dtb-$(CONFIG_ARCH_MSTAR) +=3D m7642-ffalcon-65s535d-pro.dtb rule
in arch/arm64/boot/dts/mstar/Makefile be added in this commit rather than
in commit "arm64: dts: mstar: add the M7642 SoC"?

Because that earlier commit lists m7642-ffalcon-65s535d-pro.dtb before
this .dts file exists, building dtbs with CONFIG_ARCH_MSTAR=3Dy or
CONFIG_OF_ALL_DTBS=3Dy fails at that commit and breaks bisectability.

[ ... ]

> +&uart0 {
> +	status =3D "okay";
> +};

[Severity: Low]
Is this status override currently a no-op because uart0 in
arch/arm64/boot/dts/mstar/m7642.dtsi omits status =3D "disabled"?

Since a missing status property defaults to enabled, any future board
including m7642.dtsi will inherit an enabled uart0 unless it explicitly
disables it.  Adding status =3D "disabled" to uart0 in m7642.dtsi would
make this board-level override effective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208073144.2257=
688-1-emfox@debian.org?part=3D4
