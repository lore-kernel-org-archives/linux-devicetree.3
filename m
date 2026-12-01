Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145354;
	b=UJCRQ9REi/XSFgsAJHFkahZRL9r1MMxgOYdPlt/bA88cWqr4vnMsyCj1Sppc3swd4XMX
	 43Bg6u8oMTT0C58JWfG071A5Hg8Lhh7QL7RqMpccKQMjsFLKDDNFO3G7nEsZGDMqfpkf2
	 RALDfInNSxc8Q8I7r3B2RGFiz7tPLUoMYcK4mojLTrVnMHNywe/wYaPkBrS6DTAFuuQ68
	 GiSivND94YMXPB/sAKJb/RIp3lnjqonJrZafyw7TaFjAmWxcMxCxZ/GFGoHzw5r1lDY7n
	 S6dV46qBM4q9AQ9SSE0vLmooqWXmdQlI9JA6ZXlGiUxB0x26PvGC66oqSuqLDrq+hYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
	b=XdDmpNYTZTmEn11DwWKL2M+0Z/yB/uXM+vBYkp4+NipGD/SSczaAr31ICf3sk7ELoqWE
	 zl8urdTcwmM3s0z8QHLZD7fpfUWt4BjXb0HAlUuQSK3/J7uY2cDOd9uHfJprtlYCHjXJW
	 SN+2XJcvNUcWk9iso9L+X/d41IkEK3rR6gp7cvyq+BZv0Q1MXLhzaWZwD6Sf5p6Z2qBc4
	 ouBWQ9Ls0h8A+MqDkz5bnAIJY4ovkevknRfDGg/wQxTW3/nCBmKvqj61Yz9/NMJT0cykM
	 JGX9Y7rlVSg/kgtpC9akrEyll1jk8vk36n1YUB8ZVnIavAZAmdMecnfQUAb4RO1mO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E46C606A684
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E46C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1H2qfY2263371
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:15:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=; b=j4HQJTc7YCNrpGId
	1dflENbntGm6tPJKZ//XiVQSUj3aeCswwWUCR52L7vGPLTumUvTC6V11FLoZrXdc
	KlJ4tsebHbmbRSa+/sywawdxX95PFtoKi+0UVJUzoVXL629N4Wv8cEE+MeiODcbK
	4kqt1wPHvD0Utf6spoAGR1sjLJTuvT5T3NL0hV/m/U1BuJbJt5SY9YXVSQWZjNKs
	2KWGdXbV0FWR8cz55F+1uWGIlvNNmOQhuvvV9UdvwgcphO/14z8uibq1R5PJaAGn
	xbIABJNzpAcZ2AUbA0MZ2hRMsDWulWYOI+AzlL5p9XizQEale0z3yyMPDP7kgeoo
	ngsI1Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vg27g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:15:52 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso12220449c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145352; x=1796750152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=dmBa3YXhKQLtwDtqLkJXGDG4GwE96wjVvvnuqlUUIH2YdotFejemNsZMPdzt+W9SJE
         RDA4yq2zyyNL4MwvuPqH0YxrAHsnpcvrwoTvfFD49rGVy76iWw4NihmSdOM1004qDR9u
         yy1a+pPEsr6SwQ5tnZgBpE6hrmr8uuWniJEfIT7UV7bFCDFRf3xl1vgMZE1bcTkM1XrV
         WOMyxJ6e3MSmnm3Ah33bTRr0qTHj5sencKICGH1pg/vMSksRQlmn+j1MP9D+0RBmf0tD
         o95WnmjoE8hy26rDJIoOPU9u4SQKT2d/jOpRi3UfRxN9il7xIHgt9C0SBIZfGGfFjnIE
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145352; x=1796750152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=TyeZDpkDpu3TNrFivROsoAufPf/MMrSGFIIRoUWPAz5/Z5MpBMO+5LMh6X6FXwXuyy
         E7QnaL4sPYwjlfke2lI+wHJ0moUIQmY8rBZJyNv45hG1m4Ux6V+I7/NiwZHjNXfu65If
         iI4t7T28rGtGIbXIcMe8zQI/4z3LmbkiGGbYqeUKOWKjZGtaEcbKVIuWQV5h6IDBSlDB
         tBMJaaLnVW3K6l95pUmN/aXOgmKM2kl2Cq+1ib7HsZsmoeb9V1KN7A7W7LPr8h5iBAig
         D0oNQpT/BA/RFRulfQt+8uGHYSOUChPYlHqdWBaMQpIVYNfClC6oVeVybcDGUgQ55s4a
         yqWA==
X-Forwarded-Encrypted: i=1; AL+hErEkwNp77LnXj/SOHvSBdEBI9zGGyrVDR+z9lnjnlkjTo1+z3wwCjphxY2BWhHetDZzY0dWtgwSMVMcv@vger.kernel.org
X-Gm-Message-State: APuU4Z8DROhinF2/Bu4tfrLu1kAwr6ofrNMGdOqW0nxN+5i14WpO9TBa
	v994Gst5wpTpmBkqw+64j9Ar3TUvSBKc6QAaQineAmPsn9G4cy4QDmxRHScC2HtiaA7rgGiu+tT
	BvnbDwfSjewfSxdVzhOuXtjAktnHwSCAburq2AV46B5Hor4o6Q8YUF9eTi0sGS1iH
X-Gm-Gg: AZFdTZeMob+CBWRmw3ijqJgZ+jVjzWx4Rb/vH06cLrRgvkZRZSyunf/aNGVQQTDcJYe
	/mx/p2kpjnvpBKECSqtyGJsIWSz+uK2s6gMh+lS0l7/NB9LsbjDDxNR6FhRYwwZ+w6iDRUFCQ+m
	qOyLDeG89ovFttZV5byD/cfOcytZuYgakZ00UrjuUWO0cv1TJv9mgmJraIvt7BSkol686VXhmGa
	A4+TM6Sx9eEsULqTbj+YtZzS2az5WYIEJIh5LmdQYU3WdE/M8GfoY6N8YuJKMp8IRdk6RYyjFvJ
	V4OlUVRy79LS04vuzxwfl1hFKx+g/j6WI1ehYEYlqSYw/1m3Hwqon+k5UqX+HjNqEVaziE6B1OR
	ojVjU79jyffR+o2vugwFmcKBN91tPlIkO8MKptSdHtpPoRkimAcTSMk4fTjUOn6saGK77lAP9yQ
	+opzAiCs6y
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637404c88.2.1796145351957;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637378c88.2.1796145351244;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46001219eec.4.2026.12.01.09.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Message-ID: <c271eda8-41ad-4113-a7d1-8e7b5eb7ab8e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:45:42 +0530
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
Subject: Re: [PATCH v15 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR
 HeartBeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX2DV3tsYCGgfm
 RB42nZAcS6ab1jCPsiigf5rD/qBNFlKIHIAE025TJoReBa3PjeShpnTA3aw32GBdxJFG/jFcQBJ
 O/Ck45dFTPcsmFjQcDOKY4snaBNC1Z6k3dInTnWWXHYP27aixE8mKwdOBr/fpRmbLMWUIAwe2Lt
 jR1DQ8BlmJ6Picikg6AayhhsXLAKE2ZujNL5uCTaemftwKoHskNvZ4IX/R3WUN07WDBmgphcnrl
 niMeasSJTpkq/VpTw1fy2uC/UPxCdS8nSiJMTMY+hR1AOtjFg1EMI9+NQYsX4XJfPypZhb9Owuw
 rdCbWRPoBucw/6AqN4S2LugcfP1Ygjer8RnEOr5P9HjNgKqrWG1yqpdE+1hC1yzAQY5qJ8ee+KS
 sl6K7CP754rig9KZYNLTcKT83XiP1WgBg1ahGnHoDu0IR5738wnrA14QDTij+vfUVM/6EiKtXu9
 uKrEYpDt5wYRllm0mWQ==
X-Proofpoint-ORIG-GUID: ffnELCaAIFR1-bhOa0XE6e6OifolPHxl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX9Bjs0Ie4t2Ib
 lV55cXh2oQPpyQD12PMhs56j1s3qaXphUDBIYqRlWQPERvg+np31IgO34KwY12qxRFJNKKxyEjN
 63WcMIArPKXIKxTlU8U9EHAOtEVqp/s=
X-Proofpoint-GUID: ffnELCaAIFR1-bhOa0XE6e6OifolPHxl
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f00c8 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Y4doX2lIe-IihnvZzhwA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> Add a binding for the Qualcomm LPASS VA CSR rate generator node that
> exposes the lpass_heartbeat_pulse clock on Hawi.
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecase and can serve
> as a periodic wakeup source for the DSP.
>
> Require the LPASS LPR and audio vote clocks to access VA CSR register
> space safely.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---

LGTM,

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad

