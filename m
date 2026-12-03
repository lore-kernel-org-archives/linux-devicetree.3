Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306140;
	b=MN+3Dvs5NXgJulasVfEmGM0kPK/ZleZUUcaSMeaiMOzDMBqr2naaNB89KjbSQRj2aX8B
	 X+EuPi1NchD0st0MwlLHlXx8ulJEl7l8N9oeAr3LsomV3D5QtZT4ybhVI4ULg54bCiUVZ
	 j7bTi6qXOzjL6dbz6MVVUUVsrJBgDy3rqiuluaqeIX5NhuOb249X2dK8smPAwfDvgSjNj
	 8F43jx3JqmLD2VqHR5+vSknM7AuVTnpkuapmdrMzUmdeo89CdAV467jzAZ8zldfGjNgEU
	 JM4zMMz1hPEV8rhcAPXO0lfw8FqOgts0XzU3VZLpookYGRT0uPYmuGuppZaBQfK4YHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
	b=L7LnEWkhnILDI3Jn9cP3wvrBbHxScV/K7EMvutrI47B+JUZI2qe9xTZkRZjAebMxtpnG
	 hp8tskbQWrljudPxbzXhZz9m30IgZvLgWuoU1JjKMy9GWqyeRtvsXWB+CY4zsiHDPGGuM
	 vbeaOeVQ/26/iG/GI+2lNY5mrVDNnNmf3ZcBk++zA42MBG2e1nmyWFQE+YvMFEveNZ/y/
	 LBj98PI403h7lM/YgXVcs3mdk2V5R0WkLTHPv7bgWgwfmlUojs/Ete6bN7XVACnYIOUP1
	 Ev0pLZD/J5SKAI8165UiXKrYPxyDkKbY8we3f/A7vyDaM9VeneT8e2RVMZsq0FIMPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZxW/IO/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afDPOENs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A942606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A942606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZxW/IO/w;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afDPOENs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmeZ23176175
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=; b=ZxW/IO/whO2bOOHr
	a/4IaCot5FqS0kMnQX+etJFZedpaUGW4+hif5J01cTdBFZabf1WXo5F5Ar0bYqxX
	fO9Q8UdS6RlvP1m9xYUxMhYoJ6i8iw+tR71fuZ8BzLy0PsszBP7BvfsTiSDk8atU
	ockyQEiN9fid5GoBsncmhsu4n3A0BWxkWwhsSBqJecgaNhKmnIuwK+Y9Txik4jKD
	uF6qG+NhlyuZlkcNhiugX4Hb/7pO50WcoKrL8RJcW2EAzmUKMoWKHzeQFxeov/qL
	ZhBPF4YGHj63Rzd5rPBQvl1IOXf9iEE3ZZ/AYG+mHQ6ueGC99sSZ4X8FH2zKhu5A
	BGRMWw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga3e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:55:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f19a986336so5551195ad.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306138; x=1796910938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
        b=afDPOENsAm7b+0hH54VgTZIuposC17IEGU4LSJ/VaPx39QaEOYlDA+ug7G9FLImFu2
         RB59UTfEctgbs//oVWy0E1CvhI1A3ykVoeMxYGkqW1zVZ+eOyGisYVegLBfJh+B6/lgq
         QYI8IFCU8aoGDwjYcOIvbQRoP2FrwUvj2qxy88XnnJ9//vbAxk7CFGyeaJOJjI3EuScK
         hULRGzDBusUo3KFN2l57ZSXaerzkNynTTKqFEbbqxQiAETCrEmHKlrlfZmo66XdhMn1G
         SLm4XdyuNIt7PC6/FIhNNNTHq00BpWNs7YqCiTkS39EJrBD4dr5vWYRexDS4yN45zO9v
         P/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306138; x=1796910938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
        b=K4qhZmRmWCfQFNedshlpsbekazy4P6y05fylloBsNK4SnO1nR+VbzliHkm++xxOlj1
         A8l6QTN96unG7/6sHNtU07+Q1uDrcSQBE6OkXbB1YDjG9yl30TKkvg0vAffzvPCRyepW
         vy9WgYb2ZcheCHmDYv0aZNpXXf9qq/oW2aRi6Pnl3TXF50WHyKUdPQdeT6BPyY8QTpT1
         pgJDgfT5TSpVQVSJPrp0BlpkuJafS54QtfIRksx5fOFZQoCCuuxQGGCCeqY5vgqEFjhN
         EanD95XIvnR9K6e1yXM1QNU3bND8YNyQDimuHD8Y+1Y5+cBqzoxhno1sVml/cXN69SNk
         mnJA==
X-Forwarded-Encrypted: i=1; AL+hErG+/qvsGmzmxm3OFaYGk9Q930HVZwaQXWxCf8u4FLv+Uom6QZONTbDOcg9QhVy6cdrMPvNTUnn3V8Tk@vger.kernel.org
X-Gm-Message-State: APuU4Z9lw1hmNeCzyfiJwfZ/Y8Fq1LZDPmRsLzSaPDKMRQKDRhgt6i+S
	HM6ONSYDcedPAD7ixXEpBJF0mnO0xPnIoUS6Ocf/dvG4Q9isPTpO40PdXbmdd0NaGASEl7E6Nzq
	A2tP3BscpNaIsCV8vTB+tbE+JLlj94eYnoao8EmC+TNWm9jDaIWeHvpQDIMtnFobZ
X-Gm-Gg: AZFdTZeFUA6ewuClxLDPTLOpeEmXYMEWIYWos/a0I9V7uq/aFu1ADIVSexL37dqQN8r
	M6nvx+UBRuhkSoWYlU/2o3V9ZNbACbAoJOb1bE/OUHr4piYaXhU8YhAktKqM6MwS8fjOxdnTYk7
	x6CPgb8ug87T7NVyQT9cCUqPgv7eFG8F/KqGDd1s3Zz4gVyl98rCyz2smJET1tsvJTgV1KWjcEf
	rpBqFvumyhUZdzq0vvvprNoS5sHBfCN+7C0PuP8mZTd8BHEQy+DOkOgq6Mnw6Zc8Uj8sK/o2+xr
	132PGsNvC44GrxJn7rVatNDDXEx92MRNwJrzsuzugyJH7vGWdaf/d2Hv6FPisayx3RxY8tXNiwh
	IM4oxLg3sh4LtcnqCrAQIZrRBwqs4cEz9swT1nPiSlCajKHyd7GLx/w2sWYr5T6fa2u/lNoyD4V
	i1hR5lPM14Mg7EDA==
X-Received: by 2002:a17:903:94b:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f03f1bf19amr471439915ad.35.1796306137971;
        Thu, 03 Dec 2026 05:55:37 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f03f1bf19amr471439735ad.35.1796306137480;
        Thu, 03 Dec 2026 05:55:37 -0800 (PST)
Received: from [10.217.216.105] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm221867385ad.63.2026.12.03.05.55.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:55:36 -0800 (PST)
Message-ID: <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 19:25:32 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Content-Language: en-US
From: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>
In-Reply-To: <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DcygGiN8htbV7DOeTwpwxTdFfwrE2dhj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxNE4XkBKdhSv
 PFFNEWvBq5CyyV+izrw8mZOruHbSDNO1Ka5MiedviqTd/CpLTtrARQU0D7722XOpiTq8E08iSFv
 VnGMc39R5wVeZRGoUmBJ1hlgoOmH7+6+AnSJkd4sUrQcmI1Rx88PDhGlMAmiYM1HOa/MaZ0B/dt
 ox1mp37V20Z6ezE46FWQiNFLhvuAZPFb+dHiT2ctQ2Ek124n0xOxt7Hm0UPTqeb14M/Vf5WjDMP
 Vt8KJ3EdYDPJ9uT4eucUYM+1QiKorEI1KTa2SHKEHIjNt7j8iCWFaMGABhBfMlpRwNMTXxjV5fJ
 tmheQJohb//0bWsztCfDtCGSwnRAj1VJPVcuMf426h4QB51VYFLhH1PqMY+Grl4LxJhDS+InasT
 xUgVApN8KbjkdWY8eJA/0GVYZtKM3fn7V+o/jTvp6w9tcC65EyJZ1bm5hWmcOB0//kSMux512M7
 5v5nFEAlVBM8CiX57pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+e71SglLkDtW
 RoHZ/+wFSc5tdT6yZCZjpjDITryCPObFCfqwIXpfEKPdsAoCl+/Ktrk2r5UFEVbMZc7baXIbQXu
 LCxSJbSfxyPCfaf8N9DNMFaEYk3fiEk=
X-Proofpoint-GUID: DcygGiN8htbV7DOeTwpwxTdFfwrE2dhj
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1174da cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=YuAd-qDX8fG322RgiHIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054



On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>> Mahua reuses the Glymur UFS configuration without any changes.
>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>> platforms. Also update the UFS PHY handle for the symbol clocks in
>> the GCC node.
>>
>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +&ufs_mem_hc {
>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>> +
>> +	vcc-supply = <&vreg_l17b0>;
>> +	vcc-max-microamp = <1200000>;
>> +	vccq-supply = <&vreg_l12b0>;
>> +	vccq-max-microamp = <1200000>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&ufs_mem_phy {
>> +	vdda-phy-supply = <&vreg_l1c1>;
>> +	vdda-pll-supply = <&vreg_l4f1>;
> 
> Please move the supply assignments to glymur-cob.dtsi (I think the
> microamp values belong there too)

Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
Regarding the microamp values, are you referring to the host controller? If so, 
moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?

> 
> Konrad

