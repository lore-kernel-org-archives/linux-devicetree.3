Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368427;
	b=e1ZcJyXO4sge9fSf98t1sWcFvJuoOBVOsqw7KqxHwBq4g6+iyKJZ9mXJR5cg8GO1EtBv
	 EynO69GwzybZ1jiTMp/ywjZaqZ90uMxS0nJjEgOrfyl9IfMmPLBcfc5FXEk64l4IBaDox
	 dalFTMhU54h2wzasNT/nh5n0cqImZiw3bvv97A1bgosYo80NdrxFBhkLEWN0KzvFQtz9O
	 Iyz8/UcRqCPiv1LIZf9RdLrynrn0PE/ePDnU5VKJ6hzlR1ELGJf21f59cc0NduZ7jLW1s
	 0PeRYUYaROQPyL/xOmFnW6xqzb6lXnoW0ZK2NGWtCCScKWt3ve4KX3DqV6rF+V9Itzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
	b=TCsPOKmNX99qb7EHX7vk/8fIPnXWm31ZXvwESdKVU1qKNaJDifXXrbsFDYKslx0/H0CY
	 X5Fs9g2WdrieW+7gdm8mRD4wAv6erKE0J/10AMvcwcMXM9yCaMeQTQjT5FNyII9qTbZkb
	 RVWrYr/i8bS2Dp6HR6miKZIMiYzDDXh4wkSFfw0D+CyUy54CxS1FXF8Nc6ghThBGPCO1l
	 CFuIYGf6vovZvzLhfDDKoXLi9vmVZnSbPBP3z/LbP9xlTkQWMfVZjsaAzPgbPKZ5jifWY
	 tcRsYmMFFWQhCUEaLw7xaiEKSv5SxntU3SplPRIA7J2maE6h3HJmz8VpTJBnqiNs1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FDD606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FDD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso967521f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797368425; x=1797973225; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=Bhgk0HJyG2i0amyYpnsyJ2ZYHRjxZH5h5VI0zb/RynIJLU1mqdQJUZQbu+2YrCKVlJ
         j09winCQKoC9plw5hLhB7Ww0pTyYvwL8maXywXZqLCeKaqF2ANOqAYlQU5c46vj9BIgY
         AWrAFid/EUcwgJhIHGeUB42Zdkr2bIVuqgJc/4zmG04g6FDblliXXxAO2jFYBmEGmVdK
         TmRTpHcWNAV7ynarJZHWWFsP7lLG4GX4mgObbXdx4kaXDmzl7vGtlWq8hBPGuMg2hHz2
         FUUMrE1LD3We3FMf6bNsxPxGAzLbgb4dAPt5ZUKDW9/1ZDsCWL2foOs4AVbM+InhF+3m
         32Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368425; x=1797973225;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=POJrkx9YD6UWew6NueXDV2wS7a93ovrzLN2QjUp94sl1Fp7wjgLryMajyQMNRrD7GK
         PenN4Fs9CQMl+9VWE/QYjk0I51M2RZN7Vj+K4M+hujPXRots2EPViJ0zuYYjUES/bJfM
         gSjgWxW6rewjKAd6zdQmIK0X/yxwWWAPiR1Tm7ICB9o/ygNPol8ZylWoSuFPachnglyn
         gSnZXxzgbcTpZX2RmcIhZVwOlYAvZ5Hnc6TogJ1hT3OEavo0U9qfnxh4i+W2i6vGjJdz
         A7C0u9hb6+iGGhDYTL4OOoyzoZEIlvttMvsBgtWE9AmrxjHmSZaf6ZwolZHwvQ+imJAT
         bvsg==
X-Forwarded-Encrypted: i=1; AL+hErEQpmamFZv5gXsFZuNlnhy9itTN/m86zOH6mMU3r6aUkSA8EI6g9XPoHEeIxdPLqd+kpjwFTJwoSrfH@vger.kernel.org
X-Gm-Message-State: AB4q+uEW7ui72EREElJM42iqWI8pVbc0TTrYWIwATkK2GJ618pmezHRk
	r9Y6askGzN/edkq04UhJlluKi5S1nRuf9zEcjDyM0NSrHHsXBoTKjgYvxnrQ8VQpAA==
X-Gm-Gg: AZFdTZeaBLE+gvhI7bSkUXhEkdQwiuiZzyDyr/tqRvRxhRhOGbthYHLrrMzcLUCOFlO
	oxKhiWgAr5Abk51gZ3+GJOHpsH01Tv/673EMV+cCjeu9F8TQUFvqpOSq86YOl00jbEQ4p6GymQO
	r2r4ORhc52zTmtZ66Sq0LlsQSX0m089vPfw8OV2GwdGT00YD/Bt2IvoIkD5+yhG45chnD+5I+El
	qGPM1QBOAjF0DD0fKrVwS/zD30nPP6TBgBpF38bUxRY4EAF5o9nKb5K1uTyFyKm7TkyAcM/9BeW
	OX8vFh3uTxGprcTGX+mhzJUKbwVztBby2kG/iB3gNLAzJwoKcAwejwEtF/5+1LSOkVI8UjZcKgY
	K853N589u2JtUhnBu7seXR1HgPTe3mw0YkVfdAW3KdNI439bxjt3SfjvHoygvOSVdbAfB6ZP1vu
	87AeX/uZc6uA6PaI1TmXhIL3Y7J+OOUKmYjgAObfJKsuBv1l03bsHzP4uKapMBrpoFQFpR1XsqI
	VVaLHclO8t8fRqa9vqt+rFOriMmMtvGMuH8lMbgg1jTPMvSjxdMLPphCQT6DhzY63uSQjVhovF7
	cs5mZXsnR7lmIP/R51KeyJYxOIrVJOXJn+ZsOCZOWQE89CF8HmpKOBDQfiw=
X-Received: by 2002:a05:6000:250e:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4ea7eebc515mr116969f8f.38.1797368425218;
        Tue, 15 Dec 2026 13:00:25 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm816398f8f.20.2026.12.15.13.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:00:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 22:00:23 +0100
Message-Id: <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
In-Reply-To: <20261215-hardened-wilt-936ef44e4a49@spud>

On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>> From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>>=20
>> Add device tree bindings for the HPE GXP UMAC Ethernet controller and
>> its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
>> Gen10 and Gen11 servers.
>>=20
>> The GXP includes two UMAC Ethernet controllers:
>> - One connected to an external PHY for dedicated BMC management
>> - One using NC-SI for sideband communication with the host NIC
>>=20
>> The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
>> accessed through a Clause 22 register on a UMAC MDIO bus.
>>=20
>> The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's rese=
t.
>>=20
>> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 ++++++++++++++=
+++++++
>>  1 file changed, 156 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 000000000000..9cde099faaea
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP UMAC Ethernet Controller
>> +
>> +maintainers:
>> +  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> +
>> +description:
>> +  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
>> +  network connectivity. One is typically connected to an external
>> +  Marvell PHY for dedicated management and the other uses NCSI
>> +  for sideband communication with the host NIC.
>> +
>> +allOf:
>> +  - $ref: ethernet-controller.yaml#
>> +  - if:
>> +      required:
>> +        - use-ncsi
>> +    then:
>> +      properties:
>> +        phy-mode: false
>> +        phy-handle: false
>> +        pcs-handle: false
>> +    else:
>> +      required:
>> +        - phy-mode
>> +        - phy-handle
>> +        - pcs-handle
>
> Please move this allOf down the bottom, before the example. Only when
> something is just doing an include does the allOf appear at the top of
> the file.
>

Will do.

>> +
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-umac
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  resets:
>
> No clocks?
>

No. The only clock (TX clock selection) is handled through UMAC's
config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).

>> +    maxItems: 1
>> +    description:
>> +      Reset line of the UMAC block. The line also includes UMAC's MDIO =
controller.
>> +
>> +  phy-handle:
>> +    description: Reference to the external PHY
>> +
>> +  phy-mode:
>> +    const: sgmii
>> +
>> +  phy-connection-type: false
>> +
>> +  fixed-link: false
>> +
>> +  managed: false
>> +
>> +  pcs-handle:
>> +    maxItems: 1
>> +    description: Phandle to the internal SGMII PCS
>> +
>> +  use-ncsi:
>
> Missing a vendor prefix.

Will move it up to the ethernet-controller.yaml as a separate
patch.

>
> pw-bot: changes-requested
>
> Cheers,
> Conor.
>

Best,
Michal
