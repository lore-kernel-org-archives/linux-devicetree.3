Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156806;
	b=rg3t21tdvwYy0m4/AUxsui6ggPKzeprgddPt/JjYJD7zvf73FJWnqLbKNybCHmieiCTd
	 9QSWP05X0BJRcLo7JxL/RObDt0aVxRG3r3+DrfK8j6BXo1Yemx5mlhD/KQNKUpjFWrpUg
	 f96m9+e7qG2jqKjiCQ93NSFrJpMPfz4RmkwYf6AN8IR1f/DQqTBedZQr2+hsdQDMnKNS2
	 XWxtYvCLjps3Sa7vmAygLBnCvctVmg7qkz6NFa7welG5jIteiMYUjhjQKLPEBqhUJB8V+
	 x5eo8z/Ihzv5l8HVlEkOWxT7DYkNLUYZb6OwOqcdeKcQ96CzDBMo5FJtrDxCk/Vy/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
	b=ZwV3yuwtgwkmqSZolxIaTMq0mi/56xZpD3DyfaRJtt7yjtJv9igYHXlHyEf1bHq3beSc
	 WWBFwtp0whS8cD3wItEuqo48wgv0q+CA19GnSmo5zfKEiZx6T69/GU9lA09UX7cEmANka
	 k/7+CeL0o0ZGwZObvx+vwJdSUng5NQR/yJjtTtjXw+OGKWT+egloa+jbXd9B8dOP2ZkQK
	 pdfzUfdPNkzqewEvHpY4RgUgbPMBdItd4GpbJosf3WOrwGyPANGUSDdRfq4rqDNAYMy9r
	 5V0S+MKKpar+NnDEloC8gu76PdpdZ0ti/B8gHvJ+lPFhRnSsJDJpPDSoafKG5KiT+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D287E606A697
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D287E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXCIm15Y;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyaDOY9z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKVwg1734213
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=; b=AXCIm15Y3OPqIiz0
	IVGHXcaiWyrmtGiiOkU4A+1nGtjcVCZbTiUI1uei9mIbpZdc8r2UmOXQb1NmFGvi
	DSk8rHj3bPEOC/KgIr7AT486IY4iqHfUUszMNglTEGP+BifphWWgJD6LplqVDw08
	NkPjMlGLJHsZYjK8jdTAn8ltXfP3iGnFSpFEV6Sb3DxANfjFciABczQSJ0vqmQab
	E6wPCHKT1U5d/ehpmI9jP+2tCqbeUPxsplCLh9eQKDON+1qQorrfA8qx0YyqH8rY
	taHciV8JfN0wUeNFke/bu6U5IwSNIkKu+Ln910HnhFDRmdKjhCDuDBir0j62oNuS
	bCXOrw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2f2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:13:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso17094685ad.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797156794; x=1797761594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=KyaDOY9zHmno7gq9KB0RR4Co9eLcyxxFeeIJc+ayf9qKRuOx3obfPSaLqpA21v7H+l
         i+EKhK2cNyJ4ba+QXuiexBxdFwxIKWrQcRgvhBf8W02XFeE+pHHFDuaZEXrKnU/P9B4h
         OZ0BBk66/xaodqroFtmfyBqUQ253F3GOugebqWYT8L+ZbWXKqtB7y2JcttUS9HtYfpIR
         IlE772BwppL5a3A+Gb6jEZVZ4gQosTGkftOKOaRzB+tvds6l5FhoCd9LK1efEbMs03ju
         BonUlYSvsRAiWExWJEf9iA3XOUXrpvTvvb3/4UbhYOC3QYxPdjAwpPv/ikP9RpIDOJ3+
         dT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156794; x=1797761594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uEr+5UuLQFm0RkFYTFuAJjO3xjRi5THHEf2Heo3Etag=;
        b=iqW++RpqEK02yfznAMKldT77EGQ0OY1nX/Q1wp9OgXrfBaxa2WOXVkbvk/rbgmUtzl
         cvTWv/aPUieEDgNNLuMp9CpEcpkjh8BAErF5sZ1wyEh/46mmd5+YqNfWWAnztG5/pAe0
         zB3PY1XKucRoky1cQ3gyI9MqUxaHPLMRjtOmKT8Bdmdx3rU/PxzMFe3DUiOEpnucYgKG
         Ksc5A3XKyJn9t3H/3fJvFM/Fup8gZWdedbkUVrqDSRgwnQj4JmRWTcm5rUQzUJecWJOe
         nmJYWIdytM839LOqVupiWcmb5PvSPUfnn8UJcAu9wtsGhFuwv2R5j+z8xb3brD6krqCr
         ST7g==
X-Forwarded-Encrypted: i=1; AL+hErHOHIJtJ55FJI4GLF5rrZ2M9fVoOJ9kIYqgjm0Cfb671NgWcbg4RiHFBNrHR9ucNmtzUAj7iLzK46X/@vger.kernel.org
X-Gm-Message-State: AB4q+uFk39uVHXEgujBy3nKus/HHUVKujlqKAfY5XwONiKyvEyyg7LUc
	DDHHjFJ9JFpwSy/ClVKe42hSqwMjYQ7KVAzBBwyNdhPO9WAjEfG9m+D2V25ZB+fNHAbgqyu8Pgi
	9bRDUkFbPGJGfJZWuoj4LqxjIOD0heGHROz8xKj8shm4gHNYRFNjtQAioDwgTxrco
X-Gm-Gg: AZFdTZdTVZhTnaVl/GTlRrY3w83GgnSSsVnGa71iZOjqWUVRvLtfBMRoggiFgylKGq6
	HgFH+8jVEIclDkb86bTB4HRSUnkPLmgXCoiLHykfyWdot9U0NbzY4+0CmeO6YUK9DldI9gUnq78
	FIe/elQGJTeZBNRUErCTPCOEtoqg01pvAWaAad7OV+lQ46gVMw6QAj1AA8++Ws4rFy5h+9+W/gK
	+sri/5SRxCJslRpdDBw2MLqYXn7Av1K20hkM9wzdFJsUOVbfbCdKQCxPhIqcVzYEV52XwJw2h57
	KgFb/rLoFCqxYl7E0lHJjlda3d/ySETKOw60gp2rKgkT7BTeptq4jb1Lp/hFzF3FEyJnrnkvOyA
	frAt4/axp3k0qoulal0jc2SwVmeJUIE7w3i9NhcQdrI4xyHFVnZU1E84l5ddoQsMI2IP4UReyGZ
	R2Q/80TsZKNyI1rKffz2C+DlYnb3LwWxo7CtdBKw==
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935143a91.31.1797156794239;
        Sun, 13 Dec 2026 02:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr2935127a91.31.1797156793761;
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Received: from [10.133.33.25] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm7009829a91.1.2026.12.13.02.13.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:13:13 -0800 (PST)
Message-ID: <217fa178-7531-4831-9d73-ce20faaa9bac@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:13:07 +0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel
 <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
 <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
 <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e6fbb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=X6-Py-XEPCrQe9NCFKkA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfX7QldyYSrfwqF
 byPVt3Ck7+Iay0SeNb4xYregzW7OKorzDhIzCJJyHkQz52KjbSlpVFgPIzMAJdZMhgUOcuHfY7B
 pDsnU67ySmuESGwtVDRH5R+DVWKLJz9kGg/szdMSVKBg8YiIkWZ+TYDq8+VUFbrfbCkIlg6mq6u
 u8FZumRx8uK3DmNCRpEL0bF4G0nCTbNyXQ0mD6H26G4zTM+FQmoXdtSvZAna974fprMe9+X1w8k
 /sHiRYqYGxyrTu9v7BLMql4FZTwdfIvY5c051NVM/tXxtVosqjsSXSmeOU0jxdk/H6IHaSkJClG
 83HwMqSLOWZ2/swmR9rVvZE7nGgQzblxGKoYbcf4bHzd6s5h6olJrpA96Q6UQKOh7sD8F5bBatk
 NTjk1SpM2XPoNzLclzg+MPA/xPpy2reRZTWyJgMZZsi2FTPNKfxXSoZvvYmRgaZF2IQW2LSAbxl
 PzytoIJbXoZeEW+6R7g==
X-Proofpoint-GUID: lNZ_AOexh9HUHcZuFWogaMbGPvjk2k1I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzOSBTYWx0ZWRfXyyfxCy75zJMw
 90RZsdcA4V5pBHQW7Z+7Z5IiyP+aIONP3NIYfpabasnCBIZaon0dfddayEP+d+vPmNCR9cEyQyz
 ud1FE2jS2ZIqxiyzdOFBG2vgdCZOozU=
X-Proofpoint-ORIG-GUID: lNZ_AOexh9HUHcZuFWogaMbGPvjk2k1I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130039



On 12/12/2026 9:26 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
>> +				   int reg)
>> +{
>> +	unsigned int offset;
>> +	u32 index;
>> +
>> +	switch (mmd) {
>> +	case MDIO_MMD_PMAPMD:
>> +		index = IPQ5210_AHB_MMD1;
>> +		break;
>> +	case MDIO_MMD_PCS:
>> +		index = IPQ5210_AHB_MMD3;
>> +		break;
>> +	case MDIO_MMD_AN:
>> +		index = IPQ5210_AHB_MMD7;
>> +		break;
>> +	case MDIO_MMD_VEND2:
>> +		index = IPQ5210_AHB_MMD31;
>> +		break;
>> +	default:
>> +		return -EOPNOTSUPP;
>> +	}
>> +
>> +	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
>> +		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
>> +	if (offset + sizeof(u32) > priv->size)
>> +		return -EINVAL;
> 
> Can that happen? Is the window not sized to allow all 65536 addresses
> in MMD31?
> 

It can't once the window is the right size. The offset decode covers
bits [20:0], so the window is 2MB and the largest offset used (MMD31,
register 0xffff) is 0xffffc which is well within it. I will remove this
check in the next version.

>> +static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
>> +					   struct ipq5210_ahb_mdio *priv)
>> +{
>> +	unsigned int count = 0;
>> +	int addr = -ENODEV;
>> +
>> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
>> +		addr = of_mdio_parse_addr(dev, child);
>> +		if (addr < 0)
>> +			return addr;
>> +		count++;
>> +	}
>> +
>> +	if (!count)
>> +		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
>> +
>> +	if (count > 1)
>> +		return dev_err_probe(dev, -EINVAL,
>> +				     "only one PHY node is supported\n");
>> +
>> +	priv->phy_addr = addr;
> 
> The binding says only 0 is allowed. There should be a check that addr
> is actually 0. And since only 0 is allowed, you don't need to store it
> in priv.
> 

Agreed. I will add a check so that probe fails if the PHY node is not at
address 0, and drop phy_addr from priv.

>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct ipq5210_ahb_mdio *priv;
>> +	struct reset_control *rst;
>> +	struct resource *res;
>> +	struct mii_bus *bus;
>> +	struct clk *clk;
>> +	int ret;
>> +
>> +	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
>> +	if (!bus)
>> +		return -ENOMEM;
>> +
>> +	priv = bus->priv;
>> +
>> +	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>> +	if (IS_ERR(priv->base))
>> +		return PTR_ERR(priv->base);
>> +
>> +	priv->size = resource_size(res);
> 
> You know how big the window should be. So validate it here, return
> -EINVAL if it is not the expected size, and then you can simplify read
> and write.
> 
> 	Andrew

I will validate the window size (2MB) in probe and return -EINVAL if it
does not match. That also lets me drop the size field from priv and
simplify the read and write paths.

Thanks for the review.

