Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044949;
	b=HRogqHQAYaTxHnoI6qydd3dE9eU4tBI5EKPKQI872Ikm7e+6umyJmiiNka3lmIoaJbVU
	 OseV0Vb816GE7VaQxccDoBa4M3MJiNkbgnjXZMALV/g3Y+6iqAF+DSefbU+SvT0ZRvI16
	 AXJcG4FwnMAkAWjQNkx7ou4j3ULUI4iRPEnQKNfbcf3VA0Q4UKxQJ4niVRKQHRmx9jT0I
	 wJFQSUjKSF9QbmxX28bcGcu8XEIUSdiQ7qHhQ0XTdtgnuiqaOOIkFVkMYjYaJugZtl4dt
	 dJx8UsvsXUbKhmSg6Kqdrm7d7DFhPY2ZFwpAOHYnticxV2gcYyZXHfuzQLYIcSctBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
	b=kw3JVlgGBSUNPAl4ALXfvITcY7s8lGLXBIYKG4rLcG7UqZYS3fyPMSV+yNq8LWVTQLer
	 SaR3zz8itpsVQbvh7262juJQqW4h8KuRLgCfihnX7t2auBz1ipFeAKPSaSC0ty3dvdo2u
	 YnjE8e7Z0aRgkgADDytkxJJOxqJISBbATaIzsDvm1KEg6UTNlZyikIRCQRgV/iohChkyZ
	 PfM1PVmtpMvsAr7nKIrHy6xgszRcD24Nzvl4ApPuwceBvED4IgxP/k7VcRHDNQKPjI2nf
	 RSpanXu54gZbha0atuEBTfxNB0LotDjN+3YMYZ2gYWgoWy7hAgCNgfyKyOo3C/lOwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AECB606A32E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AECB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8RBR1842261
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=; b=UVuxuMVLHcoV6K1l
	R5KNxedSrYKlhSkECBRXDfHgu0u/r1tqRJ6ws0SVLQmHHd9XhAMRHzW1ACQHputb
	eyNCmrFFvewU/PxgkZP/U4ht14nDVt7Cuu8BVow5UJhbMjdASfbiLOFTiCU37Zxj
	ea0gY+IzUHvIj9EicPnAk/5sXK7+Q3nUpj+/HHfNz973ZJUV2WNAcycceXrSpGYW
	IrFA1P6kt69jqk2rtJPjMlI+OuV+OhZIF4Pz0ZjZ7W7v6kuR8B6nnAmzd+ezTrq4
	6FnOmuuV/FnTkj4YkjMLTcv0xHqYXIwAuxDhP23tuMuNMkIns1MLtPTJDmXQBIPT
	uygSZg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drr1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0d978e4faso77610867b3.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044947; x=1796649747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=IkEkDP8w2QiokkhP/rPaBe/QI2PkWq8j/i1nQh6ltDbQX+YaHOuMKSzTVbyUBADAp/
         fm+luldZZeD5Y5c4iGW7yUrMXGFP2o4atH/1suLm8m/L4B12aKIw3fVPz6h8STbmxYcs
         YTn9/+n460R5BDWgUJMytPQb5vtcWnfCVnsX2+ExCKvXaSYjVvENzyDyJEpjB0CEQbKJ
         UA6lD8sv6LxD1zL2MW+A9XS7w/ilmnn+4LukKzTiq5dav6rVn8d4LEUtKC2ZeeYCbby/
         dtBQr+JydjXSyxR6ktOXIWoCbxs6Q8TcDqSK4fmkT+seXKK6ThpE3kLoG4xFumA/A4Cl
         Gw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044947; x=1796649747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=OehfbJEQxmoignoFPr7Au1cwqeojYQkTluB7VjUtaK0abVu+T2I/bHA0Ll2HTVODkZ
         A8ERK2BCGDZSXZm7GYJ17VQpuc3aOHO2mBjDT0WORDHTQi+ZyIDPboKFetrh/5dV/AdM
         InWpyrI3NQsvmNdSrN92B3OyYb83I7rTsSVB5HohzJzOh323Us2MKqSiHrBEvLV+LBja
         r3DJHnr5tOVmVwUCFp+kveeTqxDGWuV++U3C+mNywSwGk/a62ORdNsdrC4m69Zo3zcZB
         BcdymAP8fckui1O7Cjxilni8oDOT+E3NsD2WnW/GYhF9lmP28TjPA5I/LkVh8F2CYhbV
         lgIQ==
X-Forwarded-Encrypted: i=1; AL+hErG5SCEVU1G/25rbuiWT43ZC86su1QpNESoIhTX/PFDm9U/u4OVO5Eb5lvdvYOC4QpVu9DIrH9/0jTP4@vger.kernel.org
X-Gm-Message-State: APuU4Z+G3hBJ9LY3SJwex1Wlov084odpJ43tLhWb/N4mszZ6DSSBx+T9
	b9SXwYpKDp4B0fDKdp8G8SyZUeq0W24Bu35TD6PkXS4RAm5iz4YmwqurLButLRwWVOjCiMts4lK
	pqusQx1UdFr1PmzbnU9w98JJwQQB2dNUKtYTm1Kztp8nSaB10dAWTjwWKCEBG9eEs
X-Gm-Gg: AZFdTZe3ZK0M80dpKIlt0VTeqmgfnB8VSOjFZ/exGiOgVVLatzdTfeSqORkqPqIFeUs
	mitDvAML/wmV9s5zfUxF5sQR8sCpoRlKkf2NlrFnvaxl9MVueC7o//RYEtcPAupSl0nl9Y6nTjY
	oS1VyK0DQSoYI7AWRqQ6YE6pHFLG5I6t1YOIHrHNutJ558/sN0DPBMRrKUSpJK8/wQWtRQpU564
	Lwr3IslbYdecASzxi9cX5P76OF6RgKEyIV6WrmC0b3Pc0dzc92+9rVRA4LVaGphTgkj23Auv04V
	n8AQiJZo1lPpv7EWZDyCJwc3I2ZYnnANeDicKOv6k/9/AvC9ktm+sg/qtR4ukZIXmunHCehCImg
	tyUPHIkpPFN1I4paNjQQPJ0x5XqiAHLUEPWgxMuMjInr+4gFmf7BQmMJ8EsHo4xU0WQp6Ikq8jz
	YoZi+oL9/6sZCJHw==
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167696277b3.55.1796044947138;
        Mon, 30 Nov 2026 05:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167695827b3.55.1796044946648;
        Mon, 30 Nov 2026 05:22:26 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm65119661f8f.41.2026.11.30.05.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:22:25 -0800 (PST)
Message-ID: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:22:23 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _fLuk9hctrQNDA-Lj-ha529GqFSNv08I
X-Proofpoint-GUID: _fLuk9hctrQNDA-Lj-ha529GqFSNv08I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX71Ynx345RDa1
 5q4En8qG5IH0nlKJezbJanLnrPfko+1iuDhb2Frgg5A+F/wY/91XLXSr4KJB/7ni7Q8kvFEsoo+
 2UhVCV84seKTOB0CTSYORoE1RxG97OKZlaPXbB1OsGnqKP4YzYmjqYyWw5krkxe6RXYNPHmsIlq
 o7nGQS3vJ0gnu4hBG7PQPF0rI/gW8tWP4+Q9ZxjMZI3h9LPd9R2B8Qi4KmJ4o4YKFTzVcYlDtG+
 mcKlU5qvM0ztup4o7S8F9SgixlvGrKVk4DAmtX1cXLuMcMOPuGuxBAnQRvIVAUKF8bU8iJZQSB/
 gg5Em9enspMCwCQ/pSjbpQOewtFD6n/PCzUO4SjutNeHxvA2s34n3Xm3drUpb/sL0/+X30YT40z
 WtGhTSG8mok+k6sKwoMru2DHksMNI8L2iCWO1B8rxydKSeYUF+n6I19/I2XwTZsjJwwqHngJg/H
 6OEE6785cfsFJrU1ezw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX70v7VAB+qKb6
 1xV6+FyaOkBHciDmtFtad3HFoJ0lyGGQyJuOGBVgA/j9h3ioYLFC+3p3u95y0mMCyR9BleLYax2
 EQIg2n3c1eN+teHz5pqgfDi1gEmyBC8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d7894 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

Hi Bryan,

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.

The CAMCC proposal was dropped. So this is what has been agreed, based
on my latest knowledge. Separate icc provider is a way forward.

~Gjorgji

> 
> ---
> bod

