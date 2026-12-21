Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894071;
	b=Oyr3wUm9zXgetAoLfGhp3XTSGv5CLC5vFeFt1qoUpcP9M4sXT8y3/UJ8bF+wytxgN0U4
	 ZNmysyUxuBROuWJ2gYQuWjyST3K2dkaCynZdRpWTfwIXJXfVR68nq5hRg4AR2UsUNG4z/
	 uASyFaATPj9ztlNQ+oNrNWjHtWC49yMoyCayXWtdYGYFpHgUmr7KYBYFFANXe3+SlWK5/
	 OP1LEgWTeTxVFc3r1+bJfxoGcEcGcOc08Hoq8rjaA3GzLmWViY25Nya/SODkmKcPPrfe7
	 wHsHKN2ZADqpS5eapplKYKcQjqA9mI/51S4bzxhNFJKaY8Qne3u2JkpXyTih3vM2Cfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
	b=ls6QQ1xDO7lQzAkk0SMe+QO9o0er4WN0qdwMPJAhRAWdPJA5why40anFOpGT70yDWfcU
	 OBU/u/BX1nR4Xlp+0ISyZ2X849Jed9W9/lSMzIxsuO4Db7tbf3uoK7vO2Ot6HIJpguutx
	 j/0YNOtBoYd+55qub3HFNlzkLBTT1K/TvcD0TEMCRwfOYnzXge5OepqKb9mDx9HLtMBn0
	 L2PB+XCoRayKu8H3UgyVaQnr18EbqgZxJR1cOD3juedCxUc1cCpaRJUMMCgMVwnfTP2+o
	 MXoQg5VKs/7ago5GuntKIBBJkXTKXzDHXs9b6Na4ouJM2gN8yhfx0sS2EDapUAw3zpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IUBxBgSB;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24274606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 23:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24274606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IUBxBgSB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso49684966b.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 15:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797894068; x=1798498868; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
        b=IUBxBgSBD6gF4agg1aqYLsk/96lzz5syqaLgz/Rt6Z7TuK3QFHkEludVhA5nML65ve
         2mO7p1BUEJkZIm+25Rq2+l8whwdzsczjXK67MA3IouQW0RI55SwdVPrgdopb9KBc/Igp
         BU2MB0fvVlDJJdv2+QfoTbAUHv66xm6IuEu+8dpJX5GB8x6/j4g4qPaTZDjlggD+LArb
         j489D13+zdCgVaUwKtW5fs4153DNMRvSCsMwApYJMrgpUMdvjP1KMv1lEy0/aihCQYpA
         DpD/hdRmx/r6OWa+lnIeKVTg7J4sS44ByB+puJOnglOuZrx1rCTCKlJJGiJVqlfHY2xT
         Dqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894068; x=1798498868;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
        b=n+LJPC5EI8jkvCq91uTnJccEzbnsZ/ZSjaVWZgSNhPOzbGj1dXMLB4ch1iHrpOsWtO
         SdU7hQZlKdEw5jXI03Uwb/E910rhvBcO+GR3UwRI5BCYa+8An76WtVGvP+lVe58pnKsv
         9Cu3a08oEPcghg0DkXBZkNNNy7gPCLujNFJ2kbztYaciriqYb7kAeasLZ+y5kFnUo4j2
         Lb5fzpI28m/DW9OavDhgmK8DY7nj8hjZaqkHo2szPAre5nQwTSbYNwcbWqi5tgcjnW0B
         eDEUoPhl5TsYgrq2IvRodOsRZD/kYUllZrp5y1oc176V1wJmPAN4stR+BNLl2by04q9z
         AiYQ==
X-Forwarded-Encrypted: i=1; AL+hErEEcyyk2Y4/K638FY9q53HsuYm10Qih78cqwL/AxP0IF3OyWiF3B6UH373Z3u5kAwT5Dz5Qwhn58uRA@vger.kernel.org
X-Gm-Message-State: AB4q+uHgihlnWdpagDZvWU423x4PGGTu43vg8hPQQxZJSMtuRCjnkVda
	peHg2IFiM01oi3wvrjSiMwgwVms4seu1sAfvGxDFTw9wWg+1nere5gVvDoYdn1A3KQ==
X-Gm-Gg: AZFdTZeBFvRdvXVAqTWljluiy9iIn6FdQzkSTCiLyTSMYwp6At3qO7CoZHgOgh5m2VW
	4lB63icp5R3yG5jYcK3SxnOaO6lHlSz8IqYPACGcYWLUMEiYhpWaSxxTkPan/TEkMn6NWoOkrMy
	ScT/pAxtrs2HI2iIvAf4zn+vM7Ha7GGEbl3tyC8PMmp26OO2385LYb5PIiB8JDIjPp0Tk/Q14SA
	XvOY9kHfEAiocqEtZHVzevx2sba8FtOXoOlCx5f/eYGtlFs2M9QFG1KvklbClVKZsZ2AkVNZ+97
	KH7QbdwkNzGTZ0paAwLBYyOJXiHMrk1WlUqyZRWgjF05cIVD3dSTbUPIRaTapKZz5OS1dwHMsKS
	zwQbqnTaz18mmDk3clpEPi3wqIOenX5TFYS23d2y2MyEvgUIYLEVgKwy/PkNOCxTKp5gvfrdcKP
	jVjf5GFPpaKnNKsGXPw9AMLvP8hh15zDioIHOfj8opC5lGf9NjxhCmKpZkXbD87kdnU6wdTd8UE
	8aEe7x0wEIvs2whnpDvREPOV4xH0wj/51De0aac/EsZR9EnhpzgpKhTSwSgDhtaiqCycI7gCFOt
	sgnnLHgcai+gF9zBgw8CccAuGsLkcrZpyJZd0vLhj8EehRUNKPsd4rmnfLNYmZSr4G5FzXifZ9x
	kxCF/CDP3f7nYLTU=
X-Received: by 2002:a17:907:9627:b0:c55:4b52:67ac with SMTP id a640c23a62f3a-c599c6e13b4mr598305066b.42.1797894068476;
        Mon, 21 Dec 2026 15:01:08 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm198031066b.64.2026.12.21.15.01.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:01:07 -0800 (PST)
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
Date: Tue, 22 Dec 2026 00:01:06 +0100
Message-Id: <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
In-Reply-To: <179787964602.3147.1865819792049186051@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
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
> - [Medium] In Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml,
>   the SGMII PCS used by the PHY-connected UMAC is described only as an=E2=
=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus. Each internal SGMII PCS is described as an ethernet-pcs@N child
> of a UMAC's mdio subnode. An if/else on use-ncsi then decides whether
> phy-mode, phy-handle and pcs-handle are forbidden or required.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..29e0277af8c98
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,151 @@
>
> [ ... ]
>
>> +    patternProperties:
>> +      '^ethernet-pcs@[0-9a-f]+$':
>> +        type: object
>> +        description:
>> +          Internal SGMII PCS bridging a GXP UMAC to an external SGMII P=
HY,
>> +          accessed through a Clause 22 register set. The internal SGMII
>> +          PCS used by the PHY-connected UMAC sits on the NC-SI UMAC's M=
DIO
>> +          bus, which shares that UMAC's reset. The NC-SI UMAC's MDIO ho=
lds
>> +          two SGMII PCS.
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
> How would this binding describe a board that uses only the dedicated-PHY
> UMAC and has no NC-SI wiring?

Already answered in the previous revision, there exists no such board.

>
> The PCS for the PHY-connected UMAC can only be described as an
> ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus has n=
o
> node of its own.
>
> The if/else above also requires every enabled UMAC node to either set
> use-ncsi or provide phy-mode, phy-handle and pcs-handle.
>
> Suppose such a board sets status =3D "disabled" on ethernet@c0005000. Its
> mdio child and int_pcs0 are then never populated.

*If* such board would exists then, this assumption makes sense. I believe t=
hat
I have described in cover that this layout is a consequence of the "weirdne=
ss"
of hardware design, i.e. the internal SGMII PCS instances are both reachabl=
e
only through the MDIO controller of the second UMAC block.=20

>
> The driver in this series (drivers/net/ethernet/hpe/gxp_umac.c) looks up
> pcs-handle during phylink setup like this:
>
>     umac->pcs_phy =3D of_mdio_find_device(pcs_np);
>     of_node_put(pcs_np);
>     if (!umac->pcs_phy)
>         return -EPROBE_DEFER;
>
> With the PCS node never populated, ethernet@c0004000 would defer its prob=
e
> forever.
>
> The other option is to keep ethernet@c0005000 enabled and give it a false
> use-ncsi. The driver would then register an NC-SI device and call
> ncsi_start_dev() on an interface with nothing connected.
>
> Without use-ncsi, the node would need a made-up phy-handle and pcs-handle
> to pass the else branch.
>
> The commit message says:
>
>     The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's
>     reset.
>
> It does not say that every board using the first UMAC then has to enable
> the second UMAC and declare it as NC-SI.
>
> DT bindings are ABI, so this layout would be hard to change after merge.
> Could the MDIO bus and PCS be described on their own? Another option is a

Also in the prev revision I answered why it would be worse to have it model=
led
like that. This whole remark is *not* valid given the actual hardware.

> schema that lets a UMAC node exist only to host its MDIO bus, without a
> netdev role.
>
> Neither of the later patches in the series (the driver patch and
> "MAINTAINERS: Add HPE GXP UMAC entry") changes the binding layout.
