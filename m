Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891273;
	b=eComLt+UagDEFRRdMiHgMpQesutAYPu8K0IfT+4/oh0nYZ6l/3gfggv+qmh+OYQSxMCd
	 oGJFgra591dYxpqj4D5aSV2EcoqlzEAM+96Z7J4RHuYYSr3ekRhkwmPy99q+P8/ERX7bn
	 LHf5OPhz6mH/Jp+C71PrhzKfKsid3jNQ6fSi+3hv72y/VaSlf5bNqHmV/QrItWUFLHrcd
	 /VesaD8AWpgDQws2gmIyOeKYq6mSppyLhy+IFJeEzaAOWwSjhgJvJZbpbgNUYisp6Ea7x
	 giX3jYmT62eajk0SHUauupoP5eR4vnCc3AkcdNsXUwyabfb7AgU/BluY3ekPUfFzQCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
	b=AKdK8c0u7U+YR/ryY4+X/pvdm/7PzFokzL/yn3cl+x9tHvRicFujR4s380rTQHz9lekq
	 cNmtC+tnkiwaGBfPAzaNcMNgdWO6snIgM6brwgEm88kJsbNxELPwFOSbSfiK6ZMNjQsrD
	 0N+dJkatYfvEQKdIDuco+edcr//jYmaJV9rPzewig2b293R0DCfX+RQXuj/FX+zmCUkUh
	 HvTzJfqdEPortI/d94sS+JIrtc88Y7bAK6IuP9c4sddJT/yIvA7b3+8rqsQOn3hqcewpK
	 dJ2Pioc6bvH4f5ABoH850qiMll5slUawpugh3nP2SlOlzjF8rc06lK9WIH/HBRmcNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C488606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C488606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J0Me3177835
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=; b=nWLTRrEoCSCnESoj
	+oxhXs44jt0O0O42SRJNe86ZeOKlkG6QcE8HCx8f6VPndFf5MIJ19wS5NMNi8VTw
	tmUoNCoZ+4sc5K+LHOs7QpnLb66hrD/QG72ZHDsTe41fEgAuNCTKmKj+kr4FCoDn
	o7UoESBuUm3umVHGhP2pfVB9hbDppqi5M3+gua3fbhFWfxp3KWEo6izWSdhC5M/2
	GVMCYci1tfn88y6RimIPCGLeJgYO+Jk7tMnUhiNVu8t4JIxPDwIZhgkdgn08Jv9U
	SJosF5GslcU+kEWU8gfmEdZ3D4X4k8xPrexs4Po9UgtPnkSzEqHxtp30vcQhcr6+
	WAs+xg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8g7ut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:27:52 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so606394a91.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891272; x=1797496072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=fE7xY6cjmPqoukOy/p9DFnfow/5MEEZqw2qxQwopfp8ozEydszUQorqf2g0T+XQqqq
         fqNnavXu7c5HWMYyk8EX0lEH2bb/c+4lw0aDB6McKbhKQvLbS6i3iSROPEFJUFmhqUfv
         8pItAYvxlaohVeaQYeZZPhm1MjNiMJUJp7swlL4+TbZdQAidxPD5s2rHEORUg6rqTKO9
         T4ufqQnDK49vWcdyejuhFp4nAf23PcWuaDQkY8GM3DooSrYq0Z7zjsmphCocXAl3Hmuj
         i0w4fLqxEuhp/cPLPpEeL5Pq9emNchovR/6AkuBe6cdLc4RYgVGqwfpkqGpABIyMF/71
         6k8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891272; x=1797496072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=DcthxX+EkWXLHYACPZvblT23vqpV9iPJG/U6WA3kIW//fcx16hYnKNe0SI8/Dew3Da
         0doLkxOp8eDrOEhpfzAVlZf68N4K+fTF0TuzBdlYVl+qlvbSYiT1pBR8KdrymGXF57yv
         NodDX0tWUpWlrQJ8BSm+38emWS8asxAQSzhII25UqGQvkM3b9xLoEWUv/89AsDRqIaJD
         yxF/Nbbs8a4FFcbjn43sD1xaA33Rv++R/uIQlG9hrGurup6RSVncpxFx0ZR21fLBjsdV
         haYLNDwRl9vnbVHlj+8r7htcDaixAcHNRTxBbLyTkJpzETZoTsUwTVeH/HGGyieJ68vH
         daoA==
X-Forwarded-Encrypted: i=1; AL+hErFSYTc+l82FMeySlIpF8ZFr+A+JJxgZvp+NH4D/n6lDInabakxehkZkhfIDGW/a2K9U7vh1JXKeyn2N@vger.kernel.org
X-Gm-Message-State: AB4q+uF0qvEtbiVheJZdAQer75dN5+0fkltxxArp/FPP3MC8IOQ9LNij
	W/PSh6TBavGJbwOwA2p3OD4dXmZFjo0oBzBj9js8Fl2hfgHNbT0PtZZptGsMpwlBKLSjcztGK0p
	atm3ipLlFv+w338Iu0n5Gn8OFPdjDgOGl2YF9m8lNq7rr+zjmYwEMxlyf9P3thMmO
X-Gm-Gg: AZFdTZcBnvMrdaPYPGEzSGMSeBiiatccEY+gquWAdjqflMsDTt1DgR7LUfMv1tth9Wo
	OYoFUqM08zAY3ZdGuyqVMe57GWQgzVVvwO9u0JHp8d61qda3IXAEYHSQHw0/eBtGjh8KBm+n5XZ
	9+9CDpDcCQ7YFJbYX16nLIuqrGEMHIXUGUY5Sv9ukmJZw1QAdxCiftx93sfQrV+gZpEibYNoiT1
	AkkJSeoEBWJhCEmEwDruzIe4FXKvbd9C/lzayey8hDOY1fCLkjlnZ3xGguwJjeqr8H1m9quolhp
	cHypxr7CFYDYcrL56o3+qFjBx3DPxrXhIjvVvRrYoBBjekia9jsf9ciRDkK1Y5QNMgwLByjnFZF
	P7/dRF1oY2I6qFiIvM3Yuuyzo2IAsfd32EXScFkmJBVGKHvEWwYwxvP0DRGaPDTXChtt2qhte/L
	4Jb1w=
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35810a91.8.1796891272062;
        Thu, 10 Dec 2026 00:27:52 -0800 (PST)
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35778a91.8.1796891271520;
        Thu, 10 Dec 2026 00:27:51 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2888227a91.13.2026.12.10.00.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:27:50 -0800 (PST)
Message-ID: <f0dce641-b990-4cbb-8ee9-b848fcdd09be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:27:44 +0800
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
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
 <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a6288 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ZDCVP6VgcaMs57-pd70A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 7fP6V2iE6chkFYLV4m0qX834NxuuCGSf
X-Proofpoint-ORIG-GUID: 7fP6V2iE6chkFYLV4m0qX834NxuuCGSf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXxFcJPgNHNBVe
 GW4ZOJhN/gfvv/lvDegbuQVmMQJDBjeE+azZJDdDeEKOUv5KWixP79+Vj6aThbYb7qm3Ze5PauH
 a8Qg7INLaQL+D5lLOkIwB/PeUkWedPfd8LLxLk5oWs+9Qbpy0m+/PMbL9vV/PIu+9eVhU2IumwY
 qm8zuXxHsINYqxVUAHCgIg9TFALryEr8NVaBeaW2t+ru8a0czqaEhpQoz8n5ddCe4Fe+QC/qSD5
 xcKi4NwVtbmx2Li2ZobzeJ30Z5d64KFJ8JDCcDe6x6ReAV2dpK2Q0CPIblQTSHVKhoQmW2BASLQ
 ds6TwO/Qj+E6xtSn23vXyy3GOMszLZovE0oyp0OiJ7oiYzBa3zEqwz3mzV1rPaL/KZbmL3sFze/
 r/o0ZOnEh0xsnf9VdKlI4rWQ0CmiVprJROfe8uaM9TB20xeZ8Be3r83OY60wqIR+BDl4IgxPqSh
 8WI3brHjkIQrdo4Vsug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXzhEWBu0zFwlx
 rOZbpnmNxL4J4SjPhjddGtHZErMOPXPr4uW3Kd8er6H2Oxul0Vg++s3UOo1rz417nYRKijhLM7z
 lQVzb6kMqi1nuOVuXDwONOlb6SorlqY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:55 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add driver to support device TGU (Trigger Generation Unit).
>> TGU is a Data Engine which can be utilized to sense a plurality of
>> signals and create a trigger into the CTI or generate interrupts to
>> processors. Add probe/enable/disable functions for tgu.
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>
> ...
>
>> +
>> +static const struct amba_id tgu_ids[] = {
>> +    {
>> +        .id = 0x000f0e00,
>> +        .mask = 0x000fffff,
>> +    },
>
> AI review complains about this :
>
> " [P1] TGU can bind to TPDM devices — 
> drivers/hwtracing/qcom/tgu.c:821, introduced by 0463370b7707.
>      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
> 0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
> wrong register programming interface. AMBA does not use the DT 
> compatible to disambiguate. Preserve bits 23:20 in the mask."
>
> Please could you fix this ?
Fixed with ".mask = 0x00ffffff"
>
> Suzuki
