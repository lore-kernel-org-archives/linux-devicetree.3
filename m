Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893171;
	b=Oh7KyPLQuCTCawRptx+G7NuHb5fA8qMGW2ebUttjezzby9HAoVDK+uV3cr8z+VLuM53j
	 2rctQyUCPJLe+UWfuzcQrtOu2p1RCWoEI+Xt+ua4puXfxRUei0+ayNM4Z4SwCBBKdNusM
	 1bWq76u3esSoDFBfYbelz3UDCy5A5/jHAEw+t9ksmtSwVZhtogsSvvtlSKns03FTt33Ze
	 9JQiS3FwVH3VjcCj+FnbEnw08IdPaQ0xHN8LNSe/Kj5bY6JLBDD7svQ7dOMUSlDElt6l8
	 MwsHPFyhVNRemQTpOpZNXlu889mikQzYThHhYY21/oiE5Nz4M/EnP6YKkcluYnbazyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
	b=Xm1TJbp7E3uexHRZO5b27zRNK4z/UwUEhN9DG685so2zUw8OJgfPMaojKQ5xOYz/+zj5
	 BXlDPytilCvk6NL92bB4X8tvUl4dbHmJsQI8ivNqqfDj74kQZAd69dCm+Qm6Fc/3xKR2Q
	 G+3aDv5Vw6yP4fJ2Yh39xAOww9W49yD+ZhbcNU/eLJwi5mHVshbGOg7oPkN/F09WwZieu
	 91BNrK6lfkxf98SibNaeDje8XsEw+UCXuSdkZFjosI8jevxw5CgyDyIg+0TNi5t+rvPEG
	 lMP03O1tq6MVc90Ft1jj3tL8Fk3YcD8hg6sK2qqjOwDnwLbYaKZckpAddo5F515mjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCglGZLr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7jiHRZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126AC606A68D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126AC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCglGZLr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7jiHRZD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA63Qug236111
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=; b=DCglGZLrtpz7crI6
	KrDlHaBrnpj7ab4ggTiinZr0jq59+YsJuuRSt19F39GSz9ipEGjC/2PhI+rpsvqc
	Tt5QgwsEPpuz5n/2bJyVDdEoeeiZ/cknOpeae9w2N6XOhKxI/dhViGjBkWArUBEs
	Qu9gWI/UxCU0HaZ9aWncCHoFsJ9fZeWR4SsUOgN8FMiF+RognG/3d/8quoHozAi+
	pcN5xkbu8DAe6dqu48KxsaRRsUx/aw4X8DfdOvxkmO7Vq7QGDiJSu39yjixkFqXf
	q7Y9OFw6CZTFP+k6ynjlBjKjG+KYTek3M8+YO9i1YZlUrauds+pYPVqC27NvZk1O
	zTRSFA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkx3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:59:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so4357071cf.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796893169; x=1797497969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
        b=F7jiHRZDScupT1kcYxI7530I01996yUkgHopQJyFUmrCui6MQCfPTQzBQA1AiuFVUg
         9kfmRdL8UHXG6zw21MVdB+WYqYTkPaQzRrolVz1GJkLk+vAVzbQh2YAL4jj49vUQqP/A
         s8r3kgvrlQTarBnbo78BsDsFvLChKCCCZyivNIqmli9KItTLXuCoirsppS5fEPqnS7lo
         On4U2l3BiNHszIii0kmL6JcyBLlT0/b4r0K/pQLxoTl57uMxQHWDnksG1KlWu0hTHFTR
         S+wzfE2gaZeAMKpq8Rvp9Giy/okMJNcI4YNfzNidPKHDB6dP4tXUHoaIue8uDi4Ynp84
         b6Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893169; x=1797497969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/WmBB5sBXQMoiKAYZYeT8aa+Mm5+Ys+JmKtzsm8QOs=;
        b=1cUMVdzWibdPqAVxAwEoZpAo227n7FFwMi7dG0vi15PmH1VAwCG/I8Ga09sqttIgpy
         OP30NhCLvtXq7KMJEVyZrxAcEm1VTeogwIE6wgLL2nxdiFspm2whc5l4H4Dt4a2nGpWJ
         Ev9X5DEoTZrc82tJK804dLaHtJ1Kd5dGH34sc8HTJ87ltYVG6cEKOcoh0kH0ciMzQxEk
         OxtBhNjRae3eQhbhikilLVsQv3CkAtHve4TKT90Rt2xPm3q/KDm7vEAa8HAajPc5MAO9
         tGdbv8RTyiE6lpUvL51XhhkHkPCv56kbvCt2a5pcyIubYC+8B7pb3zFVqC7zb0BEE1Rx
         wDFg==
X-Forwarded-Encrypted: i=1; AL+hErF+Fb6YQ8ixbf09S7X8G+gKTVai9iy2dGFbhWAoEjc6+b+97EkXD6kT2T6ck53LEMyVQTmNrTyD7rDW@vger.kernel.org
X-Gm-Message-State: APuU4Z+/tH5lLLrIzAND1YegRoBkABP3Flkok07XLip0OLiqJW2qT8pg
	L/TU6SRy0F8oYSanmqqcKbsT5XxhzJX91C/y5NxHpBGk/3qAKjcB1Wbzq1SFbVHh9pc0SHiBA3d
	N+/eiz+6fj6akHkmeey6KXFmst1Hzudx7yt1d4IROV+2YPtODrFMk4ukg8dk3bBZ9Y3owwiDr
X-Gm-Gg: AZFdTZcge6yWaUMY1VymaMDEtG4a32B3iqGcEITKouJlUFtEKZWfKl+IP9Rr88kmCZh
	gLmA8FHDFOXfKSNIdes4P+1+8NVNYHWMx0ei23VYaGbwBJyyRN3YdRMxRLmLh1CuRWdubygFcg2
	99U2ig5IAh9qqUszsqSNmp4GLuJdzpf6oRQ0G7NSVbKYY4gnSYwpZtSn1jHaFp7NcGdNm116KzY
	OVpZc/07kovRXyxXIPHdGpyQQV+dZMY+1S8MMCUE63DcBnhHjuA/M8cl9UnXg5/U1Iz5Zuwr5+O
	irUfO1mm0xpB6abkZdfNAQ3N8x84286OpYI0TO78BS/y29Ud9v2/q5w89rLRSamHzrp+bKD80J6
	J9x1Sc9lNi5h6Rmi1QV1hAwQoHDRcTUGuDkQAPMtY6Km0erg3mZqYyjKVPDEwFHmF0Fapte4=
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr57147031cf.5.1796893168670;
        Thu, 10 Dec 2026 00:59:28 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr57146751cf.5.1796893167849;
        Thu, 10 Dec 2026 00:59:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c4d539sm166754466b.59.2026.12.10.00.59.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:59:27 -0800 (PST)
Message-ID: <7b1adf6e-937b-40e0-bd54-9f6e387f8195@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:59:24 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
 <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
 <f00d6dd4-051b-4845-ade4-af32a3adf1bb@oss.qualcomm.com>
 <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a549d812-9a44-47ad-9a8f-f414a3a4d1b3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a69f2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=uBCImAqJoy6dynf9zykA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: AcNBduiaLOYFQtXhZMk7FH_TV7f37uoy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX3zm5ZBMTBQeZ
 gY7fanwIQrzAj5LVXcwSxSaQTFvMOeMfN5ePdICc32c513ssQIVCQ9JTFtBaVkA/S13DoknP4fe
 DBR8X8phTYSPgjyDyuqQVTQf8GsUxto=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX6n0cIQsXLfSO
 heBuNoCwPSvCKe20x7xzLFo2m7mntbMQlzGnpPeHmwtcQ7aLk6RbsrlO4dTlZWdMmlVSj9oDcvv
 WcrS/Zf0HdQVh3xZ2Vp5B9z2PdYIgxhQQBf5gQqzIT9KM+d9V0uV77U3LxjJLEDXIqgom9aCSMH
 mKac2pjSaxqBe4MitaIYQwK5MuO0rs+uKsUctK/Z9ZclNdiyUHDrkM2GiXsQ4LPcx0ToCaOwXbQ
 YbOh1TP1gRpRzfVoOoRNgr4W2m9y5J/GlYmoRVnD6ckOOwFJPhWlQpCAzP/CzAdsECZ2l8SxYs0
 Fcwhwdu7MlC//dDv0CX7jgd6DnGmwFksF1PZF/4I/1hE7HRunjyooo1x/gyvHoNiqPzYqb5atKU
 0/UNZhRQaHcQVqlgN7mpVNQrgqn7FGTLIi//W1exU5m6NpRl2V0nWUx/HGMYPd/6zA+BlVIKMZ1
 cFwuk/m21aKSaum2qpQ==
X-Proofpoint-ORIG-GUID: AcNBduiaLOYFQtXhZMk7FH_TV7f37uoy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100035

On 12/10/26 9:53 AM, Yijie Yang wrote:
> 
> 
> On 12/10/2026 4:42 PM, Konrad Dybcio wrote:
>> On 12/10/26 3:57 AM, Yijie Yang wrote:
>>>
>>>
>>> On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
>>>> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>>>>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>>
>>>>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>>>>
>>>>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> But why if this commit has been in -next for a while:
>>>>
>>>> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")
>>>
>>> It has been merged together with the board DTS.
>>
>> Correct, so what is the reason for sending this very patch that
>> adds a "bare" maili compatible?
> 
> It was sent upstream before the DT for pd-mapper to have its binding.

OK it was merged the same day that this was sent, I see, sorry

Konrad
