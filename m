Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636147;
	b=H56cKpxaFMzxZkrrSZ0mGUhUJymzBk+WwVt+JbZDTGPF3RYR/QAVP5bDmqXam/mjLC57
	 WEP1ZL1hgad5F4Z1NwtFvB9UZXs45oVUXl8M0vj9icT+60983k/orzpSueaOKsJ60V7EE
	 g9vGbbW7G3HEmyvm/6QQIC2A70No7uhdBG5lYzv0WWaWXWGWEci+xq59Q5evz1vc/72kn
	 CHNF3B7+XWE6uUGi5f0wn0nc0HwlUW5LG3uNCDq3xGH9wCfhdvtpgS1M9vIN94aX3tcxJ
	 FAVH8UbVyh2t1fi7idqVqvIXiINadNeAMGpT5JMku9T64YgQWFvC4Fgt88+JghTr2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
	b=d4WXxhOgR4bZL+OrI+MjAzLrxjhOAA2j+VexR71q47l5oiHwiN5WpvFjTpdAw48YJuWx
	 wQDQ2OO+fEEdKAZD0pjy8z0GK/TY534u65Ga4u72iSrLojbG13f7KyoHqL4SmXKUHM7Cu
	 0LvdU3OsL1m7UHcQov2lN5JDkUYKjRaauoQVYwjAVTqnMexLUVsONcSbbr/Y12zX/ZpV0
	 ThfjHwTUtsGXBr/TYBNWt443shhJ3cpBZmRgUiHeXW2Be0N7xppvKCntU7NgWHb1dH9ol
	 Su6HkZ8mY5Za8M/6n+yUu0FIK+mOD6RKhVRpYZelUTI9I3VsLaP0QqYPChtMWOFTC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75311606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0S51026232
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpq64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1777222a12.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=CISaICmYgD3LEWbeFdCWO/q4VYV8H5vigfstE5dxmlIkbqfRZmMDQJOLs0SE6C117K
         cW6Z8GFLRuNem35qKNSErpbyGg0oFQTRNRNtgtd2lc5qWbDh/MUwjNphitkqh7S+dh4D
         aZQ0t2XJHA9ubNeuTZT9s+WeQe5z0Y5DlKp3KgUNkY6ti3z4J92XEUXb4p58Oyi4WPOy
         +ZXWyP/C+5G+p6ZFgEeUx+lhVlwZzQ4z5J0T22IbnGGzPuVArNfp2K1TuV8+a70V7rgJ
         cyYpy44I13dOvs62/9yo7drr21yQEol9U6bXYN1SkPfkM/6fnt1NoukrO8xr5yI7Xczf
         P/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=vVxflG0sucyEyP7ufdh5P3sJqh7B5t+QV68/hr1V7f/zi1t4DMiIvEUce4W+Brlrk2
         5L3xQYyCAlV/LOB+zp2/BVI/Y3CERP55yFHoZW4Wq420oRpb9jAyHQ210PjZ6AGF9LRA
         SVEWG4YOWo7j00lqxydiSHAc6nQgdoQbnY8ROGCaEi/mz3p1yurNKw8/2DQRehr/BENF
         /9uKGsBOmEDqUUDv/FqPFta5r1f6tEaNbyTSjmnDhMfu/HABK7JVHCQ4tdJYMYuHpz6S
         B3+yd3QOZKOmy8SHpYGy3Jf9lKNRE106J48gKEcTZhlSlXnkzLzPw21FzLnQkPxnys87
         IKJg==
X-Forwarded-Encrypted: i=1; AL+hErGht898end7HuYmwVboX12hqT6RIYL4olH9QUVNCY5B4rtBd/wsvnYK74PdppXVhJaYesl+Zx1hzfVs@vger.kernel.org
X-Gm-Message-State: AB4q+uHqai9WL31UHPSBH6Ww42gjHK6PoY3+G3TOPFV/Eq4aQzl9Zjjw
	D2vHfpJtIdN0pqwAMro9n8dnm1K5iVG6AlfF4A5ZBEeyiQn5hWQnZTM5Z0zqv6zPjlpZTe2cWAa
	BU+Ch93ZqTbwb/EYYXQ7Ki15FOAWyEEsVaVhu3SRffsZHjvbTOkx4lrq7IzpMvIii
X-Gm-Gg: AZFdTZfOXmbSinFus/SqYjNKsyYtUf8otxKMm6DVu/GqDtu3anF7WdgFnd0OECkXK+v
	cY1tejJEsR68tg52PdXc8RZTgkAQS6gTntXytMdz4RmEh83F7jvBTux99Kv1K8tmNFbG4nqeH9C
	bL25XDC9OzLjkVwLOcIOtkOpufej+YsixkzEcHSd1t+JoYKwWxvlCGnxdJjJo2OSD3N+AoUUfDL
	wW6KydX0XNCY9qCsZIAypmkqfT9x56w035P1jVvwBnFFCkvRpmVGXcFcGvgur0W1+k+G4MXTzss
	7onDy2nKYl8G4QiQB1SBHgMZ4dzQVdI3skenPcmyHicIrp4fBSZFaFYu2ZHlmMSQIwiuTJdCsyP
	MOAVCd0tpk7pdLpqHVaYijv4tXF8wQHAWIfzT4SQBeJn+vVTDgkv2rahDgrC1PXHIkEZCVJbnxs
	WvqQ==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137625ad.17.1796636146143;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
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
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX+2R2biZuHhH5
 IN9L0kaeASgKaMDJF7fqBM3var5x8HVX3Z8pVGBrUJrnN1UQULT6UYK5QEnbKo9VkgLVCdEYxl8
 pMfS36rFirLJUajEI+9p9wyLynEgrCw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX4pMZJyw4KYpn
 FDiZq0ogArtlA1vKz+hKjhZipea7hnysBD+q250XNo9PvDLMvrjNsHwa5W2tQKhgr3qzO0P7Kdb
 Pt9W678Zaj78l5nRMRb1DYW0C3W2i/kLSZGl3PD2x2f36QUZuIFcVw+xsF0Szq4BDZx5XJKo/T8
 6iaLSpOPj6RsnkBu5nfkFC1aeOb/RfP528G1NAUDLrgTBEtUmzsrS/KIgDyAEzz46pDRxipgJBa
 VR+aLlqfjxywqcwdfe7fhFSCEPKgXcTTss5opFUGYHs8ElzaJvCzGGBp2UauiP97iX+FUalkEk8
 1Akdgc54XaCO3b/Y5YUJcdgvmxDEHzu0FRNJ0FUjaDFxHsiWImjOYIRN9Qq2gHpVDh3ZfXwaBI7
 A5RjFAFzWEDz+bu9Pz3lsiS1S5rYWV8/fQqdgVeHI9Jqp0GbnHHsV1yfVl428RbTRL+PiR7GBU/
 95isZx0ELrmMI5JW3+A==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: fgRJBTu58NFyp4NTXs8Qj1Qe9filtPFc
X-Proofpoint-GUID: fgRJBTu58NFyp4NTXs8Qj1Qe9filtPFc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit

