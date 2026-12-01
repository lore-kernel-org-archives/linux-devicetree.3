Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124156;
	b=kwbOr3BQVTuCaujtFqMODVOoFhisBdpJAwZm1NaocDo/5wVDoOqzSt15m20g1EZkjnEr
	 7HjHtD4zLQQhUl8jI6TbjvuK5M9EPatKC4ZFAj2kDiY5yGU808StVeVTofvuGusa0o+jW
	 mydQR1XbMb2dQZsqNqYZQ5B0rzGQt3SWVK1flKnH//RLSnjvaO0YEpgngwz4nOjf4iZF4
	 +GGYLExDApSwiCG+TYgdHEpYEzL08M3YhnDBmA3sfjayo8z0oZyPemryOna0eroPpzkAj
	 D+0H+O8jspJGtY/1XjZslM95k9K5QGKT7RbxtUZsq0+C4xHo2qmIqzDVv8Kl3r6ayBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=icsfJhFT9iGy+PMPFLZFAAcxekAh8AvBj9AaCl7LTYs=;
	b=ugoTPUqXyMj6ADoURuZ+4rO33WfHJUMZZ2Z1gQFKIfhe68Cnz/BzaMDE/est22tgmg5N
	 Qky+DS6CUZk4ChBtvJWvPr6sTICsIk3sAJN5zdAoDo9LkUxcP8CCZfKnR1QD4qcBFeATM
	 75gH6vvdItRP8r2Ix5SWuBetXtFPOlMeImW0HOfH77M4gbM/uqV5r6MaQxHPw1zVZpZg0
	 vrRgONVAmIQl9BYMps1dkxaa8GdEaai7ZBh/pCWwR/OHExYHV6hZFl+HtP9t8zXVpI6Kh
	 Spw8L1qodPG5QLuZi8fR0lv2K4dp/wh87TCLIG3tGy59Fm492KsKzlqPCJQqw68X7Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYsIsCcD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vm5JEKo3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7777F606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7777F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYsIsCcD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vm5JEKo3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWob3032823
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 11:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	icsfJhFT9iGy+PMPFLZFAAcxekAh8AvBj9AaCl7LTYs=; b=HYsIsCcDuaZBNV0G
	cvSdlwXIUyE4LHQH3+orfB9xvcB/g6z1vfzR4I7nN4qe41y/7SLbe+qGZ7UD7vZR
	LfA4J/tB4N2+KamhFNX0A4F5icfrT712C0Ekj60VFJY1DlGfn2znjwpLgSyJfFup
	KqyGnJFa9kDqrMIMzTgX74U4gG7tQGcrtlMUmq4iGLEfpVFWdQkgiA4zFba9WUfr
	5GachjNHqoud2Jp5PPQtGoyqqwCssH8m0KKuKEiXNznt0KnpZSMSDkykZ55/qDBJ
	437CmIv9YeosZ1LGyhz2ocmtrIcJ5Hg6gCvH0hEYwrLcQQmpnyJObNc0Q7QvXpoG
	pRjPEw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1gup5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:22:34 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so22520662b3a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124153; x=1796728953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=icsfJhFT9iGy+PMPFLZFAAcxekAh8AvBj9AaCl7LTYs=;
        b=Vm5JEKo3P1J7du5MJ0tadSXRXBtE4K75EivISzXOHyOy7iQSHSI8Zc/X+4WKZSPHXx
         oH7LqaFZeQPROI7hOn8Nwl7SJngZGwxEMNaXw0xAgI8TI9AKRWojkoQ77I/M329AVP/S
         6WeeSIi+mrAOHH6o3N3QaUVOPj2muhgXKbqgrLk8AoUPrk3yUDWY3RDR3IvmOH1bt/HG
         Tjk541XLK2WQ/2smZx6Cl7PRtc8rMvsCoj/HTyr0MREstAUaWwLbrTPLd5HGUXvkbGTz
         AbocBfRi14GcT/VkYXWkQyW0Dbm4jX9nvFfnIfvFCi4gJYygZ4T1LDefjlyqbgCdqeDL
         vhbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124153; x=1796728953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icsfJhFT9iGy+PMPFLZFAAcxekAh8AvBj9AaCl7LTYs=;
        b=RK2cq/omTIvD/mHYxW4iiZLEnEW0wACWUItmyBjOaTPFSSEv44Vao0eMDUfn+UoyuP
         G4kos5uEmMDmUtDNqx7GSMWSJHpxB7YhtPoxY3BgO00UUdPigHydErTiNSITxdUOUMrb
         OMFLyBqAQog2wIuhxrJDu6N7AeNczNr59JLcboVTh0QBrgX0oNdCpXq+10xUdDvFKc1S
         X4CxU8UjaH3dkncWYoVnYWj+WKKSppAjfQAjkom1DvQ6eFvyPvNvCwBGgIKN4bCTCXyd
         +png/lfa00feh0OwOXtRGQy6JL4mQRbEycQuBSFpd50v2NxI4uG6c01c4TJxJ9aRTABb
         0cqQ==
X-Forwarded-Encrypted: i=1; AL+hErFxx9jbhHDW/PCb3lYFHWv3f7Bz3E4+mJ0M/Yq1/XGL6H0VMciNThX8mRPgsmRpmaMJNSFgNmkdd9UY@vger.kernel.org
X-Gm-Message-State: APuU4Z9V0ddDFemo7Xb51iMnTRTfuCaaUybknIgkZbO6jls9/ipDR6vM
	cFBNPGnZ+d22pR0SqM5eClJI8rKtukvWbft+a2hmN/FZMfnziB1rPPJUhSmHgdm4T+ukzkVdTVq
	lNkWsI0MEdW8/+gdrKmh4WBKdsko3rn3dIykhyfJUOOVMr2KeySA1PQrEvgfMYU9O
X-Gm-Gg: AZFdTZe1GQcfKlXTE71hssXmofuope6qF0iPx5AKVO60xZF+NN38cvpUQjaX1mHQ9aG
	bDcuNUzxzip9TFgANSR0j8ztQbVEd/CEu3w+kTsGMDIHKngyvr7HNlHNDWC9rt1vGSuQiIXrj05
	qp0bxYJ4afXrp5AzCunfSiFVHnIDCTi823uWGUy8ffS522NXyO3HvjHuWPyPfT+fhEsLP8Z1O8D
	ewCzTuuCV/FMyJgGVf1GTuwGuFa4hzA6TDKoueT6GPdYHu8huHPsw7r1YvbaPPb76S/NZM3hI5J
	nz3ssBo/jqf12i3pBGoAiWjPP4QI7E2sxMuRJIYp6WJUxGMmpaPzWncx/zct7DOYI9k3oPAeX45
	jZXtqc8vr9YBD/wntN703JU3N+PHwQ+HEjiie5trqZZ/m1Uncr1fL5YDkw7NtxaMKlje4RnZbjQ
	eH/V4=
X-Received: by 2002:a05:6a00:17aa:b0:8b7:aac6:d9b8 with SMTP id d2e1a72fcca58-8c87ca51d7cmr37004134b3a.46.1796124153257;
        Tue, 01 Dec 2026 03:22:33 -0800 (PST)
X-Received: by 2002:a05:6a00:17aa:b0:8b7:aac6:d9b8 with SMTP id d2e1a72fcca58-8c87ca51d7cmr37004085b3a.46.1796124152522;
        Tue, 01 Dec 2026 03:22:32 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm19673072b3a.32.2026.12.01.03.22.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:22:32 -0800 (PST)
Message-ID: <0e5881d5-f7bc-4d05-a1ff-a2ca0fb39029@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:52:27 +0530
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
Subject: Re: [PATCH v2 1/3] arm64: dts: qcom: nord: Add iris video node
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261126-nord-iris-dts-v2-0-bb88dc5832ea@oss.qualcomm.com>
 <20261126-nord-iris-dts-v2-1-bb88dc5832ea@oss.qualcomm.com>
 <aw147PHG--pB6dLh@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <aw147PHG--pB6dLh@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zMgeRTZ_Of1652AaiEFmsXuVauCqRYIk
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eadfa cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qQZcVRfFv-8Z6W5NjaYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXzaHID6msy/Mc
 0aMVqi8jMDydEbbiqFLQe4pPFJr2m5fUZhguKoiJ7cvHOrG/kfrDoscaj5s8PkJAPY/sYV7MwqP
 tmJS/v4s+LGmopwsTKRxCyK7+AMK7hk=
X-Proofpoint-GUID: zMgeRTZ_Of1652AaiEFmsXuVauCqRYIk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX3NLhQSRGoOZ5
 vrKPtDDmFkuEPWXJbxbWhkatsl9JLw55kkBb36vyBtAIl1icmZPtYwSzmyfINP0h3U5LiHyr0FB
 Y+q1uJIfmbG6HzKOpHY+3c097pPRkdmWX1LVXYxPRp5ECm9drP+kNDoKEJ5+/7DKBwBRQVYht2i
 GcJj7PFqqus8OjJUuR4XFuX2WcvjGSEN7Wp2HUZJIy8ky5PdKr53C29LuEP/9iO+zGytZUvPLKg
 i4zHz31WcHtzgF76QKp9s126oxe7Dq8ExQVcmqOYw4YOWElCcBpj1OG5CAiYro6j7WMnM6pnEFg
 7qiUOHmHcsV6DVpFksPTeYHzKISZO5vxaCMkxzNT4IvLZVMJDssYuHES+CSM6IfpeHklhsZjHJm
 OsOGD3g99rSssGS3EJPpYdFngaiah8gz110FAfnUPY89TjSfLeCF/gq3yi0K0gVmZToapXAtvN4
 P1zLyNdSoro0JodQ6dQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On 11/30/2026 6:53 PM, Shawn Guo wrote:
> On Thu, Nov 26, 2026 at 06:54:18PM +0530, Gourav Kumar wrote:
>> From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>>
>> Add iris video codec to nord SoC, which comes with significantly different
>> powering up sequence than previous platforms, thus different clocks and
>> resets.
> 
> This reads as if it was copied from the Glymur patch. Nord falls back to
> qcom,glymur-iris and uses exactly the Glymur clocks, resets and power
> sequence, so "significantly different from previous platforms" is
> misleading here. Please say that Nord integrates the Glymur iris IP and
> reuses its resources, and explain the parts that do differ from Glymur:
> 
>  - The OPP table: the rates follow the Nord video_cc PLL0 plan
>    (720/1305/1440/1600/1680 MHz)
>  - The interconnect: only MASTER_VIDEO_MVP0 gets a vote, although Nord
>    also has MASTER_VIDEO_MVP1 (Explain why)
>  - The stream IDs (see below)
> 

Agreed, I will reword the commit message in v3 and explain these three.

>>
>> Describe the resources common to all nord variants (register space,
>> interrupt, IOMMU streams and DMA setup) in nord.dtsi, and the Nord Embedded
>> specific ones (clocks, resets, interconnects, power domains and the OPP
>> table) in nord-embedded.dtsi.
>>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
>> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 88 +++++++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/nord.dtsi          | 28 +++++++++
>>  2 files changed, 116 insertions(+)
> 
> [...]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index 56778dd444e4e..c73db8cdeafb7 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
>> @@ -2371,6 +2371,34 @@ pcie_smmu: iommu@9980000 {
>>  			#iommu-cells = <1>;
>>  		};
>>  
>> +		iris: video-codec@aa00000 {
>> +			compatible = "qcom,nord-iris", "qcom,glymur-iris";
>> +			reg = <0x0 0x0aa00000 0x0 0xf0000>;
>> +
>> +			dma-coherent;
>> +
>> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +			memory-region = <&video_mem>;
>> +
>> +			#address-cells = <1>;
>> +			#size-cells = <1>;
>> +			dma-ranges = <0x0 0x0 0x0 0xffe00000>;
>> +
>> +			status = "disabled";
>> +
>> +			non-pixel {
>> +				iommus = <&apps_smmu_1 0x0940 0x20>,
>> +					 <&apps_smmu_1 0x0944 0x0>,
>> +					 <&apps_smmu_1 0x0960 0x20>;
> 
> With mask 0x20, the first entry already matches both 0x940 and 0x960, and
> the third entry matches the same pair again. The two describe the same
> SMR. Glymur uses mask 0x0 for all three non-pixel SIDs, and its third one
> is 0x19e0 (base | 0xa0) rather than base | 0x20.
> 
> So either the third SID is not 0x960, or the 0x20 mask is intended and the
> third entry is redundant. Could you double check the Nord SID assignment
> and fix whichever one is wrong? If a non-zero mask is really needed on
> Nord, please explain why in the commit message.
> 
> Shawn
> 

Checked against the Nord SID mapping, will fix it in v3.

- Gourav Kumar

>> +				iommu-ranges = <0x25800000 0xda600000>;
>> +			};
>> +
>> +			pixel {
>> +				iommus = <&apps_smmu_1 0x0943 0x0>;
>> +			};
>> +		};
>> +
>>  		pdc: interrupt-controller@b220000 {
>>  			compatible = "qcom,nord-pdc",
>>  				     "qcom,pdc";
>>
>> -- 
>> 2.34.1
>>

