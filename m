Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640177;
	b=ZTBVzVCwl0dECU7yRbJURayF7OQ9wZltsefkKNGM4nBrUsI5ddREev3U0tDSp0wAhZ3J
	 FdmE2U/Pyid1dKPMxEqRN1CP4ZgZXuAUGfKmNjjS3goykJKTFBFYG0zZxe11PIc9S8tA7
	 BO/aDwlMCdXfW27G6YfrH9M1uQcqzuE58WsGa8bnDmQCqegykCzV0DOpOqjovQ9pYPErs
	 yCSByPuMjDu+Zk07Cw1DAeREQfb+xWB8hY49jL/p14TRB/nyEFtyRdRh1K2kCZ2lssE3n
	 /rg6jamHVlUsNZKzJ2dsZhbO+2J3ld/y7jyuIqGtAz4R+AvO19Gt+RO7MZWxZCtuS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
	b=U2CRbuv6sTNyT2KlgNu8nchPUKagMWEuTVT3rtQjjS56dNqaVCWZjcztxxOYrcE/foKU
	 BpvDgdEYUZXgc6r00/LGsOezKCCd1NO4knO86KTW+91/Ik4bG6inECBaiLRGDBSs8Mk1N
	 Tl7K8Ynj/zX4+JLq3XTMCUhp8X5sxJx5XYzntQG/seL763AxNIeAdOAaUJQIA+BHdQTV2
	 y3mT/Xii51LbxekdDdz2CbQC4bMrF4fzwGr0Y2pEoCHAqr966xFgbPl1Es6lBu72xkc4e
	 WL/YF4tG8M6GDaBSuJlYjWsNPPXZq1qgTM0VG7oZHQfKUnwbd32jxjXoopj6vZAkj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C022606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C022606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APuo33779293
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=; b=aCEDU+zQ63PX5Dc6
	wdDoxG2Ke4QVC5EN3UY61dQjMgaLT2rtGjQ/nnP//jw96C7P9/EPouw1oC2Ijh3g
	ScH9ukI5LdsVTGAWPXiW7jV0sjcEvFQ74dPzmkgONJ0OazGayEsQ5mXrCG78nf5f
	poghe2ENS2sKCUKHtUlUg/07CrbGgRTdep2wlY40w+GGiCiyzVthremhu4xQw9Lk
	kYL04kVJa9yl7pEpFZRgtW2Z/ffu9VWHtaXKDFTvaF9oDBRMkTA45eIylMMPTGpe
	JxKsPfKJw2QdW9rN7RFF1XSfo3FC0diCr9+w+bbIVJjeMaD/9cX8XYriD4LEbOzU
	z+NcLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y5f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:42:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso6201651cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640175; x=1797244975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=aqXXvRfax79lLkSAsE2MNslkQFbXOe/564jWo9H0C4JuetdzlJZ/YJTqLZ2QXvuz/v
         3by5g0u7A0R3yGnpsbri/OIdajrIHiQlgNymScZcSz26cxOHfSc1k1Ad5ZAv00zw/oQU
         TA9EZY1ishjxBHjQrufGlNn9DAz8p62nqKns4O4GHCvSpTpD3cmafMqYdTNW0KMLVagG
         9G/MgV3v6E9q6HCnZ1VUG1sFRQulv375XGpVfgUXuMDq3PmDKnxSK5Z8jYe5eAfo+nRB
         Jj42useUDTNJ0v+XKJvV7i7dKITSXmSOnW0RhriUILiRpTGZDgA87iYJccEHrkfQMXMU
         4kQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640175; x=1797244975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=OhsARXWzHNEIMs76n0yGEr8Y1X5hnRzuTIrS6GrJrFA0v7l8FtsJpJkpaWGmIwzkFI
         vWBnCH61o0jb3IApl9posxFna77OREzZs4jdPyn7comWJ9QF+6iE8FhfbpI5LPKf6dca
         yrferOMxgUspjLUErBy6D6P2gdKXWR6wEnhpHgNNX/8Wrcb2oN1+Ia0SdM2x+Cprpsic
         sKYrXapXsUycC8fGcRprLEEZLorONLYXwDk3gkBxIS4prED5BRamllh2x0N8DRME4qe+
         IeMpfVWF+z+PfLhCeItm80pFdB3oIcjuI+uhI8tTa50/IxB7ZU2nZiM31OfvE6zBxFY/
         oLiA==
X-Forwarded-Encrypted: i=1; AL+hErFNe6thl3Ul/kYk+d/66hCA8UwYUC075RErrY1K3wWbb9h+7lsmZLss1d2i2hgsNGjGmJqbI4DYAzX+@vger.kernel.org
X-Gm-Message-State: APuU4Z+/0cbwm44sJ8QAtAghAQF+37KzGd5tA14zzasEaIEAM+QUIYgY
	ziz/6T5uOm0E+wQUVRzosNeGXpvbC0v2dy+w+CXNnEmsVx2bfx4r6SwXpeJss70yc5DnAAHAg3q
	YRaODqhT1jmXoedVuX9cXNCHU9JDW1+D1vOpsgzfdSdioYPV27ic/jpbQSaCL3OI7
X-Gm-Gg: AZFdTZcyPa/9HthcRJgDy2IaiUuUen+VjY8GZ4ROkWAAr1GM9rCUjtIVQLrS8xTk1H5
	W6woZHQNGMiwfIIzB8GobjoBPNNPxaiqzfJllqCtDtlbt+FepqBtw3ogQCLC0Jb0lmB4rEBUySc
	+2JQrbvm9zI7E/Kb5YUC61tpIt8SIrJGJZNBzvqY0TaSY/fKz4TZil5pqwjE9TniGSfp73/h5/p
	QK4XlcLPybAq5OS7Q8jMUduZV5rDotp3Qi+ZpGvyywufmp0n7x1Ewekd/BUXMp5RuFPYzZdww2n
	S5CBXC6Br1CsPV4VEHuyV54ub84BHTFIkrzq6h1ztTuAE6rmIAuqFID7pHJJaSbQOk1qHN3Pimj
	t8r9pA8Z21UzbTuflzQyK+1VJdFAxZNVgkaPBDsshKeNHpaqZuZjFxLfxGgwqRqJD9he1Lg==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290881cf.5.1796640174888;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290481cf.5.1796640174234;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:53 -0800 (PST)
Message-ID: <98fcf495-b9c9-48f0-82ba-6312fe2ee23d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:50 +0100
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
Subject: Re: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: YVKQdhcPdApDePhjrBOfLGrqCqqyfSW9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX4rfqaztoNPYZ
 pC0r2160Efd7yM4t5M8kZT/RxshGc0M6tPXfZOnBUmaSAOPeS1AKzOK/lqpXHxiPdg7TGCs2AVS
 LqsYmvIcasGQEDeu/Wu+FZD+vd4aq9U=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168daf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: YVKQdhcPdApDePhjrBOfLGrqCqqyfSW9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX7lhvnMzR6Eyk
 QVP1WIlk5mNFplBNqWKP6QbnNpD6F06bJh3ohzxg40qNP8lyqW+lDZXTJwWX0xxnNrPIuDqEwD5
 9t6nj3oJmfcOXIqJtoifyd5JEm0NDV2lvZ3oqVuiF0qtps5wyLde0y5Mtvows/bnt2zIFFIojuQ
 xrmHdflI7tckr1NXKKQ0K1kLpu287kXD/2R+UfByTM0yTqQ/XvXk/bmrR27ANWFL/QUIRO7dtTU
 MyduuClXhDaHkjg6Z+iu6BhRLBXmFUdA+/NXz9YUAMFeeXc/MmWQ5C/a7JWzVnOF/Ltn7rn/IDQ
 B3JVHflsymlVXxiKYrN33VR7PqkEzmkiN6tOGmO4AKcr59ieGKSCEidq3NRgD1K4527/h9TsTnU
 6/8lE8r52wU1W2iMGWdd8N+ukk2BAUnOZnkvVeh615zyZU6IOkG37O796jO2nrE9D2QDG/D5CSL
 1fS1UyGdpXudM3MHSEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
