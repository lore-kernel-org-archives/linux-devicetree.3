Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516146;
	b=q4Z2I/WA52RQMEYPfbqjudetjMfeLr+3QnPWztpYbAFwlVjMiLWGDwSTB8lX9lDx44rN
	 sV2P5JzRicfcZt4TwNBb0k9WyxnrKxXY/7qrxer42FpdLBRT61u8nT8weVonh5hE+yZ+y
	 S+k7ZRI9/9nQKroYyIqjhxkrHWZnU2F9ATrK0O5qHinhLsEeLhi54/DviV3HDlgSSfVvw
	 cbvJLSZjadiaM70crqJDcZYqMp8N/BvdL2Mq0VKTjBmyrgwEHebHSlEGeVOVcJmX8a7VY
	 l7Xh+xu07f9WE4bwqSw9Nnly4HpfG2wjM9IaF6yc/NIvbHjgoxO+SrMdmDWzUCfYJvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
	b=Zwr1f7NOlz3eMTo4PeA/WHh3kjHhMd0wtCcSd3E4SdRFpUhbJDJ4FU2NmwmnTwPOf4Fk
	 c6AnTpedyJy86zCzBinuqtAK8Se8fdMHN9+4LP+fjJ2ProNl+tDEKrXEpYqCjSkJF1u+T
	 SwJJMGdkm2+JzGdjmeOhOZkLxQO+3bJyO8rmmXf7/tZWgYoh4sHpzjya88x2i9YUPr9og
	 ONkbPSDNTBKRGNfVU3d5Jb6Nze91NfsYy74GDVijKaE3W8eiXPXM3jn9eQtZsPppnLTPR
	 unbRe6h2gmU2QSNkLjWdtEN7e+8oNLLk60blGvOe5fJZMFBxvgNXJ3tUbzzavi8/YuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB7A606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB7A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQMCb1322278
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=; b=oLegI5sEBp/QgL34
	srCqhFwdcWF2U6LFHXlzckrEpLfqnhpfG7aKrvzrh7HSFCAel0w3pYVBSy49/seJ
	ifsXfvyLyYXi768lyLckf0iDFZBBDuy740Zv5/m01UIuL2uCApfQElaWCtUgFdQt
	3YGqTUukE8LqlTsUYHmibx5oMZSibZ9l4JCr+k0/c3SFBJPqDvUFqn4vWvBPEaOu
	X4lDyuTyRw3kO0n8F+lO9bTQV4KZtFCz19cDBNdKSeQvcvoh0987i+Os6qQwJ+f0
	NlnbxE7oULs+qizLUJb++WuGPAxkv4FBWk5Jy5sEEz8Q3Naun1xUuF2ULV1PUJkH
	b1nVEw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveh1q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so636246a12.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516145; x=1798120945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=eLVxCk4FQgqBxPJZ4EADNyEL/Q0Am7ULJQjcrnpaRnqXkKnBd6td0D6IcMsNza4Nkn
         IlVbs8WdnNQelGCvQf9kvMIQPynHXcNF6YytNXiJXkcFJmXYz2yqVd/sMwEqhY8YYf54
         CwkH+lImokQ7wbySd2XeGpy/gyTGxLT3Oz75ofiAx8TD8/05AR14h+oucpzyrEDFaunk
         re5NBbBjPFGqMrAOji7F8dge5Xb80SBSiZHLZ5LTpA3mN4GGh4AiHFIG7rrq4d9NZ5rI
         me5Qdfb30AU6+F719cvQWTpH+arLWW5D/jTIEuzh+fHz7FVOkYigbY9KgGe/pHXx531X
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516145; x=1798120945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=dENhCxQtyTDpxvtOG83a0Ktlqg55bhWyQP8p/VuDWhbtNqYAP8Ta8pJfEeebIoHkvI
         3zHe2J53eXU7krjQk2TlZKTQ69eHMOEjv5rNLmighraplpuDuH/sxrhu2dW5CCc+cEfE
         LPnvSJuZwBjSfbX8hAvYxDsPdxymyTis3Y/vM+x2fV+dZW9tF8XrVXLsE4KDzxSxpeP8
         F4EeeZpEw620j/4JnqruzWFaNW+sLdn0tzmIUP4NDaApUMAe41NqItgklyg3EjHPayOi
         SMmcaBWo7rQ5codMo2b5BnO5VkaS9aXkn2+vObr3hJfaTDrdDXMFdiUAmoIhJp9fxC+A
         Dxfg==
X-Forwarded-Encrypted: i=1; AL+hErFKSzVUt9XDbbqYg/4IQYiA3ahFK2QnYbN2rh88k1DHbUtmWwTbVZHSS4/XL4+JlM1uuoNnTT/H5ctR@vger.kernel.org
X-Gm-Message-State: AB4q+uEGVc1PAXznLeMOAmXZ97BC0oGb8SEUAvO1DvhUmKWBMoz1GHRI
	/M/FvsPnWHJxO+5zORnzMr4lcRFUAdtIimrNuhrgX1rTuuXpQoJVxhEyhvamQpwbMBXjEQ+8vo4
	79F3HRPj0qTa8mT3TZpx33KwIyvBZYeoHpy9DDvCDU/6FLZymsypkKzL7fRnfRnWB
X-Gm-Gg: AZFdTZetwbctWKN6aP7BM1+U/Oy0ba61uP9m1WqDvjcgLFq4KdQd6HR2sUhOPevJ+14
	tGNkrDBhguew3AFfXm8hqh3bq7ADEN8XlNY7lEdRGZkbo+NBP7TIi0bnSM5V2jATltTQLG1BoiM
	SCfxxCj1r6NM2jdPPImagJOql/EvHIyPL65NMpplD6pbeF1ypneZcyqTQPov8c3HMykQtO8Wsyj
	oQ+OtXxDTA1auEMw4DBVcvRLMMxLv9CPHJGqFuosWnkEnKd1hxTMn/8NCJ/cuCM91jFBQLfdFbR
	qFL65M2QyNPgoTitkYMCqLSiFuPeq8xhhUxbknqx13o3yyFjhpCVddV59K4qagQ7R02OtXeOJ5o
	hiGDiFsmeyvCE+S4JXe1Alyq7FOOw2SpLYuFJQ3+YvXojdi/fWOnsDs7/FoCy2ft/+EmOJRs6e9
	T5/mAdRZXDfedndW0S
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203226637.4.1797516144800;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203186637.4.1797516144312;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.31.121] ([152.57.111.100])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm962238a12.25.2026.12.17.06.02.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <ad7ba810-1993-4d85-8b1d-1124785cc943@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:32:16 +0530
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
 <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX5Gt/zkhAoaiq
 Ga6IM/AglKHO6H7cxs0UFquG2TPIejUq86Ev6T7X7K+/S/TDYonBzgiY9qQG5hRlc4ToSyH93Rf
 mDeCQw6v1sHYAGgIwM1fXUTLzoUGL38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX5IF1PIvZHgDw
 NdJ10rCshSlaosv39ED702ipxz+/Rr6RK7lIjc8qvnosr1+L0WX7oHHkUCA7AizLoO3001NIQSp
 GUKSXTiUH7YcUEV062aE17+D0ZOmM//MRJ8/r+KaxeQB05JaEpey7b4ObcB2OcFm+nWh8Kydvzz
 uBPuYI5ivc6pboQKiX7dQRWoi9KVcknJyPWaHaTXtY2M72bYoIE/7xoDqLDoR0bWi1N4KtBqNCb
 wo5JvYMQ+uWV5j2gt/IRc0nFA/3TIMVDTr8Gcw7PK8nbE/no5PPGCf2R23F2eXzZy4awx2VuL0q
 IN6kSzMBrAruTOmKE7wiOU7AWmYz5phsxIqdWj7hsQ/pgt1JswR5FCu0KhXHwW8U9v9nAXdvSiP
 Ti8eMe4R3K1WN7Agz0QIe4mH2Fxng3bFCuyy5P3f8+0bZOHacErPYWK4HRqqmoAz75XtsOVkU3I
 9YRkEdNhtUURxlTk/Mg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23eb71 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=gWsHx7cjBfqgOSqaTAx20g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=QIGa_nkvD0U5bojFYRkA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: xCIs24-yJFrx49GESYO708mDI61C6xsC
X-Proofpoint-ORIG-GUID: xCIs24-yJFrx49GESYO708mDI61C6xsC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055



On 12/16/2026 9:15 PM, Konrad Dybcio wrote:
> On 12/7/26 11:35 AM, Anvesh Jain P wrote:
>> Add a helper that registers a GLink subdevice from a named child node,
>> while keeping the existing glink-edge lookup unchanged. This allows a
>> remoteproc to register an additional GLink edge alongside the default and
>> have both edges follow the normal subdevice lifecycle, including cleanup
>> on probe failure and removal.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
> 
> Sashiko has good feedback (the second comment)
> 
> https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com
> 
> Konrad

Thanks, Konrad. I will address this in v2.

-- 
Best Regards,
Anvesh

