Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=yypUKmNbgRkOISQrWRytZNfJSM4kD5K7RTGe5YDSv4KenC0tedSzyXSPVU/OMbt6dVlD
	 m41XEJcEwer9Gsl9JtGLgaRVygqHTIIcUlNeceRyk7CK+OUit4fmJpncb+5eP3vVpjZSp
	 bq0ZXnq5WN35TxewUkioAs8mOdXgoxl81fOcdmMDmQw4VfsJPu/3N9Cdpsx+jamdpfW0T
	 XgU8qez/CWYgq/zLHL+VxLYfjza4rzte49Km3X8ZZJErQVz8Sfw6Hnoo1PcSXFMQmuI3Z
	 98xcMpQDrz0scifjNXcxwdKeoV9ncQUcz9mX93nspFyU8SM92EVxLyqNyH2j8gzIA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=eJ9X7EJVweVxiscDUaSOezmY7Z1heVk5d/DNTY2U/RcIqDSVFtFNl0SUDEKxIGUonCEu
	 AFXD/hd8tY8cHN/6a2J6cUPCbQ/6JlU0T8BKSsLRDByTw9hzpqK9kH6GAHvc3wZyTt8CJ
	 +/WAZkgQibW5wtGqzikKhLMvvTLQaPsrHpZ0K7z8fjYMON7uOz1L7V1jOS8H44nUzCN70
	 FJajBiAC70kbKihqMNRTPI/xPYyDq74m1cX680etU191J7HK0Hs7wy13/t7Coud3JaD3Q
	 DGJ0L8bU8JTch8jhj14QfHNodywPtuWeVB7opJ9vQArlXdDsMStGxFU56rfh1t5EoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3428606A327
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3428606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIavJM3696573
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso69056781cf.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=lf9q+RKKS3VTaMWy7CZPE++wvXtO+GE/ubYEkGTcZpVidaOLEqb3bmKvX17YiY5Xpy
         dPuiMdvHV0w/lMNOyszQIAJ4HYVKivLCuQ+N2JXR4ub72fn4xlDgbp4I9rM5TGCZ8cIZ
         u9iRkYI8lMgPiCtEQ/r1hrJ0/ZMfV2c4tQP/yPR09/C8/wbJWC8erjJSlb12pdA0WBYi
         8kniMtw3o1Mkr52sWUF4joYm5zf59EAsZUxJGTZLAYdzAADzBwI3Zl8QbWzmjDkBbv/F
         AtX1bqPifBhUAKAp76KGEyVtaDf6RTsjOxDN7Jq/n9ngHpF2c0CflvN15c8+HpNlDE4p
         PVGg==
X-Forwarded-Encrypted: i=1; AL+hErEcCgmhW6dHQ7y4cw/dF5nDPaB0CTUEfl0pSga4NzqyUi6cozWwYqT5o7c0Ebqu+6Vn+05bbIugQawB@vger.kernel.org
X-Gm-Message-State: APuU4Z8TBRMtygqaxjGClZC4E+/tjPFBUhnwCKMGKn68Bgl5g1GXUJtO
	I1LWPhQEMWmtR78Dfr5K7E+ypS3VhN/CEn80F5csGBVsGspesYBqyL0E/rnr1rJvXXqGf5l4sQJ
	Qb3/5xyT8FGB/WrCOAAohON1JUYSmSnnfRV9MZi7kA9IXY9jFrRDc9E8caaUCzmnz
X-Gm-Gg: AZFdTZet35X/nP6+MaIqDsshldc+aQYgHQ66g4RVzbJrg6UHI5NDrDt9hDx38Akeoqb
	JWjGwLMmDWa7h5WeQBqPEGi7XeUchQ1O4CvECXcJNq5nWFWzPPsVFPC+DkBYXOZa2jt4+tuowYc
	tANQdhmis59LfMRMitRbZyA8V9zIG+qTLK6b4dcxYbdUrFXn35+/SoZJ9GsvTUyXSYVa33+QZDR
	MNWoJGb8ydj0KMS1sSjj6DRpTzq5VLnpCSCbQLBJ8lb75aVYa5veDviFtOyLRoZmzrjgjgK5GZH
	QQWKXwLFUMllpezwRr4LChr7LFrnDZcyrH1PKcg/kPEBWcuicZcsrkgBvWckXkxyBe+kZaaFssa
	vq2LvBJW2XU0W7l8VkPRQ9BXk63FVZCM4NCSi5cn93AKcSJ7NIMDg3C2wpGVL7ID/68HPUqNnKD
	mnzAIlmrcBBjomz95pY+bnBqpVufJ1qQey/a0ywnm9Uw5dC089KF2pbXduwphIsA==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004401cf.5.1797117498320;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9e8SHWLElPYD
 uKNPbxbYXrx86AXNrQC5QOfxqi0VsNgMM6xyZyaKFraXGHIg2XwMKqovhxRJVIeYYcb1OsmQnN3
 6BWQ6o1SfBKRmcCjSvy9Cp70GiY9sxuTWJyyfycQpAqS0V+2kkw42bFCPx1xEVfqsJWrHjnwL4N
 TcpVpAFovPgyY0R4lhyDoRmEYCIUnQd3Nu7jP8Z5dJNXGeKQEl8dlnxn1VMpI1lld6W6D6iaK2V
 t51db6P5j6AadnI6ybKKG2io7qK+NArox+sWtkFRGzRTR2p/VoBaVH3lbeXL3kMgTCwcZs9xR0Q
 7TnN8O5j7CMnRILyS5VL/0ooFQAh1qm/n1aJ7Qh3J7eeYLYaKXIpJytU23Cr1Nt7UCZ0F4OdRRU
 AgY4+epgN503+ed/ZRzWi7qvC7kZMQvudkP6FLuDJr9PcT54ArBH824q2pklGGj41Fvcsm4TuJT
 60SEusBV9jci5eD7d+g==
X-Proofpoint-ORIG-GUID: 6GI4YRO-uMX_2BZbU5dffOjjkReibT9K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4qtqaLAvFLoq
 OlRmO527MlOO/6GcRHJMLuSRi6+6jRxu6y9g30HJD87hXYG+f0omRhsaJKywWlgVRfAiPGbPzfP
 Avp1QnsY8GcNh4TU7duL5iFVVM1hMZk=
X-Proofpoint-GUID: 6GI4YRO-uMX_2BZbU5dffOjjkReibT9K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


