Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527238;
	b=eafpaT/CMZ9TROxYiFxkkBgheWhRgSKAn/xECY53hFH1MTUcaA71eJqiIz9Zha5PsXn/
	 D5wT3wlMnqS7fmKucGYtg8E8UZsraEqkKVPAfoTvkdVK7s2joWQ/tr96qPUHn7JGbQEHe
	 D6H/JyFoc1vbkO5DEJNivxphJgZyaIx9fmbWSBTz5v8fvktTnQeklw0EVfN9MdZQOS7lx
	 q+LyuGOl+W1VUFNp8WtApOSr0asf/4ynGQnyDy0LjU8XbHR6ubdaN3keowosjjrZHdeY7
	 gMxqFANy9Rl4acsgn3BIxqtL7y7ZPfFmXvkHbET2iaZpYFhcZCxLe/FzBUqh3ePyi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
	b=DxCrF+xkr7A7vN8J1HoKKBH/4hWRTEuYGF/8OYMI9mcihrhDACcglVHhw7VOW9G/Mgxr
	 ajuYm/gK7vsQzC/Zg+XOgdEr1seabXCIAXYj/tydTX8aQC4RP7ton+6Tr1crxloYrzoUl
	 ObEGuA6rgWR4pmd9EZlr7wDzI9wI3s9a3Bw3/WYy2uO3yhxaMTGRJTSE1p/kxwWQSmnbr
	 bnA90SFbdB5K+JKDffXNn2DzzDyx+ZmfbwWOTXcdOmjkFWItaD/Ld6AnKCsfU4q4k6L7a
	 xx42ml9B76xcd4pXoQbCMi6Kp7+koemjhI3brTkEbYm83AzMB+9utla9o0o+dcGG7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V3/wDSjU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDzpYLT2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A19606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A19606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3/wDSjU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDzpYLT2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcZqh3484330
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sEvWu3fjbKjFpJTJg1Ooahu
	sM0NSkuDOqIAqc8dw3g=; b=V3/wDSjUDktaUe2B1zAgzKjnaYa+hjhks6Q4a8So
	+YqCfCAhQobWtgnyZrExKT6SboGA3j9RZKvrnII/TQUuxLV2/SuYBidUXJ83oR47
	RifJ/YYnlz6xzlIRoVOVyIECJf3OQbuA1nBxwCHTc22L4OB93evmgPo86x6OY+NL
	bTEZhvucMzepqCbftC5tocLUU4rhUbv2UNZXb7rWFZem6VhRed7HWZJYzUEZ3Gd9
	MwW5BtYQot92HCEWvmHTXYX7566DQozsFEKRrLl5UdOcJVa4aIFy8RisHJnGj8Ge
	yIbNiem9guzMAek5bU61vZS6OFsoYYl9BIPHHqIBZl7Sjg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrnw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:07:17 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a18a5b45bdso567548241.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527236; x=1798132036; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=aDzpYLT2k99yayhs3Q3OKuIXeZICkG+POZvQqFZwXHqYr3ppJrAXQ3+dhfYlVG880r
         4NO9Sjv/6/RqoTG3k6lqGOwP9dcEFwkv7JHTy5TdaOayXfiPpjbvN6ZWpEfuRNmBRTLy
         nOqHHTksxpsmVZdv1CrbymEBBBZREouB7sDRtUqxaRcBs26l+quahNNeAminQH0zuL0b
         QQuxfoMvH2fJNtTRBlpjYXIIjSOC+EeprLZyYQ8Fv4Iar/47rvgsGvH9nLhrRpr6IQoR
         dTW1Axct7d331K+u3fKcj45PnUqIkoqNGEfzCBeA7Fa9gy1bs6T3z4D0PHwszhpdJ03Z
         mOcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527236; x=1798132036;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=Pd+Pn3qavFW7cbXosJmhWFQTqQCz19NydLqAG6cXb3TvHXE/0jAgNjyMk7XQ9ISdG2
         LDgiALDAkwSyk+2nnAb5Qs5WDvIBcTX3CCtz//cM4+Whkf3alt6oFkL89cP7qM3Lu86H
         CjUcw7vSQ6nz3bXQ0OTH4Jife/mchyoqnGCim7pJwbkR9ZAuRWB71PJkkGTpY/Gf/Rpa
         OVLe7DCV0ZxjwbM1nSEg0uNHDEnhGJVSZrN/2uVbmB9EediuRl2H1Neysy3qKjtQmsrS
         L1nmDgIJVQ2fsH9NsDutcPCjPzhjrbcXsJbU8XacekswZUsv0qituU7Y7HR6fqQUxKGZ
         ucyw==
X-Forwarded-Encrypted: i=1; AL+hErGE9sIQGy3XudMA3tcRYE0AFnKttDYRfawg0uX/gLAjck9/7A4vHyxxL24eQCirAZS1/BOgX0UT1iEm@vger.kernel.org
X-Gm-Message-State: AB4q+uHJHT6Bp/HcZ8gAXTRscYw7b1YTHXeNz6KehcJbmA/NzLdIzPys
	Go77Kl4sTiNtcpVaH7WAcDmwLZFYNCin+57VdS1IcLUOCHRoAdcSbEWPkILdXgGzt2iqMayaSgi
	MG9fWA9QyqWa5U8xO7kx5wYMdyvBb7Oxg1xIb6/+QKSti2KOnjh21H/Gu6AlNObVS
X-Gm-Gg: AZFdTZdYzhG8GXIDpYtqM++Bje2j3O89L4fzp+hJgkcPgY4tFIW6jSe0R4fILg+TPMv
	wFqMqPHvsOlg0a6EAWIKeUPD5A2Gh0lAuBEZEfLiteHxePpMyyufI9WA0gPX7RZMQe3K0mcYHUC
	9Azab4nVXDSfkNsFj3lPM0XRW4QJY7vBcSEkxEf4POEAIsex4B5Uw6BsJAncnxgrdf8aDBxIXfM
	k/ONScdFs9bpZpRYKOZU4xR+uQ6mYwXZ/5QtJ/XfV0WYtSEdy5/vS25A2e85pxVo7EM6ihceiB2
	WY82d65aTIGJic3avyTe9WGrj8ecIjTPuhxsH2k/bSUpHAS/g5XPhV3tVJ5CBn88hvFSb5JA4SW
	WL9WRNQQQsnUTA5Cld6GWlXIU1g4ce6eXzyCNNbVFUuOjqd6krRRDK/M27WhvEP4DYDwp8n9FsZ
	E=
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572168137.34.1797527234533;
        Thu, 17 Dec 2026 09:07:14 -0800 (PST)
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572047137.34.1797527233850;
        Thu, 17 Dec 2026 09:07:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2414185e9.3.2026.12.17.09.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:07:11 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add
 supply properties
Message-ID: <ayQWvxBXgjn6LDxS@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aZcw7aU1xG8LAPLd"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX+aPkY9NyWZmU
 8gTzzRhq67Apdoom88XOP1VFnR4kfJ/KN+iqndQb2B9FEjL/r2P0D2ZhGcNY5hhjNBnQeiBhrqN
 eJpvkyFmnPqSZKB2/6T5Zg9coiwXyaU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX1ysrjEXNPw25
 spY1PIpkt1oNtspCtZZZVNM5/EnFt/zrIRh/NUW9EV+l0j/yhNicKuAfEomXh5maqXnhmsmYjU2
 zNEmWCFGjRpgKR1kJcVcVavXWy7WPA1lqyNLh0gyaigMwoX/NfkhQ1ZXCyKfjpwLOTltg34/faP
 cCGvuIw8B8rVO9uyA83dWcQL34Jy01xJt0oNoSrhMC8T9YBNKXPH0IgRmcUgULLsjw6PR8O5DZU
 ku1igWfD0GXNGw6+TGF0MkhFDkPbRhzeGZxqUvbklvwWuApe3eqTxRSdfc1iJF7gzPk4EkxQWEc
 MUiFeWqJz9EKh1Dt3gQ1++MZpiFRAjB9bQvAZOdpSSaZLWKYrHCIfCcZGVNlI5wFEK8zBry7URq
 nGkOqpyuCibHYHRDQTKRohrHDmFuTK9mC+lPPjAOCtFo3GDxO8K36UDiIxFbsNhoosyc2zJRvJY
 alMcoSLAJ1YUQvICFSg==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b2416c5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kBgcdTnnRznAZsmHZvIA:9 a=CjuIK1q_8ugA:10
 a=kbBBzulqT5t3MiJsfN0A:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: 5Swc7WAZEUfE-sdMyC7B3JowZzP9Fo9l
X-Proofpoint-ORIG-GUID: 5Swc7WAZEUfE-sdMyC7B3JowZzP9Fo9l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

--aZcw7aU1xG8LAPLd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The DP83867 PHY has four distinct power supplies:
>=20
>   VDDA2P5 -- 2.5V analog supply
>   VDD1P0  -- 1.0V digital supply
>   VDDA1P8 -- 1.8V analog supply
>   VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V
>=20
> The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
> configurations - "two-supply" and "three-supply".
>=20
>   1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
>      VDDA1P8 pins are left unconnected.
>   2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
>      connected.
>=20
> VDDIO is a separate fourth supply present in both configurations. The
> datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.
>=20
> Some embedded board design expose a GPIO-controlled regulator to control
> any one or more of these supplies. Therefore, document all four of the
> available supply properties.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Docu=
mentation/devicetree/bindings/net/ti,dp83867.yaml
> index 4bc1f98fd9fe..e78f08ded3d0 100644
> --- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> +++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> @@ -118,6 +118,20 @@ properties:
>        Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applica=
ble
>        values.
> =20
> +  vdda-2p5-supply:
> +    description: 2.5V analog supply (connected to the VDDA2P5 pins).
> +
> +  vdd-1p0-supply:
> +    description: 1.0V digital core supply (connected to the VDD1P0 pins).
> +
> +  vdda-1p8-supply:
> +    description: 1.8V analog supply (connected to the VDDA1P8 pins).
> +
> +  vddio-supply:
> +    description: |
> +      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
> +      2.5V or 3.3V.
> +
>  required:
>    - reg
> =20
>=20
> --=20
> 2.34.1
>=20

--aZcw7aU1xG8LAPLd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWvwAKCRA6cBh0uS2t
rHBMAQD96NRFshYZKcKwnBlPdDdYodRdgpPOpFzCzV+ozOOzwAD6Aw/1EQs4UFYk
HsFIAU8SI2rq+bwo8EbU43VaTYiWyQY=
=ZHFr
-----END PGP SIGNATURE-----

--aZcw7aU1xG8LAPLd--
