Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880047;
	b=Pv0VnlknncgdB58NYFQBjX3Qzhywj3XRZP+U2g9rSuGKdLt6hvcUx1ukFSljfmAd8wrX
	 aOv/xiTGGOaq+B4seFjsJ6f+jET/X/IpUkSvQeRjzQzdmLFeyb6U7PLTQFubcBGpDWzFM
	 Lj0JI8Ug7vsUcWtyQ5uTbsakrpH57dKA1Seb1vdOEc3UEbMiBtLYzK3/QsJfGNSSxwbqA
	 Wf/vmVvIXKYFlkKI9NvpnNF//ghQ7rOdARvVP6AQYXsRtB+f64RDyLhCv67/78l66db0k
	 9eXi03YlZU2GG37ofiremR5yE5hnL1lj/2SnqDaTWasm04/fhwo/XjyIhHvO2utgT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
	b=k7DHmqP9axTKZTSx2L/YNPMxKyDLi79SGgTFL8mcpmoVFPAldLdB7W1gYFmuLMDKb2E1
	 nuDKyMFqo0NYYtKUc1Nht1rtAi0NislN11PCovb2llJ62k9Q2BmYJ6U38zmtpyUWhc+WB
	 vo3mpCvKVJpXkECRl7Mfv6CCdDe43TPTScZyIRHtOTpFKDT5oyrXtVHBmbA/FzoJ6XE3o
	 zzEPnZOYd0k+39hRA1Iw6+WtDWmkyujLVWgRxis3gL0trqCHmmp69e8mLyriCg3Is4BXJ
	 ClEu5zYiAdT7rY7aFoVTdLjczgJN2CICxVDRHPwBRbkRMfVrhikWPRO2BqV7XDe2UYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3A6606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA36d2v008979
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=; b=AHHZBCauWEEtYAMM
	OJhHls+WTKzTsFzvQZvsKrM/mJ6W8LE274q7vu6vS8crNjt6NVJgVOKzkp2mVq1h
	ARVQwJLvNzpZVKrNBY7wFJzth6OJZE1qOVSY9qXN4NuNh1GtCzzwr8EsOR1kECPx
	6lHdlXs08CkQwlp+DEXRydoDTa0zV5R5kBCwTT0jCOyf4DixVOI3o3IKhTWi2FeP
	Y3IoQmAcoMexZLsxeUKVuZRT1hWvjn3gLP2Gfb84To6xCH4uEkrj9GNuDajYgLxA
	gzPGFZqDfx9Cc9r7ZmH95RA1pm6ZwiydnPU5szA80g1co0jgSpYs51Y7A/I+p/ml
	bFylIQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01y54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so2964875ad.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 21:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880044; x=1797484844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=Ppf94LAilOPlNM4j2zeeTKj7B4N2W1OI822RKP+QRVa2IzSBktjyNY8/fv2qXwCTE2
         h7y4IOBeCeKRMPlQmC9aQMjocRf9y3fDXOjji6GM+yt8ZgnHVTQ0hqwkKbpEJokZ0D+K
         GrgbYXufIXQOZijJuv14X+jaMsbDM8NhKKlexHkSiKgn+nfZ6ZQ0Y5b+9mv3+xyd50ub
         SoKLJT/NI/MBhPRihUSA2UvJxQ6VTGjZOJ0ymqZWmnqI9Mf9VjtSRSgXWy1qXvb3AmsB
         nP9N7V4lT6N6AA8/8m7ShaEjA+sySdTY6BOa7KjjEnvugZO1wFFd9T3XSmTujyprF0hO
         +BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880044; x=1797484844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=Wa6sbBB61CTciDm334ID9Iik6sDi5FdRXdMZMMeUF4Y6XWrL+G1VbmRnj0pckOp1HO
         MSD/UjGcQdBX3aYKYaNvqPgPlkIjIgAVlH9MHKh0lcRcMbuYPLxTufjF9rAvWb3My6NJ
         DTZkx3tkQThFxEunBC7ejROZrhYrRN0oIsvpsC/10mfV0ED33Kc5yxzq3xbZmdRyxqeV
         +01qYgePNiqr9HJpsur/i3vgyCD6K0Bm80bG7GYETD56SOZJdevZ7eg2G/Kq0Y3Yz81p
         9ymg2qBv7uOz6vBugOc2WXJXZeBx6Ub4VuONS5hXzehYh8WlFjZjZi4Bv3Wp/ufYZ1DH
         6Q1Q==
X-Forwarded-Encrypted: i=1; AL+hErE/S5Ikryg2GBjjv56SG0dP1DD3XFbElWId/Ie4kc0lLXRjcDI7dgYG0Dzav3xEhFRrr6I7qny1XVIX@vger.kernel.org
X-Gm-Message-State: AB4q+uGtVToBg48JF/1IF4o5s3Akqv4Tm4yh384ZuTkgs4XJCMc6AZKe
	odqBuaBsteiriRJdO9OXFM4rThNBcKnKzj6nSTvZ0NHyb8VyjAmzUnvZQTIzsfcOhCbIquq9kJo
	oiQXYhsMW5XjfdI/zHWYPQaeNc3GsEdVYVcCdM2mYECPu3R4sioBdjcb7WYj72RY2
X-Gm-Gg: AZFdTZe1PWAZXXXyT1QwOF4Y/2G8Jz49aNdl+rfdKbJ+QiWn3+RTU9unAOGn9T39JQs
	03XzNNCBWp4J+mfJ+dclbfY2zy8sfaocIBuwLa9531OroxyFufBPsri+Y6wUbMlk5NbeQDATpJz
	IC7enH7aBsuaLjGBDhotmsvQnQnDiX4zy4Hn0D2DrCJumOBfo4gfnFP2waXNjIsRdGlHhrpkPFP
	BsDGUY9WUfpfvp6QTD50tUI7NIG4QnowlWMJcwwNhKzqCklnLVof4dgYaCzJfZ3c2mBZ/Cy2KrP
	3XkUA9lPCKkkiwMxkk2vrztfrHHPpqvHUdhqrVLCmn0gTrOt9fZevUC0CHm5wYh8H0qpvKza3cp
	kWyoQ4+okQsk0k/mT5LKwq+TCfjQobFAr79sUstsFC8cI2DeVmOLhwmBvD1biTcQltxTZCPGGCu
	wFqRf5AVskTaD1OfRgkiw=
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52256005ad.6.1796880044449;
        Wed, 09 Dec 2026 21:20:44 -0800 (PST)
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52255685ad.6.1796880043919;
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Received: from [10.152.195.205] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm30478945ad.25.2026.12.09.21.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Message-ID: <41947093-5fd4-434d-9e4c-6b0d2f77fe23@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:50:38 +0530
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
Subject: Re: [PATCH 0/4] arm64: dts: qcom: ipq9650: add and enable various
 devices
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <axM8i9ZuPp2m0Bef@zenbook>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <axM8i9ZuPp2m0Bef@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iDUBErtRaM3c7OpabANfGqX5MaNtcFGA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX0C/nX3dRpjdA
 Oi6ZSzeojvHUlTSDMJ27Yi87XNdRmPQSc0UYrtZEw/ltx0OvKComwV0VhKKgFfW6cUEO+kJXTRP
 2cDx33gfNgWYUy9ntVG9/jfg0jNzKZPczY7Ndu7K68OmsuF1U1U5ZiyE14G3EwcBFKb3tx5sjlp
 dixXnKYuEEHx1x/t9FbaaAoRLdIMo48Lo8O0bEpszt+Ycycbp268N6ZfkAoml5A5cdkco9INK/+
 u1wdD6TUF1JzNP/xcaf8NvCRmffJTuAzkLCju4GQ56us1C9UD9MFVfEhXKRvlXHvR/OHKCtO9/P
 j9fQN18C6xHjKfJIwvQavEeWnUsKkYOfzGCdx2zad+ZPAuo6XQqouqXuO7fMnD3Vb7mX2BYLl1x
 SVknp0ZQvBouC1L+rUZLVgeeQs8/MkQl0VojlyNvleHuescOqqlqOdP4rNbvlfASZG78/pTwVwY
 vAkZUwF0DD+bM2NJUXg==
X-Proofpoint-ORIG-GUID: iDUBErtRaM3c7OpabANfGqX5MaNtcFGA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4fqSEVCyeMRY
 HzxrSQtg5pL3IPHg5wnhU/0Fx+DlOUh1DJHq5LYUCcU/oDNF7v3Ug4AFD7mDu5fwXo4PbLBt3Py
 WTtCw4jer7UrWr61O2tHbLcOjHThOU8=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a36ad cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pquNMGYyqBtphdk21qYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021



On 12/5/2026 3:50 AM, Bjorn Andersson wrote:
> On Fri, Nov 20, 2026 at 02:29:05PM +0530, Kathiravan Thirumoorthy wrote:
>> This series adds device tree support for various IPQ9650 peripherals
>> and extends the RDP488 board support.
>>
>> It adds QUPv3, download mode, QSPI NAND, BAM, CPU idle states, USB,
>> DSU PMU, LLCC, SMMU, and eMMC ICE support. It also introduces a common
>> RDP488 DT file shared by the eMMC and NAND variants and adds the RDP488
>> NAND variant.
>>
>> Additionally, fix the incorrect TCSR mutex address range.
>>
>> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> 
> This would add a bunch of dt-validation warnings, please check.

Thanks Bjorn. dt-validation warning is due to the prerequisite patch is 
not merged. But it is available in linux-next now and no more 
dt-validation warnings in this series. However, Sashiko has some review 
comments. Let me go through that and post the V2.

> 
> Thanks,
> Bjorn
> 
>> ---
>> Kathiravan Thirumoorthy (4):
>>        arm64: dts: qcom: ipq9650: fix the TCSR mutex address range
>>        arm64: dts: qcom: ipq9650: add RDP488 common DT file
>>        arm64: dts: qcom: ipq9650: add and enable various device nodes
>>        arm64: dts: qcom: ipq9650: Add RDP488 NAND variant
>>
>>   arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
>>   .../arm64/boot/dts/qcom/ipq9650-rdp488-common.dtsi | 376 +++++++++++++++++++
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488-nand.dts   |  17 +
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts        | 183 +--------
>>   arch/arm64/boot/dts/qcom/ipq9650.dtsi              | 411 ++++++++++++++++++++-
>>   5 files changed, 806 insertions(+), 183 deletions(-)
>> ---
>> base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
>> change-id: 20261012-ipq9650_various_devices-fcd1e358cd1e
>> prerequisite-change-id: 20260820-ctrl-6015e1503b24:v2
>> prerequisite-patch-id: 648145477ef49e49ea4eac0423acb592882281ce
>>
>> Best regards,
>> --
>> Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
>>

