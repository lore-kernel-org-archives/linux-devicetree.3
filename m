Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589106;
	b=mFE1dKyo5U6KJ49PsiSnNvnQ6J0FF99rsv0A1/vu9f9/o8AvLhlk3QX/ydisn/UCSXhq
	 8CGyMBnfIYLOwW+QXD9BEY/9kz+Y9AY7I9s/pzgk7qivLJY6Q1k9XpLkP/HgvgCVl1iX0
	 4vkjKyeh+62Fgc3jWiNzX7TJnnoHAMGMxRJT7+9LO1QIKcqSrMR9dsRmgGxNDo/QehyrE
	 f96kAVdsZXXlRECSA/dTX14eNNDoQYADfmNVaXRKnQyzvnD6SAzLp29gJH/wUS868wZaM
	 yV/ZtyrxYd9cxqWsqifItVu8TYsbmEZpkXRyGz4+RivQ0Wx8eZmUJchcFx9VPV2V7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
	b=T9h//wkKq6auQckc4JrHdTcYoOXSXTIQYU0ILA82NXThIHEfQsw/VuXAxILEEeIPKSqU
	 iDKyekOv9A62CaL9nDGLsDs3uS1GAR6QJODnX3SptsWJDDp7qkx9MQuy+Ue1jVmkb31vI
	 pHNToU6O9D5Bi6S5+/vJ8327Fn5aeYN41edKpIQ9TQfk9fjT6aE1H6g/C5Hjsu7sVKzS9
	 wL1cksoGxK4j6kf45Dx2kSBqDx4oSCsFMDwJyWc1z70iHdMpxpwYBk8DBQvJbgYq4A2zt
	 jGRtbHCepUVsn8XoyhbL7zTnd8CZc2geEN+P7rYwiKn6rYW7s92PT5fS/jhHN8LWrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD0B606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFHd9t9k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFhagg2x
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5DF1844725
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=; b=mFHd9t9kCltz3BIT
	S/Yz6gBYGoaWYw7MkzDfivaF2g8lmldW9VA9NXWBI3LRCmzrOvhP+xIUXF6Nq7HI
	xxqtomOJamA/i0VKiUBVSuA6uaWicMxFbmKJnKKtNm582tKoKhc/yn/EwXSDJl6w
	kh2yzD/EPyu+Y1GAgIA6VcRHATcpOfFAgm1SM/zKfepZ0AG0Qa60uiST4Dy78uOs
	Y2BeRyAJ03AEpBakWaIngv2p32VYOp6AkYViir3T8wvjges0Y8l2yb+A7C46ROvm
	D6SEXkZMeiQzUtHGjOvrnHEU2v8BpP/9ySO2ANhrRxHnl8S0SA6okat0+9UCJ/Ug
	Y4d/rw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0ysc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:18:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b3ed724ecso53290385a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589104; x=1798193904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=CFhagg2xfwI6+TillcDg/HOqKPFKYa3ocymIKku1GkVRdKWX/TWuSJj0Jyu/V4xR8e
         LyP5ITDkXnAOVKKmI930mrSuTY/sB8sKZk9V18kTmaButyfWr2hdUIO/ATFyY9WMnRxW
         ilbFe8UVspiO6ZLpNtm0T4y+i++cUr6D0pwRDtG3vhrGD5L9JasWFkXA15fhT6NWEXU+
         cY9W2GDIi5K7wBrTFxUu/UTTWra3lc/vA0oY0coVGffyonyOyQQZVu0KhstE34KMlDJa
         PLfCgumRLLKFmMv6OuQs8ebv6i6qlwEJ9+HCpXSY27Iophkb6Cd8QlCiKDmo5i8iMlK7
         eeuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589104; x=1798193904;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9GNCw7wq8fYgBAOESL1AkrGEgPt63bzfFF9Ub3nIjXY=;
        b=e+KIMHNVTLS9i65/IVREjrc75RiQ9R7YQHjI0oNNo+6B39F04Pyaoh2XRzAy0CpVPb
         TmpaEJw4Yo1fD0/DZwJ2rgDxs6BgS6JMXrtp6cB80eZhhDcDtuwc2+9llwtPWJ6J7RpC
         ARHykfXH+2U/w06LHWgPNr7PvhMxnxgD3RGbZ4aET0egxxADL2d5b2mPwN0Fv1DYFfND
         5RaJ2vo26dvwAc/oPOby0L3xN/Blkshs8mwD2z6dVIgme85062INhmfop2sP6AAlRowI
         /cpVgO8xKmg8feF4GFgkdrjo6+9BwCThBBSgPLUHbanEewKgJPjSpPCu80K7RmB1ypZe
         GJ4g==
X-Forwarded-Encrypted: i=1; AL+hErHqEiyOOXItzaxCXFKcFTokFmyY4AFd/W4Ygdi+p+Lu685IkYzoS816i5t1uFGJ9gNQw8z1oQ/8SZH2@vger.kernel.org
X-Gm-Message-State: AB4q+uHpDBU6ZF+iBdDUuJz3rNBDQ9PacpRR9GBn7ACZxwIsg1/XPfvT
	A4G4NkpihR+RGR3swjDlSnw9fiInfgQ0AP/XjRqtrzsoDljYucCx6JnkoTHyGo86gA6XaabsGGs
	gewnXd3iJBJEoLEtwMslnehAyNwfAfVA6/cW4rtBGPP6Td49IlylwayUnxtUgaZRi
X-Gm-Gg: AZFdTZe3x+Q/lN93PuGCHRADL41jaKzC6rJ65E8JNzEDTNyt13DhfZlbz61IHMzvcmc
	J8C04/NvO74IIMnlrAaPU1eSDBK+Yo3/TngIsTQ9ZPEpaauSjm1WPvI7YtBPaYf5Hi14BjdYC7F
	5QBMgcmnskL9Zn3A3EMUGTqIDZCKbOU6m7ELHuuJK4igQLtWhQMEI3qmJsKBH+BkmXOBUcxXWYv
	pWsm/g8MPTl5Mw1XNuya68TUyWiFxp/srElaXuZ4Eo/JwmklDGPAIpGdVBlVsR1FgsiF2FylShW
	rJLc0F2W88ew08FVgz3/4A9tl6sBfuBPqSyC7u6jz8xPwGAQW2VViQ5hBtUYBCP+1RhbkTdwmAQ
	EzWEVre9Xk4tsopZF6LV7kHSy5LDQtjHBTeBHSxIxDllS5uidXrOFsIftobyuKTLv6We7pFdBGT
	+o7HxA4A==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864948585a.3.1797589104420;
        Fri, 18 Dec 2026 02:18:24 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr864944785a.3.1797589103881;
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm249831866b.74.2026.12.18.02.18.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:18:23 -0800 (PST)
Message-ID: <8be2030c-a89c-47ab-bd58-c4ae8132785a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:18:20 +0100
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
Subject: Re: [PATCH 2/3] regulator: qcom-lcdb: Add PM660L support
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
 <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-lcdb-pm660l-v1-2-8c4a50f55cc3@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NJa-kBNSF_pbx4jcFg98OUGwkj7bMFuv
X-Proofpoint-ORIG-GUID: NJa-kBNSF_pbx4jcFg98OUGwkj7bMFuv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9HG2IdZMSrxG
 Zcrdtw/2GLZ+7B+CmOwmPPxo94xyNF1FOXPVU166IkexstHSruFmrf88L6qsgN/jqc47wVfno7a
 8M7O6NBhnyNvlsh6tmAb6EY6MzWkBwZGk6uYkjry6kpR4kzkbDoW91AypPcGXMiaykQTUtWFYSk
 HZ/IFEIiY70291cCVDoCNBJRQ0zNZ46+x1tki2AfOYAOLXVU0PtBZsMjw86PhwyEVTbe6mgkxRs
 bhxhO0vFtB87ocJtwmlnM+p4VbsVpn7wXlZkyJFrbn2M2/rgahwz1lIdfhsWQHc/edDYoq8A3aj
 +rfXQQpebMxF5pVwpxO1X+N8G0gHA4UcgDMrctVLHfjI+SJHsYfLuZKx5cKsdnWaTpS502F/W+E
 d6cKXSPyMc+q89Dg5Ke5T8mgOaWjE07/LwhlJblYSjYsZF/9i+VOdXCiR+HphQS8wyhj+IknQZu
 r3O50FJqdvvGlaBlemQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0+v01Doz1gAe
 obflwege2ZzagVER0fkM4A7AC3RfEhhTwNWlYfaMo8N6uO1vtHEH/kkt6OcclAanyX6JMOxfOFV
 PZ02b+N6ittVW/IIvNes0Ia+bDyYm9o=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250871 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=3cSbz28Z4dSJTCNOC2YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/18/26 9:25 AM, Alexey Minnekhanov wrote:
> The LCDB block on PM660L is the first generation of the hardware and
> differs from the block on PMI632, PM6150L and PM8150L in several ways.
> Its boost converter is programmed with 50 mV steps using a 5-bit
> selector, the maximum output is 6250 mV and the default headroom is
> 200 mV; the newer blocks use 25 mV steps, a 6-bit selector, 6275 mV and
> 150 mV. PM660L also lacks the LDO force pull-down used when disabling
> the newer blocks, and requires a workaround around the module enable.
> 
> Make driver configurable: add a per-generation configuration for the
> parameters that vary between generations and add a separate compatible
> for LCDB on PM660L.
> 
> For PM660L v1.x (REV4 < 2), also temporarily disable and re-enable

I'm not sure these would ever be in production. Can you check pmic_array
in socinfo?

Konrad
