Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032176;
	b=r9BLIb8kjtFlsIZ/iFrgbaVThjJpbD8SZl4RgL8Ebv71y6hMyMkyPE0XQH0AKBP1sw+c
	 czzX8TOAtImY/seYgRyjnTE/GakocuN5ZIE4Hufij32REqwPj0STraDkheX9+RVyikT/r
	 MSaqglSMi3riOFnlPAIsu9XuwxTH7j51OoRsqp/sf6Qcf3b2c6jmxiZ7AgfSlkn44LOJf
	 kGVwa6QNg13KNF1w2XA36PpvYoBkoOVLtKgiFQx/+GqR2tOkQuyHXysB8WDFuZ7P25cok
	 g1meMAUny3cmux4wxry5vZO2gFyKkEuHAMu2XEu2frqL6biJZPzxy9oFeYk28u+AFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
	b=HZP0lIY6mndWIomG0tlQyWMCp4txbL8O0X6teFdDzu7CHjZXm5qxTD9RG/i1wajewtTR
	 0sBsy1bu1tyCbZ3MW1C/npqSHMbSckvmT+ElmWioQzY+g/j596q3vxmCavlGg41UV85Lj
	 sjeaGuC/plalZk9kbDGlA8894HiI2LQEcD6pW/1z/++8K0x/ZeslAsz+y2pFWSD8FPOra
	 JrGhqa8fATp13+ijCVwy9YgmYZFFbgfFJAi6zzKYxbTotjZfy+lfH1HEgK9t7Q8b/I8Hg
	 Up22lbZ4U1Crd14m6/txbJe13L2LAyOnXXh4jT/2zfIAAjD897n3TobbIJ5xZ/RLSaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hVhtc42z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF01606A33E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF01606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hVhtc42z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBRS367338
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=dgjFil+05vMTqy3j
	8PLcGOHhmmYdlNwC6VusTIDdmdAG8qDxuA3Kh9fIs+E1RCA+/1qrrBQIie2MRZ2s
	E+xRC42wiE95NW+9p8UYnXTv4lB/gjOEcS62hFcJ8g7gDWl8AuGq3FQjBIn7pdfk
	hZ/9jvUDImM6Y++KnlpVVtskziEifIh7dpaZNePQG93Ok7p/o6zdmNGU5tEt2pCe
	I95PTuBs2+GJTaT5UyqWuvL3FVbxnbcsrejeXFs2py1JruGNdeWLryrJdyKQceKE
	4BW8U2DFCQ1WnfSUiSZn1MUB2EktzpCcEvgcd3KW3RhQynZ/zHIt4G8ooaK6F18G
	VlH95A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfpd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so24932521cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032174; x=1796636974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=hVhtc42zvF0yDIsfuGaz3wX2o1qASubUTPZoKNEB1neqF4lu6jqdohs/utpdx6eKjN
         HXrysn8nJfqL0gc0tZIC9p1mmUMdM+0EkRH2jnRQVh7qDw+SLw06O/X5p93HQifDDdC1
         t2Qj3EIqlZ3SPBPVdHEfilsK0PeQ7dzS1lgqfsydvzVdGwkSDPTrvAagvyEuz8L9ouQT
         VVgt4paZsnXxs91UkJcRX5GdnfVsKTPZ+5NXjFb0jyLqcgJvxZoWUbrqmr79MpjLTR7e
         24v6qwQkGfNYESY7C/5xBJwynTgmPqf31u0+SQzrY/lnizfneldmWoxhbY6ioUQrg+Lb
         a2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032174; x=1796636974;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=10ZmpV5l3cbMNA49MdsWITavftrFQLVU0K6L+no8icy3MxLmKeGBzy2GTA5ujiMHI3
         hgGwcneekYMxFdq4VG0738U7AE7OrJDv7Owrw+9xoZ/bxdoPqdJ4+IC6q4LMuK/ArfEW
         RRI3bww53xy1RH2OiGMU1jj6dA42QyOCTz4P54pgOgI8rtwEjr3wsZ09cL2VRKALq8KJ
         /2umTYSQDCMWKQv/c43+BCC+ZQBsvCjvkVZK4MK6BhrUa1oGclIsKTvovvxCj0EwMsQD
         eojbY2OmwWR5S+wM4GQJnu+x3gCub9dzsyTktSrbuxjEdI1TDl+HgHcuuF5xdsRQPxhD
         XWDw==
X-Forwarded-Encrypted: i=1; AL+hErEkeq6vNAA5OBidwwwzHaQtB9C+x3x08kulAetGg+WdJbtJ6bYEN7rypFVPgiiQMnPA5H/iBKjv4CVR@vger.kernel.org
X-Gm-Message-State: APuU4Z808CinmiSMIO4IqdDLRSJ2aULEY+oVUCar8bD9m+kzOOdYbgUx
	jsCDj0pOeXPQaKhD1cTi/YTmd+VIcItYW3GUiYaQfDbZhSKUXXlNroNaVo14zn3zpl1j1+BzIie
	ITuUEZi7aLhtTQXqImVRS922iYucAKq3cP+j8AJ9OSNqr8OmeAKRRvMXgLpZirC4+
X-Gm-Gg: AZFdTZeaUEAOrtjS9mM4QSr5ylEEjX0f9hgsPeHbFU4EleUSi9BzjAQiwhB09LNUskf
	9Hb0/izTAh6yAsmu7ixylCGwr/EG8OBHOOuyHa5B4tjA9feWkSPzwkv8yWVhdnFjrEd3UNO7Ve0
	ETt/gbBD9jFKHiGPmxnWN01JtqmGyaZju81e7y/h41Ait2fry4WEWx6UxseKNgDOsa4PGMZhoFf
	BKSOeQtWPr5JgkjKob3ZY9L46jAGQ47eBO0XEvwCQfwIqvUIMUGSOocI3+l4N5anlcfPfBIXyVp
	csSHnkxYX8ewdCtpij8422ZI2rQDwfhx8FjSS+8IsVg1sFBfWONlBgsZHagx/AMA3y8xWqufKlR
	yNytcmwNg4oKjWFWebRU/9PS+KyZtzffpcKbSZORVQf/OQ6XwFPZDvro0m981nOHpzi370nQ=
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618782321cf.2.1796032173488;
        Mon, 30 Nov 2026 01:49:33 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618781971cf.2.1796032172982;
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Message-ID: <45f18994-fa80-4ff0-a54a-0bf8e32e676e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:30 +0100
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
Subject: Re: [PATCH RESEND v4 07/20] arm64: dts: qcom: sm8150: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d46ae cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=eTvmNgPZDR2eqZchzDIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: UGLCBS5NUV0AnjJznW8Aje0Q2eJxCTfQ
X-Proofpoint-GUID: UGLCBS5NUV0AnjJznW8Aje0Q2eJxCTfQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXx0xbLvWksg8U
 gZq468RxOTYlZeRJyc9axppJw4xAky6Ea01+iJpnCCwae+J27Re5m5iLiugSRetXsUDc1afoR4M
 tdCUU4aGt7SclUaQOWA/H0AGPQbuIWOu8V4DPTt4ep/y4/by46lQCfJKa1xCEi4D5b+wYD3ixgw
 IcAAAWYOUYEOFDBc60lpqpSSiSeFxrdBhqKIS5F6yyjLMroQ0SuCymegewmE7TV86bI0qEbDQpm
 tA0p/Rwng5pm2A0KlWjGs2/mSHEHZxWEkjyQvaq/XU2+p1MnQmcHi7aLRQTn64WGhnO1PIS5LZO
 zWLiuFYDO4HQhEKtGp4s6zba/VooJkrVZWOgfAl/gKBKtyuy0elORBo5ElhYqRuUAoe0W1AZ8UB
 Pv7uWetZPgFNDklePUYO9fkYqlX+Jn3ca3goV0YyzruLvvejEjB0cwIg9PbuJkhHwVSlQDUx7rf
 AvxVQGYgsp6d47KN9mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+Yj7ezcPzljX
 OjZkQX7EZ007vn9CrOHwCyqiq0Say3VZPShlRmmq9ZKwjOayv7iaICjT9XiNpfl2W2cJ4riOkBY
 dY98X/LUKCQWoYJplpR/turC23XUa0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
