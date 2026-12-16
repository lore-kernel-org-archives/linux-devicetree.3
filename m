Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428884;
	b=Hu/VbLunymumn2YDcMmPWMf2fQPgMH5Htb+kL2YVP2rsvVKSj1YI4Tz+78hCp3REA+mI
	 Ny+vhsxQGudXK5ox+HRvhkmLw5amOL9LzK3byjb/MRz9r9dcY4HQfXRsUn62j74+hsCqu
	 lsM73RmCwVFcq+qIJ+GVzeNJCSFCpPHmJZiOT/YaKigIaqF8yM1SMQVEcjiBnWRMdsCBy
	 SSRiOvcgk0O2fvxT2VSDxvza53lWOHSNn/S6+bCndMTFhdnX1FG+rpc0NYLhswvkZyy7F
	 0NFWTPAuG87oKQXE2KzmeIvru4+sZIUoOQfqcui0SBBNuleHuBw0COjcGuX5i99oNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
	b=wicS7K+MGv00Zg0jrQIN0CE1WVSxAmV1o96RNQBrK8IQMZ4X+j3qbD8Z+U5oeKQwnYfE
	 algKxFL6aUj8GHXGjR2C41u/oOewfLmSX6lS404UqD0GNE04eE1MnvxQ5j27NLQll/8AO
	 HCXicCksAbsyBvSJx1Bzv5XhA7Wk6nj4x6BT/bhXNcHo36bnEzOqLmQmh7sabhC26IMZS
	 u5du8bC81mezY/OSCS9fj658TtQTh3F2DrjdEeAw5n8lLgMCmTZIo50BVp6HXC5GPzcrH
	 L57tu6d2NofnDfw6LQJY7txsHFDds5oNdQpy0AdiIkj4clpPrTn8iGIcqXw2kGlBQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CAE606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CAE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb4kd1449712
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=; b=GbMaNr4KedyqForK
	TeXvXtksnZYyezNKvmhXYrlT4e/4MNPjMZc06vX1j8qfKiLFSmhlYE7TZiWpICOj
	ickjPryIueWM+13UZZ2iEePF1XzegJC82CBS/i03v3tIcN6DmmNHljz9bbj+JhIl
	e//4+ES85ZAPnKK5CU+ycXA7KTipU1ZVKk+BppKQEyeGES33myl35r2FyUZaNvHu
	yc+z/W9nfBtwj0A02qJ44WRWgWivMDMGzTio4pNWcoHtbrTgoomMiPNPFpAKqk4R
	zfUUJmI8YJq1oxW/zPFoGlxQOSK3yEsjq1MXRI8iLv8SpirnputmXVJsR156Wrdx
	f2214A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70n75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:48:01 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc0ae52207so38865137.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428881; x=1798033681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=ifCPevkkOGquWRKw45RuXHRuJ+p9o69PtfAHZgAHAP0IQ6zwfOwtfyHHUBLJAoUejJ
         qdri5ZVTxpAcicbuFuaohMGbqW7QYcsuO3bjIpBUDNILzKnASEkTFg/scD9fUTNSjzD7
         tuEte5Oajr3jKH+litlKPNwFQpc/ZjMp7BWL1YqGSg1k6Dccflw7xcLI9cBKE8C293bx
         EIp8+dbnCNrG4NJLW2J2k9eSCbZiNPljdYG05pJuUE/M2ZKX0iroqlLvBPQ6ePi18F+3
         T9ALb0uyAiTvPAGQgRv1RfqxXs+LPmQTShYx4g+tYIykPglsfHtOxqxTfjYWOyul6JAY
         i1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428881; x=1798033681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=RUgQ5iKiuJautkh2p14iKoyqoJlPL3IUYWPKZi4bWxoiZiBeCC8keLDNUSmtDvALTL
         ++RiPR6yOdS4rcBBFTkQt4kvYjWlDw9dQQgzuO/JTck/d52ru/1lC2mj6AgTQDtJ7rDz
         dHNTUJbxLs7tErxwC2NAnGjSO32+nu0tDThStvi32o6fAcSFnJUmfFtNDpqBfRskjxAb
         FGd72yTGOb7pxb17J+Bs+6mVY5haRu193+tWQFNzvqz7qGIkTs8cd4QJ+7J9rZJAT+b0
         XF/4zemX9mFZz5iNjpzKWlYefhZ7R+HdEoZROb/CMhHbbD+vfLmLXkt/ROTQncadO1q5
         OqHQ==
X-Forwarded-Encrypted: i=1; AL+hErGHRIw1ISilq6J1exY08oWlYx+r6RvlJ8D+kcAA9d0XNWj7nDRquMs2NkpNLZFmlg4yj8r9M9LMnTgc@vger.kernel.org
X-Gm-Message-State: AB4q+uErhkJtr9rPSDyFyvPkbrFZinJ80ZcmB2B95w5esFPNZA6yIUD5
	ZPJAgwFawg1xXMWuc40d0tU/tzMRoGRyORm4e30mEQPybu53C2y19H/hfIZtFK66lDYF00+ErQ0
	FcD2YA1fgdqz7VVYFr3F1hzY0HFqQ4PAiymYlX6x7cW9JELjt4PA2xCuFldbA2wixMKeWm4TI
X-Gm-Gg: AZFdTZepXBAeGfxgmtRj/3nHAyr0m979Xfh/twoaojuveB10xD26pNdLwFF+rVVrk4c
	OdfuZ+cfo85ZE6A9xyRgig/U+5b3e7ylYnWDT0E/AeAAi3euW3VlfC+JPdwwjV9klUoBxFuT+wI
	zqG+R50T2xMNubBnpjBA3zpYx8U+esAJuXWr39Wp+spesoxTgfXBPl1Q48uWMSHhCp5yVrFZeot
	loMxDRCCIE7D0gme3owjnYCMEP8/2aAejV9YjR8OlYoymA8O/d0oF+VTSjGmGQYJeiGeOoCEzId
	4+q1ljANmVf1oO+plM0mCcwXcp9bLZE3TyZPvIwtI5QC+Wb9Zy8z/Cz0XBX7ie+pvMJ5IhRBhDg
	cmzgHwUURK3fuXjuTgbN8T1G3k/6S1rYW1xMyKaADzTGqQlSFqSP7SrkyCsBpGr3eQtRkwS/WXL
	lQNJq3LQ==
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282120137.0.1797428881097;
        Wed, 16 Dec 2026 05:48:01 -0800 (PST)
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282095137.0.1797428880566;
        Wed, 16 Dec 2026 05:48:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm1770776a12.24.2026.12.16.05.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:47:58 -0800 (PST)
Message-ID: <ebdd8c4f-19ea-4015-b425-edf0819502ab@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:47:55 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
 <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
 <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX7e1MQOdAnOWZ
 uNMFtVc5WP6HV+KTSXKfRQrJzsiPCpyPxs9XQHnvU0L6QQG/wXchrzNsEFecrr6vHx9Vwwm/Kc6
 I15mTrEh14xsEnPkZBMicbiQUT0acNY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXw4QHOoxO7A/7
 /zHG+Q1mta34OKoVuAKTEKetOBC+I7jbldTZmrXUvUGJIJ07Ent6KspHPxswsdIrMcrLLcam5Od
 VhowwjO7js+++o/+DQITBGcTBmXjoTZmrBZalbu39Mb05sz3IFx3FdTacd/0n9cYUPjrvW7gX7F
 /Y+YB5Zgid3I4Mg0k4VzKMM6uOMqyZK2DUxN3ABrCZ7c4gv2uOn9brxBppYexXoGBUDeb0pPQ9j
 C+61DdkRlrUOluc0QACkqHM760Nc0wX4ybVudZNl6AUcCRYDQ87ChJ2kbFl/p4UwAwH4pkCrR2v
 u1oNfspHLkJqOD4puwVw3zJncq5y3udDgpgTyqWtTirxFAT6IGO6lwR+lWknNwH2jA+SSq/MAA+
 tF00qjtYV+fFGGG1l5ynOryPa8jUsddnbYq5e193i//gDY5gd6TkXItsfXq+NVWK9gT8LW6++xW
 oDKYf6tHk3xwPg62e3g==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b229691 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=nt1csgh6x0J-i3dElIoA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: m86PO7T-d8agyegnw-DWg_ntLp3ouPh1
X-Proofpoint-GUID: m86PO7T-d8agyegnw-DWg_ntLp3ouPh1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

On 12/16/26 2:08 PM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/16/26 13:31, Konrad Dybcio wrote:
>> On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
>>> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>>>
>>> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
>>> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
>>> drives, in pcie6a and pcie3, stop responding within a second, with
>>> completion timeouts on both root ports [1].
>>>
>>> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
>>> as vddpe-3v3-supply for both pcie6a and pcie3.
>>>
>>> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
>>> populated; both links come up Gen4 x4.
>> More importantly, did you do a negative test? Do both fail if
>> you toggle the leftover pin?
> 
> Yes I did, TLMM18 ->0. Read I/O was running on both drives.
> 
> [ 1330.516273] pcieport 0006:00:00.0: pciehp: Slot(0-2): Link Down
> [ 1330.516292] pcieport 0003:00:00.0: pciehp: Slot(0-1): Link Down
> [ 1332.772808] qcom-pcie 1bd0000.pcie: Device not found
> [ 1333.844677] qcom-pcie 1bf8000.pcie: Device not found

Great, thank you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
