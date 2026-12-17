Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527580;
	b=bGxGPzJ4+LLsyeZoUbky6NcxWVdg/sa/niwl/taP6AdpfUQhjDNb5wPgEWVkB50uafd3
	 Uieqmd75dtzXH7qhROwWdm0oPCE9Y5EBatr3dxbJ2WNhRMLtPtiW5NZ9i1rTRYBoZKwsm
	 j8Ik/x2AOkIHS2qjf+LxW2bYDkr/D9hO60hkkmAzp81PdS9Djc8d2Fiw/cCFIQKSfWde8
	 KNDhCVswvIJpfFEpd/9XY9apTfOn0DRiSN4W891fJ764imQOtLsadcbbxWN60+fk+7hbi
	 b4B7Y/o/k0GSHFGtM76KOJAYm6d1/mq2erTeNqSNVbmC1ZKflMdaJaGVtknahWSh4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
	b=fzHkFiIywofonL2VSMhy9dKlGF6h6hZp0ClNt7dLorrGwvXIcuPNl/odHWm8yhCfa4gG
	 4QFLq3h2xTY23EPPOpo6h2Agp3Z9x2CvN+NQhM1FEQn6AsTO5A/ycCO5hjb91pSR0Y6jV
	 HUymBibitO2FLmXTpUBfGSZXDOytkUZ6y2Btj6GODymrvWqGl5kw/vj+HFTZeasnB0Ask
	 F0iWnOzWPLSWjK9SMDJ+D9pfWG1EJyd5n542nC90SrLCCW406EEspm6YHmgVdpVMMhpux
	 VtdK0HL9Vks5uQHhomRIc6gM0SjMFpxHE/qZxUGguwoZp3s9GndeLGeoKWXcYdK25hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z2Tpvs/M";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9FF606A6A1
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9FF606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4gCwN5+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2Tpvs/M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZVW4068358
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Vdum7kno89dgrt08OmCeLdmn
	RmmAyUkJEIpuiBOB7jE=; b=p4gCwN5+DZ0A53+85qcFA5GzX/sT3PCiQewvZh/y
	YWn+sB47iKJkeJz5ga0wFowSfYo5ELjv8S/TPV4eP7uEKbCKm48myqVvYKwmRW1q
	LhwjyNs0k+DvjTDTd+8Xp0hUc/aegSDbXgb4jD378ldXPWwwWdZi4Du9w9FoMfpF
	y3BxN/koRNEKSC/3zBJ/KaQWxGWIzcdeXcbCJR+5Qc0WHfnn0b3m1VaX3X0QBunM
	MPBrH19t+KGcEWLl1AAv4sdDi8avSXv+JgyjUXZxTcMVjKo1A6Agn1quZCGfaTyk
	nx4a+Zg5yxCJHJGNJv21+oVhySf0PBOikG+AcLYgcChoDw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjbxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:12:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd7794a8f0so124585137.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527578; x=1798132378; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=Z2Tpvs/M78sMR0uvUwNmQwvnYR162zRmq6R+ha6wqKL9NqMDcin6ll5X+c876MRB2J
         qZIcbDNNzxKT90n18Ni8h1izqe1sIQ06TYjovT7XysB2wQroANGaft///C6iCqQeZbDK
         bdxYwJalAO+gAzzucDAERXoe9bqJJsvkaWEINLBVvk/f96YWZ/ZCmY44u5gSeXJYb/IC
         Y/04XYFbrk9Kv0oThmjsltUqLh3uZJW/G5rz6cAaXbEz0515LZ5QFxoWHy+erw4IS/t1
         cJNpTKCff7QwiobZF9V6kGVq7iBOh/JkSM12P5dyAc+vaYKqwSAjts8qkvsYnxF74H5G
         7Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527578; x=1798132378;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vdum7kno89dgrt08OmCeLdmnRmmAyUkJEIpuiBOB7jE=;
        b=La8DJmPsUtVlFKNm9tqnSuvv5OlJ7hbQ/4gY4wXQqQ9ODcpl1Oy+iXPWOlv9Op2qGX
         8Av0Z/W1hxSWNtBOcsSH2VvuZe7LSb23NMb4tV6h3JQWfuELjLfwTH1Z/MvAttcnHtq1
         7rfsd6drJzneyjLajLovGGtqUk/OCi7Kg4+n3qZuG6Ic3C2X4z6llS9ZV+g+e8tHg0Gs
         oGCRz9BEthTgBCP8iiysEysdqyKYNC6gCqw3yB/Ec+wKz2zTVZYiXjYI/+tmOVqsf26l
         idKCWAsQ/xF9JNPvM0S+DFjy7Tw0s3XZMlsoCv/osLJNAYcihnUr9FhIZQAhV7qwrsWo
         euAg==
X-Forwarded-Encrypted: i=1; AL+hErGjLaE7EQzk32/MQ8c/uGlh0S93edyFwovFgw8V/SYfl75TnFZdmF335u4zMtDWQuugRJ8Qm61Mh7WC@vger.kernel.org
X-Gm-Message-State: AB4q+uEpuKqh/ht1ulx12tsh8gGhY3MdyxzEO7J8IJDZIq+dBXDMRMbm
	HV+3oc87DIcuOcAEIqC3JmxCg+uCFG8ua7MpSsL4V2GACGxkMa4YA2naFglxL/5yevDcENk3FiX
	W9MgZz/Ynn3y/kSX+9Yf3YIpsCM3X09oZlMvvRH3TzAiel4XXl4DauJ5B0FJqod2I
X-Gm-Gg: AZFdTZdLJqm7CFacUZHx+aL29bkHpHW6yDtwWhysgTIWXwE/o0Aw5lqeSR6VEoLyAG+
	J7ChnxP80Z6Aqr/JO2TQmW2775UVnD4ScNtWNguWELtDJKMaWITo2+e64bKvaACs4CxFmIj7vaA
	++QBB8vthCWI6aEP5HeRnKPWoekhpk5pTOr2komQ2IIsEN2ykrKeSEsGUEhd6gW2ieU1wnJvqer
	wclWNqjTHuxbiOXiVdCosehkm6x3FTAueIrEwh/F+OpzAimm5rtEWGlGQ6wWJvONs6rn5toU7F+
	3erJwpd+kyLz7rJOaaHaU9YISl7gz5WSVXaJoboQYBfMr7vsEs3gO4/WlmrH5EyqBbBJ0B+Y2q+
	RJa+rb7gQHlb6/B0wLF5gPRmOyvI2mTJO3w2YStDh/aClC0m/HbnrqFPtF+Xh8gFmpCHVB0sIgy
	U=
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381729137.22.1797527577684;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr1381653137.22.1797527577015;
        Thu, 17 Dec 2026 09:12:57 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm242464055e9.11.2026.12.17.09.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:56 -0800 (PST)
Date: Thu, 17 Dec 2026 18:12:55 +0100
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
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayQYF-WF9mq2gcs_@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="k67b6VAZddAezzxA"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b24181b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=-f9DuFLVxWfUW0TeItQA:9 a=CjuIK1q_8ugA:10 a=G2emDI0Jf_Pwz7Czb5QA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX2kOJEA+QeM0u
 3I1waShW7keYVSq1XkMFcDt6yDqSHZ0fHXWzj/EGZId8Owrl5jL1bQYNzljFzFaP3lUyhDFbM8Q
 2yIZ/a0FBTiOf3sHG/t6dyTiYPOqseY=
X-Proofpoint-ORIG-GUID: IDLcLsHgQO5SWg8wbyt3VZkGwjY4ZDpP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX/4ICn5ewrMXi
 bYFPSbpTFVsxrdqKjTSQ+DE7TjNnqq939O9rb8aOdO7u2TCShFkCFansWP604fgJ/7j3L2I7eMG
 VYtFLP5doQRwa/lKS7g54L3XJ+Ucr/8/m+/kLlcaAY0c2ijvlZs3J3ZjTSGRwKzfoPrWe89SYJ9
 djnfiLzU9CCjyh0bbK15zYmE5X/o/1IaJLcBOlkEBjbm4jTQ3/7/XVlyG4PQIDVBWfU/IEvRhvI
 DguUMQeaxRrRJ/Tjc1Q9Ax25BzHYA0bjssMtouoYCn+JgjX07/vEiUSoYmQ8ZcU0KXj/XW88YkH
 BdMAqVt8WyuK3mGii6PyzvLQo2OYj4tvOoGhJrMWtc2QRwCPvT2BQVgI4aSDg3OhgGmmnK7oT8m
 aXqpldWCSqhsBYFVETrOIbKVDj7AMBnvPw5wrQQ2KeCA/3dFKqTxc24vb1b2zL8KEx7/uH1gJmI
 hsxekfDDsYooiHxrpYQ==
X-Proofpoint-GUID: IDLcLsHgQO5SWg8wbyt3VZkGwjY4ZDpP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068

--k67b6VAZddAezzxA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
> GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
> backed by a new shikra_data descriptor that enables the three NOC clocks
> required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
> and the 36-bit DMA address width.
>=20
> Set the NOC clock rates through an OPP table to ensure proper voting of
> the VDD_CX power domain. The stmmac core enables stmmaceth before the
> glue driver applies the OPP vote, both at probe and on resume. The
> glue driver selects the OPP before enabling its link and NOC clocks,
> and releases it after disabling those clocks.
>=20
> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.
>=20
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> v5: describe the OPP sequence in detail in the commit message and clarify
> the implemented RGMII_ID support to address queries raised by Sashiko.
>=20
> v4: set phy_managed_delays to true for Shikra and reworded the commit
> message to clarify concerns raised by Sashiko.
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c59..0201ba2e3158 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const char * const shikra_noc_clk_names[] =3D {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data =3D {
> +	.dma_addr_width =3D 36,
> +	.has_emac_ge_3 =3D true,
> +	.noc_clk_names =3D shikra_noc_clk_names,
> +	.num_noc_clks =3D ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en =3D false,
> +	.phy_managed_delays =3D true,
> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
> +	.setup =3D ethqos_hlos_setup,
> +};
> +
>  static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
>  {
>  	struct device *dev =3D &ethqos->pdev->dev;
> @@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[=
] =3D {
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>  	{ .compatible =3D "qcom,sc8280xp-ethqos", .data =3D &emac_v3_0_0_data},
> +	{ .compatible =3D "qcom,shikra-ethqos", .data =3D &shikra_data},
>  	{ .compatible =3D "qcom,sm8150-ethqos", .data =3D &emac_v2_1_0_data},
>  	{ }
>  };
>=20
> --=20
> 2.34.1
>=20

--k67b6VAZddAezzxA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQYFwAKCRA6cBh0uS2t
rERDAPwLy8Wtzs/w5MUPLPY8vYylnUlm9OOzg2hczcqLEXITQwD/RRGRZn4ZPs89
pIKjEa/r7GlbNx5z9cA34CLQDAe51QQ=
=dxgR
-----END PGP SIGNATURE-----

--k67b6VAZddAezzxA--
