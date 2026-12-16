Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413660;
	b=u08NGQvmIFd6m8EKzGlT+YyMro8dadFLuWAfwWQiEsWKP80eIQpkyImG4pgRA8k9V6R/
	 sgwFLE6Nyyz+RrjjMgsSiARTB0p2SfUcNThRhilI7YyF1nR1FI6RwvX8LRVOCEvXghac1
	 vuyvG2XdnKv8LGp5bPu1Ef3HbqTEbAIPsZX6cIuWeIyoJQYnuGQ3sCmmDQmT7CYmAg3k3
	 wXc1n01VJvBGLxxyysK56nj7DzIoQiItCS/HN5ox2p7QFUfmtHoeV2TUggmAhXjUCApVv
	 pwE7xZbdMrX8sLyYWWq/UNTILHhYU0ipHOeZ1babqtscfU31EiOKqBpybzvo29I/H2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
	b=ukM9x7zV+zQsR/LPEu4Xp1BNVSMOjsVekuUwCpUpM2CANMMOyEA9o/eZ7zE6a0YuK7yK
	 MC/M8PjlgRk46InlLiaX54AoA92CrXxWms6i5N/k74rQbUDpvf2AIKaSSgXmmB/fVsjIb
	 PXmUd06k6fTkAM/Yy9pRwsiu1cyOTkzB/D+21cZj1dOQFG6aWxWVNX7+FGvoxJf3s+/Q2
	 xTN6C2H7oIsD/eshsCrOdv+uYu8sSOeMqwNrlW9tD6yOD1qAtXAle9gRvuDeUuj6JRXnM
	 fUoWC1PvcD7DukYsedk2tyH6FazZHs09f5LOq+2Yl2hjFiagBYhYzZEzVhFJMoBygEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC3l1SEK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqP2EJeA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93A2606A33B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93A2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC3l1SEK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqP2EJeA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XJ5B2646131
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=; b=WC3l1SEK1LanTKRK
	iHkqVk+f29EGEhIPgm2bl9HYU7XOvcNiSFswfAyoxB3BQz8ZHB7cTmyCXdCNYcZ9
	c+ujOH0djViWUs3UOndyzp30Su5XWOYxlSgXDY1baBNI6VlAT+3atcdvIk9W6Y9m
	qnPlmAJfMbUd5pocDwJWBSnpKo9jI+lRMgc5GOIqsZMx/Z2GlUFqGMFb9GmL1Ddb
	d1fKtootj28gUN9pPKt0bzJXP5aAztFeXdO2PTzgBNaMpCO2l6UDWB6NdTySK1+o
	YHxU9nk5gmYTEouD9GQwV4Q8YJUrImg6MmwCSNZ4HDR3QqJ28UuDOMai2kiD+cmG
	tL7Azg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46g07m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:34:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so3219731cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413656; x=1798018456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=AqP2EJeAJHBXXNNKYuoLYtVneKWSkdjbDDFdjo2Tn6jRmiwU80GwYQZAHFvBjukrpa
         M9RHyW96AsAMu+tU6oHjbR/uJ3aSYY+hpS2RXPCvM2hrEdzLWVgnpuAyvFFQOJU+hxbe
         8wc1T4SBbplHRaxhoe2Mc3bRohr/sNCYziYAp2OzMNOGwio3J3vaD/T4YqeGEa+RAqtc
         mrUShgYA6uYIE5CwV46u9oVbR+o8Ny+8CpqLkkPGISyHpiMnx3fB7+6Ebyk+YRqba5xG
         ipyWL5QFd9/JKsu5GyVJGiTnbw3HBMqF0IEG3yZ45+/iuWrwSGjetwW0OkH+a4F9Lq49
         TaAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413656; x=1798018456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=nhaoTCl/dNtlLXjhCYrs8Op50TDa2D/2bwJW5gFbbQwvc1P6fa7dTYfYIBEe3ckQN2
         2QiGVMgZV+rehxRQv88MH/4U3i3WxRuLxqYYuEbSEFp4vGsLPesWI/01MCaGHaJ0rQ26
         r0Qw4Rh3I4ywCfMrB3w0+PEmJUwh8p7ATzG5KBQ5Yjdyq0GYvgIAb3JePY008x77Wqe+
         iN1OMJ2wpWzstE7zXV5O2eR0FK4g6Cj1rL77Ima0QY+gYEal/cwJEKtC/EZWHN8mHe8H
         Wil0mf3GpSnpDV8EahttJLUiXx2aauCI2uILs77AqNkSIP5xm3d/+vOu/u47koecZC5h
         e37Q==
X-Forwarded-Encrypted: i=1; AL+hErGkz3j5c5ILtfPLEuRYoL4BHBF8drxxJCPt8j1IHxAt/3Ff+DbyGmiHBdxCgCuT/hpywS0b96S38tKo@vger.kernel.org
X-Gm-Message-State: AB4q+uEV8i8lkzCNvHFysUrHMr30y1yrdaOo5tdmYv0ylFGo26ghYGUk
	eL8Ev6FRB5fEbAoD164u7B4v9AsifMq9qWa/xUPQTMMbxaGD27Bgv9BgBLQZtxJd5R440MJKLME
	CKH9WHrWK5cyr5VafeXv6XKF9/vqObu0iiYO9kQQi9a7woYb3NLcTzPRe7rEpWAU3
X-Gm-Gg: AZFdTZdFdcuchmR9kGkQ72ofJjJkbH/5GmJYHWBEN1LaLLn1RG4hqrPKE+2FxmS8B8h
	hLkOurzepZ6Xr1GI4u7WEFsXyaR2QevMERrqY3rn9PDoPmkeFxEuxPBQRRFPkghh9AN9GuXtXgE
	jSJ1flfQaI8s9SZgfP6Z5ZMD+g453s3ygxok6Yxw1zDhrQ/AohPTZAgJ9CjuF6pZq5Nhg/dAtV+
	Xg+j38MUll7d3WI7dRbfF5BR2gQPkr6ZCMGVErwAn6+npRoaijt1kk8JKphG68G9Lk9gXILx6gc
	tphVdiFbqviveVMDCz76O3lLCz6sbUT8rWEOXXkt8zy2DU9J6SmIq/IYE/Tn8z0NK6B/RanG+f8
	5moStDK1Y11zXDhkUT2kGDZJp+hzrpOzvb23Ds9RUf4RrtD8CZ3aqGzsaZ1O6tu4RBLDt3H6+4A
	hNH9lg4Q==
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045651cf.0.1797413655884;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045121cf.0.1797413655346;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm62511166b.6.2026.12.16.01.34.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:14 -0800 (PST)
Message-ID: <15609a59-984a-4557-b512-97bd5463808c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:12 +0100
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
Subject: Re: [PATCH v3 09/18] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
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
 <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b225b18 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vKZWMlTZ1RLB5D25sX4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 9wD3hFSiZFcxroHUKxiXecn9GKhq59Ni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX/17X56h4n5b6
 dvC5xrU/d7I62AsJePaC6qvgNnlx7b4qrcLPbFo/2UVeVWGcSgUgagGjrOeojRaScsA1jvMnnpV
 4yjmD3Erg6P1sXLGPysar60vFQi4jFQ=
X-Proofpoint-ORIG-GUID: 9wD3hFSiZFcxroHUKxiXecn9GKhq59Ni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX1jIc1mSpT0Wy
 1R/rrnk2HTq0oCiwCfxww5MAybZS2A8cFBDDVrUmt8Sn4kcOn0wWbDC5fXS0ljOMM8O+wbVq6R1
 rq3rlBnNHpEBIDnoOcBXMoaH3YCFq37zWT/uEXd05Q49et3VCk2efLb6QhQ1lJOYdUd4j8EiUui
 VPhD3wm+LX3ccZ63fKySh0dw3zAElPx+PpRkf+3R/GH+sLxQj5lf/Sm5yvaTlSTEHEHLUNjeVZ0
 sLVgggdCHNkBQRw0pNuusP48kRG2gHCX7u/SL5+RfFobG4HRitaqcsQtnI0TD8kx9vhLgk4yL7m
 8KtgBWHxBv+OyeKX1iEdlx6L4i9KU7z0O4MGlib23IibATvEjnWOiulwV+pO7eTdzY94xWxt6kr
 pMVB5mbL15uLG+StnkwpWYEaQDUqng0NS7k0bTL9FmWIacFJmi/smqi1DQKXj8c+xSgyUJceFIr
 vqUuYb/koocYw7skClQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> When accessing the SS PHY control registers times out, the SS PHY init
> returns the error with the PHY enabled and the reference and XO clocks
> still running. The PHY core does not call phy_exit() after a failed
> phy_init(), so the PHY is never put back into the low power state and
> the clocks are never disabled again.
> 
> Run the exit sequence on the error path, powering the PHY down before
> disabling the clocks. Move the exit function before the init one to
> avoid a forward declaration.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
