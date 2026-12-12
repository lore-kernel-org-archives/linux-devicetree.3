Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117502;
	b=1aizd6kzWbrpaGBj7oqgLwubH0dAm2iTRhhNVIMS0peUCppCsUvPSUZXvtqYArRU7CpV
	 bRD8Lwj9Iho3IZBVy1Cri3r3WI3DWUXPQMCTSLerfJQ7GOm9/daYXipZoDSLB9vlWCcoS
	 Pmyeh63l9jFtMYAm3usEEJo+IYCIaYuc3TcKYyNdG5+PwSJcCu+eCkKIsU88kTO4i6qp3
	 2FeCOrVN5OiPA0Uqmmv+wX1Z3OPyeIn4i7LUEg9Qt61uHtjGgXssybrAiKNMlothSSRO5
	 GTUpgKnc0kLQUSwEtSz+fBpnhsJtorQjuCqsy0pKYae/kT6dqs9NrstZVEyagkmcmpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
	b=NSQmvLgqnJ4HPNNn7w9fMOboks7zseCEgUZHhH8aNSxB3bk6BYfgc8iAVQJ7VGV9GNyK
	 MQuyQYeT1aY/h96ekmf4O3Hy50f4kWO7sRjYZ2odSqr7oRSzRXu8gEIkTMpIcD3W9vrsk
	 YQ1BgIHqBRS1JxPVNWTzYMppjuz0vx7dU0B1i63mfryQHZKea56dfqT9D1koshHTxZ+m3
	 A3CMuK90hPfWtbiuSCpCqBNYXPf1iRXjvwNHXQ1TFCKhzjYB6N5JHcQYn2QPahAPr+42Z
	 36J0mazXZUrdI5toCxeMj5QCwj5WhGrFwDMEqD0xJWFS1VBUBRD5sV/3owo2dG3AgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bp/T++ug";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DF2606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DF2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ci0687GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bp/T++ug
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaaHX4138333
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=; b=Ci0687GQmOzBEkAG
	ce9QdCDphjtEJ36X9YK9UHBlHRHTCIAEa6VpOQr6WZxtj9w+mLNeEhg+NKl9HBdW
	edkgci1HUiVQXMa6/obnMfDDW9WEh0eWsMJ99c0HP1a4L/vKi723wd3MHPVOCSzM
	2n1xtky+WELhCAOWvBUj15i5Kuh10NOrumVxv6ZH/TY3O0c/XIk4grVWR9odpMgH
	E0e9caGtYEmw6tjnIxurINi7vqUET/EKKAPx3+Ksi3s9ebZJkjU4SESi8SCMQkzw
	B9dAOmUcfvEL6QIsY8FxYgM0huTLGQiPWkN7bmx5k15kPMsvvXPKhbXn/dfr10WW
	zgJsNg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31m0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:18:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eda8eedfeso1968591cf.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117500; x=1797722300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=Bp/T++ugGG4LCL0gVrKLRCd5u86aB/fRrXJXCxw6DcB2JxRIFYw8YCgEPbDJvikIhY
         Fgt+mC+Mqlk8Z0S6JC/uxSp+y5en8j3ZNO1RpIRneN+pra65t6Do7EBJWGAqmd24mhED
         +ZRskftcJLu+eHUViSR666JsmRbp5kk8c2y8iUuYbLM8a96TMaZhXRGZ+FOMItyqPVBk
         cvodMUEfZVw5c6mC+JIbKsyBX9H8au2ecvaG+finQRjoATNVqTKp/5XiFjT4t3EwnJgK
         0cEAaHMFu4G5v51khDhHcTijAq6QbmcDC31Tb8rnPWpfQbrO4BCm9N/MPQP+hFNiB6ps
         beHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117500; x=1797722300;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2u4sDqby8zkFKcz8RcEyIoruUw7RwJua8qiJt241OY=;
        b=ltSaqRuhqv6aFw2G6FIOPjaUBuwdWmcCldA5aNMoaNUrT0GGe7Lj6KcMc+74Ajulw1
         72qROitPT0U7nElxPHS/5VU8YP3go9E7PmeMQm1PV+3mPxpJiUETZoGh3lWhXCoqqenE
         kO5Cl4jHE32MZ2mGtLxlE9FBF31m04WJN63Ljuv/gx4kfu9OKcPZImLBr2d9kY1V8e3F
         8C0+/++wsL4Tac4Ms1k3flk8Lt8YWkSVyzguhiowhVD1+L9YSNwI16EJ2kDAXIcf3nIx
         9ZSsGmHTYuIYXMP5P99pc6MsTtcgxWoikBLzwp5WBQ1QQyw+nmL7IrIbROAQc6OPenn7
         1Pxg==
X-Forwarded-Encrypted: i=1; AL+hErFeGg7BT9GwCt59cevlKUrzj5YJPYa2NG/OHlVZfcmfc1AaFHMearRpwiJSRlrt3d67/dS2pcmmjK+8@vger.kernel.org
X-Gm-Message-State: APuU4Z/0J2z+eQnw5a18YbveivFW2Hw9Hieew/28200mUY88KovzqUCQ
	gZ5BheAvzGW5I8LeYjGDOEpoklvm4pGteAPCENf+BZG5M6mST2E9PXCbFIc0IyvRzpKDmS6tSMd
	/WmAoIWehrXP/HTyp+AQJUpSmHjH07UF85Chf3SxGwWq97xr+ZmMGYDzM6tgSjMha
X-Gm-Gg: AZFdTZfQS2sajtnyI9NlUo21diFWpMSTnHBoBGorjuY8rivtx2xONSS4BU0IGSa2p2o
	0XC1Vnd9/Sn63jE1w6cEGQ5izAZoh9zULmXtFovRcJ6wcwBgj2UGMKuC33Nv7Om9KfNG/6TqJpL
	q+KtvczMBYXCh4gmW7XWaD/FHQKJId0QCXpAAo803kCHMPx78QdN3q8J7/XJrCbDshnExya1hO3
	2M3Z45FVRwTYcr25ugBsW/1fMQqOTOp9VdpxDVmwiQ0a7GHndoxmCK6RyJzPp/KjvW9c3Q/3guS
	/7etuZM2NyKNFGFiyWE9iHFJ1y6EL4I+yY/bWnGQidb0wvEUbUCZfLu6OrJErOm6+fvkF4ZnKHZ
	yhLgzjrKAObbcgz6+DdfpN9kCb/jT0zhffxs6ZveMPBy0SuGLy8xtjcWnO+Xyuv5iJzve2eu6Fu
	J5YAR6P2oFtCqsDEjZ9tTkQRC5qzbC81ZoN6BZHVozDpYEWiD9Zn1wDjw1H0vZIQ==
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151811cf.10.1797117499915;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55eab4ce71cmr36151461cf.10.1797117499512;
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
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
        Kuogee Hsieh <quic_khsieh@quicinc.com>, Ishu Brar <patches@brar.si>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] drm/msm/dpu: Add SM7250 display support
Date: Sun, 13 Dec 2026 01:17:41 +0200
Message-ID: <179711279298.3092400.8110778865130649021.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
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
X-Proofpoint-GUID: -DtaHTEEA-yLUiHI1j1adbpe7lOLQMFo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/reeImNdFhcZ
 H0RekHYuJcRz4mt9M7vaaSGLu4j4Abam36F0emeeVQ3ci/q9SkiTbTIUkpaFKyM/kuJoPVSjFI+
 gOB3qg7XlVArLL6+uzFVCTeNTNjGvscv7AxUJzs3bqre9pFPOQhKQJpW0oHL+NMKq0n9z5r092k
 49gvMqlE6pzgaFaWKIKBDdMYoD1eWxl2Iu4/WBXzKZ/u7uGfz6haYfCzrneLLv/sn5sXnyS40L8
 Gp0nDGgQ2cN4g8PPdQhgUKXG05JIFm8vFFx6FYlJ3RAzGIAUaB0IgIE9eHmK/2hkyxmVZxdX5Sq
 C4tzpAVhm+UXDoDflu6iwDvxjxeqkMyVV2gLxi04SiQfACkS/9n/6EeLydqCNCU9u+Ym1UHTJkQ
 Lcjk/VTQ34mFJCWdGh938G7qtku5qjflJ2qp0HYRc1l9X5d/I3pOYmhuDh3WUiNSW9j7M40hgqD
 5bT+2A1MdG1REYrSUgA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd63c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=hgfVktfFyIJXnftP15UA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9BeGbGuoJOCP
 POr6UuS9bFo+KOoGAcqtbbJImMij/IWtUnO6kWJUUO1mmBhlp1XVZV5qtYD9H7chyR7yk2VsptE
 9erlRL3JSh5qo3yx0+PqFU7Zl1NIr0U=
X-Proofpoint-ORIG-GUID: -DtaHTEEA-yLUiHI1j1adbpe7lOLQMFo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Fri, 13 Nov 2026 11:26:33 +0530, Ishu Brar wrote:
> Add display support for the SM7250 (Snapdragon 765/765G/768G), which
> has a DPU 6.1. The DPU node matches the SM8150/SM8250 schema, so only
> its compatible is added there; the MDSS gets its own binding, modeled
> on the SM8250 one.
> 
> The MDSS driver needs the SM7250 UBWC entry, already applied to the
> Qualcomm tree:
> https://lore.kernel.org/all/20261027-ubwc-sm7250-v1-1-e766b1e264cf@brar.si/
> 
> [...]

Applied to msm-next, thanks!

[1/6] dt-bindings: display/msm: dsi-controller-main: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/f298dba432b5
[2/6] dt-bindings: display/msm: dpu: Document SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/4597d9ee5f01
[3/6] dt-bindings: display/msm: dp-controller: Add SM7250
      https://gitlab.freedesktop.org/lumag/msm/-/commit/29ddd60cc739
[4/6] dt-bindings: display/msm: Add SM7250 MDSS
      https://gitlab.freedesktop.org/lumag/msm/-/commit/9cfb8f8f5622
[5/6] drm/msm/dpu: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/648a1df608d9
[6/6] drm/msm: mdss: Add SM7250 support
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2f2a52f85f0b

Best regards,
-- 
With best wishes
Dmitry


