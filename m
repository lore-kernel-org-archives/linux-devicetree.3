Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117516;
	b=UqKI8xzl+JWajfoLLaCc69o2Edfqq5MJGJcD9RA2CsiqQrPdQdYcmHQU6KIBZ7TDwkYm
	 qyYL+59RziXba3WB+/o/mlMBlpfyfgssR3/o1nj/zccg/HghrzePyq2QnEatgj2rxSpXI
	 XL+U/LBiO67uvN839rtzWk3P8lMC9fJ2pcpwtbX1uMDqvFNDUOuI/U7wrUFrjCOwfuoZB
	 gXF3J7uBlH5X5KiaDnFkPFnDzZD2KfOopLegkI1zzCif18akdcGNrRvDxHqI+GOyxFqZL
	 j3ivbs62Q9A+vYWVttjKeHNzxT4LCVppAChY/SWovM+KvTxo47pTjJjPQDfQSsVdhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
	b=glY5FRUl8h7qqOcR/M8MQ170cYdZvCh9uYa7Bn64hIIjJTfOAfgpn8eanie/xkEc2JWb
	 jR8tu9XV31s8sdfC81v/4PKP5GEcd2K6CjdWndVukG+4A3zLcuhoar9nMSzkT++145oiJ
	 ixzdGmbh6e5roGAFPdsmbFVC6cIT0tF1VRu1/xl5iQAetUGqKlEtlELy4K4+I20o5ZVJV
	 3pTPvq+u7q1vWPTZ0VXOVGqCCAjyeMaPPI70XBdJKpGiBz+i8dJnxvd0GFL6nTBV8+ovZ
	 R4a85nco8TkKqNNki8HeAFeRPtqFXeiK2f8FyVFEajgKe/XmpVU8soXyVByVjPCPcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F78606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F78606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RG7pKIh8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iL30sGEg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIag911647535
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=; b=RG7pKIh87YwZuvnu
	Yx8thWxP3HBjD4NAWFUwitlUNIeGrqddMQ0LbNqIXRQAAF5KS+4Y9HiLmT4U1hNh
	j/2vEWFCk7hBHBFehh2pvEVUMTxVOKUXo+qZFWejfB3m2j7o5lmwDvJ+u8n/lvEp
	UzVEP+CpXAikxlAJ3L6c1C2uR4P+5cuad96cuyhfvnFzWEHfZUqB0vgqPYkc1eAY
	c0nl2uaixX98squfKptuKqiRGxjExSupwkfJuVNjBExq0DZck0lBl6O0K7xGFdmU
	sM9GYtVb9o6oKTsq3VBTXQNQfUsCV/WprubI9GkRIZmpHip9PTXVb7RtbGsj/8Vz
	lLdr1g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:35 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso35003726d6.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117515; x=1797722315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=iL30sGEgeKkOP7sZNRbxLw7PxCBvCKPtscyd7nI9dBSkk8brtRTAZhcT9OfBbzR8Oi
         TIJkPx+7ezBz4x0rhXoG0CsUD3kln2C17+FZXRtcxsxIlkhIk8aV8/3X43OeHTAAeZ8Y
         7CQF9g1nlDYE68T7T5ecHTyhiZD0XTiwSR6KQhK5LJAdpwbLSsyhsfsi4n+S4iatlKEF
         BAB/3ToVBAWJhDs0l72jOkVHEzbxbZtRl958Bd2txgzCUNlEv220+aXpjT664I+BpGFy
         1WiTD1Pcgoe+HMZjxsodmE24sNa/MtumYxCWbtloEhZ7TwkHRc76bkZHWdxcCWq2puo3
         JUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117515; x=1797722315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwDQW6DQbvtdVgLjTJ2D3PLRq0RBezBRcEQAMB/DdA0=;
        b=iTe1M0jd+PBJcYc+Z4ng0lwonpvkuEnSWcdbYWntwhequAl+Lx7IbJSLXKFey946LY
         rWM5DMzkK1d2ENxM+V4np+G8lNrjU6bP2fvzLIF5z+yyutqG7CNUQiKHlJjQaoL4Hl9/
         yjyWck8IIYmoAiVGH61SLk4i4lLA6Lx1dZ9sR7iYc6LUgSwSw+CHYC456XT9GZ/n4VKT
         iOWLYdn/6fzL5knx/DcZy92AbuM5qltoOuraGEo1rm59VGsLRzyxKolRdzVkD0pJBLqy
         YWE2d5ki4bNtgxUsXexz8ksbPOJc6SoOmx6lfEkooxxpb43h6ggFeqA5ZoajyCj84pZv
         foaw==
X-Forwarded-Encrypted: i=1; AL+hErEZdk2J4ccFy3BxpkaXDRC3aJ3NCvDNheD0EBi1r4nTGxrPJjV88h0PF0Ym6NRJtIJOFhpnZm3QpM8f@vger.kernel.org
X-Gm-Message-State: APuU4Z84reh8SXQ5c7BbubanH4eHWsMmP+znrCG5Rk8nEAl1HY5K+Xy5
	OXPfCb6f1g5fqXO7ythw5kdpkOvfcAA7j61aEDBpFeLKTqPp0drIexWCiBP7Qh8xRxGhIjW3kut
	xyFyDyT8eLklwQAtWq24fisxx42JuLIAKVZEStpOdzOn1UE5TF4qzAkRUUIUM7uR1
X-Gm-Gg: AZFdTZc+dHo796kFG7GR9TH7JYZ1uKq72k4gRePe7BSTQf+9zspNSFG6MmJbtxBK/AH
	mj2ML6ocOrot5b3T8TImLbgnjTxYA9MK00pvRa09hz/yHANc3swpnGjkD0dXvpQgzClSW5UsKuw
	TKfB6BKia+6SjYhh+VP7OTsS7Nmcqp3TfrpNywr2/Cmve5wnl5ZutECqMIQX6QNgJlAMTeaF7kN
	bg6C9dVZC75IdhnHnVU7PkNc4Ii18AgLOG5DPedfjEsdYps61Rp60aX5jq/tCMw12ex5veG7ogw
	D6zFIyKAZY6pMuouJgAnfkPpRAxRH9t73T1EgUkRVx47VrTo78oG45XWoT4OxTM5bSyf8wOtsL7
	GY7apmmxjJvVNrWmnpDI/8v79w+Xw3PuM8o94phycXmmJhAgFyEjSkIFwZZ2iHHFHqXmBPgtL4r
	5+BYK1MLOCm1J199ia/WkujSNGwKzkMTOIItcCD4v+KLbsXkYqC0lN3p7yq3Ll3g==
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42955261cf.63.1797117514643;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
X-Received: by 2002:a05:622a:44f:b0:536:8f5a:64a with SMTP id d75a77b69052e-55ea9dd1edfmr42954871cf.63.1797117514155;
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Del Regno <angelogioacchino.delregno@somainline.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Danila Tikhonov <danila@mainlining.org>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] drm/msm/dpu: Add INT2 GDSC power domain support for Kaanapali
Date: Sun, 13 Dec 2026 01:17:47 +0200
Message-ID: <179711279301.3092400.18116743608168759784.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
References: <20261113-msm_gdsc2-v6-0-17adbce47220@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyBHvkSElLeTp
 yuMAIpiYrbwH8N9YTv+dzwI/ckm0NBWjJhYtBOK/LMS6ojCC+qRoU9BE/nNvA6SRiilB+4lrS/W
 p6m+0lHa/i4RTx7KEwRE5YG/KfYTbLYLQib/z3H49la24gg/ZMXJRRl1rJAFXy1TvhIxXfHfJyG
 r7Q/7bIszh2VZqTBVwkgLtHCtrte0W+cTUb+oQuNm33Rc0DC+zbfIL43ZtlI4T2cBBMbJ1gXTYv
 qurxLyAlPcFr+PZTOvw04A8ccKUI6SPHSulpS2URE9gdyM1CkOZ/8DAaETxwsl/JUxDdKRXV7XV
 rYMwtWZSVaF9hfIfmTATraUW/wZqFLT87H2vAlEekFd7qMRhB7/LEbAtAU2X7tY7AWr24avvPU7
 IbtajPx/hKP/+oqo++tW/q5P6Sgx6qzuBB2NJ7IUA8lc4/te8+1WHsjuLGlSYKAAVMFamtp1oL2
 cjhbmM/1we483jtrayA==
X-Proofpoint-GUID: 8prKCgWaertfzrqmX6ImgDNnUNiWvpGc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8KbU6V+j0/HZ
 JYlysuc7WVqDRx50G8fY/1TLAY3ILyQgLADFrfom/PjD4nUh3NftTqSJFWHxAfnJ9T66qRB/868
 88YKM6Om6leCVZJSHS60HAZSSsnjRC4=
X-Proofpoint-ORIG-GUID: 8prKCgWaertfzrqmX6ImgDNnUNiWvpGc
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd64b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=flRCj2FG5nblvy4CfYYA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Fri, 13 Nov 2026 16:28:50 +0800, Yongxing Mou wrote:
> Kaanapali (SM8850) has an additional INT2 GDSC that powers a
> subset of DPU source pipes (VIG2/VIG3/DMA5). Without enabling
> it, those pipes remain inaccessible.
> 
> This series describes CORE and INT2 as the DPU power domains,
> updates the DT bindings accordingly, and explicitly attaches both
> domains in the DPU driver. DPU performance-state votes on CORE
> are propagated through the genpd hierarchy to MMCX.
> 
> [...]

Applied to msm-next, thanks!

[1/3] dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1c51cd5b7e5e
[2/3] drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0b210f7b6820

Best regards,
-- 
With best wishes
Dmitry


