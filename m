Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967284;
	b=S7gLUVqFL/+S33Cp9nw0igba9z8J+oqNxfUWb6DDC0ULna5og39KfobMhmsKXiRTqsKm
	 Qgn7muFu5eUPQiFQ8uu1W/pev71kglVrl3OtlXS1xOKgUvyMAgXN+9DI/TnmOjFr0cSmo
	 MD06tzbcLHCyKuvIeCkz9P6eIBbGSXNXp7aptFWArwyd6oBqK4kqpwaYcrzY/41tCYItc
	 +nVZ0zoNyQthTay4mn66t4jvZb7OB+0NcsF6NKSDOdREKxFZy/kUQ8SozXwAqHQQjDws/
	 TwD6GuAUbsJDCrkhd2nBwYSm2WXrs8F8R1+01Jq1Zy3RerH150ZvO9ZW5jYL0KZ+m6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
	b=mtpwPChugYOE2AUBgyAohWdTi/jGYKi3eea9fvQfMfvataf5IqL1tbidz7v+VaDhH+vV
	 pF6i7XFMsD7Ly6jz4O+OJPeP94JwNFGUoH0PLmftY7DZL4kDpaQcA+djAfks4VgrQX33T
	 RPoz6USKS4udeGp4k74jvdvwZzEy+7K6mI4K5xbGG9LvJpcMhJaf2lPmcvu3+MhbaDdul
	 /RNt3wSztlq545Z9HvQU1Z8biWQLGr+5l3apGjOoRaCzK65/E3lpZNaX5JToyIkJAJ+1P
	 zLN3yAW0CuROPXXTUtDtS6D8VckmY/453XByrxLYy78ZWP3N6Ti5V47SWIseMyH3Tyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1C3606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1C3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uZXA947435
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=; b=WY6AX1HujXOlMcDB
	9yhoqjBxW/cWdFTUHwT5yjUvdUZgiuQY4DXSmi1Oc9wBDyDgyfvWwArLPcO786Yt
	QnGpwzsaLHoaTBoN8qpQBS7vJcC1zVl6/VY8ZFXX8TjAO6VzBUDyDVFsgqJwVhpZ
	rpqKtHalHcYiHLY7Ocz29OaTaci/BpBulMEsfMyJ93CF48NURueAece+yvzfeFD9
	GaTK2sco4ZE4zaJJhMhSBFIJUrykP4TUVrX5BM8s0cobWcJEqobQabA/CRtKMWnT
	4/RflD+w5sHtew5uiZvfbvayUi65ScBYQhRHm8Qn4Yu5swz91rTl9FdgoPHZma96
	nk4zfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgbjye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:34:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so579322a91.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967282; x=1797572082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=cmlGfgqBV02f1WUeeS2gWRPcu+dJH/uqZhpDymiEMuSOifTS1cZGmjXLEYk4+5QLKi
         DTT0iIMAppam2Ni2ep7dpEry/5WEvrwEEyCI10SF0gnETiVmvHW+53OEXEIU/8X+1XIR
         kvfXTgC3rp4cbB9OldX61cCU6kXJc1C/hn9UjCMkRLF1HsnIStVW6v4zsrl12WNrlqtM
         XUIdc5RFpAwskHIyqpa3e366tMiTJqHgvZXSEaPg7qn4tYsvu8YyjhEx+3ubJyt8bHZA
         JovdjdkSeEwGE38SePkyp36pjePIaVntCOJ9NqUv3wL0Tkxc2ayunv0hghqHL79yqX05
         kLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967282; x=1797572082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=zTtFxFWlnq4c43+v/f6LUhegtmR//VydjL5AVLZgOZijOxCUaTrejfmLQ4tpU4tPAk
         ZY7IjdM2mcCMEv5T+xGoXgVTPirZnmje6co0VRekZoteHFBsUk3Ze5XepTZERULw6F4p
         VGXpsdquEoXdZFTw+YW9ytkrmtJ3yvov6y6qJdqlP9PuYklRIR70Th/DiPzwJ+KVk4Af
         ZZMjAUr0wrSGHJKrJJ3m/ET/AjhZgSXIKDAwA7S6MhlgZcdRlY1FWMz7kJ85V1yGiV9k
         U9vvBQvLm4w5ddq5C4xBCQKL97DIFFu3HLAsn/sLsMo2yk+HYoY9O5ImNegqfb8bGdWR
         k/qg==
X-Forwarded-Encrypted: i=1; AL+hErFVCod2xlsWzufalANocbioWMQMGazlxNDyQ3hmD2v/NR+Ew/DIVlzwKerOvK+3ShgjXvln+4jhiBgH@vger.kernel.org
X-Gm-Message-State: AB4q+uFismVLRreOj5K3IVOBUA89YGY6EhHdjEhSDb5PphI0opPktdQa
	eOH33XIZi4RI1OubusLaPyKu//y9PBaRvaQdpY00L2qJhoJhWIBzPICS5mOgZmSrJkhH+WBJlCx
	e5zaJQ1dR1YsP+/ME5xutYHkesqGKRMJOgZrvkwg7qrJtixEOQ4GCUtZIf3ysqWpy
X-Gm-Gg: AZFdTZfIzvimZVTiP5rYTM5dqJnsUAYYZ0Db6ExepcRRzfJm8eM4UBH9TDyTyHWgOFq
	5RAV60Gc9MOU+QY2EWoQimSWuzfzldDEwfmTuMEmBLC46rvyjCu5fTrnyH+199W+2XC32NzSF/5
	fSkdI0HUU6qbpbGa/FvZ+Zyk6St/LI1dGT9CbsbBU4Mwwxm0WiepTtMcoeB3HtmZbw6GATx7NBL
	fuK0dBonua9EevhtgdvEebqrZasbqyNeIocecuVYWcagY6JJRBChGX007ooWrUFBA0c0X4msP1Y
	AJ2R1dvu1vlo4Co6BPtPz/HwNcVm3wJgcVZMkVLNYxuum21X63XmXSQxQ2Q0DrpR2QB/rUSUEGv
	xB5T0oXJKHWwGaCB2xSuLxjDshk72JT+QskSFHBFF4xvZ8mnHdXb21FE6SmZ24E7I3Yw9PJQ8n6
	j2
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340599a91.27.1796967281653;
        Thu, 10 Dec 2026 21:34:41 -0800 (PST)
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340556a91.27.1796967280980;
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm811898b3a.3.2026.12.10.21.34.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Message-ID: <cce13e40-dad1-49e2-8f42-ae2190fd1be6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:04:34 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
 <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX2O6Vex/dGUMv
 FoYBgsy/HFxr/2jNHuuZHZqhH1ABvnuCNpJd0mV1uKR6CPu4EgxKLWd3TiNQe++n+ruT5XNhskz
 mdEB5H+A06FoAUU/oH5LWL8nOsBYb2UYRXF8v9seSPkz6mxXAgOR4RsOeK4gaotMXIjvCjV9A3t
 yYHVGUZoNjmp+NIrvTLFA+ozUki3+d6VKLMh0RP4BUuDx1+nTHbtF2LtcDD+nru296HxKNc6VW1
 KXzZZkrEMv1/pkKYT3FzXJgoCK0AqbuzngvGte7sGb3OH309cd46AzaaFUtOA9I3mMyCrXoPO2x
 PZlgvyapsph/Ug2TGovCF/EmBbIpT1kBYbqRY/nMVr2Fypsbp0LUkb554nqEPt3xQgWSAjT9ctF
 5YNZW/bS2/oSo9egZjC+C5w3Sgwm/+c/naGN+vebh+5JP5yLic0T8Yu3kqx2w1Asz40z3K/moei
 9NTBMAB57RhUB8TYfrQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b8b72 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Lxt2x00cCrbBT_V9EYcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: lZJb_UusoE7PNakneG01Tcys4GLH7DfA
X-Proofpoint-GUID: lZJb_UusoE7PNakneG01Tcys4GLH7DfA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX6DumB/jG2ELA
 IuaCx4EQXerPCoeCryu50DpKXnBmYn9vZV2F3/hL5RMBFM5SUoWkKzveHaw4XLxKRhEuGGFe8C2
 DnuGI+Z2TEoQKS3Y4c7ostglZMNJVKk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021



On 10-12-2026 20:02, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> [...]
>> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
> These are the Kaanapali example's interrupts. On Hawi and Maili these
> lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
> and 441, in the same order, which is what I used on the Maili MTP.

Thanks for pointing this out. DTSI correctly describes this correctly. 
https://lore.kernel.org/all/20260923-hawi-maili-camss-v1-7-cbbb42e534ef@oss.qualcomm.com/

Will address in next ver.
-- 
Regards,
Nihal Kumar Gupta

