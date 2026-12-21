Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826795;
	b=Xm5PBvAeZcm5ecQnrznRr7Ix9ZV8pHxf6r0SEOai51Q5B2N5POd5mICwWlEzoYOH9hUz
	 5pO++ALiwf9H0+jgv5HfAwzx1qpnLX4c3RpTb4Dof5crarsx4sCSGFdqO/u+GgFBFzplj
	 9y/6t6qJuVSUTrFbr7p8ElVLFC+iUKGYWcaQDnRaXLuxXzdPGogQ//IzMSnMv5L85bxsE
	 vVUDXyAP9LBwF3jlEqgEu65ut8VzVIjUzRVjr/BPyk/Spv+r4CqjaHNk7QH9CLC6biNku
	 GSqkDwNFrZAsXKWNnTLw7/+wL0EfZRpjv3GrYD31ovWvkzhY3lSQpL4fqHmHdcs9kbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
	b=QLZcGKY62W7ET8yTRCLO/0JaehEGEfbrLP0ZhkmFGG9ZyQXa3h4nylzSrILfPLdxMEEx
	 dxaPWhoKen52uDWzXbUDhZ2jGeLb0AtlVsnwHgkV1XVcit87AOsb/GLwNSRjhxxg66CJA
	 l3ThLTKmspeQFb8LMYDT+2u0XkN+3enlBZrWO7SvDSA42hi7Rp63GphC7lDow/pkpeRP2
	 LhP4HQXXKyfV2BCfEb9wmukvy7QV5BWwA/3qF/5OiowpmpAR2IMiaCIv+WPY2osPWjbP3
	 ijvLr24YY4U3rB/2MJyAo5e6/ixZ1tzX1y8co2r/JLkDba8VFfB6IVtfW5rVlE7swng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iXgg/4tC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DA8606A33B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DA8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXgg/4tC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDB8Ob6b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v5MQ2874355
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=; b=iXgg/4tC1oIrfiC3
	CR4SDcB9gztXJMHD8gZ++byfpiIj9fNY7s/9/9Boi/0HtAr53RrB58jifRwkaYIP
	9gCYgvkeiUUajQvsAhS1L9u1XHm9qvrhF+AS9N8gtglkIMhIN6IVJV8kJF/t0r+8
	+S+5Ukckn6eo3QSMAh9/86oCN+hLlEv0kHlktg6+fMbIwq5Bk+vsXfoimhuKjWAT
	wnBYdyh6KQrhTKDTbNjRVL6c/ySmLSEQHMs2MGgTKxl/r9R3pWS3auev68yGwh0t
	Ckr6FDGpaa9Llx8rV5tBJGzFOhdx3fBVuO0vEWRGQYZZJaXJu+6FKtBUmmONHVmS
	PGz/AA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umma6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:19:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso749677a91.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 20:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826789; x=1798431589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=FDB8Ob6bpKxfoVa94uoTmRHCph8hXXrKRKUpQjw7jt5e6E22XHaQoKMZrHH0yWI8aa
         1HXqWVgjZoBG5436SY9Q0yV39p2iDW6e8LFmSYkwTuf6TM3ZUJg/ynK943coXICtOxbh
         gYniJToDOu2DVPRFxHmm3S2BGRkvOzZz4IIECFRXYfDb+jFtDiQ9ZUtNgdO6YrqUBD4r
         WRT+Ic7TOsxzxRtZYKxuLNThKmICp2sjdtj6EkkAn+yw1t/T+he7jWSZlfKVlRBuQD+c
         np04IXmPpDuGP3uKm9FXgahcCZqLWUDG4HWswj9yHEDzp+0EH5bBBOu0NP+PVXR2Vj2F
         cdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826789; x=1798431589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTqddP5iSiU9/tI0MOuX/m6pBx9WsoGm8DkyhiZOfk8=;
        b=PPcRuXxEAXHSDgEJLZDeMRL/idBKF2t/EIgpaArpPR/q2TsAwMsI9E82wwluq5cOzl
         MwRq1wIxLkJUDwtL2WlYvgB7aR6vV3jcG6MjMB2JsMMalLAnj6QXi71EMkdwWr65WozX
         UpVFCMUiitY/Jl9UNrnjvsMIcJjHOcRSiJhHcl7t1UXPzSJvD9LxP5n0nu9JRwp2ot/v
         oWoZVuASfkKb633kaSR+OtsEKEH/j6r07sZPILOHzhDo8DylYL6iIWPURDVEP8SWKc3z
         7B9RGz2g1QKDI6XF+g9uphEDhj7Vy9edPhau8yWdtxOKrXv5CBCAFnXjNbTRlcisJ6jA
         +KTw==
X-Forwarded-Encrypted: i=1; AL+hErGsebqvenw4JhDWUFTJmnbWLDs0SKz8DMgh08mwvRLG/r8q6rdfApOgvj2d7lJWJid7gTuEHXrT9nlP@vger.kernel.org
X-Gm-Message-State: AB4q+uFZOJlLL154Ae+5CuRPbiwYvfPAT+JoiLAPHnUCVrUK3Myq4bBl
	noDHb74LuIM907aC7CgAoFAy6U+iBtxxx55nytipWBshuM+uDMVo/aIVppuLMVQCNR2XMfcNjyh
	t02nTQdBOA+yxtN0uR5lqgcc1OY6psG8OLDBUJre5fvq/EU4I38Vsvw0dY9MzlIt6
X-Gm-Gg: AZFdTZcqOl/ZdJnSqL0Pw3mDFxP6rnGI9ipGzET3wPwvJnZUiUrbzkiIPx+TrqCl2m5
	bPklKF6mWqeaQucDatB7OhptfXvZ7LmT3pXWV5zjtrMHsM6Eu92VXUJWWx7QftI1JpXK+dU0GwA
	ieU9WZEiRFik6nT09veMXyn1SQ5obzJedcZaOKfTeG4SW1/ElwHn9CQ6Qhd7FI+PTh243BFKxnb
	PNVOjPIFOMayPSFcoL8x+DBOof+v/QUozyG4Q0SjGVWlCXGIqpqMHOu0bHPBso5TfcT7q2dL6uM
	uJ7O92hvnmQRD43IlvOEIy7g/KKii2pGthERxwuhDz4mbri9R6gYIcU6yd4hp8oyc3SsSffrL6e
	oZu0/nutOZLtZpHvo+NdzpiPPjFO11+mLhAMQxsdzBTVRO+dQyWP0ov8dz4DElqKsFSLDrDSMOb
	yxP2w3nf4itSRXjkM=
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875335ad.38.1797826788801;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
X-Received: by 2002:a17:903:2409:b0:2e9:5178:4e83 with SMTP id d9443c01a7336-2f58cfd6610mr35875195ad.38.1797826788349;
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Received: from [192.168.1.7] ([103.148.20.28])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212979sm34903245ad.18.2026.12.20.20.19.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:19:48 -0800 (PST)
Message-ID: <31b897d5-6fed-4f52-8654-dbaa49aef68c@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:49:41 +0530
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
Subject: Re: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
 <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <20261209-tacky-ocelot-of-control-cadfca@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXwlBi9R16t45i
 IV+uSYoEAqMqiXJEEd8/4a9NsWa8kXSDyma5QYhqwg5K64l0rdNP4pOZSmhytDjlCA3HAekdrpI
 kW2s8KT3cCUb4oaz9QP01yg76NY53GYoW4IWSpeNwfUlSC0bulKcT6v554aWIgvD1oEJqoIP2y9
 ke7aMb3IHjSnZjPHOlINNoOJG/ff7YVQCwHHOxzj4NBBRNQeNQNv8S4J/0CDf3GiB6kBRvFMDh2
 /M9NOhCKKad8m8M8b4cg+TFyUu+sti/idFDG/QPM55LIHyYo7Yy/AcPtSRJ6gtfZ0e5kB1wT20/
 bD+5LOQ6vXyucDZEKUlFb5abCCTG42FtS6izqaMkeIu23YAPOM/DxwC6w4svfE9fsBZaOvURvTV
 SxWrpbP5bi17bBrRIsixjtx/FMzbGYrqPjN2SvH0IHpyvIO5P6Ocnao7sVqbqi3RmrWIrxKXrgS
 MqTnfGbXvNSU2vk6sLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXz8ATrb95Wn+S
 9WGewZsYuRukOpuWRURA47Cc5NdIH4plgwv8bsw9Mou6SQY/ThU52bHI/WA0CZVG2h/qD+Tvkth
 SEIa9tf0gntAhm7W0j4wOxxEpHVEGtM=
X-Proofpoint-ORIG-GUID: TEFuxKDRqhDoM7gdXbMiqakji2tC8pvF
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28a8e6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=HJR4uFQtxy9D55A7dzNBSA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4_LuPZwGUm5YN7tYVFoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: TEFuxKDRqhDoM7gdXbMiqakji2tC8pvF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210012

Hi Vinod, Rob,

On 09-12-2026 01:22 pm, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 10:23:03AM +0530, Vishnu Santhosh wrote:
>> Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
>> domain, preventing it from accessing BAM descriptor FIFOs allocated from
>> arbitrary host memory.
>>
>> Add an optional memory-region property to constrain DMA allocations made
>> by the BAM DMA controller to a restricted DMA pool. The pool is allocated
>> dynamically by the kernel, so it is referenced through memory-region
>> rather than described with dma-ranges. Access permissions for the remote
>> execution environment are managed separately.
>>
>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>> ---
>> Changes in v4:
>> - Explain in the commit message why memory-region is used instead of
>>    dma-ranges (Rob)
>> - Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> Best regards,
> Krzysztof

Gentle ping on this patch. Now that Krzysztof has given his Acked-by, if there
are no further concerns, could this please be picked up?

Thanks,
Vishnu

