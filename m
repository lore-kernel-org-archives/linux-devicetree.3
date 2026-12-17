Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501980;
	b=0o9Q3zTdOaOPKwz0jRYIIL0vU9BE/rFBUcllPO38kjj5ruyAgrZa4aH2MKlGYaORG8UT
	 YQ77drkTi64OfbbdswclUfb2klYDwIpRn4hB1Uh+P6s3Wt/fptLLOVDH4RnSSCaGgrNLh
	 2aeSEfcB6kXss0i4JtOz25BxymsjiA9yLD7+5INYyPnfGdp0WcZkYsYZ0wqOpMY0fHj8/
	 tcokIVpl7IXxzr258dk4ZCOFtur/szauPXbdcju7BF297pl5TJ9CH0cHSVXR/aY5sgtF3
	 ZexNNEM+5fuubGWnG7wJtlgka7A8lyXGsAm6HUAc/DJu7qA+DM/vMJWI8ldKg4C27BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
	b=apCcLg+uAPirljmNVAPZUKoIQTf9+DOcu5mdTpaF2/+53sHoE0N61vXyL7a9rJ7hfBTz
	 1pbOgTseCksObZFvAeVCoAJiQeqs25qTuHzisWb/pqY9JNoXYwn65CkDlgHvs3NoOSAIe
	 vP6oUU0V5c2OOw0CaZmHyOOEXSsDV4b9nAo8zhQu9lK06pqhL+CdT5KINHDJEIbRmwQgl
	 /X0ycph/n3MLYPwDPO0V5a3cgaYpEj38ucRNQ/bqNlQETLuHafpVAbmniDt1Z98AXNOB0
	 wrQcAZ/ii8tmPWKNj+MovAdkYTUionbsjZ5A9dFTbNM2GN/E6MUWRvfUaYpOzEqqXGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4F6606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izXOfWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZShdJORA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iRAt3859807
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=; b=izXOfWRjjmMm6wCs
	PrUrGza/+3YuUFXN1ChBSsp20+XhGyvehC6RavCzVvKsfrnF2vpv/jyyAH+S13pw
	rx3oonnuBCK+vRaKmmmh27rGoIXZbPJq0JTkJ+TCFcB6C/BcnVAwkcG/GuL/ldVo
	A2fZgU1QBtvyqASqRKaUz5R0UCJOGk29C1BuMhoOlOmCCpDg3gKZZQvhiiP4kdKv
	weOIxwdpssPt9ay5Bt0kXqlfs7DbPuWMVg/JpkBNg8JNIsUb2Fs7YZu9hJ5M93Qn
	Fj/MGq9paWUC27p9OlzBDqlnkZe2tddcnSMyTSAsnvoNucBbHK83GK+Nml78onRz
	I/SHog==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce83p0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:06:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so795922a91.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501978; x=1798106778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=ZShdJORAlfnP78+33pg53gdaLJYEauSr1GDf6eJxWxQAFgg92NCmKQugMYHNxwzXuG
         UgC6y8Ih06GxwzsqSqL0nMYDft7C/Pt66mb+0uYb4XbRXWjyX9pzbQ8QsK4AHn/XWPkR
         znzg0W/9GF9eg8OMObbm9U9aWZ6HmCk2kUDa5NiwNjIhoZv/4V7SsBAlHDVcdqhQcQen
         tNpecDAezJfVl3mkMtMgED9VpPNBGR8E+whsgUcRvoRj4fUG2RqqdvvDdJXntidsB2CP
         sTYyMczvACjWpRKVQkwYkCBX+6g+mYad7K1E/91zdsWamTFiJjsZy2bRkJaymvqja5gq
         YuFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501978; x=1798106778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb4rzi9tsWyOOv/oarSu4vRcDrRqOwNS4ITNNyFBIAs=;
        b=VS9b3cfX6zMqk6yyP96rZy0kcDnf2S2wXHHO0Z/UDP1D3XQqQ/6duMOifWZXn+wuzN
         ciD7f3Prkh1p2uHpZjrReO4ff7SRw/S7chVcqoHOWcg/olabw31uLJIZmgOeZeQI2hwc
         TPWZtN5hJvWqENeQjp6blUcraVP0uXXGDiI7eBW64hz2K25eqgxjz5BoNyCSxz8tI1sm
         oNdH3ZA2cBnsQ6vVpxq+RIIi6m6GIIJxeK78rgU0Key4l162LnS8O7F2mWorM0r2XRy7
         hR0f+pfor2rGrxiUzdoIh/T3YjjaBqSyzGFR12FgcDzwgg8QEIrxdf0OqWEPfj58+mqc
         kDdQ==
X-Forwarded-Encrypted: i=1; AL+hErHLHf8onRChIItMfqbwdqeheU7BfdJfQ4FCmwBff0x2NqBbiQ+Apu4NV8YWx6ttDnUWhDzn2edhdDGv@vger.kernel.org
X-Gm-Message-State: AB4q+uHymRbNwlJvAFsLbKXy/6MNtKMlkQp+7wQWvFSbMyJY0aFe4Mm+
	y6DeENiiDiejCYYSfMXZbzBimeb8S4agLwMritwKi91VEl+cf80cmT8nVnqdzIs/VaXIzpLi2+s
	e8VcFFRqKQEFXhfPq6u+3Z9ERsxD+cWN6lUt1yw3fP2E8sZx+GF8dN8ciwHEkVJrI
X-Gm-Gg: AZFdTZf14UIE4nvITr9mSgWFBqdAeZ9MFLQArVokI2fLLZ4u64DbgQSvfWR3faLhA8O
	9J9papl5+k9CsQev0/Es+eIOH9SEJD3cjFc23Vcqf5S+30XsHDQRN2ib9Dv2hcomnitZI88o/NZ
	3IMegXuYPLLYBjRuPVPLTr4iUB1L+G07GVpUWJ0Tdlb0yG0POQruPxxFCVBIH1n7/uXcopwZdfg
	t1s244MuvRiZ/pRrrVLiyVWFv6QVMGTtpo3lUwp0NZMB1KmygYU6M9eHhAa3bPiNNceimHj+XAy
	c4RjpKRrik5KhZbnscjYamlTd3SKOTk+LT6PomaADJKbVY9ctGxaE9mj76I3kGQjTe6HXX3UrTJ
	6hsPmzBgyPCXVlgwNDACn42oOAgJ7xEYwZVYS2HMR3eFLqvFFDCu2hE6siaNTnuClNICFMmJU9s
	Xxew4+IHH6IBd/WByRGNCqHSIqPX6WTpSSz84=
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054209a91.18.1797501977612;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b96fe685d5mr1054181a91.18.1797501977152;
        Thu, 17 Dec 2026 02:06:17 -0800 (PST)
Received: from [10.133.33.87] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm16183525a91.6.2026.12.17.02.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:06:16 -0800 (PST)
Message-ID: <fa22e91f-f4a6-4c8c-8276-d3d5af62a35c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:06:11 +0800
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
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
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
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
 <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <73ba8762-f9b2-4289-b598-bdd8b58bc21e@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b41b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=mqn6YTqNp3iJm31GWRwA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Dk7EvYqF76m5yR411nxKZqAW1ekerUg2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8CKdWjsDqO0t
 n43th9LIv4hQcvRBOJ3fuyI8wb5Hz1IRQ+gWF2+mc4dZdtvxG/zT0WqBhxhcjIfS2959qGAQ9Nd
 IoVGnTuQdd6q1T+D+AO9ux79dB3Dd0E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwvG2PR4WSqtt
 z+CbX/IePgx8uXgzDG2ajqs9TC1kF+b3neqgacqIRecmhX+5pds8xZOHgkv++RoihFV7d99EtVn
 co9RJ3QWhoyKIVwskvfInf/GUNsuHBvTq+oy6gH5NdDjzfOGGhL41u+A/Ees3JJS7Sq2uo7qqjD
 bH8LvvX0XaGdT7E9U3AVWFCoyRo07UTgQ11Dvz60zWYKxxUPzA9i9FtXIvPz6IXOCsm80mG9v+U
 byjMzeIzGbGcrvxGxdECBgM7eISGz/Ufu751Ysvd1ihtQCaLTqZjF3AOc3jXJg3PCDhrQlnNlCF
 Lwzd4KG4dQ4D+DUcQEEZ6dpMCu0NywWX8ha7qT5sepWL0u30i3Xk8y1vHqLw9ecEoHv8/QFs/ys
 pt0ucmhiyziDnaxc4NJgo5zO8l3TAnfVowTotaH+pQuulhkx0J289ZEEnePgiTmwbByYPyRt5I/
 jhD5HNHBCVYjO9gjNHA==
X-Proofpoint-GUID: Dk7EvYqF76m5yR411nxKZqAW1ekerUg2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040



On 12/17/2026 4:25 AM, Andrew Lunn wrote:
>> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
>> +{
>> +	bus->name = "ipq5210_ahb_mdio";
>> +	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
>> +	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
>> +	bus->parent = dev;
>> +	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
> 
> You can set phy_mask here to limit which addresses will get scanned
> for devices.
> 

Thanks for the review.

I looked at this, but since the bus is registered with
devm_of_mdiobus_register(), __of_mdiobus_register() sets
bus->phy_mask = ~0 before registering the bus, so a value set
here would be overwritten and only the PHY described in DT is
probed. On top of that, probe rejects a DT PHY address other
than 0, and the read/write callbacks return -ENODEV for any
other address.

If you still would like it set to ~BIT(0) for documentation
purposes, I am happy to add it in v3.

> Otherwise this looks good.
> 
> 	  Andrew

