Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604985;
	b=Q4kVfP1CyVZf14z6Krj+v+xRAiVtylc3psGjzBovF9gHmwv4YPOUuhMfRSZc9lXNpeoU
	 OpMZBuoLE7y3+vfzLRW5Fr1nbI0eArYVeRC3HsIu5vJehm3ZtJQP2lsiA3DJYNFfjfEOb
	 xbFIkTZo01hbkbeMuHNXOc+t+ruGdv91HtpQU3rsr1Zmt/uYX3/I+Fa6C06/+Q9Pf2WCt
	 BTysLEvtQVA8dD/LuvlHlhMtrJ0XhkGV4ZQSE/WgnyY9/DG3gTfy/cSwSqoioxaBzZz6a
	 bf4Vg8Fj2H7ja6hchQkAQ8jQzZT45+seSwlcticm4WxjjrOz5yHu0Ff4zfoOxH6lyEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
	b=SC4mB/3hi7urBDXkNAhj5ux/GpY3+V3suFbWd0XhUwTr6Lt54JgggWIHTsHP4l3v1h5O
	 Z2OaQZVQWQTpkrEAVupomq0fC2LYJy6O76Ey3g3ftuK1HsJtBtEEZGTzmcLJ12HdYjitH
	 Vn1EWvcW0YEfR9GodaV7TARefwdV+zfZWFzil4M3Bv+gTh+1UdA2ov7/DKU4O91lscL9g
	 R+lxxRoIgzomCk0oO6+KFjK7DSX2DbkN9FRgZ8Xc7jiwh7yZKZ10BZ1FiqK1Ls0wFao9Q
	 pfCzOf+U7RpPtHpLEtNeDHvLAdl/ez2jpxMlvJlsOtm1aJ76gdd6NX6vMpmnA9/tG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i1VqwC/d";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB13E606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB13E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1VqwC/d;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc6DN4130267
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:43:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=; b=i1VqwC/d355Gylze
	C3DYzROeuX5EI1erENMykpH7DPOD7U7jhtEKgY6+AsFKuFamyLhNWYjRuEqDJfbA
	KGIQ2NqBjgofaVIjgKb6SPW5RgUXV97EEF4f1cs85870A5UuiiQ5oXcnUW8iXL8D
	yJPSNPGzPpFKzG9hJ/Hm6S6MgU8ZPZulCJG7VDYv5uwPlbea4RqfyKG24p/OjSKA
	zYuo+/Rs/vN1rRArChHfJykSB4pVjLawlxKHW3Wu8FnbNoJb9o80q9EyzYwCSEoI
	w9H5LnCGZ+RPZl45K2tpqITzUefGg92K6D8+i9y2sDJfgidkZwd7Fwz6McDGZgZV
	bHpKYA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9ww7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:43:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9833e1390beso48581241.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797604983; x=1798209783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=MM9snaIn00uzIVusCG3TVTXL84+waTa8APm65900/y+WOu5tCo1GHChUss2e6uTAMy
         zphhecD6f/29feBGGeFJEbAxHMviAImB/Hz0VbxPkZXQb1uRkYo3GVELInVQaWXuYj/F
         6taRZW6IeLWubb1xzpWG16wPcEcMG4u7ovTILjCMHFtSuAhCaGtD3b7T98I7+iAn2niA
         agLCQIjLsJVIKbPBH5hrJ/CnNTlpDqiaom38iOe3/ZQ2YEt8aMHXtYMs7BLHE0evoIpw
         G3R8LYELqNhfWyRUPgzVo+ke2S6ypDS/oMBvx68XF+GGvM3vivwuAtV2+PRiesqeXGPR
         SNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604983; x=1798209783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=SWbejdlMKQb5KMEa15G3tcvQjTvtkspFa5KKTnKbOjD7gJ+7R2xvJxBCV6MRUABnwM
         Pvwq+g0OJ7sDGzRtenQfB5QA6LMo/is1q6w6xrK5vMKDkoDmautLbkRXQ3mBl+p7u9f2
         8X6g28T/YShJk/0vVFgdcvpgg4SNYLDATF9pcT87VtyiCLpDUmV8DvajhRnA1EyqXwLj
         N6jHio1q/bkvGuA2c8J1Mb5GteOM2jCwc20hd+g6I39rqxoUpAf7t1PZcvdu1sq2Eeyy
         2zGqpM7zCnREunMqVqGH5tGrU44xs/xDP0M+0t4Cq+v2tMi34zHqURgYcQ2DD8BEV4iY
         U7TA==
X-Forwarded-Encrypted: i=1; AL+hErFjQRFYNTiYrjvnjJCUqEFXf93PqOU+kRkbaVRZNTPszZrDxs71HzKAqHe23V1HgKirPoj1OsvPbbyy@vger.kernel.org
X-Gm-Message-State: AB4q+uEFM7arTxu2LNPVdWRHDKLA/XDeR5ISS9e35w63GCsPRie3sbF4
	VSMDy/e0gsKov2ydyZFIWG0lY0H+p21BOHPmkSgmTapqPL12CxvDtZogA1b8p3wilul4YwD8A5e
	dm4ltUU2hJpIL0bpT5s+MY/sebPGNS9UXeZ/Er9reoAiomgtXoTslu1NV13CkitCw
X-Gm-Gg: AZFdTZfKHQs48m6Zz/+YPANBaw47S3dxTE6RoG/1W/zU69WxCYKnZ3Li9TUeNf4PBr3
	l26u4sbISl0qNPKz8Xkli41ZkuXJA7FjW5aviP4/MZEGT0o2gzPqnPeMAaQwCECHXhqputhoHY2
	34/dwluAxLaZLsSHfxAq00L/9qrssI8P3cjq/rz0GwDRU3vGS3ChZtHaLPmroG10/m3DT1vV5mW
	mFaoMYoGzqGqqfmulcneI6aBtBfIDdR0u0rzCdGSaNq41p8jFt1S9UWzwHl2z53yQ1Tkntnl13Q
	0692W9OruqCQIcj5D0PIHz50F8ORrR5ZKtmzw4RqzyY62x8Yp81JPPzPYs/DsMn0Yl0hqC9afor
	KPwHXGvPHa7nhZjyzM088KYHRtTncBcIyJXvk79LrYmeiCXy5SiU2GZLrixGE1X+3sesgLqsgUE
	giXnZy7Q==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970792e0c.1.1797604983184;
        Fri, 18 Dec 2026 06:43:03 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970774e0c.1.1797604982671;
        Fri, 18 Dec 2026 06:43:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm263042266b.65.2026.12.18.06.42.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:43:01 -0800 (PST)
Message-ID: <8599090e-8c92-45ae-80ea-5ddaf90111e4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:42:57 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix missing SMMU stream IDs for
 ADSP
To: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
References: <20260811-adsp-smmu-fix-v1-1-a596d284c455@oss.qualcomm.com>
 <40c85916-6694-4976-95be-6ce2a2f19732@oss.qualcomm.com>
 <6ae07fc4-fa79-4c05-9958-67154e850563@oss.qualcomm.com>
 <apWp5vxhRYozKQ7Q@baldur>
 <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
 <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX+D502CWQpsH7
 ZenOw7C3lswl0q0HXDXhA8Zc1Rb9oyQE5aATi213iOKGD/xtdX0EaRfz2CvMKeg+t0/34xW/bK2
 F3pN3iLUciSmc02cl1cRZfH00mMI5qr0F18DapTpLB4ppcMX7K1WiHDwWuQoiAFiRqNHGFvlt9v
 Iy6YAteVaTZ/srAfHC0Y7Be2gbuHcrTiqV10ddKIb40Lu2KvdwdBnT1YvxdGOu7ynGl49i4WYRP
 dUx/DGVb8bhzZlP1lpSF9jA04WgduEGrDfCf4e51c/mny8UH96a3NrrqJgQRqkBNJefO94Eofvs
 78UXn95Bou5tFwYdpPyXJPgNfSbVVT3veyTmZ/1u/APOft5o4GzltdnVSPDCEBg+EQQyBiQ9pXd
 5ywni2Xju47R4bD0++w2qYZVu4A9eLN1+iq08GLJ3XGceQv9ZtYbmCI+jVjZEuOZYhep3Ae+JIx
 03gM27I++IchHqjOOhg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b254678 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=MAioL6xkPJsH6kv9ze8A:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: 8M70KRLrGr-y6bV0tFVsLxG-PSRWV4fR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX2uFJHUU/DR6J
 qTR6YbtZzfwBOlIX+FNFxBavnW/eqcNi/l084cflFGgsAmKgGgH8ZghZbxGjLnZrYCD3P+sY8Ik
 wkW/h1gJka2iPUYiK8BitxhNYdKCRsw=
X-Proofpoint-GUID: 8M70KRLrGr-y6bV0tFVsLxG-PSRWV4fR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180058

On 12/14/26 10:58 AM, Iranna Mundaganur wrote:
> 
> 
> On 03-09-2026 09:47, Iranna Mundaganur wrote:
>>
>> On 31-08-2026 21:55, Bjorn Andersson wrote:
>>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>>
>>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>>> iommus list. These masters are exercised during audio record
>>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>>> models run on the eNPUs.
>>>>> Could you share a bit more details on how we can reproduce t his?
>>>> This use case is not enabled upstream yet, we validate it downstream with the
>>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>>> access from those masters.
>>>>
>>> Even more reason to provide a proper commit message, clearly describing
>>> the actual problem.
>>
>> We are discussing this with the team and will get this fixed in the next re-spin.
>> Thanks for the review, Bjorn/Konard
>>
>> Thanks,
>> Iranna
> 
> Drop this patch, as the required feature is not enabled in upstream.

I think everyone would prefer an outcome where we get to the bottom
of the issue and make sure this feature is enabled instead..
especially since audio processing sounds quite desirable for an end
user

Konrad
