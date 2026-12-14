Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253513;
	b=UDoMCb8UkwGOqNyPOvoLr+c6KQnNgfk+Ufx9LZItxRUsrysT7rKdSJ+hLzSXfCTkdhS5
	 ZW4QjR+7PxFZhYy1NKXTUtwao5NTZZi3MCK6u9UTGfIkhv0ulPTDOtfFrWUqmx8Uiu1nn
	 BF4+grOGMOeslHwXy2aKOO7vgBKjJBd2CdPiJoJUVfw7y6jQV/GxLrIPeKjiGwURPubZZ
	 /ShD3UcvZJCGhr2H56ZYa5tOR6QoAiQs8hEIxZndLVb71I/yFZrctI+kafbFfPByqOGA6
	 6PUWyY4NW8MBf+GrU9DeqlekBgW/nDpCM1oczlnC4VGZ5PjBbW8HMrPw7aoZz+SYvbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
	b=GolAYjI0z8lCfy7cDRL6F+eo+ZLEeJV3lYZfkT2okNX4a+fr9x/1kEJCYG2PUKfCdxNb
	 05Ih2ddIMZ43ntMLbidCBPYOL7J9rmx+mrLpryU7BocokJaa0qWNMro0BcHPikpAHZKa/
	 MNhMZNycZpF6qZb/143D4jLXqQ7rb5gZcKCClkqBsHsEkkI9LkAE6Ywy90qyh/EePhwBh
	 bi6qwrr/KmPpFdrMB3H5RYCtU6yj+nM8KzVk6R0vfA+qPR4x5jnIvrRuc4Cb8RnO9vzAH
	 dE0BMxuyvte1qncCn4/dJAc6XxwXYnZ4qrT6srwOeM3co250CERRi9LY6zV6tRVgDHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pn/PSErv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FmMp3lm/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2C6606A33B
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2C6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pn/PSErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FmMp3lm/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLuo802708
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=; b=pn/PSErvMIQbcRxh
	QyF/7HyiVQqHTjhBpK1YWj+BIt5OMhMfONqnddPOKRHrSJEmJGHB3AIK5LqH5h17
	hIjiKa6JXZ3hxlZrDPARDJ/zhX39IhEKaT6eSX+bSSuVsiGsYX8R+PM9E4X3mIFq
	bWDLkwb2qIrx0bPzHnzHDAKDnqtCRUztXNhHKNpKFI8531Q/XH5De2SsJPRiY3lG
	gwIFmOjuyB+hgYzWSDZm231kF0Z85N2L8SFBZOdtn93/Dtg9TkpCbOORI+vvmLw6
	gaRu2P4mXNaiaI3dBW3qYS2Bogv+y660RLesGJ5vg2+NqHNV6TGitCLg0emqlD8n
	n12E1A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgydr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c5352d1eso62135137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253511; x=1797858311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=FmMp3lm/GetGHQm2UmxLBMPaIFnB5qsxEshxnvSXi8dPGfUh3fo2dtOYwzDShHyY3C
         Cn8I5RP9KJl0BPwba45NiRvXlPwp8PMXiscJsSIRb0cFCgzcvAyYWEga3FqORMMMpavN
         2QfNktexqhuSPi0X5aBR15ttk4Qh/rTgayTwzq+EnXkuqiNhec3t5VpcZ3pvR+5CaJaC
         KzDkIwAwg+6rsdylHv57AnxKBvRPqd/9/lgv57xUzjA2M7EUt/mwdCtQ7e3E0mXBKN+C
         FBOkh1R8MHFf6VHpZN+E76JgtQiQElHyB7pSA12aKzmTw5VNQSXgjz7jM2oLmkX5fExN
         D2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253511; x=1797858311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=Ltrv55WJ0Sk5rLmEeGwV7SIdpDUNwx2n6hW4wikFMLZCP0T56C6wpW+eQRq3I7CLPY
         AouvegLaHMwzVIhOSduGpuofFM+Ipakqps2DtELuYNGdGPhdb256dhWv1fv1LSVPu3dY
         LmSg4pEUtV1L3xg94+0aWDr1rWukDsA2Sdc8clAd+0z/qtF4ShxHjj8Oxk0rBqEM1rDP
         nFu3HzW3kU/ZViy7qHJ1GBTORYHfDMSbjqbOOD+TrmNdcQw1PCFwrf31kq1ukCwJEAzQ
         iHCLmU05+Up3yGTzO+np8pSNUX7NBmbiIy8EDyBVSaqGMm3hNcHQI0vy6ILzjT1+5Yoq
         sYVg==
X-Forwarded-Encrypted: i=1; AL+hErFVCGZnPtVjLNF2UyYSzICVx6Ywx7l0GVpFNF8cSmsc3TMIsJ2n9+eH8oc6wClk0QxidRMNfgcpH9yX@vger.kernel.org
X-Gm-Message-State: AB4q+uGl/sjLFhLUKpL/e82FNxhLocN1mVapUpwo+R2ouWcgSiJ/YZmL
	zk1U35tMl/yH87S3Ptd71eS8qlYNUtnKAr4xJ1crpjQeSVmH+KgT7QUZ0BB3dOFSfKSgVr/eX+0
	8R1cpozZ/2O+Hzuvyl871Htfev85Re9knwezjgqPZaV+1NaG0c2JnlR9+qD9WV/I4
X-Gm-Gg: AZFdTZd5NizM+VFjpzMfIChVYdty2yX82wYtCZJ5ICqbDDdGtVruQ8l7zuWW3zE1fCA
	qViMkmwZCoLcLFyJx8A6073W81NU3mbDmogEWZI93S6InnQbLqmqxUkiQNh6v1DYeKAerZlwhBm
	ZOJijRQNKokVo+cK7+wQbPQCHfGY1IkcRBhgaV4xo+kzX7qtKFTB4eXpA94ngb/s0lE7V0iHXXk
	wlxaRWuzC+Xqe/jzfmZEDPMb1fa2bTD5rQPMKU01TDf1JXmgm9F92BYqqLDPap2Jnv20NYQvwGU
	y/IWyNltisPZEIJLijaO+5ibwyXaoLh7zyNUy0JI7QNGl2eKM0SqLOo+V/eISuVyJ9JfJ8LAUwc
	KAtLIZKs6euoTLPb45q97WHZESqf1Yb8lIRpx78bTMy6sz4z4ZAWASmKyKlmgCcv0zgL7SmA=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770499137.2.1797253510121;
        Mon, 14 Dec 2026 05:05:10 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770412137.2.1797253509535;
        Mon, 14 Dec 2026 05:05:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd13e1sm1316190e87.58.2026.12.14.05.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <247dce5d-45f0-4854-98c1-d3feebedc735@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:05:04 +0100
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
Subject: Re: [PATCH v3 09/11] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
To: Victor Mora <vjmoralesmora@protonmail.com>, nabige.aala@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev, airlied@gmail.com, andersson@kernel.org,
        conor+dt@kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        jesszhan0024@gmail.com, krzk+dt@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mahadevan.p@oss.qualcomm.com,
        mani@kernel.org, marijn.suijten@somainline.org, mripard@kernel.org,
        neil.armstrong@linaro.org, quic_khsieh@quicinc.com,
        ritesh.kumar@oss.qualcomm.com, robh@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        shengchao.guo@oss.qualcomm.com, simona@ffwll.ch, tzimmermann@suse.de,
        vkoul@kernel.org
References: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX22PEj7HBQw3T
 +cRtwy8WMr7cL+Qzbgx8qHl48Z8fEgeXPbkzfwvjNJXANZSdF2y8Y3zNt4fq7kG+cZpjO/MPEZ2
 9Jmx1s81Vnyy04t9TNLmvy0+X+YhBOc9/4+Ebg9MwALPanIWTQD0YvGAEBJoONkLWk5biQ+8gXu
 853dj/09mWLqLTTQH8I+YvIv2xj1IrClY9k6fKoVIl/kUKi3COtgiqOHL2/d1jgN1qgLbv0F0ge
 7lyvXBYWzxAfX62lRBSAWnwB6JgXwRapkuyDVU2vdz/zOnACIOi3Pz2Vu9viKi1lBmCSHYtcRct
 OvqSuAdalCbLdjGhbnKncgywZZ4iZe4qGV9CyMkGVcxu5k1q1mlzxS5ZVHqgldfHZg8kMOZ/Kdc
 8RCMCkgn8wDNCjhM50p6X/LrtsJO1DhbmQON5z3zAeCAtNaYCtVM+98yiFTqgAs0RKHgYjPLVds
 zDwRvj4tsn+giC77HFg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=yyOWszR8abhIm5sU2DEA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: H6ykoJxpzYAJlcto8X966VrfFmm14ZyB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXz+7GCbYW+zSM
 0dp/o/S4iSG42uJKHOyYqsvQ4MeMf90Fals0QKHsIq6Ww0L8UbjUYyJzxOmcIzjf9OL4aIdCXf2
 E8cH7HEpTt6FmFCJveNcIA7nYq6dlY0=
X-Proofpoint-GUID: H6ykoJxpzYAJlcto8X966VrfFmm14ZyB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 11/25/26 9:26 PM, Victor Mora wrote:
> Hi Nabige, Ritesh,
> 
> On Mon, Nov 16, 2026 at 06:46:48PM +0530, Nabige Aala wrote:
>>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>> @@ -1087,6 +1124,8 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>>       .dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
>>       .edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
>>       .ver_ops = &qcom_edp_phy_ops_v8,
>> +     .phy_status_reg = DP_PHY_STATUS,
> 
> On my Glymur-based laptop (Lenovo IdeaPad Slim 5 13Q8Y11, X2P-42-100),
> the eDP panel only works when the PHY status is read from 0x114
> (QSERDES_V8_DP_PHY_STATUS in phy-qcom-qmp-dp-phy-v8.h) instead of
> 0x0e0. With 0x0e0 the panel stays black.
> 
> Could Glymur use 0x114 here? I'm happy to send a follow-up patch on top
> of this series if you'd prefer.

That's funny because the right offset for Glymur here seems to be
+0x110 (DP_PHY_STATUS)

+0x114 is AUX_BIST_STATUS0 and that register doesn't even have
anything at bit 1, so it should always read zero there..

0xe0 is definitely wrong

Konrad
