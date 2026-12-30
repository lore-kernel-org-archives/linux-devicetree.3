Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620007;
	b=Ioo3gEaYxxWsmgbfzK+02o28TuYAZDokB2iR8KxPuXXS94LdbjYCOONUFUtvqZXrJLsm
	 s2r6MrTwXR0q35kkgiJ6E1YvuDIQEfniUPrAXS3ZpLW40+4mmRlxUBKa//dT/JjSU7MhC
	 bzsAOoPvQ4XfhJD/pJCejQlrfBbiK3/DQBfYnmkPbNW45eD9uikHTrzGlbs+Ui3OYfjyW
	 Z5nE4GZ4RZfTyz8r9fvet2P5tBKJjEsgiUPybStbu68Di5tYnm+/t1ccLege29RQatSRL
	 TNAkmZWvc1qiHCF/bl9Cvh+655QZTGZIpCgKetxKKj+M3yOftsnsZvawCpADFT+i7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
	b=Qa9bWJbsLVFdjaEAmoxBMjrfG4PIcK524K6seojUjnV0m0d1xY82a3MLKp/fDRiYv5hn
	 jVIHErwbDxp6eALqDbKnXIUzG2yP1/S7Fc5lv5LqZ0+NppFoamWrUHplr4E4NSQmj2paE
	 /0iHiZdMYpAvxehClP21zyvltY0vQQuq5/rBNfT+2a0+x7VmaeVnsfkQ/dyyZVQzmSdZK
	 wxEfKh2nJFBRVl0PGJ3FvOo+ym9RyNFU9Jp0SnijdfCwjfa11ouuFDt/7EFS6JyiUZFO8
	 YXj1NYOHQSqaPiDhHWR2CEVtGuhAMjGqRCOHgqaoHHtRs/SB8CtYRhnlKgXlpXtXw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IuLMT/vP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BC5606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuLMT/vP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5Covrhd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ahJ33308015
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:40:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=; b=IuLMT/vPaOQBBYys
	TJvRfAz9ocwxWUMNr5dnYaXIq5oTfDhXMwUEYF4sJyoPowyP/QsgkANMp9niRUKn
	JfvPtR7fDg1jl4reUwUVu9vMP1HuH8AYqL6aoNmKz3HYU68bUtpL2j8bE8xuP6HM
	vdHV4qZSXp/GqiuzsfqkOQUQelFEgK/XSwSAoghghNPaMjp3ndBgawVbTVorPqu+
	ruSNljMMf9hifgopOOgZ1o8iwJhXm4hxNkxRtKRmxSWpufqvOagAVoKOhEHEyr0A
	uUtiQ247erSI47aWCg08VN5Lsr0Acpd9euSp3zkcAwwCCYqxmj0TPDB0g/NWVXGs
	OU0Xfw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt376-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:40:05 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bce26e95d6so596601a91.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798620005; x=1799224805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=N5CovrhdURudIdggtMmTwf3etyURTDGXm5QpILefn6rAp/Y7QkMcxx1+s/MLaPH2OB
         QlVeFP/xke7zrrSIWlMElDdgdpNh2icnUZa3bX4KezCRLEjx3TJ1LQcJ+hSj5qUpZVK2
         wP7GZ0zqPXArXBY4tt5huKEJuiOEx+5EpTIM1pjd/h7tnZMWHedbnuh+XWvnaVtEWL+x
         zN3t3Xa+HxTZ/cKsjm7btUB8WIYy6f+hA4HdYFlEVt2mSj96uHn1FRjvYHpyrC8shr4C
         WRalgp12K7XNsmlew9eZep/Ca3LKPZziF6mV4UooyV6iA/58VTjfujNkCzjfhjeo0aIZ
         Fj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620005; x=1799224805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ti9EOtJBDi1uQvuY3T7a89qHW4lFULWdO9A3s8JfbE=;
        b=Seg8l8yxQW/UPLtyIp3mhApp6ZdybVGnpZT6v5uYDpmQAksgLar7hpVMN3QoQFgWNk
         j1nSnerWbAf/9E38NS/3kAzeUWOVj1KgqhejRaLBTBrglChBFJylW4FVGxsJPiBpxDl1
         vteeSiIAhrjyv62bTQNGEVowGdBlUw3uAKybqx//9DfL3yC6o8w1Vs2ryF8hqSyURYuf
         lYwd9NOqXPiCeuNeiy1U+jlewyrCYN/SOWDlZtf1bOoTEMLTJ1/hRbnEcCVO0ICOFomM
         30+VzM6MYolzM6W+KIMymHPTI2dn/huJj4sghR+EToacpr6qp9UFjnHl4hXS6Ddz84We
         9Kng==
X-Forwarded-Encrypted: i=1; AL+hErGilKrCsx2EJlxbovewvhun/sgJKvZKzDZAVXuS2rTpol/r8cBX/snNf3CeDXb6D0Xpz/YMasGIBEO8@vger.kernel.org
X-Gm-Message-State: AB4q+uFozz61dq2oEfAUuH8gD0YoJv9baQunXXLcAvnSRPC1cntXBPfi
	MMAqF9BcHC5rGHm0IVR0+HKy5H49HZXSSRVGTG1MzsUrywrs09vxFDrJPnGUtWqe7hSn+KRL7mN
	lFEznpBSoGe9oisvi8UdCVot2mF7lfoC6i0ZqcnAP7eEfpRVT+c887RnFXOBZv5Ax
X-Gm-Gg: AZFdTZfl3GrWLGB1a1evfm8eVzAMjeMmbJHo7zdppKk40ypjeHA4kYnqqMGLjJ8jf0L
	7n0sFG75+rakNMNM30AJt02nTzDtd3/IJrlp11WgyucK1W4xccW0w7XcwXt7/r+OMzezpgB/c78
	2dTXgOYEuxTqavT8jgV4b/NR764BCP8KVZtwwSI5UtoJotBdi0xQdIZ/F3AlQ9jJsAudlh1SsGP
	DMQ9dT2img/mP/RiGXdhq2uzjP5ZD5sKG1n+ej/2mT5yMdXzBD4CLLrdiyFmjjRh55N86jY0AGR
	Lun3Ec+wtbw70s8HNiyRdvyfsg3RN09SqM2NPUzQQBdVOWT+xhAf6SSH3BxgyGknBaKolDpj7Aa
	zRdvnhte904M2aOyYz2oUDQ+4dQOCzRIvUO+W0j8sK11tSQVsykGHwdH/0mP4vCD1ErN6uJc1YV
	/HYyvymLNxrg9hQaI=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522527a91.60.1798620005110;
        Wed, 30 Dec 2026 00:40:05 -0800 (PST)
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr21522519a91.60.1798620004637;
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm28810486a91.4.2026.12.30.00.39.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 00:40:04 -0800 (PST)
Message-ID: <b23be1ed-56bd-4a0b-8175-9733da13aeca@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:09:55 +0530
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
Subject: Re: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
To: Rob Herring <robh@kernel.org>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, conor+dt@kernel.org,
        krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
 <20261229225720.GA3951628-robh@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261229225720.GA3951628-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX8m3LX2hj2r9m
 jZfhAwil826nbex4ijZZ6VKKmbPU3nguLpy/UKu7IYcxvMQu1iaAoDjycsq32U70wxxPOpscb0/
 QKuQ1WI9Q4ndNKRK06Z3/GDTmYParxQ=
X-Proofpoint-ORIG-GUID: pWL13Qm999CFHO9Xplb96a5bGbvGygz0
X-Proofpoint-GUID: pWL13Qm999CFHO9Xplb96a5bGbvGygz0
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34c365 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Bh36NFpEmk95YM2S5RoA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMiBTYWx0ZWRfX0q6e+ufWA1Ot
 +aXnr0N17iOQFTvFamizc9fsu0Hl1SOfI0euf0ShgAhh3v5M3Hy5VyhXxwcwiI6BXdPu+/25h+t
 kdxhOZFb6kSNqXgXBVAxozaXrgUdVRcl0ldAmuSC1urkchDKkufKfcLHw9EqVRKIEHOFsVWQ6/v
 I8S/fDRyvSmSoBnxlMktBtKDr8O3UQXxJlqy1N5Z4aNTBWSq8TQ7n7kFyqyCNxpXwQgT5MAQhX8
 R1zQglBg9xHKpEUt26EJm8UrtYGeaAyYOrCLtyEzQX5xPqMP1cW9HircPQMcJl85YaNHA96i5At
 9aZ7hRWA9dlt6i01f1VdFV0bEMC/P34eKfBRIW/XeXS8LaiVlSTNwVe1LmIFIdRDBZ+OxCL9+k2
 SakOBsw/yUlYhQTzXziHr6fYwqaH245rBv1Y+RUTsZL91EooMO18MqUa8ylTqnBOihw54HhUdoW
 XTmTzQ/TTW8s5Wv67uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300032

On 30-12-2026 04:27 am, Rob Herring wrote:
>> +description:
> 
> If you have paragraphs, you need '>' modifier.
> 

Thanks. I'll switch to '>' and rewrap in the v8 version.

>> +  qcom,select-utmi-as-pipe-clk:
>> +    description:
>> +      If present, disable USB3 pipe_clk requirement.
>> +      Used when dwc3 operates without SSPHY and only
>> +      HS/FS/LS modes are supported.
> 
> Wrap lines at 80 char.
> 
> Can't you just check if there is a usb3-phy entry?
> 

Yes, agreed. A controller without a usb3-phy entry is the HS-only one. 
v8 drops qcom,select-utmi-as-pipe-clk from this binding and the driver 
selects the UTMI clock when a firmware-managed controller has no 
usb3-phy in phy-names.

Thanks
Faisal
