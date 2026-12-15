Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349513;
	b=CVOL0rr6GZ+71dhnR7qi6+Vr94JVx0Ao6GzGVdxSZl+VZnw3OkTt3WiUGJOYduxE32ux
	 q4O3Grd66zD3wojXqbZx2dHQJlBYboK1VpA69R6X4YRABObeWxwf0VebQGMJeZeYCQNuj
	 faKvGHOmFPJeRcOJW267nFtcR7HS9bOm2pwaAcTAByZQXShz5TI+vyxIv9ZuqyMJPoOnm
	 5aY6soXVZZ47tOG3T8rs4zqEiuJ8Gg7hj8j/wf+lgkmF6QPTyvuR1GFzjh1Kw1m3dZEtY
	 Zj+JpakDtn+OgBNRG/mgxFhAU/LgicdBwBjn+gq8BLNg27jPILpCuhdFs9A0SC1uWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
	b=jTkwhIyOoBTUwuAUFN/J/jcJS3F2Wjpcg9a4djxWtYKgl1Mz6Q7XKLxbMy9KM0vF9ngS
	 ws5SCE0zzTO4cJpt0zSZNXF1QMUOXTPQ0MYtk5t5I2UsKG3HsZZ4Hrji8271q75aZMO0X
	 he2Tuqm1NGjwPjarqDgBcpCGq2uavZ+o3bcuqmm7AXmnccdNA/fO7n30nnbUd+tKgWG2q
	 O0lhngdFc8X6Wc/KqHkBAXahPVZVcAUsDTrb07NFz7qrY4MD46LRXOyYnQoMl1mJb/7zL
	 5G097T9daGuhzyuBkKQhBzLev3HJ1DCjDeN55gGrDgQLj+mEgT8WnHCAFEUlmpPdElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5o4j1aV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FBE606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5o4j1aV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oSV469203
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=; b=n90N0CVeQ0A/SgFl
	Q/G2CWUSuoFyFQsx3SJJooORgB2k4yLyN6ZE3ZAff1aUqhx1hb67KPUaaZM/6zdo
	MaMxn3H8LmdctaCdOIveF/rmzR7H47tU3ue+FG5QXtJHauw0Nrr+r5ZakAxHGJGK
	JmnXkvZBG8KRk0aQewbBrrCuwzIdYQCbl+MJz5ad4o1oeB7QeFp9QZZ3LTclhQiK
	U67SAtgfYx6YXyiwQWHtFHa7AL1qcgJktA38taJ5azJLvMDcbek4jzR5IKZe1rwa
	Ww40/2XYrW+zuUyImur4ayvKtqE8zAoNg7iSmCBRkZCM7g7+rXxkjB6BIWU7m21u
	YvwBDw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt6m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:10 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so43127e0c.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349510; x=1797954310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=g5o4j1aVXRKAxaYd+FhB9fCUZ8gk3jEVh3LsUdQBtb2d1doBbeBfdoZ+6ahWiTEaPv
         6rp+2hbxObVEl4LiV3qjxmQ4xM/xiaTXL1fZR+loU21MRnkZTkMyEPQ7YMIHyDdu5/ho
         plhoXybVXAwUXDl3mrG70dtn1ANwgrVWGleuBKL0bCTW252+V7FAHWwNszGBX3StgrAo
         lSWapB1zJ9sujTzOf98M2XUOyW89o7MgdXiLX9a4RknTIHiPKt60x5GQ9g/xzcT+7cxy
         O2wI1fF1tEmUUZl2JWdVzBStxfDax6sXi/smEwsdgff9V7W2gQciuM4L2dY2yp44nfZU
         p3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349510; x=1797954310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=XVpqf4Bb+CYcMzbK7bA8skaYj/GgO64YlnicS3enjXO+l8QOmNJ1QoTRPAI7+wlK6T
         Blls5Q//7j/Rd30Q1K8GxEXr1RkSFO2bFyyY3Qw1dtd61nkoT/YgoCe4fGr/ak2ogtRk
         2TNlzuYXIdGh8QKH5JKcLkRGdZms3v2m05SQeQlZFy9TJ8i+hToWWxbOnH5ONd6s3ZHM
         bt6uMljtiB7erHcwmJrCT/1+q6KiWAaRxbp+AJTkhQcSsREQzhDphUJisGG/o4pOn9MM
         lL8FskoXDxnaQp6Bmo35j0+m2pHSE9BUGkcJYpw7Ji8+dXzusVGHRSrB4zHrLJj3lazB
         x8vA==
X-Forwarded-Encrypted: i=1; AL+hErErjV+NpCT6i0ewzsSfK/18VftTWZZ2MEJCAraN7x5tJRt+hIdAmDGVB6TxG9rQD8lM8nHU1WcSWxqr@vger.kernel.org
X-Gm-Message-State: AB4q+uHWvebabkOCXBMPToYPPtTRxg5FjQkG8TPDibHDjflUhvOJUupe
	UckdZ57Vys2RqVRT/DpBrnWUS+86sHEDVCuHX5LtDNvt9bjteRG2QQeqABxzwNlduYfXJueIt4m
	KkB9HLhA2WEkXW2lIBR7n3AxZuecY12RJTKSMgp52zFXYo5EuXTfFge5AfgDJwt61
X-Gm-Gg: AZFdTZcPeczwmyRgfVQs11VOnu5fmOKVGXDd3SEBqaobEqm0FMkGoiTtifDEQYnfV3s
	0uNJef+CexCBu/wMOoQlGElQQYPIS/VpvFj2TkXwhny9H9ZUbdlPg5mVC7zT+xkw9SfwyeCoqPp
	wdtC7N11CgfvLB0RLiplQqHyaoaGQYh74ULIp9Wupo9FB6rGicVVmbQ1LhjK9dOfeaSQDrGckns
	WRZWT2CKLg6wq9vee2Gbq25HueICq94bitJ5Hq5t1Lq32u0Oqmw2k08bl3qO6Ddwa8tV0ZN7AYb
	GTsXvkp1FvrJOIoFLY8owyvFcaroQFsSBin+AhAbPnJhhMqv+lFPcIHCjKtJdBU3G9vK4oRKTRb
	R3j5xUFn7KX3Z1oGGPUTJvHkxCzzFOppqAN7BnNiS4c93SAtYnP/mhG3tx7hej85rsLoadtM=
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4544996e0c.5.1797349509777;
        Tue, 15 Dec 2026 07:45:09 -0800 (PST)
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4544982e0c.5.1797349509262;
        Tue, 15 Dec 2026 07:45:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm72723466b.31.2026.12.15.07.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:45:08 -0800 (PST)
Message-ID: <c6a32499-a82b-499f-92fe-93f55b40dc48@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:45:05 +0100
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
Subject: Re: [PATCH 1/3] media: i2c: ov7251: fix the 240 MHz link frequency
 with a 24 MHz clock
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ER-UfeaefSCyJE4BUxKZWztp8RkC1hwm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX6GjzR3phUBWr
 UK0TMtx0Zp7KGbnI5AjTO4uwuT4CJXOLYNdh1EFoPMiGwkrYAl1KTBeWIcx/HmM6smnOsgizCz7
 z2Rb++lhdZBDJIogGD0HbjbWaz+9XOM=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b216086 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-mmMC37nTCahjtEXmJgA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX3GNiGiwVSJAQ
 hsTCtiVhSmbEZw8veeDQMJmjtjqjcW/qEBorK/YTcd1Ym8lpafLCl7cGfjuHeQ17UfUtslNBWLu
 q21R/Q5ax06QL1Wu/j8S1EnT92jrUxMcuQu7f0sd0b7T4VW42ZCVU4kkocZXqGV+e8ydxqe4Xdu
 m84Wq7fJ0QY/9QtTaq2VLIOcKbpusfOuIfnHAPmpfdWC4Ni5sHFJnp/2NXlLhZ/L3/UUadV4TZ4
 ousrYA9vjPr3tBUsbmhZzlIv3WSb8imtCiPJfGtRb3JunFjgvVvLIEiBNtSJZ6vE5z9CJ+EH9Yx
 GJ/cRM1593Rwi6UZKKwXy7DFlWWKj059qbnsxp5mXizB6nse/gB1YDYlkQEInICicr0QM19sWmH
 AaDxDif4h4JmaXBkQKj6a+McrOy31GwwdPfKJcmhv6N00yUf7pp+nyXCT84IBrifo/E76DKRLnP
 X6C3NtrDGwjnUvurPVQ==
X-Proofpoint-ORIG-GUID: ER-UfeaefSCyJE4BUxKZWztp8RkC1hwm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 3:01 PM, Dmitry Baryshkov wrote:
> On Qualcomm RB3 the OV7251 with its 24 MHz clock and the 240 MHz link
> frequency sends no frames that the CSI-2 receiver can get, as the data
> lane runs faster than advertised. Sampling the CSIPHY data lane status
> showed that the high speed bursts of a 640x480 line took 12% of the line
> time, about 800 Mbps rather than 480 Mbps.
> 
> The PLL1 multiplier of the 24 MHz settings doesn't match the 19.2 MHz
> ones for the same link frequency: with the same pre-divider and divider,
> 75 at 19.2 MHz corresponds to 60 at 24 MHz, not to 100.
> 
> Use a multiplier of 60. The bursts then take 20% of the line time, which
> matches 480 Mbps, and frames arrive. PLL2 drives the pixel clock, so the
> frame rate is unchanged.
> 
> Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
