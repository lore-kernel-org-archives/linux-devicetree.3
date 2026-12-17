Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495884;
	b=CfrCDL6wNVOMGoNTrDJZN30Xdjpg6USyMllb+OxcurVFD7Po5FtmBatLfl6/9j/nLRgF
	 ltgiRk3FAUepQGO7SEZcuX/XKs6NmGTzFR5taG3Qi9AaUEIc693MkVHABY/1UhZ1nSfog
	 e0MReomYBN0LNRO1RJvpJ6k1gAsK5E+Dyb5xN8tMXNJ/yiNEN38ZLeS19kuM1Pjf5SyIa
	 dxKYM8k4fzlTSyjAiOJPNZNM8yDtuSrCvbJrXlKTLMBYOnXGKAPwh0w/LZWHTGHCaay3O
	 jrYVwQty9rMkoGwrDZQG0y9iT1n26osYFB67gjoUDiCn2ZH6Y62fzgrIYyFlTdTy8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
	b=vpCiXt+xoBOiQKzyU7qtjoGDOSksY7C/3RPtz+8PTLXqUpCoYF3qpr5ohzukD82O2ToI
	 56GWaSgekUvQvFCAG6xT+rWKanYyoysQ18dvxPpGw6gCajhvWWqnxr27yugxU1MYLxh7K
	 KAruOMl5zqlF8eXBZyjtWh401k0GQTLxKdC6IPYVHROSqbhvAPtOn0XoNdhqKmH8nGOao
	 6QiATsSUktQj+0b78+ZqIRr88PMgbkgDPBMvAZHHO+yGdVxNFZMF3EN6Fv+JsA8hhMa7s
	 vlycG4XjM+Y81lPtCYRgqDYJJWH+iZywJOT67at2yA89DOgcJ1mUCZfGQisCwL72tLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EdTrSyJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rj5X+Wju;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D279C606A32E
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D279C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EdTrSyJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rj5X+Wju
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bcSU2773748
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PdluBXDTitx69YQlTuI0Jgdc
	IkWJYVm1RSbcB9xoSK4=; b=EdTrSyJNfYVejix9LUt28vh3I6kbb+tojRScOKkb
	3TduIN2jcQ68vKiuNFQsM5xfhr+qy5SYbxdt/3xqP93q55s5q5h/InIwMTBiCjMH
	HD+xjegJveA+1aYG5y+S094WYQElrnJL/d7W8mIzq3yuP1RfaLB9GO2qdADBLnbF
	cwosvSoLpCiDFwCUDSE+qaHQNotONOY60DNhGPVap23aFImtvw5dPet6fWSwidAj
	7SuECCGzEgJ6NOImyzZ2NVTI+6QT/4uuiGStWsKKEAQq9TdX2JlLO+hH5OJYAHNG
	gUkc50YaI7ISuyZnWoNWc+C31dBdKfrtGoPoFouiSApEiA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yg9b0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:24:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so111736085a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797495882; x=1798100682; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
        b=Rj5X+Wjur1NcN8iQtTMfEFNaIZ2YYMeE9HuoQQvl50aH33CUf+8AFIeMSa0th89bmy
         /6PF9e5uGwZ81iIB5diIt4elyZKmsRMtpgZXTyIF/YBMrFnAX6PcXbDfn30Tc3zVY/a4
         nwDRO8UEI9Yjb3kCGP40g93GSg79S6i/ePUvkpPqwZITTKnV+nMbhDmh5Z/Jo3D95Se2
         8TjXoOzdqfmzNg/yQJvLOaDVM9ES9rZLeiXnajrBglrDHSWvfDRudGT+MKimHb1iSIZT
         4+kjeh0+55PGxey25NEkdtXvpcGk76mJY64w1a6r+LXgETBNF72y8YrwgZ4oP1Kuqn03
         TQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495882; x=1798100682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdluBXDTitx69YQlTuI0JgdcIkWJYVm1RSbcB9xoSK4=;
        b=nlIVME/jl7jXA1dsNcTE9RTTtleDsZHKM1EMzpW9jO15vq6OhOPVXb/9pc0AsKYyKO
         cvXtHzr2dVUWi3AKXzqGNBmeu7qdu+1UnF4FhGZ42orE0jWeHn8WU0fUczhdfzo01KS9
         74mIaiDJFQZ9QmqQAYH6g+YRbYXNZJkQ8puqpcEpx0HDg3SuFQwda7lkcXt15UYA6CBI
         qqhr4bQ9S3pvNiGn2fDuHkuvP38PBoWmcoLt2I+CiMSNe/v2KJsfZ9UxPRZPcBRsXsc/
         kV1f8hQ1DE5owuQED2r3PpkUlnrxn6MfYApBOyBvABG4C4f6UFJLSHi19Ls49C1MaGvp
         Zalw==
X-Forwarded-Encrypted: i=1; AL+hErHpEl975Mfpf7p0yf2MHtTpxjJWWXrluDocBR2WlKMuNvR+cp+qBoLzBLDELnGrNm3PmH2XSPYwdgy8@vger.kernel.org
X-Gm-Message-State: AB4q+uHpaIReUSjWxymW3cc/y24uFc4Oun4e16AyNyNbiF42rBiLIajt
	y2jWNoGl7A3hprnnDzqCvJF5AiqMwAyo2QK2mRI9CKl4nMUG9T9Mpp+ntDmdaFENkO3qi/R3/za
	mmrgAoqAzvoVCNXWXPlNcWsO6xr4pJmioPhgHj3wr8PwGqR7b4YNtms/W7ebofqf3
X-Gm-Gg: AZFdTZfbSKs6tt210YoSwYUoUrCvHmI1ccfMDD5+srDC/1XXqb1R7kZ1unAwr2dA4uM
	xCI8cjdEsmcqkZ75aRIHudN0lj8v4SjrMxRIvZ1ZP+RlUD5ucpWDRpCBYJ83kDUl3ulk0w2syoA
	9a2opITXGjag7CDNKVvCB8a60hTghIsFHlHbE23i8VyM44JIXXpvhrJMVNcuMXhTL2+7aHleSIf
	Hgqw4DIO07Q0IqwCsT+Hx+juyHkubCOIRPOosow558oJSe+rg/zLJ8z4V/1HeXJy8hofpmPLGuh
	C2sUJ2Fww6vM0WZ5W+QTwxzla/KGvka82L+Xr/cziybTLEIcLQ8voNkyir39IyhB+Ak/9Ft89uE
	WdJ5KIq84TgBxCfwsaeNa+NtTCYvsTbaFwJEpxEK6zgOO+x+ZUCdgD/Q4lHvh3uJA3NYWljOcNo
	c=
X-Received: by 2002:a05:620a:f02:b0:93f:5ab9:fda7 with SMTP id af79cd13be357-94f126c797bmr165789985a.42.1797495881832;
        Thu, 17 Dec 2026 00:24:41 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93f:5ab9:fda7 with SMTP id af79cd13be357-94f126c797bmr165785585a.42.1797495881118;
        Thu, 17 Dec 2026 00:24:41 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm10962561f8f.24.2026.12.17.00.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:24:40 -0800 (PST)
Date: Thu, 17 Dec 2026 09:24:39 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        mohd.anwar@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOcR8qO5-814Y_r@lore-desk>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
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
	protocol="application/pgp-signature"; boundary="IspHDxWifUO842Le"
Content-Disposition: inline
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b239c4b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=ee_2aqc6AAAA:8
 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=wZnfNr3Lboi4g5QMqMAA:9 a=CjuIK1q_8ugA:10
 a=cDelEVnsuZ4R-Awk3sYA:9 a=PEH46H7Ffwr30OY-TuGO:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX7gG3/QmspfpY
 3T8jxJeJoDrN6cy/DP6pYj/At0icfc5RjTJ+ZMudi7oA898fljMLtxHzvH+C5uPUKSxWbBwhi3I
 WJxSmywruzJ3Y3mbjoqmnz8AI6D+FJM=
X-Proofpoint-ORIG-GUID: JNwII5INzEYdtLDVIksiDHugPXx--RM7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX2TNZGt30DG8h
 xqTTngDQegCxKS0jqIoNN8W1plGOJY8MFpTvAwGro8BpsMh9TBs1X9aXf4tUt47kKjH0xiIWIrN
 QmROtYu5mkWHgAP1QWFs2O90j4BXSBfL+luRDtZgVIJafsz4AIRXAxLjsnDGbG7lm3IuTvH6mIY
 qjHoFUoDY7SwL6NbRPGxdo586sQ8NqZFYyAZskqaF8qZNywRmA5kvgHeEST/GNesR8k/DhLooiS
 YzHUgeA6Mukw67PrV/dygHARrLL0Ba476zb9/G9RB/9vTlouhv2XlLdDOKGwBJPlwrsX9XGqnQh
 vNJW0CRSqrRRfDL78igmjQl1t2xjiAOzDuYJeZZKJsaRBic4xErV5KkT8iFhdGqvxUdDXeeo54G
 QZxTo53eCXlGfRGBT9/ZsEqwYcLm9+6HDOoyJW1EGurg9PxsV8tF2jENyus0jyiQA61YOs5v2/l
 Z4NrXTriHaRvG2s2GZA==
X-Proofpoint-GUID: JNwII5INzEYdtLDVIksiDHugPXx--RM7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

--IspHDxWifUO842Le
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Thompson <daniel@riscstar.com>
>=20
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
>=20
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
>=20
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v6: - Added Maxime's Reviewed-by tag
>=20
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
>=20
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808=
x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
> =20
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
> =20
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct=
 phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
> =20
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] =3D {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev =3D &phydev->mdio.dev;
> +	u32 count =3D 0;
> +	int ret;
> +
> +	for (u32 i =3D 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret =3D devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret !=3D -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);
> +
> +	return 0;
> +}
> +
>  static int qca808x_probe(struct phy_device *phydev)
>  {
>  	struct device *dev =3D &phydev->mdio.dev;
>  	struct qca808x_priv *priv;
> +	int ret;
> =20
>  	priv =3D devm_kzalloc_obj(dev, *priv);
>  	if (!priv)
>  		return -ENOMEM;
> =20
> +	ret =3D qca808x_power_on(phydev);
> +	if (ret)
> +		return ret;
> +
>  	priv->led_polarity_mode =3D QCA808X_PHY_LED_UNSET;
> =20
>  	phydev->priv =3D priv;
> --=20
> 2.53.0
>=20

--IspHDxWifUO842Le
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayOcRwAKCRA6cBh0uS2t
rMHXAP4lGWsb4MF98qohAqgAw1ZE85AzJtOuXS0GYh2ybmiiwQEAtRS7PdlC8g8S
WhffxOwPB8dBr8yokHp5EvO39EYHzQk=
=lgNG
-----END PGP SIGNATURE-----

--IspHDxWifUO842Le--
