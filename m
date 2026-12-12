Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043711;
	b=Zp0C81ylZdDwiWMBlS9i27GT6T3xt7ZgHEPgciwN2j0GuSycAoE73+HGdQbbtZJvyFLR
	 ab6Yrr2y2qZb56UvgFQCYgp+SkinMjDrC2qBUzmElhQosuvZie9zRQl0lmJg99vBVE0Kt
	 WMsv3hx1Q4UKMLjstRHdc4T5eVhtnN7DKca8SZ0GLnwaj1csc2LcWC78ZcIY2iwRErIDf
	 vFHDUlKOCOwaoN38NTks1Ido2q3RPAxhXPUrSKIgWoN23p4JEibH93KNnQNBVwTipnOHS
	 /G/i/b6F8EK0YfqkEEtPdlkDXe/y/B0ABsRYtrlWJL5j1vxd7msSaUsbuD40M9uUf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Em7lIEdFLKbDgr8YnpN9mTH/1NDxshYIenAHO+mVAUg=;
	b=UCVSxmm8RMTK9SgUe1m7aSOCYjWuLExUCLTB6Pnv13RohkSNg91z+of5gPsnO9D5H5x1
	 KeOysHym9yck7hZFBcLxXtq0l0SleWxSylMXXFSwgi1v1Xgl9z1W6TyUIxrF4+ieIjx30
	 AiXtbQDs1Z01pxDOklE9311eF5bHMP+xayHxqUNtV2sFiJDVk6pn4E7G6DE3J8KtK/aai
	 aXihPEkYqwCIz5R/QzhsJKIiJqXJRoSB9M/ZXkzGy/WhNbqREApPq0x2uNCquv37G8ntn
	 sKoBTPe2YrRZG7rO11My7rjNt5yrlAn1UAZJ5UemOui6ptgrN2wDAoRs01FQbyRLqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1Mo4kET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7727606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1Mo4kET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8E01F01562;
	Sat, 12 Dec 2026 02:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043711;
	bh=Em7lIEdFLKbDgr8YnpN9mTH/1NDxshYIenAHO+mVAUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1Mo4kET3zOvEWgNxtI6hbTb+Hy5DeoRiQa9UvE6OMlaTVExSWQhArQJ4JegAj0vn
	 kHerkBuSawunXY0nFrF5yuZleY7mooeBaYHI5eQcY77KuteyDtjuuKB0iBNaymF/ne
	 3EJu4KvY29f4TuL0WLeyl3S3yQU1BAe9AF4kvdVQO6cGZ04dQxSIRl6krh0KyPk4hD
	 mEkwLfXcZyXx7Oi9VAZOr33NKLJRAMbPOwAkU9MofUGLulLVOi9waAn0qMsz1GG7zA
	 RypuqnYMYfHDhF7NLXLS+D7wVLYxkpRx26JkESJbIAkepYoMT4B7Z9v7IkCmlGezFC
	 JY6RKfJ/tU8yA==
Message-ID: <sashiko-outbox-264902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/11] net: dsa: microchip: support Ethernet
 register transport
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-3-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-3-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: dsa: microchip: prepare_setup() callback in ksz_device
  is never invoked
--

commit ef5b59d1787bcd4d6786ba7871af2880c2aeeb67
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: support Ethernet register transport

This commit adds per-switch prepare_setup and management_rcv hooks to
struct ksz_device and wires management_rcv through ksz_tagger_data so
ksz9477_rcv() can intercept management frames before tail tag decoding.

> diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/mic=
rochip/ksz_common.h
> index 76f08e4dd9235..d50d5ca55e0e9 100644
> --- a/drivers/net/dsa/microchip/ksz_common.h
> +++ b/drivers/net/dsa/microchip/ksz_common.h

[ ... ]

> @@ -235,6 +235,10 @@ struct ksz_device {
>  	bool synclko_disable;
>  	bool wakeup_source;
>  	bool pme_active_high;
> +	/* Optional sleepable transport setup before switch configuration. */
> +	int (*prepare_setup)(struct ksz_device *dev);

[Severity: Medium]
Is prepare_setup ever called anywhere?

Neither ksz9477_setup() nor ksz_switch_register() invokes
dev->prepare_setup(), and no later patch in the series wires it up.

In commit "net: dsa: microchip: add KSZ9897 IBA transport", ksz_iba.c sets
swdev->prepare_setup =3D ksz_iba_prepare_switch.  Because it is never calle=
d,
IBA hardware validation and warm-reboot VLAN cleanup do not run on probe,
which can leave standalone DSA ports unusable after a warm reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D2
