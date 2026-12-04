Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382474;
	b=m2rozDRVIN2kquvlsbL6rtwPbAZisYNIWQ8WynAV2nNwAmD18kx5ZuV6zyKnJNZje2UM
	 09Zj/v+c3kugMthmUNL902zrhnnn4Cz20YiA//N6Ng/TYoC7og2WeLoZ4aE8uV6x036pt
	 pil2FR1wNG6jPxKrpRX1Ls3iuZyAuu6ggkFAFiXEEG7OEtaL1VS/kxYxyHCls+OPWpQfn
	 gyJ5YkgjFrFUjj7fIarjlhNfL4GIG7EA6jbsrU3eZK5SCvsPBcn5e11UWfuD7Ys5yY5yw
	 UvU5pxCIWohgwDG+aWFBdIX+tnvuEpxHqbwic1dujE1Psv59ZLTQozTthopcr1qikQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yBskNufu2Vtp1SUlsDnPkVupC/gtfDKi7IthfwuKgk4=;
	b=cbth7KM4q5GTeespA3nNpyz0MNmsxYlqSb42BGWA38wRjGZPwbk81in0CMdMEvakqvCv
	 94kCN2F2fdy0fGrP7k6atQp6fZHxwHE+loUViv5u6R+RNQi979mRvZSKt8qW3TGoipyJ1
	 rc/KNUKmTs95W606pwQSHZLn5c0xPl8DrhssMSzM74ovL17xhhSFjFgMhxgEq33rOXBNJ
	 7yHSimIsL8oPjT/8plR74plPZbWHM34REitNp2pyyceZ0kXd1dZr0ielAyzv7B3A4vurc
	 gJI26BN0o1ZmDnXXcmB3Vttfoi95/gnCCmXapTRvkKg279sSTBuSsdvbwN2z/4HC7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cITPQY37;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJpC8c2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25D7606A334
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cITPQY37;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJpC8c2i
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GYqT2348249
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:07:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yBskNufu2Vtp1SUlsDnPkVup
	C/gtfDKi7IthfwuKgk4=; b=cITPQY376lKOFSeMkIFQWYj0Id0Q6Cx7mas1CGV9
	UToXk/nfgXt8SsBHnE+4lsdf9LlkrmBYK3u9nG6zScMHVEt6kOclOPWiI3hhAS+E
	1hbD0C/eAC2gpLFIkxFJuQjewL/vZE8GOnpe2iiXHGoIC5TQ/MoaK6ckd7MHGRJV
	s/1IKh7P7zURSJqzeOgP2e0dlRxxUol+kRq7w1Rs1i1k1/rBNZBzKYYrGD2/slAl
	lo7u7lW76+c4m7x0WupUGLRQPqB7fQABD/+Zv4lSnwp34b9KG6WBdKfuG553Iqx7
	mrUMKlGtV8RGjxci9Vc3FqmUplKctakTHd5CXZBA+gxvWg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh0f6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:07:53 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dae63958ebso196317137.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796382472; x=1796987272; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yBskNufu2Vtp1SUlsDnPkVupC/gtfDKi7IthfwuKgk4=;
        b=MJpC8c2iXGImjOag2Orq2DiZFFiarvw/3ZuXOecFFqnlPRpGSqpagDAsArojOk0zX8
         HXwn8pJf24MPPWn6wcjqAjix2ARwj31b6vg+6yHFaa2aXK6yKHOrYedc5n6l7dVbdLcC
         eH6z44FNLDspAvv7yeysrZ8r2Qi6FswcSQGqFN/Yhw5Oxh3r7XdKI9Fz6Nzdph0AmU4Y
         JuCtyhrp0sfINBY2t8GLRu/wTpFtyDCx+lDUH/sbyJTwfXkmjaccsI5ZHEvObvrGJi5z
         y5wvi85P+3VqtMrz07NJlH/SDij4Gvr4dXgcxn7zeW3hwAaWG560GOvpHuVdWUS9s07C
         y5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382472; x=1796987272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBskNufu2Vtp1SUlsDnPkVupC/gtfDKi7IthfwuKgk4=;
        b=NtGtSQ25EOGp8+a6+8UDbkNSc94c+LGX8YUR8qE5rf1of5XNsJEdFyNbpHvazCj3/B
         tendK/+hmiJ/wp/n+0ZXI3JFiyG7tIz28giROR6ihVYIbTDu3FbCkPzL2lpzICjk8FHj
         PutTde4TfuwWh8JAqWDbjOyc56M5gvVVvzgrBGdmRNj3w4LuIYKZk0dU5/xwvymaDSRn
         wl7+Zf2+7HVturI70wS4GoLPrDTfL4OzHYunPmacCycaQShj4JbsrMsfMIVq8CMZkFqb
         7oGLUiuixuc+2Rzt5dL3N/Rn6qNGWOpXh/1JI/dp0GTievR/4pyIWyJZZ0aj/Hh3QP7S
         srIQ==
X-Forwarded-Encrypted: i=1; AL+hErFLpwMGDwH8YviQ8j53kwvTxrosCGdKhYGfp1npSrhHgkdHTIPyy/9NaKIynWrMy724EEJSwb1vkFbY@vger.kernel.org
X-Gm-Message-State: APuU4Z+tJGQ5S8DxkBUmcp2UJ6qBJ80br9zeCthaQzxWxqeiszVme8m5
	cjIJcL+Ln9KqgecvLaChVs1yx89wbB+guPK0+KKO2jNXyZONw2K83FbHtHfAqOLpIrswNbJcwRg
	1bJnuUppp8/zTC1m6sOH9u9Pey5seCTA6EagpHM2ubrNOtnmeFf221suSnUfoNCk7
X-Gm-Gg: AZFdTZfzH1S6w4K8U653EZHLsOZSPEjWXUIFMk3C07AfM7etL2eA1S4dDLMvETegPrV
	gOFFXcugRr3gxFNGjhdMSyy4j38iDCzdrEEa8y72Ul4vbRlFWD5DVZ5A35zc6j+Ka8/U4akCEhC
	fkU1udRlgALmPzwqFpkTD5EClU/sH3HVyuLT0mN4XtoEKp4gvrQSbaAR+nBKIrnGNMC6L7uZFeL
	Q/QlgQx8QOe/ZpC7AOJOTwk6iiS3BG/N63wsJ1785AmFazWCv2s0yARBxM+ApiE5uG5JKq7UtSl
	bc0PzMiwou8TAu4jEqteWht7oI4iOVaV6r8XdfJSDSE7ySwtwXI8WDl0XsCtWCGVlzV69jNVQyX
	7T2vLji2VbKPXRKRJfPa9XyebwE5sAo2R9FrEe7LW+u9mkI2EykFUiFbpLNxtvw==
X-Received: by 2002:a05:6102:548b:b0:7cc:2cef:b341 with SMTP id ada2fe7eead31-7daec5712a2mr1056601137.4.1796382472034;
        Fri, 04 Dec 2026 03:07:52 -0800 (PST)
X-Received: by 2002:a05:6102:548b:b0:7cc:2cef:b341 with SMTP id ada2fe7eead31-7daec5712a2mr1056577137.4.1796382471428;
        Fri, 04 Dec 2026 03:07:51 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm5911431f8f.9.2026.12.04.03.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:07:50 -0800 (PST)
Date: Fri, 4 Dec 2026 12:07:49 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axKfBUNeA1T75DLT@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="1UIXvlTUN8/Swf+M"
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: ht3d8cvxAJom8lNroPx3uC8jMGiVMPlB
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b129f09 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=sviDw_sGuii692ThSIkA:9 a=CjuIK1q_8ugA:10 a=RqMH_413aJ5yQyJeOcAA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4NmjN5oYPwxn
 T+qvR/uJjImgJeNaomzDKqWSEzO0keq9nTrezGMHy3hQEBf0NZF8Gnic06z6fFZL2/TRqCt9oqs
 +qFg5+BtXfIOyMB1guV91HysxKvHJ2IR00+fwNETTY2Vdf3qjPBvjzhJltb7CjYpOccD6sAVtHv
 DRxKaduw8WCbluIyEXMFM7xC37WETUv9VqaCdtGDDfRLxiP1ybPTfmYlO3Q7TrZR9zg1iIYxrSN
 1QaksNGhvIfDihFaJq9twOpWumkUsYn8OR34aJXi3dX7MAvjNTtLqCt3UUP4Dp/n44nVI57HH03
 4zd9OAbQstS1R87Kcbx6oGSJw/rCuCjaig1rbjt1bMjeQcRF6ayPJhGzmrimALm1N4msz4R5lOd
 k5OtsYOvmBTbayJ/VQwzz4ZJqsSGVJ0YdxOTMaW5GLOZcBQYLyJWj+cJtgDVNCZPmVUQ8EXYpvJ
 95k+rx1wPAx9/OiXkyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6LGtfeIOIq4R
 X6AagLyxOt6Zl5cYkj9ZxZ+iRg3JNECBT1EAMk3ECJdJhxzxvtJfYf/KLHbIogfktHL28GFss2P
 tSS19DI8OWnboz3Q2jHmyNgcoFh0Roc=
X-Proofpoint-GUID: ht3d8cvxAJom8lNroPx3uC8jMGiVMPlB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

--1UIXvlTUN8/Swf+M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The current initialization sequences use QMP v5 registers. Adding
> support for a new SerDes generation requires selecting its sequences by
> the compatible.
>=20
> Store the initial interface and per-rate initializer callbacks in match
> data. Use a selector for validation and calibration, rejecting modes
> without an initializer before accessing registers. This also protects
> calibration invoked directly or through power-on.
>=20
> Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
> SA8775P and retain SGMII as its initial interface. Register programming
> and readiness checks are unchanged.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Mohd,

I think the patch is fine, just few comments inline.

Regards,
Lorenzo

> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 76 ++++++++++++++++++++++---=
------
>  1 file changed, 55 insertions(+), 21 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 196e9f057387..25e49f2b6824 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -34,13 +34,42 @@ static const struct regulator_bulk_data qcom_dwmac_sg=
mii_phy_vregs[] =3D {
> =20
>  #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
> =20
> +struct qcom_dwmac_sgmii_phy_match_data {
> +	/* Initial interface used before the consumer selects a mode. */
> +	phy_interface_t interface;
> +	void (*init_1g)(struct regmap *regmap);
> +	void (*init_2p5g)(struct regmap *regmap);
> +};
> +
>  struct qcom_dwmac_sgmii_phy_data {
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
>  	struct regulator_bulk_data *vregs;
>  	struct regmap *regmap;
>  	struct clk *refclk;
>  	phy_interface_t interface;
>  };
> =20
> +static int
> +qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match=
_data *match_data,
> +				 int submode, void (**init)(struct regmap *regmap))
> +{
> +	switch (submode) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		/* 1.25 Gbaud */
> +		*init =3D match_data->init_1g;
> +		break;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		/* 3.125 Gbaud */
> +		*init =3D match_data->init_2p5g;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return *init ? 0 : -EINVAL;

I guess you can run the function here instead of returning it, right?

> +}
> +
>  static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
>  {
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
> @@ -231,20 +260,14 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct ph=
y *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
>  	struct device *dev =3D phy->dev.parent;
> +	void (*init)(struct regmap *regmap);
> +	int ret;
> =20
> -	switch (data->interface) {
> -	case PHY_INTERFACE_MODE_SGMII:
> -	case PHY_INTERFACE_MODE_1000BASEX:
> -		/* 1.25Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
> -		break;
> -	case PHY_INTERFACE_MODE_2500BASEX:
> -		/* 3.125Gbps mode */
> -		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
> -		break;
> -	default:
> -		return -EINVAL;
> -	}
> +	ret =3D qcom_dwmac_sgmii_phy_select_init(data->match_data, data->interf=
ace, &init);
> +	if (ret)
> +		return ret;
> +
> +	init(data->regmap);
> =20
>  	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
>  					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
> @@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy=
 *phy, enum phy_mode mode,
>  					 int submode,
>  					 union phy_configure_opts *opts)
>  {
> +	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> +	void (*init)(struct regmap *regmap);
> +
>  	if (mode !=3D PHY_MODE_ETHERNET)
>  		return -EINVAL;
> =20
> -	if (submode =3D=3D PHY_INTERFACE_MODE_SGMII ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_1000BASEX ||
> -	    submode =3D=3D PHY_INTERFACE_MODE_2500BASEX)
> -		return 0;
> -
> -	return -EINVAL;
> +	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &ini=
t);

Why is it needed here? It seems you are not using the init function pointer,
right?

>  }
> =20
>  static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode =
mode,
> @@ -385,7 +406,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	if (!data)
>  		return -ENOMEM;
> =20
> -	data->interface =3D PHY_INTERFACE_MODE_SGMII;
> +	data->match_data =3D device_get_match_data(dev);
> +	if (!data->match_data)
> +		return -EINVAL;
> +
> +	data->interface =3D data->match_data->interface;
> =20
>  	base =3D devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(base))
> @@ -419,8 +444,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platfor=
m_device *pdev)
>  	return 0;
>  }
> =20
> +static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data =
=3D {
> +	.interface =3D PHY_INTERFACE_MODE_SGMII,
> +	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
> +	.init_2p5g =3D qcom_dwmac_sgmii_phy_init_v5_2p5g,
> +};
> +
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
> -	{ .compatible =3D "qcom,sa8775p-dwmac-sgmii-phy" },
> +	{
> +		.compatible =3D "qcom,sa8775p-dwmac-sgmii-phy",
> +		.data =3D &sa8775p_match_data,
> +	},
>  	{ },
>  };
>  MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);
>=20
> --=20
> 2.34.1
>=20

--1UIXvlTUN8/Swf+M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKfBQAKCRA6cBh0uS2t
rPfqAQDX/Mw5T8+iYyv3zt3RtsYCxaSk+Z6OoGsOnXcv0SHn8QD/dDhP2JzQC4X5
Jc42VIHveCZ2YyTFrG8n7iSpwjyjlgQ=
=21q0
-----END PGP SIGNATURE-----

--1UIXvlTUN8/Swf+M--
