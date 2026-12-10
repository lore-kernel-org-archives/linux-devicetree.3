Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871460;
	b=o+NgUZR6JdRiiABMw+NSkPjlXDSAcF5Z688YyIzDFuAR6VpHjrF0wjyLYhgEvHmJYXnQ
	 vav+1heYTkW+uNwM5JfTTkDouEl2cfIRCw9WG25EAS0Ps3pLbfbqPeoX2kE3jGKJLjVzY
	 DmRWTiMAoCYnG524mhKWJkJ9H/dABXAo/uhchyECB7L3GnW0wHApb0g4c1CN18ZB90/On
	 JHlwJuPvQIoKo0Doe/6ZcoecTr/mEaQL1nTQ+vg5fIFHW4XBQk2Hke730TBX+cEshDu2r
	 7+dhrvR3cE7/M3/HNUFZxv0Zn7LjYAELHU1nZtGGMq8j+vLrDiFJxmB7facNEqY56VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
	b=K5+kfJ5bQ9t2vUykQWIFj7RCDE+2PBtnQN545TpwrqfJVg2GN1/y17OX2K1rXUoe/wcu
	 fvvjVZ4qMzCuGXgFJNgzJ7s1cy0Q9RF+bUHA1FbOuc9iGOayhuAyOc/xs4trl7BnJhG78
	 LeTbCk++XFgHyoBzkDcpY5OA6m84DDMCIsbu3ZBz+K78DmIunY9KwyjyBz/RTcoA1qkS4
	 /RQX96ItXLbr7pRusf+EluS8jucq3p4/PMiQ87M6aSK1jUWZSeitqVYYDLr2cBzYw9iYv
	 WGH1FW0xaklsDAfMQ2v5iwp9l8vYG8bEtdCw2umspBfBIiiCVckwxCuQr/IXn4GHzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2lwGB72;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EbVdBBRZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C612B606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C612B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2lwGB72;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EbVdBBRZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JcaYf1658945
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=; b=O2lwGB72XlCFHr5s
	FSXk2LhkCzydWqD5u0x8TBYMapX4MezM1U0TQ82bh4QjmPG8Ty6nkQMz2pHztjY1
	k7iBEziLw8wdfSeGUYKG/cdsSKq4cqalQWaY/JaZ6l5hRcCAaJcD84WoUkIFVzVW
	PTtn2XVox3qhn6h6plAZ4yciLmz3vGZ8nftwqsg2FQf3WPUGUuuSAmIame+wXOH5
	J0q12ZSwzhSZhOjf/gffVVzZOaTLv6moLwhYFWp/nnJX86dRKSBJWjeYO8S0dx9o
	poGk3aHfPqGMQCfKCQfuYqnLPm+omZP8HOhr5hEscJU9KOkJs65Nj15FCJMkTfNm
	APLAyA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvavjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:57:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so1474487a91.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871457; x=1797476257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
        b=EbVdBBRZI+sgJ1lWponhGUcl0HzaVZ19YKFUdwizBX+D1i+IljDbeZggAKo8zczm2v
         m+vYhSQl4IouVmWWlWNcivxP9j0s2DJGvhlI2XleFUy6U4GAHF04gcGhtHS9n7Lf+ba5
         Pu5VnNEpklt0dwrPpt1iUfYLRIPFg7OnmzY4Vhy5V+s6aVvStNLGjBJ1tqjvFeCRPEEu
         U1FQHyjPR4kbs5QpkM1jK3iLXnzHh+oYbN9jjLlkd2LmcrppCLi20i7Dr4SWwKGc4zBE
         Mf/Fs8rZb/a2i9RCykgjlBOw7unkXcU0TcMuGaW8gBRnjIHO3PUpEJUwKKtBkih3kA1N
         QSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871457; x=1797476257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
        b=1gxrQadywcPJXTqCz6WB0iREGAoPc3aWsIHXi3sY6/zd0dlrXEe3ClM+JL5KVcxOS/
         6NvBhGnKMdr5zjIoBvG8e588GUSDdTp1C90IvGArJlQK15SVj1jUkx+eiA1oHpBzjcDn
         /Mh/SEh4IBbz9PpxlYNzD7fto6OjIa85J0VMRgvoFpm5NYj7wdHr/bdsQsNz5dgShYU/
         1pRcWLvyeba6AZ7ar6jx199KgGOIJ1mMePRw0YIGWnYJ2mJBFqUhK8nbmqIIWbSO4Jzr
         nAMbbwLSJfNO1ic0JXnAc1sAivry2/DDO3ANPu5TlEZczuNHsJBSLhiPYygmP00i11mw
         M89A==
X-Forwarded-Encrypted: i=1; AL+hErFwrpUCu4//Vz+XjfoFiHwbLKN2j3JxOLOeM4gyXokIHMstWA23CYXznLr4OxkKS5Y4ON6L2nc1Ylgz@vger.kernel.org
X-Gm-Message-State: AB4q+uEYsSEpfq37ih5BqB/M7/Bjym19lu1oyPXxzk4sFmTqXGGzyxyc
	kOtteM92AKRfOVvaEPhsJuMLeHzH5PM+ylshA3tDkh7leW0Fsi3TWskiW62diZo55FM2XKeFvcj
	NCCzQ2tG+hpa8nY/idOhZoLoeo832NlQTjk7cBZlehU4weA2FBl0QkSQg3uhgFsbW
X-Gm-Gg: AZFdTZcOvtFhfhvLmZ9ks3dbVvrhF4qno5S+p4E4YYa5icZROIeaqTONvQJEiD9f86k
	lPxaB+mnUjFzQXyKEj3gOkAZbynz3NF/lD0ys0CejijFF0nSMy8m4MjiQgD/oUF0luRdUf/G4qp
	6i9raDsDjxyE6lFXsZ2uSbI+vZRZONOG7NYn9n4v2mk0nPTmD1Jg5QNW7GLIAF4MgfwEY/HI/6A
	qlQGFJspquvnSKYArXqpvC3mtCn5W81QWOWVBOqfED7FQ0HJJda2qMrneKqaSRdjmpN2DTNigVv
	UftI8swCyg2HV5ttfAOhEiDygSZsgJpYPKknrN2OKRFUl8N02M+HAShtDVV6KsGuyzg2CvuL4Zv
	dw0igE5LYk3ZSWgQNy6fogdUo665qb8suKfzjjIHbxJb3xCIuqJTaYjv27gAOQ+DsCdAlOqle1c
	RqlWKqImNQ3ra77bZenMxvGSo/WLR96i/ojjJnmjYhPG4=
X-Received: by 2002:a17:90b:548f:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b86f39c7f6mr4686020a91.29.1796871457478;
        Wed, 09 Dec 2026 18:57:37 -0800 (PST)
X-Received: by 2002:a17:90b:548f:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b86f39c7f6mr4685998a91.29.1796871456999;
        Wed, 09 Dec 2026 18:57:36 -0800 (PST)
Received: from [10.133.33.133] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f745b37sm780922a91.1.2026.12.09.18.57.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:57:36 -0800 (PST)
Message-ID: <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:57:32 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX0L9ustFw5r4d
 rAWlfuQ3kdj6AIcZ8szM61uvP7qKc1dFgs4h5WEqbP5gHzr1mhVR/JJ/z0Rz0q88JIFxS08P2jD
 rz16dlOV1uxCWeYh6Y4A76GaFgm6cmk=
X-Proofpoint-ORIG-GUID: Tcr5-GMrAFc8BCM-FC5oaNcyeYFN2Hlr
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a1522 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=DHvN64vHwAPHg-n_XwkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Tcr5-GMrAFc8BCM-FC5oaNcyeYFN2Hlr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX7XLkosbmPtYW
 bZxdyVZgBBU8b/RU0X2p2Y4weNotFwYhFdj9R5e8QZRzA1+kGM599X0Sv6R7ctujFVPpeHyzcXb
 9knpPBdhmOtW4lrwz2QrlRtO3FIhjV5Q4hlIhSO6s+3b87sMQ1EM+UZHVghyNH8+G3rWVALR/lA
 OWyp2itUZZC3UHWQfnJb2CA9VJLdM+eEbXiS48C6rUqJeT/HhjvB3Y2eQtOz+1lZd3+7Mnh9daJ
 eAHKVlLRvOqzExXwOybnDk4m/hYtzr5drnQEMgKXKzU2gT6LUAIie/y6XlWwyox1m0kBj24dxrp
 L9ijtk/PGk38pSXn/GwsMSp1ktuhiJGwZ5ZLHQ+xYFFq43kJiU6vIY3GRiTyGfP4U05aVnQoH3Z
 wi72HVpUkJgZ2m8f2AFH6iDxSipExv3GEYwxXx91McsUcdgsPFvhFWiaZhewyLTj7OMYfDUKYXK
 DpvyvBoRNL2sczavzgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100011



On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>
>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
> 
> But why if this commit has been in -next for a while:
> 
> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")

It has been merged together with the board DTS.

> 
> Konrad

-- 
Best Regards,
Yijie

