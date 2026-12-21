Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862361;
	b=wGpYNwRNstKV4fk4AjXB+1qgQd5L/P+xvQXB9GGqFY2v668fWsSgpHz+fHHJ6q8Hil/G
	 VWUtoS7DP0daisMmfeUlmawwUhMw2ZlpVLjN+wDC9rpJav4HqvYHMZC1yIVZeog69uvJI
	 SJgwVJMPpOKUB/GZKjoCJlRPPI0sjBUiAt5VIpMlSxeXizqNaiDq0NhOXW04Oe5wUFLnS
	 llWcuSgThSMxpifl3X4kc/SKwRUtGV6h/qbRjeSYGxJ1fYxdGPDC6J8XrJrD/OV6TQ7TS
	 SyfNLpPkmyFg9t5+cOVXi5PS0T0KIumGCu7BmG1rvnRvCRgqAj6XskgKwcWGWIyCqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
	b=nzGiXmeGd3F7xr9io2/i14G7L2Rl81AZ9Z+2kAHWIRQbTXjLyeihE7I+mxNx2SK3Lucm
	 5YIyAauTA5q/WC/0mocJsA34CJNpRA22H3Cy19kcoxRNcHfnn3Tn/5NBpf2Lbq2lLdRQh
	 E4/ya18iur8xgd8QuguxCGGcUAfhb2ledLSrqyoGgVcEZoQsvFY1RxUWZE2DcdflgTGra
	 NLPjoXmb9ZZSO9BNEDCi5tMKwoHrEM7xa9LA0g4cjhRWG/HqbLK9MkBw+bXGvSI9Rsk8i
	 nOBJz88dwM8f/uSkPdSCgD1K6qqEiJllyYllmbyJrmFf9v6/V38quGflFrSSQm9vORA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qa2AlAts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJnWKd5z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7581B606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7581B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qa2AlAts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJnWKd5z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUqgL344863
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=; b=Qa2AlAtsi2iN3sXe
	iRAR0KE84KCW0c29vXCaZBLeLbUmsWrKvoAw2+olqojoBrt4Y70mfi9As0Rqh8Sz
	kKgt3It1sd8XsBNEvpEfD6gAYyK8S5SwnlgjC4yW8ka8/91bpdULG4SIje2SSN1p
	hEtKsB+76O7DFpeH5SPp9bsCZuLrvXb0b0IsGF92lSvFpyrm0VKi/OeViNtkyatj
	PJtFaYpOCrUj1YkGx6p5Hf2lMeulvKNfpR9zFJOg/AGltWsCBPLpoFOBpJhTzUoA
	QbZ+Rpm1bcXw7IItjdcdDQzS5/UDP3WkSxb/BRZJGoQn+uAgUQb0HEU25Zx1nzOc
	PAMeBA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0mmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:12:40 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248488b4ccso1283856d6.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797862359; x=1798467159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
        b=KJnWKd5znNBX8SBkCvuTChqzUlwZBCuh1r1zsqwW4Bvs54mYcvBT/cl2vcNZ5pn8CK
         J/nm8Qhp5Cl5xl00Fcc14dpD1YjSOt58DOgorN4J1pMAKO2z+HRNLYPppNXDHVXxwUce
         2NiajRkjsMLgkgJ1H8XV+4012uogLBYewkA/W3I2GvdU6kGSHy1d22/hHP12QAGbLrju
         q75RgyJULZL6Kdsx6p2FfcDzmwuS7lxBWS2nXaO4cqUYv7QILbUw0tLVwoevG4ZIvHuT
         Cn4vHXHaPQqDqbE1cFISkJqjKqX1x3aMSnH0qzGHPCEswDT06dkFapYlPlJm/ALn2heG
         XXDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862359; x=1798467159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
        b=E0ImuiaFjcYZs6k5jI7319EuvTTQ7wx5uGWMkWIGKgtShJ3qVEHXuOZFndRBqAfga2
         GtYs84Nn9KSU6oslIUlMFYXgrXCSiyD3fJKUop3fA/3uoSMrVLNuhKcJsScH2pHQw+ZQ
         mVzXgizOk3+TIeg4/1H5VT63rFgDy7wSuEkrtWg4cTOjouyBAxnlUwFAa3qyQ0DpMu7y
         Bm4w7HCpLdzbVXSXKJKX5GuLLfx1Uetp173+vaRuuqlkk5EDUI78F/xAG0pqP5NcMnhZ
         UFPH9OFXzKjd1r+V6kBOGVEeJvQJbXENVshWqnvoT/F4goh3rDmR+VdQGe98iOlA5DlE
         HSAQ==
X-Forwarded-Encrypted: i=1; AL+hErFvqUzGuXC20WX633JDZQ9K6dN1PvyOyYY4K8D0bCFlQDcQJvP8lVnzq9/7iv7HQUaUdQRhptuhSuRI@vger.kernel.org
X-Gm-Message-State: AB4q+uHrHZU6Hx6hgJmg86ECorDf1yBwUUnwn7onF7hePGf+AixzcTNR
	66mzaOtAgBgiwCNlBPEePeR2S8KuI/I1WXwJygZww/tdOjdPPrFu5RPAIyYnIqR9f9Do4zRKJsV
	djvi65vKQW3qIkTGovKGW3HA2YTDWn5y0zuLa8Pu9oUqJKjPnXJiX6H42xLSB3x/C
X-Gm-Gg: AZFdTZexO53VGSUvpS6fho0ChkRmvoNmvXt787yLyru39F4bUNcxV3Zo/Mi+DF2ASwI
	BGwDnrdiSeVSqVCnaI5n+0fJgI/J6Xv0e2T8UEKy9uzmEj9MwYFiIp+t7IakdLT9IntF80Go17T
	fbyxi2C7kVjRyie+2gok14DkeLDy6rdXeYrYLbJyrZl3kQk0+2Q9v8FBvudwfbHH4bPGRLo/yWc
	AN6n8zw9o6qtt2FpLWeNqBWLocI7q1Wz6B4YE5w7QnnEffCWbfVxKIeAcSAdFckNPZaivMein4N
	U5ZkhyGtiD9vL1jdx5pEvMpCSNXkw9/e3bX7RIlwdCVF0R6jyN6v4ZQO0GVHQAbIafs1vgN293C
	uGMAOEAusJH+ys7jUeQAsnPr0dmjsYGRmd/XnLqVJDngK8gZn20wGyXX2iEx7aouxKLQL112/Sv
	VHnloPCQ==
X-Received: by 2002:a05:622a:e4ce:10b0:560:701e:3702 with SMTP id d75a77b69052e-560701e3936mr103159331cf.4.1797862359344;
        Mon, 21 Dec 2026 06:12:39 -0800 (PST)
X-Received: by 2002:a05:622a:e4ce:10b0:560:701e:3702 with SMTP id d75a77b69052e-560701e3936mr103158751cf.4.1797862358684;
        Mon, 21 Dec 2026 06:12:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm174173266b.21.2026.12.21.06.12.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:12:37 -0800 (PST)
Message-ID: <24fff5a7-4d6b-42e7-9450-d8f934ea4065@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:12:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
 <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
 <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNCBTYWx0ZWRfX06Az6RFL0wqv
 C1KlwPYIZLNIey3+SqzXpesgUNBDOP8nCLa4+Nk8ynnlCz24qGFtvzscN1hbG3+z1HgF7V2vMx9
 WNSDUluxw+H6+vQad1ARAzs9CZZXPsjOUCpnWQL4spsm/eoxhR3pnQ6OQmHB4U8vNcQ/cyb2uq6
 uMypKrtuK+O91X7jZtyw4KAditoaGbQYjb9TkNdPgS2Ai9nxWgE2xTMKdKLHcLR0RdTPHMMrFiN
 vNuZfOhKbmbl4Y5Dx/bnAIIxk/yWHBPOvCe6ZLgTm90kZXto/QQ4LPoe8odEyhLfBffY76C7OIO
 WjewHiqI8DLupH1vHorb5G4nw/Pv6hTa7IgrZa1V/uo+b9SxQ2oP5tPWjjauFcToufVbGG/QRSa
 N7I7owab+1ZntQUW9DdIz1RikaVmRaqI+rO0xXT109Vm4Icql/QKNUKy+XQvwVJ7EHCPlR4xylY
 cXOfKRgo2wOXxM/xGuw==
X-Proofpoint-ORIG-GUID: 1hcxUyny2Lhix1Y-szf0TLqI6GibYlOU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNCBTYWx0ZWRfX4nwjbKMfMIFg
 0csatQnEHjWLFsIPYtudZBJboIZuw41XnYwJf3F9Oh8fke+I7bSPjUXRgUlKmAWvag9TSTyKn+X
 4xAtRbc5oUfM2xNPv4bToih2yKlOhkA=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2933d8 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=A447uNkmVIKRHmYSGiIA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 1hcxUyny2Lhix1Y-szf0TLqI6GibYlOU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210034

On 12/3/26 4:21 AM, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/2/2026 3:04 PM, Konrad Dybcio wrote:
>> On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
>>> The link between the PCIe switch downstream port and the USB controller
>>> behind it reports a large number of correctable AER errors when ASPM L0s
>>> is enabled. With L0s disabled on this link, no errors are seen.
>>>
>>> Add the aspm-no-l0s property to the switch downstream port node so that
>>> the PCI core doesn't enable L0s for this link.
>>>
>>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>>>  1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> index 940a03732eef..611e3c226d83 100644
>>> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> @@ -549,6 +549,9 @@ pcie@2,0 {
>>>  			ranges;
>>>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>>>  
>>> +			/* L0s on the switch DSP <-> USB link causes AERs */
>>> +			aspm-no-l0s;
>> Is this related?
>>
>> https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/
>>
>> (please also see my reply there)
> It has same signature but both are different PCIe switches. And we are seeing
> only correctable AER's that means controller is able to recover. i.e when we
> try to exist the low power state, the other end of the link is not coming up
> in time so the controller will try to replay the packet so we will see AER's
> saying timeout, replay timeout, rx error etc. Atleast on monza the switch and
> endpoint connected is 3rd party switch we don't have any way to fix this.
> 
> On the indus board we are seeing AER's in a cascade switch(two switches are
> connected one by one) here the timings going little out of sync and we see
> this issue, on single switch we are not seeing any issue.

Thanks for the explanation, maybe one day we find a fix for that switch

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
