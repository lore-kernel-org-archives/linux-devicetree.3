Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875791;
	b=e4dEKCtY+1VY77j4LMHIPtz+gfm11eJoGmMhwD+58At5hol8h63EDHDBRCZVeMwtazkR
	 88i9XOHbDpx6+9R+9VT0e4HYLMIrgm7Ebjig9z+ovxNKco1V2e9xR3K3V+gczcDB0PLy0
	 hR+rZkPvolM8oxnEv7ZyBJVorLjTz1v4hjkkXtI9BwtbqNcuzqo4/4JJYIHtL2W/Y4E9o
	 Rnc8iMTiiNvAcxoukijLacbhJx80pSVsIYyEY+ehThswGSuwHFjb7Z/I5mgsPO/Jt5uWU
	 +NRukgO1HqpKA65mrseUtTYa5W9LXobq5q7LmyAVEMcpUSZu/V7bH1Iwta2d1E8zXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a+E4tEmwe+VDMEsJCs1FtHz66juM+7/TJw04Axjf2pc=;
	b=proXd2pZU02XQpJ3/8YoFa6tIxzPv1gNh1BlV7Cn5LIb6B4BPRLQp7bNaiedklKmgzJI
	 MRCplXIYOr0EjKa7iChVLJ3TFSLV1m2dB0o2EvaX5kP4oA8Rp4PbVVivct1sjZYc4ZdRI
	 t9C3KBCK5UD9t7OwjHgvSs0L7Xxe8jK9BPOx5+kkqcJWuk0mOpJbddMjnNbe5Q9rNCU9j
	 J97QZRkz/spAS4S5PdwLtgiJ0LmgigqQcdmI1/x/GlK6Dni9SN+fFNaKuuAVDpXdQgO46
	 xMh8bBGyE6ucgGC/WmH1OHJtS8GSsdJjE9EUrDLdtWu0hs+VK15teMVDyUBrEBkemRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2lffmTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2780606A699
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2lffmTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B97A1F00936;
	Thu, 10 Dec 2026 04:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875791;
	bh=a+E4tEmwe+VDMEsJCs1FtHz66juM+7/TJw04Axjf2pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2lffmTHNAAPRQ0ivAhniDUcFxSxxNAwnpxe+e29b30At2+KV0UEknRmF1RCHl0Py
	 pQWGXzJ9LO2jAk7xLnJlXNv/FAnR7o97W+eQUnNUN0urGqFf4UcTmDlB5IRxTxWCp0
	 ZWl0nyY0o5IDlIoi7osH0KhtieKkwYEyKAIn3yWdNQZPScoAbZ3z9EaJaOG/55JSlh
	 Ch1LAb49TSTmHXurfmAb1NJwgyDDfuxVnB1LBIxT8sPxpZ609291+5xdKlA+MTEPQy
	 t4TcXYPmK0My0SeANUqfyyX9Ij//+Arxam8q7HmJmPbUKyE3UyJlvK1aDsfI03oTEU
	 4vvgSFGJxWVjw==
Message-ID: <sashiko-outbox-260147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 17/23] dt-bindings: net: aeonsemi,as21xxx: Add
 AS22xxx Ethernet PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-17-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-17-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: net: aeonsemi,as21xxx: firmware-name required
  for AS22xxx ID
--

commit 11ef56c363e7ba3ee085174bbfef39133cfc11d9
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

dt-bindings: net: aeonsemi,as21xxx: Add AS22xxx Ethernet PHY

This commit adds the AS22xxx Ethernet PHY ID (0x7500 0x94a1) to the
aeonsemi,as21xxx binding, requires firmware-name for it, and drops the
stale 0x7500 0x7500 ID from the description.

> diff --git a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml =
b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
> index 69eb29dc4d7b8..14f4cc96b3577 100644
> --- a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
> +++ b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml

[ ... ]

> @@ -73,7 +79,9 @@ if:
>    properties:
>      compatible:
>        contains:
> -        const: ethernet-phy-id7500.9410
> +        enum:
> +          - ethernet-phy-id7500.9410
> +          - ethernet-phy-id7500.94a1
>  then:
>    required:
>      - firmware-name

[Severity: Medium]
Does requiring firmware-name for ethernet-phy-id7500.94a1 reject valid DT
nodes for AS22xxx PHYs that self-load firmware from attached SPI flash?

Unlike AS21xxx, AS22xxx keeps exposing 0x7500 0x94a1 after firmware runs,
and the description still lists attached SPI flash as supported for both
families.  A DTS node for a SPI-flash-backed AS22xxx PHY will therefore
fail dtbs_check unless it specifies a bogus firmware-name.

Because the else branch sets firmware-name: false, simply removing
ethernet-phy-id7500.94a1 here would forbid firmware-name altogether.  It
would need to remain optional for ethernet-phy-id7500.94a1 (or, if AS22xxx
cannot use attached SPI flash, the description should say so).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D17
