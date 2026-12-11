Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966708;
	b=enudLxYPbaObFVYS/KdCTRiCRyDAfQLnWFQk4Q9oRBUFvOaOlNsDSJHJ3B8DXM7YYhTn
	 t7Fdk43i5FQUj8sGF3Dz6M8h9Ye3saV2oaFwllxrhHwf8RdhK530Br5RDpW94RmOSt2f0
	 rQIv0Y1+TowYNzAaizvNjY8xdeJvQMObnNuZMglsN5xYgVdSOfcVe1S9ZUFVQd+tazi6E
	 Lm1WdYS6wQy1mO2u3DQDbdDoORRQCetI1BZyjG3crtaNYK0trtVH7ltcaUxK0pTTgu+Qk
	 pj3Ixz6BG84w9at6LIYneZR8OM9/1CYT4BTyfDvLaogBvNShMoWzUk9DGTppqCoE/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
	b=r10UEtqHvCWaMkyaG/iOzqCULGcmDKpwQIophd2zX2a16tmZAEKiKahpohBoha1GlWqX
	 J7mIQ0oK/5RjrVUkagKNXjfAZZQVnR88u5iLxXpHTZkcfh3NoPJWpbqzCJtLHF/AqZuto
	 hV01ZOegQRjnrUb8KrpWvWQWxiB+BhjFDu2GwXy0m5SEI2DtrdZDG3FveZcSVjcT1tOf8
	 bq4FX6k46rdim0+ARW5/V6B05X7aqESeRVqBOep/7E5SWcB2t+0fwtm7zxc7Q5TenbslG
	 xYmbXUStXFaqndigFcebbo0lIdWHC8s19v9JnS26k5qgVYXSv7pvvJUU84dEcIJHPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30470606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30470606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D2eUbNnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEAeluYn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uTI71486807
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=; b=D2eUbNnZPxyETeAD
	lhNOamL3quPCCs4oMlI5WxtPwO6S+nJOA24eknpbFqH7KjaKTVT+bN8Cc/WdE2+0
	KH+octedwbuvDdOcaAwyVjk/6r4M+FaNuq4mTXIvM0RfcqAKcto24dKAArYjHcBs
	7PZkMS0k3NyqVDgOB+awBg49AqbOJBm+CEFlb8SlcXKE9exjJKprD0+XKnVKbFHi
	NNk4siS3CxMLUKnvUMNq12a5OOL8rzXcGz4LTQz/RzjtQHx/GQCqLoRrfQyRkwJQ
	cPkmB2eaDEI9BgOn/j56/QBmJFlnnY/yi020PWx8KYcJGAanbhs6+DBbeeDx+AM+
	A8EPmw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1stge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:25:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so626967a91.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966706; x=1797571506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=WEAeluYn+TbHShApUFpl2xFOT+WBmU/EG6GLGNdZl1LDYyRtR/X/Pb2mT2qpTxMZh5
         ynYKD3xECJYn0aM0piI5QlANbUpp1+Ft3WCrzWfZeuJ9picXuL6be2RYUC8x4bRoUn56
         HXy4rUFKT6MSbvD18ws0UK/bl39xy9FLRNRmBFFQbfV0/9GlVRTzYDA95N51yEn9ytDV
         l1UtNN9SqGVPTFaJnyGhS/Iv8fNbrjJ+3qSZ87X+U6MuC4kB0CS3uUCnv1U+zlcAfHJJ
         0tzQLD2eB/1154BHgyOFwfbk4gJ44XeDO33VAdRjcFlTm7pQXPFzUvXcezLf9eULbufp
         3Zfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966706; x=1797571506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkiZyE28bHZ1yuN6oeDQqABqmqY0Rvl710ba23VcgP4=;
        b=j5+9woqBmmnzOBcGEQd011VdOj6BjO4AXyUa/hlr9CGDmKpuMO0oyrX4ugU8qXuVdF
         6yX1//ae0ac3m31Gpw+dvvKG16E1tKbJzjNgbLm6TssJByFuQSqm3xRW7x6Cly283bRm
         ReBdEGGNVFgeIViMEOTvAlKs6tQpbIVj7SrHqoy+qPFQaNWlmmwD+WSqppEwZnO5TsN0
         0o9/Sb3Ar+tgMdMhdqfUg25jwx6Z8VzY4/W1UnZipQkVA0Oyt4hxiFXTn6k/13DUGqY0
         IGcrUQQSPnI/oxeiYMZhILdwm89k4cAFcWF7CfU5tibDCA9V+hUDjr7bF0LkGESOcOR2
         VjqQ==
X-Forwarded-Encrypted: i=1; AL+hErEl4JR2vh2UHj7Nj3hdWhej/kvHgSWL4Ze79twvlbIhbxd2GJKBY+t+qL4ExPPNp3R3B2mghqOPEkpe@vger.kernel.org
X-Gm-Message-State: AB4q+uEFV3fYuyQlotbL4IQrV8edx0sq4q0reGyH1zAJcfXUufkCuBHz
	otASHklfpEui7sZFvefdZqqJx8X3JH0adzcPC/OM8rf/S6xO44hQ28yOuWJ8GiJXBG1utOZYaP/
	64Q00ij073CQE/BHTzMS4b1P7RB7BOxkPj4KvDMSjNytMAbg0FLeXdeV4wfVyh8zN
X-Gm-Gg: AZFdTZefxPUI2w3UoWBBfHKP3o6+buWB8WkR+i/L4jHlsvXZOWbLojXCZAx/4ozk1g/
	bL66jvJbCOHMeCuuOJJ4hzGhgv2XxkQSEq4kKg3zkrxBb2BYTemAYSbQMI8TXRfuooTklM9Mu02
	tU94YwynSEdyAWqrDeDCtMP/Ucw2oiEknanyOaBpZ/N7s0KJ4endrV+n4VeG0sU8+oKnkCFyZbu
	4OagI1LEZgpqi8X0d3vtGyB9ZX6+UvEiNVbgxIR8YeJoJMPjHa3Pmu43mXi1IjK575KJEOZrvA9
	czE9MFGYVDAlrL8AlEaGtOCc13mdZsS1f9f4K/IrGVee0XL+I7awBk965FALHdXchqI7WGxOpcT
	Jn83DG2T5UOLVaUmfsKhnYOvnaMlmRos57oFMY0tK5Lx+J1qxAGzVpqnNgPz5KYxyWBcnG7Bow7
	H6
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174165a91.8.1796966706146;
        Thu, 10 Dec 2026 21:25:06 -0800 (PST)
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8ba1c5df7mr1174133a91.8.1796966705626;
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1513082a91.9.2026.12.10.21.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:05 -0800 (PST)
Message-ID: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:54:58 +0530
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <axsfJb5rWPxZR3gG@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/lgWzFg32xLC
 puq6+juAyaq+qJFIB+H8/cxxMhLs9AS/enkSC0KgOUqc9+wg08qgK7KT154GrCr/QFEtiRnfUxL
 4Cih61T0oaP+9MEXLj7i6/pX3sNtv+4WK+wmCZk1GokqbAjiz51hp3sDCTvgggpqHgkr2yMEBn6
 vy+Rc/E8JUDsl9GQ+y0PJbZe53YtdhLhQQ+DRhvEchVd5C6c1E0qamwioBf/bggLGkncogLYsgD
 G4ZwsdVbWn7JRbS3zWorQzYzQEf9LYB4TkV9hipM0xUa2aCffc6CXJrE612dxO+ipOaOO5Ps0Nh
 dTTVZ9YP0eGBs2fTBk+6ZUyM/Vh2t8aSFtIyVyhV5wJkhTCfpzov+H29lI51VPCl4kJlB+ZzwUy
 neivR+hh4UDXKxc9xneFzH/Or+q0AH2sia1/xv2FgFB0FZD4rVCfhQsBQPeCWcYj/PbTCGENdCL
 54C9fE7x6U77mMAtJow==
X-Proofpoint-GUID: KJ3MLi-MVcAfPmvu_GY4tyz2H79Ww4Rx
X-Proofpoint-ORIG-GUID: KJ3MLi-MVcAfPmvu_GY4tyz2H79Ww4Rx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX6L9sAmblTNaQ
 jZ8SefL2NN/Ak6oGqBO0fjCe+tM46G38hxZUwO9g/zu5uOCzJ2/lDXOWcqmF39a1vuXsNVkzW4F
 01uFjbtVWROIFSks+5rRMuDgjSLDfGw=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1b8933 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=a84Z0TuvFgdpjECkbFUA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Hi Andi,

On 11-12-2026 03:23, Andi Shyti wrote:
> Hi Nihal,
> 
>> Hangxiang Ma (2):
>>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
>>       phy: qcom-mipi-csi2: Add Hawi support
>>
>> Nihal Kumar Gupta (1):
>>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> I'm sorry for the very late reply. May I please ask you to rebase
> this series on top of the latest i2c/i2c.

Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.

The other two PHY patches conflict because they were rebased on linux-next,
which includes the KNP PHY patches.

Would it be easier for you to pick patch 1 from the existing series, or
should I resend only patch 1 rebased on i2c/i2c?
-- 
Regards,
Nihal Kumar Gupta

