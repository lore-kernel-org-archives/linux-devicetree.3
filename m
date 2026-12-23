Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043704;
	b=sEgiI+iLzKtooY8TJ/ZAGDQ+19FDsbNIXLy7maaHFWH+oQmGCFuVKc83Kgs5sl5v+7+w
	 0Md4DHUcQpFozX9/n01Z+uYaR9J02yNLb3M0kD3zdRbriXUiKDxWJmrnfjsbBHRsZ9iqS
	 neFk8iMVjUxc5aFkJXEydZekYXITGm4+11I8Lga2iEH8zyMKnjkZ+FH4C0oA7J0rscChy
	 V9azs8hUSXWz1PzQijWajNOdqzx2+WrmJ1enlVLS0vvhYsVnWF9PhvrO1gfv0flufhh8I
	 TMCoaCsLkcbLWwVFf4DNVDtjTG9Dp6PIyxk3dkPUCYY70x3Y4fDotwTssAwNixo1LyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
	b=HaAaWOevEVe7SBhV/qDQVc5mRrQZMu9WXuP+FCZIGLJmhS0NilNj2X3S8Z/9YnIsJ3+J
	 rprTGPRKwv6bOQGdlz9i/AGjwkwcZHOY5OFIOSu268QoLuubM2R5v0PIGpJzDjABkpHpT
	 4HQxsbOEA9pZ5oGYpyFmw23oWHU8nbIpvPAgzFUxxb06bHFPCSo+OUwVrS6eXH40R1uT7
	 ZZzrVryM8SZbN1JmwskRfKM1KLQK9RLqUsrqJH++d5PTic0+rwPyHQQJ6UeKCMU9H7zxB
	 vHc4u6wGPhmemXXxnHXUK76iQSCpirxzYe+WQwchvVvx4hsLRBj2Vp8D84glR79jY/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuUxPVue;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxnC+ydv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B53606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MuUxPVue;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gxnC+ydv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpLT41950082
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=korXERwHIsoTb6HNUZLDLa9a
	SOeJZ1A4p7dwW99Oub4=; b=MuUxPVueaExbFtnWR8LlAiN3yS+sgM/zTmy1bkgm
	NbHPW/dXh2KGvmXMq6dev7G4Ra+ROjyQuBsocH1Tya82lpOmF+nq4iYDfLCQuj5V
	ezFm+UX2Wdci7rUz4o/pdqXyjSDXBjKt0dzixrdlduisLqEI1Y2xRSl3ITPmH5ZK
	9g6hPofzy7DPWDnCNMXnKPb9JVGF9p1Lmmd84gpF71Lg6DJeGzD0YnoM/rcJuV62
	NepnF+KQhi3zTJ+eBAJnb+UPonrE6H0iZT/TGItwnEZ9fPbEx+YRMKuBGwwO7p+a
	yI7UOAIcrhbnYm0QY5P35luXrnb1PXAFTGAnzD+8WZItLg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcrjmf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:35:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso172415985a.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798043702; x=1798648502; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=gxnC+ydvTWpTgBx+X3nY5DMg9jZrpyzcYoTagnXF+wDg6qFxBSDYFbm+MsH16M7WbB
         Mg3aJy+nKviTot7dmqyBRZbr93+GXE97ZC45z/CqTvGq2T/am0CGGuqmz8iN2lHVAyLX
         urrmP6MUvoLssJ9FB7bF5baPv7sX7D52mjxVJX58T97A7xzpjN3C74WhkdfuFejp3ayv
         lABn16STjd7L9nSap8u0tkad+luGjr5sGfv9D21LIRqpsQALjK++PhT24x2ydIIeQhqJ
         AJtWrE753OmLZvCXGePJL/U2rfZuCDNSwPNxWMbLPYIaR5SIZ4zGZuwrp6UeRxZcpkuT
         dd6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043702; x=1798648502;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=korXERwHIsoTb6HNUZLDLa9aSOeJZ1A4p7dwW99Oub4=;
        b=I1b52Xbudb86BwLGcHpD1KI7az6YmENPn1Mr6fdjcaXUDzXdSVnt7cVyrV702yCCFz
         c5yNK/Ac9PXSkCcCDxd0biLSY1LYzQ7YgWmjTbLt2Fqwh9uY10q3FnPviuylajKI2Ghm
         65AdzKLZtKssbzX0q85wQoM2CXJi7exTvqdZZ0y3ZJomel0786U3otCaGlMXxapzXKZw
         nHPfTMZNu43iCH8OAcmtl2jZTTGC2m3myQWQrWsKyVwANpcA4BsocnEfJFgbmhHH+zqD
         gyMYDChC6WvJJEDs7rmbKmm/JN/JsJgdfuZWpMa40KpWglAcJwFhh95iYjIIIYP9y60R
         0izQ==
X-Forwarded-Encrypted: i=1; AL+hErGKP+IOACW7od3LuY00yI6JEQ8SlTB1YldZBetrJqFB20hrkSxni86B1tFIBx0aVcVRPiwnW2TnlLK2@vger.kernel.org
X-Gm-Message-State: AB4q+uEPKkETPpj5ZzboBHKWU9v5ZPpCmOSo5JEWxOr8YUb6PCVwC7uy
	1TAhFmaO1MBj4yPufcRRWfgJvkx5DCxjJheQ9IeSbYNKmCnf4t0Bfcf18ZkuyzLJIwOwqaOqCKq
	qr4vcetjAfjFUqBY2DK4QNJ24l/xiDeslJqZd7p4oIoJ4+PlXcsCGueu2ryLHOVBa
X-Gm-Gg: AZFdTZdoB9qrU9tDdXseRlDxDJD7iGiLwnlQsf/IX9zSWar8mgrvn31DYyyYYhwKZDJ
	lXTN3ypQjRhMBeW3KBGbiLNeWnwBsclGEKaWV8kg1j5PyBB2fHUviXYak66tq/bQ+Jm4SyY72XS
	ENlSTMP5+s9i+VewrUqcbd0SiqTFMtXwaGnWGKqaBIlab7R6FFM4nueRRB0SE7zlP3k0DKS6Lp7
	vVAP6FqyR752UBH4+f0jdoDsREYTJt8lERgtQ2vtN36ORNR0m5VzEJBeoeT+kfW7z31QQTouf0f
	bU9M989DjFgI6Iz2g024Ts0xJFVSFElX9Q0a7+fr85Jhw5KN49P5/jMofN5QZJ8UMa+j5cE6gfK
	8KAAXCOzDzO/X8Q+VaLRX38MeIOn4vCWVOy4rlcsF2X0hnkVb+JqnfROOSThoxFjr0pp6XjKeeV
	8=
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796152985a.10.1798043701993;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
X-Received: by 2002:a05:620a:9486:b0:94f:c26b:22e7 with SMTP id af79cd13be357-95629264347mr796144885a.10.1798043701315;
        Wed, 23 Dec 2026 08:35:01 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm31982561fa.34.2026.12.23.08.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:35:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:34:59 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH RFC net-next v2 04/11] net: pcs: xpcs: Support Clause 37
 USXGMII instances
Message-ID: <ayv4M2W6rakxBf5U@lore-desk>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="0HBhAv0KCbIEbDXg"
Content-Disposition: inline
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX3UF0YTeJCfOb
 lpG/fl0Mo/Su4OJdh411JK0J8ILJnnAfF1dk986TNL9POME5JAGULmb2iexz1Jftfx5Mbvkq6nI
 f68LG+nwIne71/CgnItn19chLzv2WEw=
X-Proofpoint-ORIG-GUID: LdncEX-fKs4IdVyy6f60Wlq2Kv5DSDGp
X-Proofpoint-GUID: LdncEX-fKs4IdVyy6f60Wlq2Kv5DSDGp
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2bf836 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SJNnPqh5OXEXLPdt9bcA:9 a=CjuIK1q_8ugA:10 a=BqqrYFKHUzRFBZ41s8UA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MyBTYWx0ZWRfX9my/AioMXh1I
 X5gLowoTxtXW479lElPSpkPmx7/mytIL3wa9kIx/YiOqBsVXQcn2v4PQPsOgLbYB5MCq9h5ZtRj
 vO2nvX8Z/ZjZGUb4VRY+KYt5KxinF9Aon9wJwoSyc3Cc6+l09YSFASrvjZd7fV4qpUNMlwMEGtQ
 yNXFeDS6xAfLnrY3Fa8+q3apATPul3GcDuIVjKFBomIviZ6XP/3csBWmXiA+DtrCEv1iV3XpkLI
 9+LL3GLsyX+OI8uuzScS0nj2IP7Aq4tABOWNKGjRAquFcBHp5UUoDoQ2A4nlznFlUM1hnujscZG
 naNcgCp72viQ+iypJhZalRkS3mtsmmhb/VrBczmPukuDZWoqqT6wF2IICbaf5vj8VjRJtf/qEMM
 QNdXc+Z6eCA4dY7rGwktCGMTomStRbupHNis/g6I+6pyPNUqwTdIE7s3XzVG3orA+tJwqkgYHUR
 /6OOvcO1nRbc8NWwHHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230063

--0HBhAv0KCbIEbDXg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Some DesignWare XPCS integrations use vendor MII Clause 37 control and
> status for USXGMII. Select that programming model with a platform flag
> supplied by the provider and use a USXGMII-only descriptor without
> applying the normal descriptor-list ID match. Keep Clause 73 users
> unchanged.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Again a change I am not very happy about. Please let me know if there's
> a better way to use CL37 instead of the existing CL73 USXGMII
> implementation.
> ---
>  drivers/net/pcs/pcs-xpcs.c   | 141 +++++++++++++++++++++++++++++++++++++=
++++++
>  drivers/net/pcs/pcs-xpcs.h   |  18 ++++++
>  include/linux/pcs/pcs-xpcs.h |   1 +
>  3 files changed, 160 insertions(+)
>=20
> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 3ecba4c57a9a..4fc0cd819064 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -288,6 +288,7 @@ static int xpcs_soft_reset(struct dw_xpcs *xpcs,
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
>  	case DW_10GBASER:
> +	case DW_AN_C37_USXGMII:
>  		dev =3D MDIO_MMD_PCS;
>  		break;
>  	case DW_AN_C37_SGMII:
> @@ -360,6 +361,54 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
> +{
> +	u16 mask, val;
> +	int ret;
> +
> +	/* Select BASE-R PCS mode. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +			  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Enable USXGMII before accessing the MII MMD registers. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_DIG_CTRL1,
> +			       DW_USXGMII_EN, DW_USXGMII_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Select single-port 10G-SXGMII mode. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_KR_CTRL,
> +			       DW_USXG_MODE_SEL,
> +			       FIELD_PREP(DW_USXG_MODE_SEL,
> +					  DW_USXG_MODE_10G_SXGMII));
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Disable Clause 37 AN before changing its configuration. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			  BMCR_ANENABLE, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Configure USXGMII per XPCS databook section 7.6. */
> +	mask =3D DW_VR_MII_AN_CTRL_8BIT | DW_VR_MII_SGMII_LINK_STS |
> +	       DW_VR_MII_TX_CONFIG_MASK | DW_VR_MII_PCS_MODE_MASK |
> +	       DW_VR_MII_AN_INTR_EN;
> +	val =3D FIELD_PREP(DW_VR_MII_TX_CONFIG_MASK,
> +			 DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII) |
> +	      DW_VR_MII_SGMII_LINK_STS;
> +
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_CTRL,
> +			  mask, val);
> +	if (ret < 0)
> +		return ret;
> +
> +	return xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			   BMCR_ANENABLE, BMCR_ANENABLE);
> +}
> +
>  static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  {
>  	int ret, speed_sel;
> @@ -690,6 +739,7 @@ static unsigned int xpcs_inband_caps(struct phylink_p=
cs *pcs,
> =20
>  	switch (compat->an_mode) {
>  	case DW_AN_C73:
> +	case DW_AN_C37_USXGMII:
>  		return LINK_INBAND_ENABLE;
> =20
>  	case DW_AN_C37_SGMII:
> @@ -751,6 +801,16 @@ static void xpcs_pre_config(struct phylink_pcs *pcs,=
 phy_interface_t interface)
>  		return;
>  	}
> =20
> +	if (compat->an_mode =3D=3D DW_AN_C37_USXGMII) {
> +		ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +				  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +		if (ret < 0) {
> +			dev_err(&xpcs->mdiodev->dev, "PCS mode selection failed: %pe\n",
> +				ERR_PTR(ret));
> +			return;
> +		}
> +	}
> +
>  	ret =3D xpcs_soft_reset(xpcs, compat);
>  	if (ret)
>  		dev_err(&xpcs->mdiodev->dev, "soft reset failed: %pe\n",
> @@ -976,6 +1036,11 @@ static int xpcs_do_config(struct dw_xpcs *xpcs, phy=
_interface_t interface,
>  		if (ret)
>  			return ret;
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_config_aneg_c37_usxgmii(xpcs);
> +		if (ret)
> +			return ret;
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_config_2500basex(xpcs);
>  		if (ret)
> @@ -1193,6 +1258,57 @@ static int xpcs_get_state_2500basex(struct dw_xpcs=
 *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_get_state_c37_usxgmii(struct dw_xpcs *xpcs,
> +				      struct phylink_link_state *state)
> +{
> +	u16 speed;
> +	int ret;
> +
> +	state->link =3D false;
> +	state->an_complete =3D false;
> +	state->speed =3D SPEED_UNKNOWN;
> +	state->duplex =3D DUPLEX_UNKNOWN;
> +	state->pause =3D 0;
> +
> +	ret =3D xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->an_complete =3D !!(ret & DW_VR_MII_AN_STS_C37_ANCMPLT_INTR);
> +	state->link =3D !!(ret & DW_VR_MII_USXG_LINK);
> +	if (!state->link)
> +		return 0;
> +
> +	speed =3D FIELD_GET(DW_VR_MII_USXG_SPEED, ret);
> +	switch (speed) {
> +	case DW_VR_MII_USXG_SPEED_10:
> +		state->speed =3D SPEED_10;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_100:
> +		state->speed =3D SPEED_100;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_1000:
> +		state->speed =3D SPEED_1000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_10000:
> +		state->speed =3D SPEED_10000;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_2500:
> +		state->speed =3D SPEED_2500;
> +		break;
> +	case DW_VR_MII_USXG_SPEED_5000:
> +		state->speed =3D SPEED_5000;
> +		break;
> +	default:
> +		state->link =3D false;
> +		return 0;
> +	}
> +
> +	state->duplex =3D DUPLEX_FULL;
> +
> +	return 0;
> +}
> +
>  static void xpcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mod=
e,
>  			   struct phylink_link_state *state)
>  {
> @@ -1226,6 +1342,12 @@ static void xpcs_get_state(struct phylink_pcs *pcs=
, unsigned int neg_mode,
>  			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
>  				"xpcs_get_state_c37_1000basex", ERR_PTR(ret));
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_get_state_c37_usxgmii(xpcs, state);
> +		if (ret)
> +			dev_err(&xpcs->mdiodev->dev, "%s returned %pe\n",
> +				"xpcs_get_state_c37_usxgmii", ERR_PTR(ret));
> +		break;
>  	case DW_2500BASEX:
>  		ret =3D xpcs_get_state_2500basex(xpcs, state);
>  		if (ret)
> @@ -1493,6 +1615,20 @@ static const struct dw_xpcs_compat nxp_sja1110_xpc=
s_compat[] =3D {
>  	}
>  };
> =20
> +static const struct dw_xpcs_compat synopsys_xpcs_c37_usxgmii_compat[] =
=3D {
> +	{
> +		.interface =3D PHY_INTERFACE_MODE_USXGMII,
> +		.an_mode =3D DW_AN_C37_USXGMII,
> +	}, {
> +	}
> +};
> +
> +static const struct dw_xpcs_desc xpcs_c37_usxgmii_desc =3D {
> +	.id =3D DW_XPCS_ID,
> +	.mask =3D DW_XPCS_ID_MASK,
> +	.compat =3D synopsys_xpcs_c37_usxgmii_compat,
> +};
> +
>  static const struct dw_xpcs_desc xpcs_desc_list[] =3D {
>  	{
>  		.id =3D DW_XPCS_ID,
> @@ -1529,6 +1665,11 @@ static int xpcs_identify(struct dw_xpcs *xpcs)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (xpcs->flags & DW_XPCS_USXGMII_C37_AN) {
> +		xpcs->desc =3D &xpcs_c37_usxgmii_desc;
> +		return 0;
> +	}

nit: do you think we could have a better integration with the current lookup
codebase? (e.g. checking the flag parameter in the for loop below).

Regards,
Lorenzo

> +
>  	for (i =3D 0; i < ARRAY_SIZE(xpcs_desc_list); i++) {
>  		const struct dw_xpcs_desc *entry =3D &xpcs_desc_list[i];
> =20
> diff --git a/drivers/net/pcs/pcs-xpcs.h b/drivers/net/pcs/pcs-xpcs.h
> index bd99de569833..dd39774639d1 100644
> --- a/drivers/net/pcs/pcs-xpcs.h
> +++ b/drivers/net/pcs/pcs-xpcs.h
> @@ -12,6 +12,9 @@
>  /* Vendor regs access */
>  #define DW_VENDOR			BIT(15)
> =20
> +/* SR_XS_PCS_CTRL2 */
> +#define DW_PCS_TYPE_SEL			GENMASK(3, 0)
> +
>  /* VR_XS_PCS */
>  #define DW_USXGMII_RST			BIT(10)
>  #define DW_USXGMII_EN			BIT(9)
> @@ -23,6 +26,9 @@
>  #define DW_RXFIFO_ERR			GENMASK(6, 5)
>  #define DW_PSEQ_ST			GENMASK(4, 2)
>  #define DW_PSEQ_ST_GOOD			FIELD_PREP(GENMASK(4, 2), 0x4)
> +#define DW_VR_XS_PCS_KR_CTRL		0x0007
> +#define DW_USXG_MODE_SEL		GENMASK(12, 10)
> +#define DW_USXG_MODE_10G_SXGMII		0
> =20
>  /* SR_MII */
>  #define DW_USXGMII_FULL			BIT(8)
> @@ -61,6 +67,7 @@
> =20
>  #define DW_VR_MII_AN_CTRL		0x8001
>  #define DW_VR_MII_AN_CTRL_8BIT			BIT(8)
> +#define DW_VR_MII_SGMII_LINK_STS		BIT(4)
>  #define DW_VR_MII_TX_CONFIG_MASK		BIT(3)
>  #define DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII	0x1
>  #define DW_VR_MII_TX_CONFIG_MAC_SIDE_SGMII	0x0
> @@ -77,6 +84,14 @@
>  #define DW_VR_MII_C37_ANSGM_SP_100		0x1
>  #define DW_VR_MII_C37_ANSGM_SP_1000		0x2
>  #define DW_VR_MII_C37_ANSGM_SP_LNKSTS		BIT(4)
> +#define DW_VR_MII_USXG_SPEED			GENMASK(12, 10)
> +#define DW_VR_MII_USXG_SPEED_10			0
> +#define DW_VR_MII_USXG_SPEED_100		1
> +#define DW_VR_MII_USXG_SPEED_1000		2
> +#define DW_VR_MII_USXG_SPEED_10000		3
> +#define DW_VR_MII_USXG_SPEED_2500		4
> +#define DW_VR_MII_USXG_SPEED_5000		5
> +#define DW_VR_MII_USXG_LINK			BIT(14)
> =20
>  #define DW_VR_MII_EEE_MCTRL0		0x8006
>  #define DW_VR_MII_EEE_LTX_EN			BIT(0)  /* LPI Tx Enable */
> @@ -94,6 +109,9 @@
>  #define DW_VR_MII_DIG_CTRL2_TX_POL_INV		BIT(4)
>  #define DW_VR_MII_DIG_CTRL2_RX_POL_INV		BIT(0)
> =20
> +/* Platform flags */
> +#define DW_XPCS_USXGMII_C37_AN		BIT(0)
> +
>  struct dw_xpcs_platform_data {
>  	struct dw_xpcs_info info;
>  	unsigned long flags;
> diff --git a/include/linux/pcs/pcs-xpcs.h b/include/linux/pcs/pcs-xpcs.h
> index 36073f7b6bb4..4ea995b70150 100644
> --- a/include/linux/pcs/pcs-xpcs.h
> +++ b/include/linux/pcs/pcs-xpcs.h
> @@ -20,6 +20,7 @@
>  #define DW_2500BASEX			3
>  #define DW_AN_C37_1000BASEX		4
>  #define DW_10GBASER			5
> +#define DW_AN_C37_USXGMII		6
> =20
>  enum dw_xpcs_pcs_id {
>  	DW_XPCS_ID_NATIVE =3D 0,
>=20
> --=20
> 2.34.1
>=20

--0HBhAv0KCbIEbDXg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayv4MwAKCRA6cBh0uS2t
rNT2AQDR52YxvkAkjxlv1MKJLnXsQlxNolG9DB8SobnTtOwXmgD/X8khlKez1+T/
1dj+qg6JKm5dcae8SXPujr3nHG+MXAU=
=ejSh
-----END PGP SIGNATURE-----

--0HBhAv0KCbIEbDXg--
