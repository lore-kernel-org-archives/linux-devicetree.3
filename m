Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336616;
	b=JpaowBGiF/Oqg1xCjyM9/ctd1JmZkTge3TEK5Z+U0C9WjzmNOPs2BkVehyb1TeXyZJZJ
	 ldYTi/H6hritPQ7AvKbzaP7Iwv/sm4TgsDdXzx/2g8eRcGuGFN0sLfSFuBw5S9H/Gloxv
	 Ss1dGKLDthVikuiF23qUnIZ3O/NxEqs1hl2l5D/YwCvcWsyXGXLVo/9MamIBNwHNQpARj
	 FEfGCP2p32ivddXgNbCHed9RvtZ8C8F3bVN/8A+QJQCG5EVN1JtBX19HhKm0P9LUpTCIp
	 aQ+nNnNaJ/O8/RcmhCjBB8g0XP6s+fVkLe+lN7yFAH5povqrgXbwoiMmG8z+O2cnlJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
	b=n26EFmkPiYTOxMcdcdpZ/kY0D+2Q2C/S3PLxygMs9go6rod/Uej2I28NRifOOrFY0Ezm
	 QMU6h2+vKv2MOT085xVhuquHnBss710nLGwJLNzmIQb8BMgPajnsnhS9ADY8gDOlS0Nn/
	 egE7aDfZYQv8jS/GZpto2o9Uj8aOp/SH/W6CbUVLGRKncAzYACbuyXd+in8BzPEO0Aq04
	 j//1xFAhxbLeDy3mD7rreAtzEVc1WvmysPyNAoPClGY0CrweWSlZrn4nXP4/SoJfDZwFF
	 NPL+tncJG1sTXoqMUokOgwp6zrb+ZqMfteNOogEOinazIS7dGVAoYkuEh5R1Ik5IcVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=X3B+asiJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98364606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98364606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=X3B+asiJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e3b22e971so437979f8f.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797336614; x=1797941414; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
        b=X3B+asiJLW25zdn7/DcB8vitxiPbIxyHp/Qo8eHBlxj3MFfG24WUc7OEu9qOW17mQT
         NyckVVhZHK/9QfAXR7avUoKh9rWV8O8kKpZvE8FlPc7Nsql8TnvPa5H9QdmfybXEOyzS
         kzF1WKt6cxTeAp9xQxMKWR++9FRVnotoPQbEQEDA86fH7XgwhD7jIXojno2XDZMLwF/s
         htqLYds7swmYXr708kkrm+TLz50UWImiMdv+WvuWXaAult4UuxW/WKy0vvTUqeG9DZ4v
         hSj1O1bjVtTWsU8ICJr+vkH3MOjX/cJ5Pe0qoDhYxGybpohu1YSTcYt2lj5A8RjugVHI
         imcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336614; x=1797941414;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNRExZH9viOYuKCs8PHC1NP3InXd1/2egJItfgpcpmQ=;
        b=XFpSWcaiIy0b065sIna5hJHkkdAxpHnKfCQTrd3NSzFJ0x0ALjz3mUqhFMYdSl5vch
         7wzdLFoKFppXjx8XbAnFF+hmCHKLqUmSZ++G+keFHZQu12tHa8+9nj2m7Squ5aK/NhX/
         38zNilNMYCRTnH3APUEX+rdvKjqEOonMaFLv451cqDKaF6iiWsSCsTptnTSoJVVHIWe2
         zufg8f/C+EIohgdLC2X3ArhQ7OWq+8paflS3nyTDu9AYbfZGjOczU3RLHQ3tlDAhI/ML
         7CsScA6oDrDWkjK2N5oms7mvUYPbOaJFv8leWyhoHjRMQa0Wyaga8GqtO4f87/t62TAO
         v5zg==
X-Forwarded-Encrypted: i=1; AL+hErEsRS5fpeQzc7QE/9Hb2OszpVdoHZQgcFD4SkxdWftYn5HMar7tcg4MF8Gk1SVldrgaMp3aIBQ+sScH@vger.kernel.org
X-Gm-Message-State: AB4q+uG18VR1LIN5wIxTlM4HPfJE7G0ePaL5LcmVF0P5cqPIrEPn1E67
	Khwb8tbrtAZSs7zfrVSxyxdQNYGtafrPuGCjFNFlkoKO8GZKb2xaVzP/mGgoMZwyxA==
X-Gm-Gg: AZFdTZf6K0nleteWIRIemZas6hbQnSXWebaazXkSzKRA2ntS1KqQdbcmORC2gxQ3rrK
	3koyux4qh37+lsIZqkrbl7FQg+OJ0unhm0IZ31oWfrljqx2xcId3L1+h3P73juRGigev0XRyrCI
	7bKobtePXdVTJvLRmD/iRIsCBfiRaOAH7e8MPzdhmDNKQK1U0pktlLQP0Ls6u/zUxYz5q9KFaWe
	GIIMTGH+9txkNKGWJg8FCere6jmL/nyBMXnFunWPCHXuE3TdmYVNZW2V9R9xi1120UpvdKdEP9R
	YcITjQaqVpXRPFp+G2SvoZDgsIEcEVBogCeOoflW0Yrlp1Xv+d1gIKq4ZbW9Zb+uaNdNjqGGu+W
	PuCFdtmQ38N0sqb38o4dg/jRB84ayKaOV4LWa438ogYUIuOGvHpT2y5FTbtoQm38JlnQEurpKe9
	eMhi1BhnuOGZmsDSAdqZBO5G3dGBauS+eaaigXCyIHLcjnCcl0PpUDiKa9wXRxJmf+sIzhLsyhF
	p7fRQkMJIzbfOabsJDQ726jZmANHDyjpXP/TuGmK/BDR21nRg50UZZL0yihwP2LdC14TuZw9miA
	gDXVhNjRFH43HHY93ZzFukZYEOQgi3kcgdQ=
X-Received: by 2002:a05:6000:983:b0:4a4:4229:c3a2 with SMTP id ffacd0b85a97d-4e924c51b2amr3746645f8f.11.1797336613620;
        Tue, 15 Dec 2026 04:10:13 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm3041792f8f.11.2026.12.15.04.10.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:10:13 -0800 (PST)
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
Date: Tue, 15 Dec 2026 13:10:11 +0100
Message-Id: <DNLANKE7UPIW.3CXCY57L3WKG4@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-3-a046cb62323c@9elements.com>
 <179729471997.3136.2198034614285024440@kernel.org>
In-Reply-To: <179729471997.3136.2198034614285024440@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e(s) to consider.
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
> - [Medium] The binding sets up a dependency between the two UMACs but
>   never documents it, and the schema cannot describe every board that=E2=
=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus, which is the BMC NIC in HPE ProLiant Gen10 and Gen11 servers. O=
ne
> UMAC uses an external SGMII PHY through an internal SGMII PCS. The other
> UMAC uses NC-SI.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..9cde099faaea9
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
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
> [ ... ]
>
>> +  resets:
>> +    maxItems: 1
>> +    description:
>> +      Reset line of the UMAC block. The line also includes UMAC's MDIO =
controller.
>
> [Severity: Medium]
> Can this schema describe every board that the PCS layout in the example
> implies?
>
> In the example, the PHY-attached UMAC points at a PCS on the NC-SI UMAC's
> MDIO bus:
>
>     ethernet@c0004000 {
>         resets =3D <&gxp_rst 2>;
>         pcs-handle =3D <&int_pcs0>;
>         ...
>     ethernet@c0005000 {
>         resets =3D <&gxp_rst 7>;
>         use-ncsi;
>         mdio {
>             int_pcs0: ethernet-pcs@0 {
>
> The then branch sets pcs-handle: false, so the second UMAC never uses tha=
t
> PCS itself. It hosts the PCS MDIO bus for the first UMAC.
>
> The if/else only allows two shapes. A UMAC either has use-ncsi, or it has
> phy-mode, phy-handle and pcs-handle. How would a board without NC-SI wiri=
ng
> describe the second UMAC?

Hypothetical question, there are no boards that use GXP SoCs with PHY
UMAC only.

>
> The use-ncsi description says the property must not be set in that case.
> So the node would have to be disabled, or it would need placeholder
> phy-handle and pcs-handle values.
>
> If the node is disabled, its MDIO bus is never registered. Then
> umac_setup_phy() in the driver added later in this series ("net: ethernet=
:
> add HPE GXP UMAC driver") would defer forever on the first UMAC:
>
> 	umac->pcs_phy =3D of_mdio_find_device(pcs_np);
> 	of_node_put(pcs_np);
> 	if (!umac->pcs_phy)
> 		return -EPROBE_DEFER;
>
> Could the binding allow a UMAC that only hosts the MDIO bus, or describe
> the PCS in some other way?
>
> On resets, the description says the reset line also covers the MDIO
> controller. If so, the first UMAC's PCS access depends on gxp_rst 7. With
> maxItems: 1, the first UMAC has no way to reference that line.
>
> The driver asserts that line for 10-20ms in umac_drop_tx(). It is called
> from the NC-SI UMAC's open-failure, stop and TX-timeout paths:
>
> 	mutex_lock(&umac->reset_lock);
> 	ret =3D reset_control_assert(umac->rst);
> 	if (!ret) {
> 		usleep_range(10000, 20000);
> 		ret =3D reset_control_deassert(umac->rst);
> 	}
> 	mutex_unlock(&umac->reset_lock);
>
> So "ip link set <ncsi-if> down" would reset the MDIO controller that the
> other netdev uses to reach its PCS. Should the binding document this rese=
t
> coupling? It also doesn't say whether this reset clears the PCS registers=
.
>
> The ethernet-pcs pattern is also accepted under either UMAC's mdio node, =
so
> a DT that puts the PCS under the wrong bus still passes validation. Which
> bus actually reaches the PCS blocks? And how do PCS addresses 0 and 1 map
> to the UMAC instances? Nothing in the example references ethernet-pcs@1.
>
> The commit message only says:
>
>     The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
>     accessed through a Clause 22 register on a UMAC MDIO bus.
>
> Could it say that this bus belongs to the other controller, and that the
> two controllers' resets are coupled?

It follows from what I wrote in the cover letter. I can mention it explicit=
ly
in the commit message though.

>
> The binding file is not changed by any later patch in the series.

