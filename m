Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977163;
	b=nGs50lno6o6JpfpfvOcx0x4IjFKC/NbDFs30j4Ur6+wauNWAkglBP7/FMyfUlnNR3B8u
	 kD/HwZtRy50Aaif0VLCNi8XjFLtfcC2Vfyu595rHjRb3slpqFmvZipRTdxdEVorHQL5HP
	 mCIjjtyd3NKUBz6RXAS9plP2aBidezWvOvjC/mD5QDPwZEuySrhj9yUKvNdXnD3xI8D6H
	 MQPJabPzU6cMF7qBp+kZANW4mHdHFf3VIxYS3Vz4e8DuswZ97dvqX3LYr73NW20vF2t2E
	 6jdfMD2RtSnRrYdQsmRUzEBmcXIfj46HvJJIxQY2lYcK2ES+jgPrzQFxrYTZrt4xCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
	b=xujuctmcLQjbfeTbIw1xD1kx8Mx74lolMRAT6/TbPci2uT7Pka1psIYh4pSR2L8/JgrZ
	 /9c0bDp+kXg7J/5M1hpaLiOLVDJLfNYNTBg8tScXXht8rSli4Oc1Fr0Av9gsaohLsI83V
	 jfsIT1piUL7P/u+b1Xm6ma0M3XWN/wmBE9fhS9b2t+i0HYZy1pz/4sRSUNGJSMl3LkUGn
	 Vo4ZIaOZVjyZueqiYtxMJm+H4nYHkJUx6mWTGDg0DmcDfpJHMc+IzYHU2zUOPyul6kwOt
	 AX9al9BlRQSQtTixos4TVmqliCp/njxHbMhunUE2/vl8UZXvyar73He8hR8Z/AcG6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O36cvyPT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dTvwOkE/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0DD606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O36cvyPT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTvwOkE/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u8Hj2871338
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=; b=O36cvyPTMI5lutrL
	5VRPfO21dK6hoGO7TUuaBPfYPhpXGm3LiFjXA9JKcKw2p9Mhx0/0Pdfybxc3LGx1
	QxauFQKjbdndkbUJO56GH8I8cIdgqrcGBbIE7gNCJ6POr9pEgT3VhoDr5ycLUdBn
	yTWx47c8pPkHr3BlvYT04S8bF4k2y5xfWixaiBL4RLcvjBJiVAiiygBc3Vntwumf
	VMU7BhZeYtsOQoAo/xSPy25dNzpTaNPhSwNperR7W0vJpqiZTghJszO6Sibjb7Lr
	bfmJSgjLFE9R9bCKTRe9UIPi4bArG7/a9O5TF00ECE17h2eE7Tcqx6kfclVeLYIo
	Y+ObAw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9msw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:21 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1429432b3a.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977161; x=1797581961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
        b=dTvwOkE/7fmhWvGiqjYC5tHz6cHqI83fjM3DHJpKmDHl9piaL6mK7b5rtLFtjEzNXi
         j2fTWghH+GVB1uiQ2g2cyLuyDuWpyhI6S8OtHNZVuOJPXzC6ebktendskejSftvEQVA7
         kgTv0eezPpB5QFq/wRwneNKS90zURjwcIAzzDX6fiuDdhAupgNCzNmU4ak/MumQ9GkGA
         CU1hBIGJJ6jwhD7J0Nk9B2X+X6BymVcNkYJDsZNdH/iQHtE8fJG7a2zPuCEuK38LB+mn
         ptmw+f0Ts7whfD+oJWN3whs+RsYjzd1WQrzljKzXuGrsjTorVQQNqTZtPnAzyL0vQebu
         mw0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977161; x=1797581961;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Yy30RL2arTg3Ltbj53dRQE3Qf7bEN9NVDenUL7/a18=;
        b=VSWTU3GJuUJ2/wxDSCxTtMtdwS6xfH5vNiafkjXl8qr/nZT8tuiIHzAHE0SnTg13pC
         3sMVciG0dC/uCYFeGwNzkyjlpe9vTBr9jLJWjkkkkPhl+9ZXnYESmeua5mQ4NS5p2UqK
         0fJKoyleMC0S4JqOrdUxBUQNPWpY8m+OZVLmkVpgCkHMXn9JTu66FM5YSB+WNnK12JNr
         5V+ANcANdUDdxxaSAVkNTZCniyTjz2BQBOMv7Z5yGhKct27DVYI+BvIKcveoGjcxU6Z8
         rSf/i763vpCHShr1oMAzLrbMCsomSatdj7VFg0qxkpKGptUJMwKr+FxTU0SIIqSsyNYf
         eLHQ==
X-Gm-Message-State: AB4q+uHDGvYlo4S1vDFz2I0o7nLo/hcxpx9HeEdGePegZnKPXi+/0Uxo
	VmH1WLw5zbsoPd0097IKRSHrWGNYd+v/mezP+fsElV9HDrCab+cJh9XLs5/ChJS2OwTPeUxTQdP
	jPYGoL4GnjVH+4ahLxRh8UNhLemDC+YvoAFaHG68cPSpP0LtKoG2xbi14RUnzjLVx
X-Gm-Gg: AZFdTZd8QVTWFnzpr4607C6iasTB9CeOjvCH922s+RJVEArS3FligQSHjrYzVE48VAn
	6N1aCnbL7tdCSHL1EegZtHFSMcEJ43SDpd/ZPF1zmmxnVcxb2eHkm99zuT/J5EWXico6x+qWCpV
	UkEq9jEiA7GKhbuHyTYX4x/3MEaU5Tmy5ESRgUvaMsQ/f0Qv72+R7YGoHY5VH4kC1Z0p0URgYir
	4y0JVJyD5YahoMJOLVg1RxhzOaJwjJQWnaFYZMxBWWb4GBuZWrRH4n5iKKaGm9q4+0oURt7aPtm
	GjV99tvHQ3iV2Fnv4/EK4MsQ/h+FnTdqfzoSVjGyDWAmWjcNAPcusgBwSbMAHOBhSfAeiaCBBGV
	u6nMNvNzL03p3ATt1h34ibMEuqbDyzcW1cjVmsVUVF8ALgVFVxbNMwRwcZ4xmDBimVbbOWi72I3
	vxhXJgRkON7xAY8P9iPb+CvOsOJyfPcJiUMTzMSWaKxg==
X-Received: by 2002:a05:6a00:94e2:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8e7c838958bmr2203231b3a.32.1796977161035;
        Fri, 11 Dec 2026 00:19:21 -0800 (PST)
X-Received: by 2002:a05:6a00:94e2:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8e7c838958bmr2203184b3a.32.1796977160539;
        Fri, 11 Dec 2026 00:19:20 -0800 (PST)
Received: from [10.133.33.9] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1144591b3a.10.2026.12.11.00.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:19:20 -0800 (PST)
Message-ID: <44e60afa-8a0f-47ea-a86f-a3deee8ffb6b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:16:50 +0800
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
Subject: Re: [PATCH v20 6/8] qcom-tgu: Add support to configure next action
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-7-songwei.chai@oss.qualcomm.com>
 <sashiko-outbox-260673@kernel.org>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-260673@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WkGn9-EuE3moRRon-xAhpufwkpMp53mp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX4FZGh0WSq8Qn
 AuSJAghgvzDe5+/DVtb26NZplLMlvPka1U4N1A9UlJ2Ov3u1QOa9jRFmIaPKw9UAlOj9NPKbZgD
 nAY+ZmchYr88ienEcJ76f2Lb5LqRioA/eFBb7dlOnmU7Ic1Uiwky1FPHiT1SmNDWDYjrNqNfk/J
 COf/iYXIOWmGK22Vaq7Lh83ms45zQkx7TIs9ACxpIQ91RkaVTgJ0rJ2qFFgb/kYYyJ9DgLbfB5n
 Ygn7qEHP1/Fdf5CtATmbp22Ss4qeqe72PL+VOX9PbAbk/TGbWud14SNrjF5lvfW2tYVEQth10In
 Fx3brbkIw+xmgQSLzC2EGGK4LWMG2ONp6Gvo0QN+Qxkw8aSNjfd3N/Qhpe6+N2tYkHu2RmCdKzn
 PjwnvGtpPP2wOJJtRDQ3ihCCv97oGERPxADB2/F9d23fkzu+fkwAG7xcTa0V9S5CzT5QpQYZfV2
 IK/5s5eyUIStR7HZ2dA==
X-Proofpoint-GUID: WkGn9-EuE3moRRon-xAhpufwkpMp53mp
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bb209 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DCW4r90t8ynMs5oKxgMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX9avN3JmwUGy1
 qnVS/XizXEJcvoJQ+RsG9I+pw5ri7yHm1KWA0C1RguizzqIBt+Zdvo5ES4kSsEF6fx7uaFAFL7q
 3XCw9w2Dz2J2AT66YvAB1QdASUvTDew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032


On 12/10/2026 5:32 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] qcom-tgu: silent 64-to-32-bit truncation via kstrtoul() in
>    tgu_dataset_store()
> --
>
> commit ce4fe061a18f43660cb544f648ded8a9c5726024
> Author: Songwei Chai <songwei.chai@oss.qualcomm.com>
>
> qcom-tgu: Add support to configure next action
>
> This commit adds per-step condition_select sysfs attributes (reg0..reg3
> and default) to configure the next action for each TGU step and programs
> the corresponding registers on enable.
>
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index 99bef7f94026d..373b7d8865a2a 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
> [ ... ]
>
>> @@ -121,6 +146,10 @@ static ssize_t tgu_dataset_store(struct device *dev,
>>   		tgu_drvdata->condition_decode[index] = val;
>>   		ret = size;
>>   		break;
>> +	case TGU_CONDITION_SELECT:
>> +		tgu_drvdata->condition_select[index] = val;
>> +		ret = size;
>> +		break;
>>   	default:
>>   		ret = -EINVAL;
>>   		break;
> [Severity: Low]
> Can this silently truncate 64-bit input values written through sysfs?
>
> tgu_dataset_store() parses buf with kstrtoul() into unsigned long val,
> while condition_select[] (and priority[] / condition_decode[]) stores
> 32-bit unsigned int values for writel().  On 64-bit kernels, values above
> U32_MAX succeed and drop the upper 32 bits instead of returning -ERANGE.
>
> Switching val to u32 and parsing with kstrtou32() would reject
> out-of-range values.
Same as 4/8.
>
