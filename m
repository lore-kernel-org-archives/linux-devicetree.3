Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341673;
	b=szddKAeku8ceufYMSCRBzOPNJYJcKLs7c6ZtcCY0MFepnVobKYLawReymczO1Dn5xb9N
	 wR1VTD5UdOFKtDhwzmMVT2O6qH1wtnE2kDLCJVyifcfDgrfxHk0Lf49BoWFI52IIrjJo4
	 HRaLIb5NM66Yb5S+0lZoF1cCt7qXn0LGWCQ+VepFfU9X0rEmouPDs6q3Qy6rZPs7fJAQx
	 g94+iFHGdZP0Lmt638IyT4yI2SX3iyFWDEzP2AKooF6C8oYgQNsy9t3BwFhs0r16Rktrl
	 jOZ1RbVtzA5NLOa464nYnswIWleX+4xrEBwatmfDhgYWFNsTQDZnIX1T+nIzNqOeJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
	b=OIyqnvXB+FwgtdzoDIbTYwaqhsfxjdmm3Jo7dKm27sDx7x6DVOY/KWXybsyULknSSRRw
	 m4Nk8WLdyVYgbh3kOQuUU75crjdX/u5KR1yb+4OkG1cbAqXDLTpexCPumQZznmrsaDDcz
	 muap54isu62npnGckzOpH3v7k0gce7SBbqlEgkkuxk/0eVkClZ3RjbtnO4feJeNLItNGZ
	 55XsRRNzbq0n6pZiw8rYJwnf1L0T76OkAL+8CQlv10r6aOCZ1AtvJNbZslG3qhbE/8Fqz
	 uoHvjuLAk2c6kMUVrRqTjmmeWJIODNljrrlLkeNB+PlJa9qd9KEhQOG+TlO6QRSVq+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmBbKZwl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvihhHxZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447E2606A32E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447E2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmBbKZwl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvihhHxZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD244U2573055
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=; b=NmBbKZwl5fa8oLt+
	bsp7oHbXWi/rhMC1D/iBG/788aaGhpgIWg4yalJgxwHrJ1C+LzgsuuAHjIKLt9hg
	YiKDbW4la4xe2on/UGL2UHZO9Jb+zDXNFv0SRGg9n7GzAwItjjiFzUbq1JRjKdWV
	CUhFCe9W9XjcklkE970pOXpY5nrGDJ4zr3YzdW2W5IDdSxL9BKv6YE36Hj1OPnyC
	T4p8JLFRYT5oAoPnqvj2fCrvDQqs3gz8XjTu9AUV8qfObU5RHdASwjlL0zIG7XVl
	SVINbZYl/pGBVRXHnoNnV8PXAgJrB+x7jdmcng4r7x4dRHhpuAqIZcDOAfnMStbW
	OXaDkw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42593-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1210f6638so39424e0c.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341666; x=1797946466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
        b=QvihhHxZGEPcCxtieq2tDzXfkAf6pXAc9TYcYtNvYo/Xsx3NXq5/wrZfg0c4x51WcI
         u9lWDby8CfS3n9Cm4xaGSfJwsGV86jkAdgB/W8N/O9/5sEyMBQu0a94a5t2LTUBJFxJf
         goI3NViSSrvwwjx180UzTKFjHMRcU6QE6kFw8MpFLVIzPu5NWchfH49wFucrc9DVioJd
         RGTLwelvLTB7PWF6BopG4lS6n+cpKfAkgW8r7MLLRAQyGYNUpFm3kbWzsnG/qylfHoEq
         NaCIshyxYnNhS9kBBx2yUGBdJVd+vG/o4eob1WDFJZN8xTiMfy6mD3z3qmHJ3a2PCYRN
         m/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341666; x=1797946466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
        b=OSmXd/gvzAXOV4VoaYllWc9rc7GXGmqiMAmzDtWC4gax1Th8gPQryuufbQ3xozsbt5
         ktJ56prXyovS3fCPVEdBxxMYHA1Hpz5hbmqvSBa84IhLaX4oTF3C6KjVqoq7cAqKCGxs
         /gAWRnr/vgKOFSdgCnHzTnBpI1o+YH5ukrZD8aZMEdvuqw9WUKM6KcU2C9uqSRK+qTns
         YpbsusJ4sCNQ4Tsum+hBUSvj1hV6qCR08fX8TvaJ6uSB8ofZIY8/7qVMLbjZo3mtaOvk
         B5zT8Wpr1sKSJN9+8rsJzv70f7/9d4AkTe61XCUjSYz4bzb93+gCpTsQZ52sQsAS7/tm
         uWrQ==
X-Forwarded-Encrypted: i=1; AL+hErFTQYQFJvx8cpu0N6S1k2xTpuMnb1ZwQLREk86XWrZG0s+HYQuIgeLTtadmdCiDjEiPGe2YGp6Zux3c@vger.kernel.org
X-Gm-Message-State: AB4q+uGr9uU0Js0eIn8Psxuk39fjd3vujVis5Mo7eZWMVbsoXALgPxGR
	lWXAwm/KncyxqJWlhz5sr8FGTe03qV4NlUf9EDtu0nGqcqsMIKck53i4OXGAJyPH/SCRNh3t3dr
	ftdUMqS7iPoXCTlQiqIEoMKUJ4425/g8XgBPEsYtJvPvinbaV1wAiN55MPi8DxSlf
X-Gm-Gg: AZFdTZdRSx/lMLWw061x2TTne/g9l1cZ08f1qP6ciIt+ems32yIkCjfjH+dezruyHQL
	wdT+SC81+1h5p2mSpeNHLWn5WzVvjZzRPXCjHzfwRKP3Y8+82BJj3Va/obBpzLnBfs0Wqb8HxZI
	BrrTstk+KYcpSDn7J+Cs3DHErFFGwx0P8Kv/ojicyvhPea+JytqtM0qlEE7wOPUQUzWOMPNcVZB
	NVVMupSexpa0/b28yQBHcOsOR0/ffbNUzv8TA4dvrs63Ssc777d+dkfdIraMtbgsqU1me+3a0Cl
	2RW5H1PRY9hEInZqxD0b90lMD3Ge9ShKIwZK9Xy3+Qi38Z5PqUtjjyHJERnGbnn6DyChnauc4B1
	TdqUOaOEHt4Z12J2K81tE4cZ1XwfE99uhM97IncbXIDwNP1wVt54j84yF1j4RWQD7Ej5pSoY=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6428311137.0.1797341666091;
        Tue, 15 Dec 2026 05:34:26 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6428293137.0.1797341665495;
        Tue, 15 Dec 2026 05:34:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d757b84csm4119521fa.1.2026.12.15.05.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:34:24 -0800 (PST)
Message-ID: <b8903f79-4867-4145-82b1-b916dd3b279b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:34:22 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: add CDSP FastRPC extended context
 bank
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava <quic_chennak@quicinc.com>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2141e3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bNHVkYV7ghwE4GTwlhMA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: LCIQlM_7T-h_H_r10D4PMg2-o_un-4-j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX2xhg4m1eCdPr
 xitv2V/ry92fMkaFqcE+VVMExxXO619XC9xP/agbBrF0tMcle06Kz4tZjn7S3LX02vBHDihW23R
 VcBGJzXt9P/Qgx1EtlHv9ivEGE/oZ231Q55lYP7gZXngh8hnW0qslULLsmkscm03Ae4l8etkVod
 kI6YlYF+qZQ+auIW1SVKZf7oBlRWtBSSdYBptY3vxji2QKLsHf8uKVsPHqNz5+q0q38p6sfYwwd
 7RgPOUNnJJMKNVoVKjPRuKVJn+in9qxrWpIlmJFz/NUhki1SGlJzD9qeO9SjLftVupXrcL0PpTx
 Hy2D4MjJ7NhD75A9I3V1q44ZUWRxX/Bg/qqmrAfw6nA/YLPbv8pJsqmIdQc8GoNYitCO1Hswnvs
 wq8Tx82e9NcOaFEiamiRcOzQQIo7F+Tj4oGcbZ9EvNnn0wgLmuGJ+E41eKk1Ey0nYaOB/BKj+B8
 doo68bNe5njLYjN2MlA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXwCGSQx7dliic
 gV7jqLMxtyoZExb6wO5j0cFCX0ZCaXJq6ZVULKMQWPm46ry6XXrHzk5jkPvvUA5WEjoBmVyorIt
 0qha48vwG5KNlIYGE8LqjIptefOYTnc=
X-Proofpoint-GUID: LCIQlM_7T-h_H_r10D4PMg2-o_un-4-j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

On 12/15/26 1:57 PM, Anandu Krishnan E wrote:
> Wire up the last compute-cb on each of nord's four CDSP instances
> (compute-cb@13 on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
> extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
> restricting allocations on that bank to the extended 40-bit range
> (16GiB base, ~1TiB size).
> 
> Bump the fastrpc node's #address-cells/#size-cells to <2> on each CDSP
> instance to accommodate 64-bit iommu-ranges values, and update every
> compute-cb reg property accordingly.
> 
> This mirrors the extended context bank support added for kaanapali [1]
> and glymur [2].
> 
> Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-1-fa9e14900313@oss.qualcomm.com/ [1]
> Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-2-fa9e14900313@oss.qualcomm.com/ [2]

This isn't useful to put in the commit message (which is forever
enshrined in the git log)


> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
> Add extended IOVA context bank support for nord's CDSP cores,
> mirroring the kaanapali [1] and glymur [2] extended-mapping series.
> Each of nord's four CDSP instances gets its last compute-cb
> (compute-cb@13) designated as the extended context bank.

Please rebase atop

https://lore.kernel.org/linux-arm-msm/20261213075441.37369-11-shengchao.guo@oss.qualcomm.com/

Skip cover letters for single-patch series

I don't think the driver/bindings part for handling this ever
landed..

https://lore.kernel.org/all/2e26e864-1f17-48b1-b84d-17057e7a343f@oss.qualcomm.com/

Konrad
