Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413932;
	b=EdbjVee54kDcVojDawzGwJMeXZE9udflrZxLkrDmA06Z2vs4YzzNJy9fHqhfN5VM88Kz
	 fEY/O7a4NLqdJ2LcX5xXKXvVjXpLbI6fSiRWKRcVCJ1EKx1QOVUsMQfYISyKaDUTYBBrC
	 4i+zTxU+mlsOIPzqBuHs0m+hq1pYCK0rA/PIlsNl0Wt7XetIpGetvXF3T2h4OjNz2L6rU
	 XHhc9plavRzYJUMvB22El9Iu0Rji9iwELeRJnGmnUu7+VIwjMveRjRfLnYdzTzG+XoYU6
	 NNbcd5CmtuEiWOYZ5/W6St5+k1jjpe6kYRmauu+wTZp5Fh4ma6bFRMmrjqHzI1kbLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
	b=rGYdFIDfR6a+0s2hqhjqcRgxFkjj5nRa3FGVsMIwc3J2gSsoX3LszpI0sRDs/vDcPC+6
	 MBrsLOplT8h3JWZ998MVKsPrM/HiQtaD3/uRNZ3yHRfUEy9WZlY1pMy2qkzAD83HM/osb
	 EQQ2S8/81nIekT3EDd3qSMgOsTJ5YNkSdW9OgSuKfnknh383fDzgO+ro7w8BdkhEdvW8I
	 u5SV+HHfADRqrlGmAiHfvU0mPAoB10/8/LiufeQBMHBJQG2MyhN8OU/RJ7Pr2lAJm83tW
	 HpwIa1Gi4Gv2kdVBNM5FxEMs3fVd51uTO74IRAv3SNWDOH44gKbQroN9whyLBHQG0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BA7Xs6T3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLVlT55E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6D3606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BA7Xs6T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLVlT55E
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJ2H3828071
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=; b=BA7Xs6T3UddVE/uh
	YGcwNt6t1splsfCQi1hwwCRzM2yDArGXbgBrSwpMQ7U7zUattLT2Lr3SGaSvKo0w
	QK8ztm7A70UPQFCqXcmwuemOZocpSxAbD6owL0ak/efdbppX4Y/RmVLZDZkOE4+0
	J8v1rFo3nYaVChUEQzZOId4OqIXZxB9WM8oJFH9EXqaCmQe5JI1/yNtNCfNLPB/H
	Jbx+QFl6FJcZlLpyjIC9uHJBa/7pU8XR54ta7yjo5Y87KTrXGv0KKrPUJy/KrXhM
	SOl/vfO054YgoXPMLCVNkd0888OJ6cpa0hs9SD7lfL+4x4ethO37vu+ceb5J/rzW
	eddh2w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f36qw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:38:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so2063111cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413930; x=1798018730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=NLVlT55EsMmsMuvoldVBYdoGhs2h9xFTlTcf3LMtpsROIAKJXCzjOz5U+Gx9NIgelV
         M8dBY4JbZosT9DKVnCXwLJrReiNazTJQDptELUvJPkTkTnnHAf+FqPssZAnFYqv5pGW+
         rMQk3Tfpzz8WnmGX68z6OuhQICydngn6WaDcIkitZ2qjXWOlM69fFKOutfGCI39gMVqe
         D3Lp8aBISkzz+7IvHxzgS+gUvVnnygEDrODB/3dsmugd6f9Jo1u96qiTayzjwcIWquUR
         EU8VeRNM9YXcYu4Ah8gSfl06Gdm6zi77s+xuKevLThD/bNpk0bCPexxMw5NsS13N8WZd
         kMPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413930; x=1798018730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=VA5+kIuV3sFvX0vxqtLIkvsehlhOBfErgVq+hYKe6HlC441lHO2z8CFlUaClcgAh7V
         E5jQ8Fcwo6JxVTijvLo1gE4IaQHs6lOBm1bK560NJ8+QT6dxMcv8xyZ5YLxvP0xWXKuX
         RhWRES+MbNrfeHW76i+9gsXfRChEcLnOh/8b01CbI0s1koUQ4supj2/uscfoK7hRQjTS
         pjhieOPqiQ+cZte+c7KhXygjuKYdnHT16FB8igOnHoY+gfqRhHNlcDynBVlsaa9reMe9
         oLT7VEbQ8jDr/V6SjA/G+nIWQtkOCd6q8sjpyHqiKkSoUjHJrsz2mW0fws+NepucThkg
         0hRQ==
X-Forwarded-Encrypted: i=1; AL+hErHFMGY5gm3buKLEw4DbLvaHyyix/Fc4yQZxw2qwNQLUMpi5iq1YuF2R4Vvs5WPNvBarcjLgHSis6fNw@vger.kernel.org
X-Gm-Message-State: AB4q+uHmyNU/ReBmC2CJ9J6FJV2TawK/yjthtTdXvDRz8TWWHPau61O3
	1h02HxL7SsEw7PX1+uxN/G2jKQ3Kd21yqGUWB1oyFRwi/srvSYar+iYrd0HNw7GrqgTDyCvMkJl
	nAtcmUD2yY9+gEQxt6M1pQGd+JY/DXI7kp6c0LKL+dRNf5v35OSpAIne2YbLTgDmH
X-Gm-Gg: AZFdTZc3tULatB7ZkkeAFHWJAYL9PyeN43bjnunqG/wN5mYF1GXl0T9vuod+BK8DsZL
	bJfl3yNRlEPWklrklO2M27dMhdDS0KpnzDmcNYRzeGmFiUG0u0Su053lSUXwLE1G5MTIoUVPycv
	Cu5nZ8ai7RMrYeBp0/glKcrsVdgv3VEFAwUsnXq4OZV5ye4/OYa+Q4DLXaORhTdJvoQ5awfPCd8
	dbT6Me6a/c0UW1Q6wu2WjQ+b4Y7n0S3IiXEemKDWDrRfw5sXP4QFwc/xBfuSACG5FxKkAY5hKgZ
	KciA8Edmwg0YhvyBBbOtMR+0MRZLi5fG+eiEosjXKW+pL1TdjBODJ5I1GRVJHXI7JG8jWF4Wdri
	rC90l39MGXCOIKMD35qd8EYiUzWImFL3pStvpSXwM7vaevNUBX+V5j47ze6EoMH9+xe6n/HZJ8h
	MpxzMBnw==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121381cf.0.1797413930360;
        Wed, 16 Dec 2026 01:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121141cf.0.1797413929888;
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61356366b.55.2026.12.16.01.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Message-ID: <ca701b98-be23-40fe-a9ae-0c99bf927561@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:38:45 +0100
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
Subject: Re: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l57vwypY7gzh0jCL-dTdiwR4K1-yq6Io
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX2YOO/X0bFhpX
 M2JsO5yqY16avfzyCsp+/4DWv629a+CFP1G54r+U7FY7cQkNLzoDJ4arx53apvQHV8ESyNGdnAt
 Kol6S8dggS1noU3ZU8i6NvWhpwkpI5HV0bpEMrLbqboH0W26Po5NEeNoGmmeapjPsouopoiXYzK
 rN3GP+qlyiwn+wy4xR+PIwmHJlDbBqb4vN0lkHlbqqVP5+pDQHdl81O2SyVzhJPPmjq1qN8wded
 AM3yDzcyjVjxNIroFdjDrcb24N0SwOePBq4Ufb2KhhdcZtm/rnRQdjSbFNlwanCag+zJo32sxSn
 llnjExeX8X/BxkiIwzhCd/521TUDpESCuHTnt4KXKU40Db1yGrZr25HlzeQfSkVR3ztXzhpeyWS
 swcJ60U8f9ab6PE/di6fYGKX6p5PZveTSGbq+f/24XtsisJ/cHFKyuhdEPlBN2WiHkjB0nuv73c
 uA5mG00ePJ/ianCrChQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXwKD3hkGvZjK+
 /+Ks2tfn/eX8A5aJUWQ4vGlcX9pJxpFXIb/Xwn1+gnOSrJ9soSFNvSR1USy9VEtg9ztgVXblmz5
 gaRhqkPBLngc9DWVqqnvfpohlgsj9f0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225c2b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=1gjhk-CyetM8BLKiU90A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: l57vwypY7gzh0jCL-dTdiwR4K1-yq6Io
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
