Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304872;
	b=BvHlfu72VVikTGnYw0hlr001DrjtjN8V1Eg77TOT0WAY3uPjXxSbWMohZUBJjdpO8AVM
	 F4Dx/zeDDwEpDaGkL96Vl7I2rtEunZOakZUSWtB7lZb4AQVw81pvstZHKdRcJE0ScGjt4
	 rY5Qj78jQNbMj9eZxrlVJx62wihyPRa9H5l9ZBRVLYtbYXVB6i4yDaGwsqHlVL1IQ5YFD
	 6s7VUOkjA5tMW39lRyhqZiHxhltWqp62UeRbvMiQe270fHfx36FcvFLpm7/8GnvJla6Iz
	 tGa1tk3tDB8M2TJ9RG8ZW6p2eGJUujAXTy/s61WjdA3GVhibKRzCz5ocxqoXx40ooxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
	b=jYXMA7a7mgey0mfZLlucZrFBQ+3AXUBsesh4Kr5CbaFxBSDxahkLXZV9f5w4aRCR+/ZA
	 JwWxwgRIClquE0uUvx4q+EBPtBrUZ627rfDA3scOK2VIRIM0ufxKZWHhXcJYqG1cYEdED
	 5C4w5u5TmXdMU0MmRPK2M2Ev2NMfsWUIAznbm2PVp82erY+ZsDjgI2cO9+2CIws5Irj90
	 HEZnLhQyHLoo7xzgqhs7cSNC2EHWRT6AjhNqQonBl5bgOec1kl9/3i9lVXx26gp+AFuRl
	 9Beg9qMC2+xFPAwwGeRsHlK6n1GtNnoGqyldlc4eWC9k6ZeTD1iKoq9UkJpS58YZWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AH9SeKq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F90A606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F90A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AH9SeKq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgrtGl2y
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGYTB3485621
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=; b=AH9SeKq/e+QI/B09
	FP1Uae0ED5OYegxIIlp4Zxyqe4JBEWcSpKx1oe1Q25ZB/jfORKZupzPqTWWogjz6
	eD/GBW5xl2I9oRAcOAorTOBLLyek1fFCSaDKsEUqHUua8Jhc2tNuGbpMZ7sedz6B
	IFKul/O77/36WBMLoaS8D3RLkiCRSXWYn+X6MZQPimruvvLe1uEyBp32aX99PrPW
	9WDXWgPpTPN4i9tEux3aPE5c/pEx4WoKdQDvWkJRnvEr50eC8ZIdiM2r2SzjTII5
	2fTsn0F652aq0bHjgx7H655oFjTRG+2s+nE7YMbT1s39+lLW77Vpcl/KkM4ijjX5
	zV0b4w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41p3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a4540f2so112600485a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304870; x=1796909670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=TgrtGl2yAj6OfKqp/aMwyZJ4ToV3VKtRkmKpt6T8i56UOeYB70JcjdK6Kta2d4SQUI
         9u2i9mW0E6HZnip1d2raq9C6MkEnCbQkKSlhFkhHO+JEF0AjqAkqLDlL4qoV6lDKn82k
         abf74VHGlCCPFkLFCoQWdzywyyeSsXMcM8BNc1Hc8Sr4sfySz7UWuW6CNoAZmXXFM50E
         MDsUCTshfq3OE+VLvU3sa5+ujbfsDUYgWgw6zS1qEIl8p1ED0myH+MIVTtj+4BOlJfvT
         LjVIBYdezh6xGsGchBwMHDu+RgmIFKGJ/lgelE2Cav7iTJ7xneSJS/XwLmucH2JBH6Tf
         ENpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304870; x=1796909670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fQN3bP+avPPwsjmuXt7r0ZKApnOjuY6YAvozhUFCe8=;
        b=aQUFDu59RHyi9jkSamAI4QRHaWhlESE1bMuE0/zFGSsxfHd3MM39mCsYw8hs8LsDfO
         +YlTF2SowxHn2MSUWtrpCkkgBqNfJG4ri7gb5TubwMjnjhsX9Kqc7hND+NSqTUVYb3ul
         rG8Pp9SJbIDZk4qdccHkWHHwUvUgo3yeeIIiDt/bnPJg16os0/WM4MPKUAouEsTUmnWy
         dwpB57TuKQh+SL3mnKNabJXB7XJxHuuf+SUrLMuUnfCpdNdNjGZIc0atN+EUwe9pSLAB
         A+Y2ijvqGihS3g/cd0Ep48cQnUyCafHOWIzJAq5r/uowplfX60NQVQKEP2ZQdPzZAkck
         RI6g==
X-Forwarded-Encrypted: i=1; AL+hErEJ1OUZeFatKylFCuVB1hFJKHZ9JkCYcDKifbMTKLa2iP6yv31GepSdr47rPB1PymL15dzDBWWQ3QQo@vger.kernel.org
X-Gm-Message-State: APuU4Z9J0hqmwnce6KBiMFdImHH4xCzrM+WyKuVfFD0/LfwHTVDngXGY
	8ulIeqfAW4RppNDu4m84rv5zo72bJIUcozzBANy584CA/tCkGPO6W6cEfNvsJs8QYxKjFv8xTDj
	14BLbJ3hV0aPtTwc5qcz+D9fIt2T6meSTXssUKWy+OhOU/PAZcVARZD/rm6QlWv0T
X-Gm-Gg: AZFdTZcPFdYG1WDmhwmVo4t+2lBDP72LVTQFmS3cnybLN4OIusb5oyLXZ5c5ceWNLIT
	Zrx6IYuIwnD3v2NlqIGzLmaRtwFCXKbetLDQiCxYhA/yO0ki5IRy8yRE28bzjVAve8yCOthGG5w
	YTaBKyT6X7hrHM9X9ULVjf3ABO9n8fTB8Lv+nkFctgWZyVvYbVqK363xw7Y5117A6YuydWLDYmG
	g0tEZel7FRmkVv90BW0PsaKGMoPPDN/3A7GBi0IUV7/y3VZGRrNzTeMGvr5K5eaC7DOWNXo9jMP
	05zNP/V1fjbXBXEOgxs48Mcjdw1AQBUYWzJlgqxTB6o2ZStIdD5D/OQLrIpZEhDV8aACKnEetcA
	3oWQJhFdpKtXzZkTxkd22Tl5zy32Ndm0JOzDhW7jpjZQyGWBsV8XVUHHHJLafyviHCjon1Q==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347707585a.5.1796304870430;
        Thu, 03 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr347700785a.5.1796304869929;
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm9701548a12.35.2026.12.03.05.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:29 -0800 (PST)
Message-ID: <8257f590-3e5e-4d74-8f4d-32e4895e4702@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:26 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: sdm632-fairphone-fp3: Wire up
 PMI632 LCDB
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-2-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116fe7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=G98G56w7gPAcIS-rPTIA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXyX3v4LcJtdug
 zPI29iBLOWrsuGuL0Q9uwPKTQY04ScWone98elgISaMGSmpjiB2jvvatYThTWIhv5sxkmg7GTXK
 wkFX7/MZeyLHW9ST8qvsVKYIv2YGSzup3JCco5YIGGpFt+/xTR4xsxZGpDELQhUviTwlyc/bv3F
 gBNj/7aVLZ8fpTUUJ6hjPzzlt1g1xfa3llmI2ItM2lIa/OY4dFcQNbthMlnSWbDo+R7dIISQQ5y
 9HdnrROZUFCkBMxd+fwgF7x1yL/11Rj51df9txKs5ZVKWLp7kW1xCs021S6GaqVsUQuziPw0PJV
 FOwyFi36ngW+p+rV6cTXaJrtvMMR9P4NtczmsBwezfS5qOtpLGyY32WEje6LF5li29BqdWWnkt/
 UUwO5GmS20xC8Q8WCtfd2VOUnDAtfCbMOG74Sbszm5SyW82v5GSHT6OXuN2uoyM4MEnffXwABPj
 wlo2hqDmGwn0I0lZkQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXx1VkxptnfgY6
 KsOwMDEYG2DiZBLKcYPwZmskSQthjrokpo8s8PuEPTZK5rmmOA2C9OdJGjJSvKm0/dHeqdCReND
 yqfwuhOgXB4AQToq1ISSk3nmvyY87cI=
X-Proofpoint-GUID: qquJGKgBdAoJzEJfgxBcURUhYrJKl1wm
X-Proofpoint-ORIG-GUID: qquJGKgBdAoJzEJfgxBcURUhYrJKl1wm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Since Linux has gained LCDB support now, wire up the LCDB regulators so
> we can turn them off and on as desired.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
