Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425751;
	b=32wUGn/WmEBaKmjN23KHSPavWjRTTfxdjNHOOJHxKBUXa+Ir7vrEDL6lUIsBMi2Hw2HK
	 jmzaUFufSILmQz3xNQk6109gx/8xMzJPxnvZxL/mK12W+hGe0/BZeNZh4YVAAKMI3KlFA
	 jzieumo+0vfV7GurCyYVBHrDJLuzzxVpthh1WI0L3SWTUtt0trTzr9OaDkSM7w+itffHL
	 dE6/CpVLHWPGqR8eo1KKDOXV0+lPKpavOdUjaSHLHpcelVXuErhk4unm114Sp0OqioiAy
	 DbKVzz2PgnMwCfV7Oi8vtTgaT9EAqaSuBkyJrT9sXEUa+axeoWPHp2cn2CRC/5HShhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
	b=PYrZ5V63mcYp+F8f0gXyVqYDp3xMrkLq49Qp51ubNrLrfkRxs+H/aIzKnryIp7T0suYX
	 nZ3MIc8+k6U0thp9lpkIdG8mTVvgihtVW3pwXyBYJcJEVBZtsHLAfaelGGrT0603D+fmd
	 OdlthSBCHTc+16YRwDo6mpcY4jY1f5z15NpItPVG4EpBcctUAI+Jkq+5xd0AgehnoOkvR
	 53DZpb7YTNHYSUWRN+4IKfhLMBRYZbVewirptmq0RO6hoC3BGJTwe2ioIPjH9GsdYv01t
	 WBhmioM5/ALwt09WNqIJdfRYDm0XggNGEGPuhO/gYTXPV+CvNal5JU+IVkqecz+IE5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJ1vYns3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+P1bVe7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F27606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJ1vYns3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+P1bVe7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb18a1448887
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=; b=hJ1vYns3D/CaUTNE
	jlVOnH2ajU2errdkWmX5omo9FaxRVWYecRn+21t7bsRUafW58UZXFimPr3AT3UvX
	uZO1pCZUkMGku36yiiL7qOvqqo54aty+38t17o1yGSwAILwWtaBDkW44mA0UQVJk
	bE5QqJDxaUrJ/9UDhvPEnfZQ+gGXQDPpfpAGKyT4x6RvtK17X8pvtK08uhEhNNfU
	DuzYzkdBLp4Z2FmtWpDMcqmzF5lFFW5COjL7X19yB0KnwcoW0IYYn/rC5yinmoIp
	yDfjHN7i4JtXki2XKQPDyB8g6mIpPJY5QQlcAA+xgfSsozfth2cBOlDmDR2JLANG
	oqIsow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70ekm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:55:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9539f7f9fso89529a91.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425749; x=1798030549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
        b=Q+P1bVe7qbS1TdHekppgev8wsg/fo34ejJbQA0L8ek1P+QhbITaYZRMpnsTGqGdI4S
         8nWh5t7u7K7Mka5yF8pQ6BXie306NNr0/JQm7Y2Qk7Ikdu0OX1pAnea/E5Uap0I4RbUS
         5L95+fxTDov7nDK5qgaiNigeXYL6lcqTCq2d8nboaNasgD+y5EeDq9d+bLddlOyfDwey
         1s/2OVjKbtqh2cYBRHvYhI8LNLuKvwvYW/x9jYM0oCt05tCIAczsPmN0FNCDN9Z5SMe7
         w/L4maT4lnLgsZ633jfBusiGSgwGz7b5+UQcR1F4TzqpHIyA7ED/YYTtyRYGXGYmqS5H
         y+nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425749; x=1798030549;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckDhRzfI/M1sxN15DeYtsXDs5Ms+Tfcl8xQsHaDbNEI=;
        b=1QaUoZPcrCEUPcm9hPveO/2l3o0EH2X1DUe+5rlF/MDc/rk5vzbB6CZtziFL4ov6/B
         z0c86cX61lVqIZ5/FAZCmP/7B8AsWKTTxrSUr6uC8kYuvGTXGSL7kglyXe2o2Ccgvs60
         BTnWTcYHjWzZPjq2t1dXNt/Bkf9Vvm94IP3GX+c7ZzcNpK+l+S6sWQ7Gf1HbshjwCY3g
         +gSXrnddkCCMG++36JUrXVBJzUh9KB4EbwR+Vecinxkai8UlbizVgAsyZgdst9a82IS2
         dTiZcIEClCEHCVqRE+H5cCilS4Dzc8pL9ybXprlq4rR8YAfkiJI1eD65gbqo1j4cD2cL
         h8fg==
X-Forwarded-Encrypted: i=1; AL+hErH9t9rHo8LAskGKqwe0NSHSqRlykg3bvZRiQzBBMGip/IGkaivc2Q8L1e0eeyGKtAN7Na/JDptiCPJS@vger.kernel.org
X-Gm-Message-State: AB4q+uG99+nYLbK5adEVkpqh0spiI+x6H7GBRXVV5eBXRrpFc5adjyXV
	y9CUkXMLdc3I6pCo2dFIG6cjhHnOosFAtoyyYd9uyYbl8JxKBAREtUL5964TM/nrkFUKI9T5b9F
	5UQ0/UI95xlid8o5KKH6RlAI6e8IZkDxhDPIjGTwpN0zL2Buix+QmhHnJr43BtyNs
X-Gm-Gg: AZFdTZd8ezUoPMFvP8tCsmnNR9vVnoHBnT6fmCpCrP4sGigXp+i+BYciKAQK+cXegf+
	puNGhODmK/RC56tjFuVavRUXc3aLTo/NDQ69QaQUTXjA2diHwUa0QSxbk9sEUt/PBcmITOeDTO3
	wAOx2a+qE8A6PK+EyuuPiI4wHacfWj8njz7UUYiDInjgNX/+lDBeKFfVfO1idBHdy7bVwBVIrf2
	kKAbxb9e4ntnX8dEbTuSEU6kZEW4h0+p7L4DL3ciSIVhG1sx54Ey5NI68vgaJbKIQUjAvVY60LS
	xWmC/mUmyqoe5aETFHIpcyUKZCKJmnsEcDthp1lSfxC81no+r4z7deaW2GC1FdbD0b7lH4sN2Bd
	2LzDKsbigG/lPFz2tVCZZbudW9cmoQN9WusXTs+gABYKkt2uijkyW8lNkpMB2ogtV0h3fK1oCWk
	CezWcuoyT4s/GSfiVOjXz3glQGhNs3fhoYrP2yl/VFqNtE67PzmGxXIFjW2MoNIi4eXi0I4PADd
	Hk=
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4450673a91.2.1797425749131;
        Wed, 16 Dec 2026 04:55:49 -0800 (PST)
X-Received: by 2002:a17:90b:530d:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b945f06b34mr4450617a91.2.1797425748516;
        Wed, 16 Dec 2026 04:55:48 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm10411348a91.10.2026.12.16.04.55.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:55:48 -0800 (PST)
Message-ID: <ace8a1c1-5c92-4759-b334-4c93f9e70ec8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:25:44 +0530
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
Subject: Re: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible
 for Monaco SA7255P
To: Krzysztof Kozlowski <krzk@kernel.org>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <83c902b3b2d373f2f4a715bc2576cf030b4cf2da.1797397676.git.ninad.naik@oss.qualcomm.com>
 <103fce94-a630-4a5e-bf72-0749eaf3f48b@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <103fce94-a630-4a5e-bf72-0749eaf3f48b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX+hx4Y68NOAXk
 uH4pVq3YtAQBAIu0ISqcAesn6hrZOj21PVGOc9vxv3hGXUimDQqEdrX+abLei7Ew9uiZTfT5ldm
 xuXPUIDqB/bUP4WdmslSeN+qJTkbtQs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX74jJQ+Ft6z9t
 8J/eanYkURG0jtidBnrAvE4oIM4cwXmmaPQGwGEomgILELMVSLsYJABbQfN/WfTELW9U4g5JyUo
 GZiARjC7VOETOOZYTxaTS2XnFVHI3v17jQt/+BhSoWjk9f248WzMHfYTtT1cW9l+i63pxmbQRGX
 MCRrO++wrvH5a/aK3vjDsQXIgSt7dHJNGcjhhwL5z6puADyNyrynW9rDzb/3pagqqqV7kWI55Xl
 lOSVE6FGhwLqXSpSsu2B26/rm6DkPoHJxr4shEj4lCLPyug5JtGccIK2Jy1HESQOvqjX9tBi7uF
 gx+T8cEy/Vp4+HHemK29Ze+P1riRFMzt7O5F4KcIomr9PnfV0nQQnFqeCgXVWccYoGIcfGznjVI
 MsvcxEifRC/cIqxYCVmXpL9t9oyLA0mB8LcC1LSuWqLu1zyU0Ife/XybiElvI4yceulb0Lp6nSv
 R00jV/XebhsrPP4xLQQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b228a56 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: xNhoqFdK7DIkYzoC6Eo0lMGAeW4wnnEs
X-Proofpoint-GUID: xNhoqFdK7DIkYzoC6Eo0lMGAeW4wnnEs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document SA7255P QUP GENI SPI controller, which is compatible with
>> SA8255P controller.
>>
> 
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
> Best regards,
> Krzysztof

