Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433494;
	b=LVZ2xHEoaGbVV19TPO2KWfX/TQRhvoyTjLz8q/kkApPKrg6r6KaVepx+pMVQBeg+Ise4
	 qYXu9MmgbMDipCRYwWu+RBbUA6ByRceX8Imha0Cs3fDjXWBZUvzg9bqFoXRgW8/pG8UdU
	 HVsyVkfamkt35qZ4hvdYfYQ49K1I+JWD2tJx5U64vKdNgAaNII1MapY5Y+0HMQs1HwXu+
	 HsR7w7D3DfBk4hH9ieul5JXVzI4YRRpNeE7+YhRRudBD4XPx4mLeQYQ1a+kpNumT9NLp8
	 wfP832LZXED8pWaxLCIW0C0fU6c6CDH3VxgM77EIDoGpbsAWmU6R9fXGeCPgeKzYREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
	b=yDgeHrsVkzob0pjwRKDqnXwmTJu2gLUS1NQIuwoYIDf/gYkuMf/mat0cAzqnXVHItIju
	 qsaUq9AIv/rRwnmFn3CFbYI9USPjJiz4B9ZkKUGr5oUjfcErqsfvfeEKqKATxa8DXrN1j
	 7BLiF5ETfnHeVLMGgvktWgzP0bN8d7U2LegedDod17PIxOHO+ho0YG2DOtS0XZdrV4ejG
	 zoyOn6bsfmmxtlT/Gii6y2mrb3GuJE9WU2KzC+FOTe8PBkIB4uTz3AQVbyKXaB1RMY2xu
	 yRrYQ3UvpL+y9//8MdnJTiuTXY0la03qcLrlasAQlG48NVqkTZt2i1kqQrP1S11b7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="TTcTu+/b";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E999D606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E999D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TTcTu+/b
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3edaso94796f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797433492; x=1798038292; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=TTcTu+/b0nhyvImLIN7FXcIXMgx6yGI8KY9GhtfgJxYpdCW2kdpY/A9GNnkkUKx2mo
         aSRIzbvxLrq5+xJTjUMeMY7E3BCyJtxPHB+IiRkGAC783otpAt9bje7oIlk/lSK/PQYb
         ok9QfduzVCxTWOxXKLT4c4AUcnBS3aj8fbdWyTrEGQggT647vZ6Mq+GLmrtIvA16mc3P
         SSJmpbn1/KxNhaYZl2xr7nWB/4/IDC5YFz6kmMCwQEIYGNz1WwtVHwGL6kN/GI7DoeF3
         LtWyRSR2kwwOCzWEMZpHAgQvXt/10ra04DDhMgfv+GduFmyj9x8QGN/AX9xAQSX5hEub
         7ufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433492; x=1798038292;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLEhzGhD3+5oZ9JyoDiOeqbpjUZTbVoQrmVmtRojHFk=;
        b=iveJPIzJjZJTwiYVd7il70/wj9h0Htd+pxp9VSXionE3rUxJbAOJQ7BBjQ8vHAv/mp
         jbMkHNQwqx5fFbpzfHtGd0pb8QNfO2Uxy8Ja8jrGP2InlKl7JQQDoHItNUGsm+1Z2rqH
         CkonqxhNvZeMvo+w7rGdrjjJiOpmp7zBiFvJrjHygiJ0LR4uZkv0wtgR4qi+l0S/YaVV
         3MCs4q+zkNEJisMnqvMEFG8olJ05tSap0Cn5UQ54kl9xINr7kpwmWJxpq76dU2ju8m8R
         e6R1AzIofNJVFoRWUfHzTlcvEsmeZRHhM7PZgHK0Co3SshUZNUPo5eZgnsAlCeH79iOB
         cj7g==
X-Forwarded-Encrypted: i=1; AL+hErG41PUB5ouvgIOjSamwrDzA6yDpgCcnV1mhUKERV2y9y6g/LRcnrlFv2Nkf15YbMxRczCi7UinfOqCa@vger.kernel.org
X-Gm-Message-State: AB4q+uGMZutHuGBp9o2g976AozEoETjPA0UHUNF3AXEUXV1exZGImI4m
	+4u+8idlJOYAfcaWw4wUZd7at77pPgzgRGTgEx6rYLS3oFXWRfD8giXSdz6oQOt0og==
X-Gm-Gg: AZFdTZdK5bZwi1EafntVbHTNjWZAycsDpsG0wKg/5Y5CThu4tKDfuSCSCDsm2Ld6FTk
	entu05X5VV+Ae8tBHx+WFDVEWHmu+CuY9T04LZ/5UgeU4SQEDccpN2UUn1Pr7wYUKY+/7FR+C2b
	NOTnsyoD0jifPPYZXOV4sabT6YBcHH0y38vzwvwu2Fs29YxvkCnKKpTW2JGXXQ1A1qabtElEA/m
	4dxCjLHri+U2q7L29Gt3TAvdhDtdylWsxRLjPYiH3xwvxZI4BuRMf2mymtOB9Q3i8KXNy/wTGt/
	Dbf2JYSKiXxHCRtAcKh8bTbsffQ59q2vx3Jmo6naWGVz3TmH3kMHgKNrOjSqm1rEPdLhJkzOwf+
	gbeyNl2nGv/Dpsssp4t6Fi4MMB6oIvuxfdvS2CJSDzu+visrFo+x7sL5JOvRdvQcHr8Nh4oZvOf
	lNGgTwgbXRgvGc2sUccrfnajSD63LrGkZPYPMI/NA0cBQ/aF8RJpUl385TI9Md2c5glHre1/0Sd
	AcBOiGsGaF67tqOpt9rGjWqdfXlDNod42MzJqY+vjiYCNP2SJOp2cCr/eQNfCySr2cOtlGwWahD
	xMiuayZHGfl/tSmzgY64FLkmFVRoG+KZxte6B7vy99TYYiNf+m8aotJVjXSLEQI/tMZUg5WSePz
	VbA==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr601698f8f.10.1797433492146;
        Wed, 16 Dec 2026 07:04:52 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm5950153f8f.54.2026.12.16.07.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:04:51 -0800 (PST)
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
Date: Wed, 16 Dec 2026 16:04:49 +0100
Message-Id: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
In-Reply-To: <179743125681.3136.18174532911063210337@kernel.org>

On Wed Dec 16, 2026 at 3:27 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The binding in Documentation/devicetree/bindings/net/hpe,gxp-
>   umac.yaml has no valid way to describe the UMAC that hosts the shared=
=E2=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus. One UMAC connects to an external SGMII PHY through an internal
> SGMII PCS, and that PCS sits on the NC-SI UMAC's MDIO bus.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>
> [ ... ]
>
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
> [Severity: Medium]
> How should a board describe the UMAC that hosts the PCS MDIO bus if
> that UMAC is used for neither NC-SI nor an SGMII PHY?
>
> This block allows only two forms for a UMAC node. Either use-ncsi is
> set, or phy-mode, phy-handle and pcs-handle are all present.
>
> The use-ncsi description says the property "implies that the physical
> connection is present and should be used". The top-level description
> says the PHY/NC-SI split is only "typically" the case. So boards
> without the NC-SI connection seem to be expected.
>
> On such a board, the second UMAC can't truthfully set use-ncsi. It also
> has no PHY to point phy-handle at. The only schema-valid choice left is
> to disable the node.
>
> If that node is disabled, umac_probe() never runs for it, so
> devm_of_mdiobus_register() never registers its MDIO bus. The
> dedicated-PHY UMAC, using the driver added later in this series, would
> then hit this path:
>
> drivers/net/ethernet/hpe/gxp_umac.c:umac_setup_phy() {
>     ...
> 	umac->pcs_phy =3D of_mdio_find_device(pcs_np);
> 	of_node_put(pcs_np);
> 	if (!umac->pcs_phy)
> 		return -EPROBE_DEFER;
>     ...
> }
>
> It would defer probe forever, and dt_binding_check would still accept
> the DT.
>
> I couldn't find an in-tree GXP DTS with UMAC nodes, so I couldn't
> confirm that a board like this exists.

There exists no such board.

>
> Could the binding allow a configuration where the node only hosts the
> PCS/MDIO bus? One option is to relax the else branch when the node has
> no PHY. Another is to model the MDIO/PCS block as a separate node.

Modeling MDIO as a separate block would be worse IMHO, since UMAC block
and the MDIO share the reset line.

>
> The binding text also doesn't say that one MAC's PCS can live on the
> other MAC's MDIO bus. It doesn't say which ethernet-pcs@N address
> belongs to which MAC either.
>
> In the example, ethernet@c0004000 uses pcs-handle =3D <&int_pcs0>, which
> is ethernet@c0005000/mdio/ethernet-pcs@0. Nothing references
> ethernet-pcs@1.
>
> Right now this relationship is only described in the commit message.
> Could it be documented in the binding itself?

Sure.=20

>
> [ ... ]
