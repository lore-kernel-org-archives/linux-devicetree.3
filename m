Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070135;
	b=wcj8mzXGrO5xRiBw353EBmfqJzYhxYeRUCYFORZjncu+EHTafJQj5Mbht/xblAhaGvsv
	 f5HQ0jzq/ZNdKmRAFFHwFKrWKZZVlIHYNzcZXy8ft2jIHoC99/ux8hjkHMi9EQes4H3uU
	 ws+vG3/T2hHxdjt3cX0tgzw45xOVBPvjVJKdy0DKnKuyLyNpvO34rW5urIZu5R3U7Pbov
	 ftMx4BnUfh6RQaRLp0YbC+7RhAh/wBnXiONauRX7V5nRJb/0RE+MzHLk2K8J89fnYrIE7
	 yWGKBJR5h2YqwiGqfdRgaxeDfUqvYFF2M/293+Iu848SN+HucTMc+lYB95F2rQQImkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LATyCc8d42uTnzhfXz3UxIpMditz6SKbm0d99bFM1KM=;
	b=BucRJaELb09egT7KX63SCnS6GQ5Y470oubwfNVD+0d/zCH9FaqombDTUu81UDARnjcXv
	 /6DVYBr1DywIqywJx3l8C+RA9q5vM2KzmT4sSswjaHi0McQpC3Vo8/vmbinGCgb6114B8
	 jbVufkT5PcxEk/DqTPz6L5L1D8icreTd7vMTuFPyCpCEJ+rmgG5vH23LkmGHeHpgAlMPA
	 R9kZ9DD45qKKPd7AXYzh0dZQhREv4XtpRPODlW5mijeBLszymt0am+HY5sxj6MKIGvAKR
	 YkdYTNDEiEhbYVeLJDYh7kqQdt4Voy4lLRwBMyXoKoWJ+L/6D1KeiCikUraqNApV91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaZlMb5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC1606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaZlMb5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8461F000D9;
	Wed, 23 Dec 2026 23:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070135;
	bh=LATyCc8d42uTnzhfXz3UxIpMditz6SKbm0d99bFM1KM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QaZlMb5geA1k96u1kh3rXNYu2ygn/yDK2VCczz+pqkDa0qpXY2AE7p/aOhiVkI5im
	 OgDAV/ewfzUSy5Eyx3SG3Ti//YlAD+fsy+X4JdXI9vJvYJyUJVjvKvnpkLL2+fU4Vb
	 gY4Yw8xr8Xcew5GtA6wj8XUVWg8FG676e7RkPhJ1+RilnjTu9MGU1CWHB0hgvQivnD
	 6yx1QIPcmzU9BKQMwoFIgkkTtJC+OAOW8u31e/ny6C6IV2xSmXvaSIOUT1HEMnnwKo
	 GpqdIZlaLQ0QDH+Jrtvyv0dLQlDOcynRQavY+aaOfRrFBpvyxjm/vGKOhEH2QjZpQN
	 1DQOZuQzVOiYA==
Message-ID: <sashiko-outbox-286660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make
 Bluetooth address unique
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Martindale" <wmartindale@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
 <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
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
Date: Wed, 23 Dec 2026 23:55:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: broadcom: custom unnumbered bluetooth alias violates
  DTS policy
--

commit 027e1e20b7ac0efa8e300b048d03e1b5f76109cc
Author: Will Martindale <wmartindale@gmail.com>

arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique

This commit adds a placeholder local-bd-address property to the Raspberry
Pi 5 Bluetooth node and an unnumbered bluetooth alias so the bootloader
can populate a unique Bluetooth address.

Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ =
[1]

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arc=
h/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> index 6c5bd1016c5bb..aab52d53d0a0a 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
> @@ -11,6 +11,7 @@ / {
>  	model =3D "Raspberry Pi 5";
>
>  	aliases {
> +		bluetooth =3D &bluetooth;
>  		serial10 =3D &uart10;
>  		wifi0 =3D &wifi;
>  	};

[Severity: Low]
Is adding the custom unnumbered bluetooth alias acceptable under Devicetree
policy?

Documentation/devicetree/bindings/writing-bindings.rst disallows custom OF
aliases outside the standard subsystem-generic indexed ones.  In addition,
of_alias_scan() in drivers/of/base.c requires a trailing decimal index and
discards unnumbered aliases, and other in-tree DTS files use bluetooth0.

Since the Raspberry Pi 5 bootloader relies on this unnumbered alias to
populate local-bd-address, this would need explicit Devicetree maintainer
acknowledgment as a bootloader ABI exception.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-rpi5-wifi-=
bt-address-v2-0-59039f70c480@gmail.com?part=3D2
