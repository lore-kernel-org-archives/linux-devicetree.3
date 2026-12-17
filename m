Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505756;
	b=f9Q2cw1Nm46qth+aN6rtNifEAu6oBhYO7Wtj1/kRnrMqRUhCAdpqHugVVsF7g7rxxoJg
	 qwCOgGaCBBXhzOQPRHJs44yiEZO732sYNd41YSTQ5EdDEWN6b8c3Ua8RqvoT2UV0uYTjy
	 h4IfU8L9wktR/qqAWBv5YK4agCsKKXDA8vj5VWdx8hgawMquB7xoP6xWnvESbz1ejAA2P
	 CJUsxmKXvmSDpx4wYxyKORvfPJ/XTjkWSagXWigF1oorZedAdcCtRr0DRbBDsDfG8vY7H
	 tmtEpxG3lvUdnSK5nLkXERCXL6iLLt+bwIgF/vIJdKbIors040nNPUPwdXW93Y/xQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
	b=2nlXBYJEvCC3bIbp/Hj6FBieRFtTueFMeK543hlHWB3R2sPbU44FtmFI2qN4VO+/993y
	 TITFVMkbj7HmrKkCLQQ+KWq3M7VGLT/2tbX/rXN+VzKcPFJPl29gYi3Rm9VBXDsQV6YVB
	 FdYy012pcbAyq/jC2Ug2rVX6HgHRDOCzP2aDTh/BudaZW9vGdSJVpx6r+12kv+otsVg93
	 8IYBwYqbdFQwIYp5eGSM6qKHFt8/rilte5jg0R77vx34r0KSKC5YfmWGZ7V8tq+BXR3EX
	 73X+W/aQsDF467CMwKgPYxMTDOvhLKB6qcPpYGpWc5luOoHKTEp/AAsc8ECnQMvXqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfKg475T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9Cn3hDO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B60606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfKg475T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9Cn3hDO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoLUp310337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=; b=WfKg475TY+SBY3IC
	dSnbpMQKn9NdOfI7QF8eAAIyWavX1kJGUYdtaiaEmvrXVT67HuPdpqNXToqPumOI
	/CPusyjDvo0vbc7KeRK8lsI+qZbe/jsWwwm1ADxPBca0+YY2nfIFuPPudsLOp5ZY
	gfLQZd3cTBVVxTPfntbCQvex7H1WruEPBbnPMpd/JkIY6/WsYrPPB8Tmdr/pZigi
	OsTTqpdR/7xHoezaFCOMXtnL2sz8TgfniOfufbv3gg99BKxOUe/p/UAOHnp6NlJ/
	AUVUwKzfjLZ74XMGEbE3D4dETHosLM7INGpz1vGctABdD6wOMkIZA2RDiBWC6nW8
	iDq2mw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr5h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:09:14 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so1483771cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505754; x=1798110554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
        b=C9Cn3hDO/vZyE4ruTtLgVNUhnCrGS75iCTqvHV/vZfrfvcpQhAQwt0LKYomE62pA4O
         A7WI1yW9NELLS7eReUxbLFnWURmvOqBqeDp/fHgran9ASbNw7QzhX+SSuRZU8J6mFELq
         IXEVA5NAZEc7WGl172OQnUukUR/qtRuZiZG+EzAhiWPGK/Szvezrt8eVHSLB5jM+jZwE
         haxXcFLoknCLO+WUMepx6r3W936Y3ufJrQmPNXEPoXO9rjXK5/9tVWAz+GYXds4p3t1C
         JF8nvHAmTAGG65BcdJ+bfRPp0GOuevEp6XFjldqfF9/vBF0/JXHgQb00n+lyvRcZIDqx
         yH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505754; x=1798110554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4/t2GhqtScVScHnyTw9tkSF58hhTjcj7/BXZ2SuPt4=;
        b=QpNG+rBqQ1HjNrS2JuL320Zhy0iF/4NcWUbrKRedieuzmP8pD0ZrpiVuvdcX+laRJJ
         f0wsEYJ9uVuhsffAtWu+uWpbI7i1xvFTX9ukiCAu6Ma2d3QfVn0yu5k4BNhx1xJ258Bp
         42HE2IrJHf2/V3eSlg7rmqtrkiD/UyQyKrUV83s+D1c3djCMriBthOF8uZ3ESi4W8+Id
         oZQF0UrNs0mnusEI8ZNVR0OCB8UjXP7PyhOsd5TuLrc7Wf6JRgEM0FGjxpXr5iRfHxC7
         MC9JyDs279FvszSqseNKEiuU1KfKY5lKgTjpfSdCnd66IZv18l9ajuRGCDUMBgtNeuWF
         VTqA==
X-Forwarded-Encrypted: i=1; AL+hErFE7fL0nxFIuCYmqvF8G6oRrYL0sUwEaz5y4gCCQYF2hqSOIsuItwV6CwZtnCeip4en/43f9vCaqZKo@vger.kernel.org
X-Gm-Message-State: AB4q+uGy5PrH4uRBdna97NfxMQADTzyF75yFzy7Wc///F+U8SFAngkDf
	i5z4+8Wqp4s4Su79OSvEKR2pdW9v0i4gGAVVRCoqsLvmCUQ3rSwsmL7XiP4V/NFPNLXF8pBXTAs
	2Ol3FEIOHgcurxBDbCMZRIzGTLjiSb6gT+XzrDo726VF2AbaXoGeGHyijUVst8eL3
X-Gm-Gg: AZFdTZex+G3tbnqVip56J1cPga5B6YBcM4K4ct7wMPgTSXTatXU4KSreO8jgceedddV
	+0MFLHc7PZEASWSdGNl6farDE18TluSoM+W8wZuX8syahYDRnSj8KlHttl6HuRGSocWBMR0EVNn
	7h2o+nuTAKdYH/D3wZ4G6OE4sgvDKM6HwFieKJxF0fp/C2HDT2of4FyVyyaac7H5O3Knxj1c20z
	NHurDaS9vRvjsm5IUdCFWgGkbo6RvhV/A0jNpou9z2JUMfgToe7J48uIrdXeBEeUNmRzkPDfXCC
	LqZelhso6/s8/w1TYcSTA3fogDpNc7piz3eK+n/4lUHZmcwsRkRB8jbq2dvi9MJWrTwQm1LpnBy
	4Q29zIM3CQ0d1F5gctKxkud5i46jRDB94Wkk5ZPkG0m6tSmKaiwmlIv0wX15ncNoejasHU1p59Y
	KJMl7xGQ==
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr23308181cf.3.1797505753801;
        Thu, 17 Dec 2026 03:09:13 -0800 (PST)
X-Received: by 2002:a05:622a:8685:b0:560:370d:1426 with SMTP id d75a77b69052e-560509f83e0mr23307771cf.3.1797505753387;
        Thu, 17 Dec 2026 03:09:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae328sm163386966b.11.2026.12.17.03.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:09:12 -0800 (PST)
Message-ID: <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:07 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
 <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX/SwTcfejZdHg
 YcRFfLttEEP+QIQMmbO+1OzEiyj+17l4b5S3z6kTVUGtRWqqxsCivr2uVSkqgYGvpTW1zYLFYRu
 +FPihLZNdtHm7DN7/SS4UBpxa/byp64=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfXy2RLohlh4KGY
 phvzYd+muqyoG+yU2/ig1D9UnMpIr4VRSU5xVVTXvdSsJr/btHIQabFDC8kbCbqUyGQJCiKCw2P
 MvldWBlpqOGy8gqfS+LYxKQyyzBTUa2CcA6eprOkZ3Bnx2WimwbW8w+L3Xpdb+5jBVpq9+AK7il
 cnY1fQstf4kP/RhhpeuyYJZ4OGE2o3mvD2axlW/DXn2Mf7k0aClPTY2LZ4y7dKI3rIsdEun/08L
 rw1Y5A5ac7gYtGgzD0h5dGcrDZ552OdqQMYZkw8uxAbLlO3I3U+iBi1AjjnPyiDJVLtRyffCI8r
 R+sDaQUXvfrAhyN1/jKKARZ9t47aaS4jmlkx8Z5mAcBu6sfysKyXZCroRvdoVPG/ywGUZ4UuFGu
 HcHs99aAk8aDmTK394MUvNlrWQ6pKAY3p9wm+/gEKuxVLxoN/YxRMw+4qSrEug0yewX2UTbbvzm
 m5UaLgQj6UuQFvNtOtA==
X-Proofpoint-GUID: VEgRs9efO-MzSB1osn9XOvlGZhbvDMeQ
X-Proofpoint-ORIG-GUID: VEgRs9efO-MzSB1osn9XOvlGZhbvDMeQ
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c2da cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ksxQWNrZAAAA:8 a=ohjyUbL5KE5WuTpQ018A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 12/17/26 11:56 AM, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
>> On 12/10/26 3:40 PM, Xilin Wu wrote:
>>> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>>>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>>>> non-secure SMMU global fault during video decode.
>>>>>>>
>>>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>>>
>>>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>>>> the SMMU.
>>>>>>>
>>>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>>>
>>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>>>> ---

[...]

>> And given Dmitry's semi-recent advancements in gen1 firmware feature
>> parity, I think we may just drop venus support for newer-than-sdm845
>> in a cycle or two.
> 
> I have this patch ready, but I was a bit reluctant to post it. Maybe I
> should, listing the recent iris fixup series as a dependency.

Let's slow down with new platform submisions until we can fix the
iommu dependency..

>> Perhaps someone with enough tokens would be interested to move that
>> needle even further back one day (+David?)
> 
> I have SC7180 working with Iris (patches pending, sorry, I'll try to get
> them posted soon). SDM845 uses the same IP core, but in a different
> configuration: it's a dual-core arch. I'd like to get Glymur landed
> first (it's also a dual-core system and it neatly reworks Iris core
> parts).

Great, thanks

Konrad
