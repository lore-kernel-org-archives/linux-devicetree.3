Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382620;
	b=nGJWdLiq7wSmdyAMfDIHDL79v7T4HlCyFOxPw8sJV2gnohaa1imifEP86XQ9U1qcEygN
	 9im/g6PJQkgmKio0CJxHET4FdsPz4pbC6eYS3qiXB2CjdoZypnx1Fvj3m6+bEN5Q2gRNV
	 7Eqj2tvopZCLTpTduU5J7yVtdDZssJ26bU7+Uqoa1jvbFzTFl3DdRa80ciXpj5nKYQGaY
	 hPO+nI4PpiILbf//oHNeDibamBo3B76CGzUHW6pDbhIhZVe8V18Vn10zJdCSb3Kcgc/E0
	 UMEsJ4WFAkVAKH0zgz6d1PMxH51nVIlhSp17bydhQUCwqOt6V84YmZS1A8jkqJyAT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
	b=BI2u8ozoAR1VZYs7OLMyakgIViF437ShGI9nwoYvRw+xlPrQqFuv0615s+1uMsTCU2vN
	 VI5freWn/xoHMRFIM0W+b7WKZnpH0e6lnZ3vYrMeblG9Sa+usIALtUl9zCu6J4x8wkGE2
	 HnO28YZRmRh4TLoBU0yCXcSkjq0pWesALD9a/W9XEHhyeo3OkBPDf7U+sHF1wZHhtQc1J
	 ys4nWyj37FTSQLK2tn/qtS/8o6pL5m0EPkIrwXRuj7ohdEXW7p50NmefB3nzTvGqiZJ+U
	 PrBFfZRpgzb9sQJY+dTZgQ78U2UItI4qzlMM8jOFXft6bgfWWBjAZ6SF5X4Bx9ZfPyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyS7ndTU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QU4VdMES;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44181606A330
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44181606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyS7ndTU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QU4VdMES
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gxkg1685918
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=42fY1oAmz3XHHQY7zW4S2mto
	SW8+eoF98WXSmWBz7NQ=; b=dyS7ndTU9Lb3Nb12/gbOqdjtDMehfe7HSHQjvwsW
	SYVT4yWJ96LcBnnHX1kY5Mz7POChp6WvzdhuGozbtB2JmE5D1cpXB8LmnD3IaEjq
	zETp3dou6mSpXurzA/9mpe+B5PktqJLM5/DlU5QAL4ER//jds2E2KrX+iWgFKJRJ
	H8LEKr8ovNFgAoNtVjN+XWLnMvBOIubn8qF+/58v9nUWmCI8Hb1MikRVWq2a0n39
	pnwhT7T+JD3XhvidIBzvqyS1DvwJ9c8k3ppr+xlIh1dsPCSg95LeUEswGhEnf3Fr
	+z7UDWfv/8kPwy4kZeD5Wg1LPXrHehVTIfpBn9ruyXQH3w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs21u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:10:18 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d304016194so589407137.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796382617; x=1796987417; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
        b=QU4VdMESI7xzRyeJpR9S6iitPssiXoqpphC98RjFm6d9C6zSyKUaVn94BRFqjd3lzI
         +Qjvtna+EpWOAwMfk7ZlEdpepq3aLoIdEIQK8MSfdYjSphY4N/5kUnhKyJJAW26m3vDn
         XgkTq3klZ5LVq1iOTcOi4iL758OGOaYvEXG+ByIm0GRoQahUBKkBuz2H+OGQrOkubdIA
         Iz4jX5MkyIYkKacQVD99YheDIz/zu0AHENpCUDDYRwvgF0ePotlRLxI3byaV3iulTU3g
         jYTp7Jvjw4IUUNzKNEwqD/nzNT1n6bPyZ+4aThju2UNr/dI3AZDeotB7WBoo1LyTpRjx
         FpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382617; x=1796987417;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42fY1oAmz3XHHQY7zW4S2mtoSW8+eoF98WXSmWBz7NQ=;
        b=NBXoX/fRxfetqt5DWTjjXCFr8eJ3psxgZOys7HKbzHaw6xSCcakQpE++CGBTamoSz5
         vECH57773xgRuHsd0EYytMfoRWJ38TyWSfHHH7KYlE1/OTRQWvol0xIJ4qcCag14CmNM
         3o+Oz6NnLRRwPpCMuQ+BUxFWXq3SulJydorllE390nj1jWuceEAkRi88hIV8ksIB89Hj
         rCABmRKFrAhSeYN+WgkmrXHERypO3fOQPMKGlsao/zHdLo9w3LbO9tJET2r+3KT4KVHC
         K1WocRbveUXtPKLU7bJZYY6EwinfrHVZEK3WR2EbC8ytASvIziHEiHYoZhKNhBm4Pqmn
         IIoA==
X-Forwarded-Encrypted: i=1; AL+hErH1C+TAEK03NF/LlmH9KBaQVopXEi2fkID9im+r5djAvtMGVb2qZXjfJ44KHsSoVePth2ht263T899E@vger.kernel.org
X-Gm-Message-State: APuU4Z9JbcztFFEgga5n9aFxgRSVBGtcKMrzDu5pW8SeGLyv+G2mZX4N
	QX0AsKyEjraeUpy7Z4QRSE1164hbGY0IjvYssOr331dYkoG/p7Kp67+ZmLo/97xTTZln4jTXvTV
	irL/QmhSGgEV2bqLF5cYTquWOrqjFp751G5PylaOgQuDsPLXE4sgEovdxWFxiBqhg
X-Gm-Gg: AZFdTZe3zbwCI2+9EfTR/2yG5as2vg8RnIx6tfTfpsTN0iX3hdZ4RJjoZ5Myeew6g88
	bafSqC/r42mJjgwErIKlUd22lzXQA3CLFfBglG8obEbpcf4W5dUCxEBgcCsdvdplIzKvDkZHD6D
	KiNrEH8YZ+hycgVKIU2+NI/GNwzaFTeukxvdO+h9jtVvwtvpw0PHPXzvOGKe+g+s30jqb/XgonD
	OveN9ibWUCjgb9MXhXvH3At3N1Jh8UvDdR7/YhYpeSCvuc/vGlaq+naXnLFz7lpEYCF2Gbk9Ta3
	K/90LFac1w0Br6wA92XO6vX1nhiAad4BCELj+allkVR43Xy0De1d7L7MLYJMt0Uuh9FKJ94acMM
	xLtcHfunO+EzWt99sDJVCgmJNrZz7vrL58sK2jQhxp1BA8dlWPL6vl+E2johF9g==
X-Received: by 2002:a05:6102:32d0:b0:7a8:10eb:96ce with SMTP id ada2fe7eead31-7daec54397cmr1101113137.4.1796382617371;
        Fri, 04 Dec 2026 03:10:17 -0800 (PST)
X-Received: by 2002:a05:6102:32d0:b0:7a8:10eb:96ce with SMTP id ada2fe7eead31-7daec54397cmr1101084137.4.1796382616849;
        Fri, 04 Dec 2026 03:10:16 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm5000534f8f.38.2026.12.04.03.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:10:15 -0800 (PST)
Date: Fri, 4 Dec 2026 12:10:15 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
Message-ID: <axKfl70roiMLaeY1@lore-desk>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="IDHT15Y5BlYliXgI"
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b129f9a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=3MHTa3xtJbt8UvEQfM0A:9 a=CjuIK1q_8ugA:10 a=kU3m5UFqUzWtPP5fgv4A:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: H3eb8MlSH786V2wX6WcwjJxM2-4-t9gz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX2jOqVavQ/543
 Wv8Hrdtfu61x/5uUrKSWiDTpHKnWHd2kaeefaADzc0SC+mmetcuQH8f4r5yQIAPU6Exi5rcc5ow
 /gBNEKjVe3CSw4PmbB9uQXRyqayWIgxJsdhR0Gy6Mou48n6bZYr4oAHZu1hkLS/QsI3m0U5wiQU
 eTd7IKlNEAwNB8e0hJczWeFjsSsZkv2vUoruuTWMybImmQANgboG0X+xngI8RHNNix6GSmHtIcf
 RTFyfLERxszuSofF6ND9Nn8TluhAAwNP1NVwKHckHo8+uYo1/p5Q6C4GGJRBBi0kC+soKvzRmJX
 Q31o4vlrl2oAf+h3t33PgWjZs6V2JM+naCpuq5y2qK+gZsa9DX0DmPreJ7tGR6mkwZpH24hOmLL
 33Vbth0sItv4bYSArzWHblV+F37i2w1BeuYgPNJ7cTkhwb9kvKu0cl1xrxeJk6cblPtTyn6yDlg
 i0HHbpD62kkhxoKV+CA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7tycu+XeCZkZ
 cAdZWhqDKff7cDA4iqTDQ1pKAreb/dylebbH5qJXexSQ5dLrs/Ipri8er6451cxJ8uMyS2oLxQ4
 bSY/W9me/6NpKJrjTFkuzpK88iwz1aU=
X-Proofpoint-GUID: H3eb8MlSH786V2wX6WcwjJxM2-4-t9gz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

--IDHT15Y5BlYliXgI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> QMP v5 and v7 use different offsets for the COM ready and common-status
> registers, while the Ethernet SerDes readiness checks otherwise match.
>=20
> Move the polling sequence into a helper and supply these two offsets
> through match data. Populate the v5 offsets for SA8775P, preserving the
> check order, masks, timeouts and error handling.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------=
------
>  1 file changed, 52 insertions(+), 40 deletions(-)
>=20
> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qual=
comm/phy-qcom-sgmii-eth.c
> index 25e49f2b6824..2aa32870dd69 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
> @@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
>  	phy_interface_t interface;
>  	void (*init_1g)(struct regmap *regmap);
>  	void (*init_2p5g)(struct regmap *regmap);
> +	u32 com_c_ready_status;
> +	u32 com_cmn_status;
>  };
> =20
>  struct qcom_dwmac_sgmii_phy_data {
> @@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
>  	phy_interface_t interface;
>  };
> =20
> +static inline int
> +qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
> +				 unsigned int bit)
> +{
> +	unsigned int val;
> +
> +	return regmap_read_poll_timeout(regmap, reg, val,
> +					val & bit, 1500, 750000);
> +}
> +
> +static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
> +{
> +	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> +	const struct qcom_dwmac_sgmii_phy_match_data *match_data =3D data->matc=
h_data;
> +	struct device *dev =3D phy->dev.parent;
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
> +					     QSERDES_COM_C_READY)) {
> +		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> +					     QSERDES_PCS_READY)) {
> +		dev_err(dev, "PCS_READY timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> +					     QSERDES_PCS_SGMIIPHY_READY)) {
> +		dev_err(dev, "SGMIIPHY_READY timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> +					     QSERDES_QMP_PLL + match_data->com_cmn_status,
> +					     QSERDES_COM_C_PLL_LOCKED)) {
> +		dev_err(dev, "PLL Lock Status timed-out");
> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}
> +
>  static int
>  qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match=
_data *match_data,
>  				 int submode, void (**init)(struct regmap *regmap))
> @@ -246,20 +295,9 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct=
 regmap *regmap)
>  	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
>  }
> =20
> -static inline int
> -qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
> -				 unsigned int bit)
> -{
> -	unsigned int val;
> -
> -	return regmap_read_poll_timeout(regmap, reg, val,
> -					val & bit, 1500, 750000);
> -}
> -
>  static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
>  {
>  	struct qcom_dwmac_sgmii_phy_data *data =3D phy_get_drvdata(phy);
> -	struct device *dev =3D phy->dev.parent;
>  	void (*init)(struct regmap *regmap);
>  	int ret;
> =20
> @@ -269,35 +307,7 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy=
 *phy)
> =20
>  	init(data->regmap);
> =20
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
> -					     QSERDES_COM_C_READY)) {
> -		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> -					     QSERDES_PCS_READY)) {
> -		dev_err(dev, "PCS_READY timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
> -					     QSERDES_PCS_SGMIIPHY_READY)) {
> -		dev_err(dev, "SGMIIPHY_READY timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
> -					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
> -					     QSERDES_COM_C_PLL_LOCKED)) {
> -		dev_err(dev, "PLL Lock Status timed-out");
> -		return -ETIMEDOUT;
> -	}
> -
> -	return 0;
> +	return qcom_dwmac_sgmii_phy_poll_ready(phy);
>  }
> =20
>  static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
> @@ -448,6 +458,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data s=
a8775p_match_data =3D {
>  	.interface =3D PHY_INTERFACE_MODE_SGMII,
>  	.init_1g =3D qcom_dwmac_sgmii_phy_init_v5_1g,
>  	.init_2p5g =3D qcom_dwmac_sgmii_phy_init_v5_2p5g,
> +	.com_c_ready_status =3D QSERDES_V5_COM_C_READY_STATUS,
> +	.com_cmn_status =3D QSERDES_V5_COM_CMN_STATUS,
>  };
> =20
>  static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] =3D {
>=20
> --=20
> 2.34.1
>=20

--IDHT15Y5BlYliXgI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKflwAKCRA6cBh0uS2t
rLXKAQDmAKlwwfGWeuBZMUlZFVOvNMO4t1mkTYMeV0+y9emS9QD9HgHxaIDVrswi
+up1XyHRFIhVjK8hG+0HUBhpwYlodgA=
=cZ+4
-----END PGP SIGNATURE-----

--IDHT15Y5BlYliXgI--
