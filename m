Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602077;
	b=wu+YuRwTl0KRr8ISCpkXGrN4uJdccBM7BTf6RVVJX+hek+n/Q0Bnm2SbYud3DlLP8kPF
	 Bw3W7073VDwkrLI1qj8CFR81EVrpxQcvw50GlHVBVXIK+mMr9Br+dMcckISp01BMGFxFo
	 /9bOtnncVRLSJecnWPdX5eFav6ShVvLh5JxdP3KYGg0vOSzB+hSQaUSzqsxUYefb4k+UK
	 9EMAXBPEH1N09SOEbfy89CT1RbSmiPJMhGYzbLe9fnkeTWfaWylBiGclP6v2eYIIKmHIE
	 Syoyc8y6HxgSyIg2YPNTvNiUPIcIr7YXB/repdleGXWhc+bDqCJHkw9Ok6IInKFRO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
	b=OD7tV4aQCjXFGsb+pKpDFCpOB56HGXDdQUTkSaWrMenC+O7mucqr7cFJ6plhymi2nMYu
	 PudTUfegFCYFA7ByTi679mTdd6yAlxFGH6ATbgJvPET82MPM7AjAH6Xd073i78XIGKZ8j
	 fO1FrtoydzyEc8Bl5vMVhvxE9eToby9XFnOIdH/tmQSMyjgigpcRnw8WMxEztU29C4uDo
	 Dfi/T7mR/L+CjNNkVL1VoVWxfDyRawnJ3dcGP91J7xGmn5ltJcDtrI3ElKEkXPsn8QPTq
	 OguROpWmahZwCG3CtOYZomjJ6NY+V2s/BY2MfAoi7J3SajlwOUpLgiEVXI2tbFazZ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyNdZVGV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UMwM6/iZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD80606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD80606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyNdZVGV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMwM6/iZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfk1m3727345
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=; b=lyNdZVGVHENftpvo
	pSmO9m7q2qG/pDVF09Fol9ukgEHEvoji8+ANTYEP0Bf0dorrcO0FPLg1bNXp7A0Q
	z9eLzHNTJqVyPMkYEc48upP3Ab23tHhlAAI8M5eTOyeJhj7x15Rn1ZcjeNfomuKN
	2eGyvBJ/GIhzsJ4Ch4lpW31lXcK65bQLrJPtvgck12ei5lmDLvNqk1sVnkgM2nNR
	mard+z05HAWTE327qFymQsqPrvNc1XY478rc/CkXp6KDccRJwigjU37A+3n2i3Pz
	T56w33T4g/ZON3FR+VDgodU1C2h9M4fquE5sCP43sZ1SJ4aDjAdBBQnGuNoK4fg4
	HapztA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9rd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:54:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso4808621cf.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602075; x=1798206875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
        b=UMwM6/iZg10BEuvFgozMflzeziRq+vY9mjYsMefIF7qicwcdjdhh8oVbvwehoB8wM5
         lYm63kO/6Qgi0699tmM6V8mUrU9Ux8HSu9XQfdSrfdURRZiRnswLObIuVHgGG1f9IRFt
         ex7GoawkJxWGqD3P8ALcejRco3+p4w5ma0IQhFyw2p8swKN8zr0iVt8/PtcsEW3/D9IR
         RV89itRL+h4HMjPw8+P71RKQdZ7Ig2ZDDs2oTHI1HENUkRPYZGTWU4IRQeykk9e7dYfw
         jzzAcyX7w4nrI5QjlIiwQFMCjKzePtsqTmSmL/9t3CIArR+bQ0b8KzfKOeDD9ZJcYDTX
         D2dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602075; x=1798206875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
        b=WpAxBSglfVQfHnSwD+GM4+NFmk+owJnNo+8G8gcVmh+IqR1OvRO+X0VF9tv/tz5u5+
         YcyBldCYQujdOC26VVjOaaXKasCM79AX0KZTZys2nLSlD13kMaB4mofWxZDp52ataMPd
         P1vSrnaccHMyayQTDzyYeWU5s47Nu8WS2IpD98hLgTZhtrVPeXNm9QWlsSpt4rA7UPMo
         2zUi3I1j0xayfrs3xeXzPochouFZvubiSV1VJPNwt7tjCL3tsKVEFDy0fMcN4iwuLjzI
         PAmkkSJ+4M5sy4EzpR9ak+coXQs89glBQY6PD7VZXhRXvPcPjmBkpKuZsMtHdQoeC8Vt
         Fn4w==
X-Forwarded-Encrypted: i=1; AL+hErHJFS1G0gp2DutNEkW0gX5IogdQSMmO7AX7OYWpgkTtPv8yN6axxNMuuVRkNgFIYqSmpB+EnD3tF5us@vger.kernel.org
X-Gm-Message-State: AB4q+uGaS8Z5Fq5y22rDC2YE3Lj1+OPVZOZn7vyi8wh40mAtnt2waOT8
	W0Zxd6aIKYzHhx5eeuEbeAXzw8g/ViPipFab5IAzSMC4AJWHbxxfSEGJfGD/YVqDjaXPVm1soSd
	yjPdhq+P+kRf/KYY7GxMo5+5v2q1vjMJRDjj52OtkjWrpS8d+LilXvvn0VnPqDQXG
X-Gm-Gg: AZFdTZcDh3mhfBazlobd/yYDEDfyD8R3Z9Agv4kmBKrFIOl5HKwqnl4+667PuyEz7Jd
	pKdIanptXWptg/ZekkGYhZ6/AzImcbQH+IY4frAdkMJpFvgG0xzHeF+g36SffYwHz8ggZPxX/9C
	yPeqCy8vqUw1b8dIctrA5+iy3Mi3/s00h7b4F2qNuy+b5SXeFwy2Iu1ba1Wp9XfNJMzQzm8MtZR
	YYWIcBk2pUnyRbnaIY9EGqMLQhIFFYMGJGA+emnBvzeUvCzQN1P2QUBg3m8id/yeM5NCBrHvyHx
	giowp6imPxaK9CzyZF1PSqNIOj2whavhM2k+LtzTWIGtzvLE+PEb/JD237swnN8mGbdTLAF5jQx
	byZ/aP+GGV9j9N/Lq4GBaQc13jcddLeSMpZ1oeIllAs0NobX0eYToa/I8Ypj1M7OpPYT3QyQ0Gk
	GJiHYBtA==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr95643041cf.2.1797602074593;
        Fri, 18 Dec 2026 05:54:34 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr95642481cf.2.1797602073966;
        Fri, 18 Dec 2026 05:54:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c583b22cc3asm35995766b.64.2026.12.18.05.54.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:54:33 -0800 (PST)
Message-ID: <4e6e0ff6-796e-4c02-8f34-2bbcb2950780@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:54:30 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
 <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
 <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
 <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX9CHZYITLifHi
 j446pX5ngd75XAgRt5TZWjdcQCiUJvCHTSXEGCL32u8/Ppi82jdqjBiFf/Bi1tUGuFNnAwbYvcQ
 JGdecBc6mruBHidobiZLsLsMFKusijBRiNr1KIy8dWP10L1Wij4EJcV5Aca/FuRKOUakNjpLg5L
 fHJg6D6Rahat1iGFwPMoz/MySHhc6ql1fkuBcr/39van6jvprq1J24+IeCYNRwgeaPwmzpKX3X2
 iXqzMPK6YZ5zXJ5qzyCWf6Vwb8DTZ51IziI6BlifOAi5da58Mt3gAEGrMSC4LiBo9qlwWdU3Nk9
 Z9+k236gtDOilcEibyBH8xy7Ac5Nxeqh/6VXda/uisaYANgw+btcJ86EaxxDqw1tXjpAculWHc6
 EcxBa1BaZy8PUMFVKC+VfavsH1eU4yBaHkzvB/aGL7EbxYqBj8UF83/U3Ukz/IDpeP8QgJZif6w
 35qzi8uLSxSuiPOl8lA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253b1b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EPYa0j5_KWolbYQkFjYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 6zXsdrby6VxvoZq-A15MKVLeb_rn5Fd1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX1bebrAzPOrYj
 1nEm8IM17v9hglRFXrebZSqDDwdYll+3XzKwSH+B23eGbfWAiJ54oSEvIdxnWEPEdaJFGfsX+Qn
 FYN3zVCsHh3YaKturRknczqxrWyONVg=
X-Proofpoint-GUID: 6zXsdrby6VxvoZq-A15MKVLeb_rn5Fd1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

On 12/7/26 7:10 PM, Hans de Goede wrote:
> Hi,
> 
> On 7-Dec-26 16:15, Konrad Dybcio wrote:
>> On 12/7/26 4:15 PM, Hans de Goede wrote:
>>> Hi,
>>>
>>> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>>>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>>
>>>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>>>> it with the PCIe 6 Root Port node.
>>>>>
>>>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> [...]
>>>>
>>>>>  &pcie6a_port0 {
>>>>> +	compatible = "pciclass,0604";
>>>>
>>>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>>>> unknown reason, 5 and 6A don't
>>>
>>> IIRC doing this in the dtsi causes a wifi regression on Abel's
>>> Dell XPS13  ?
>>
>> Huh????
> 
> Setting this compatible changes the pwr-sequencing and without a matching
> M2 DT node this may cause issues.
> 
> IIRC having the compatible inside the dtsi has been confirmed to break
> things by Abel and that is why it is not there.

Sounds like that's only because we only converted some DTs over?

Abel, do you recall more details?

Konrad
