Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635201;
	b=FJ/8RwPSTzFOl0cBIeUTxe0fBRsG8DST2i4Y296zO69zUfi2yceZftgB5+zULOF28gkW
	 Rm8U1dzm1hZC0mB28sNhbFzYTA4vI1hLTEcrCx0hxWrYyfl5Bc8VFK5N2YEkOdcJ22TDU
	 +V+rFcypFZmwjwpXEBpvHrXpHQ+DUcqJaDfg08T+3fRTqq/RgtIW87UAVjN3SsEBz3ugX
	 GHTNBYBVvr9HFBaiqH8CMmovjVRII4vdRje3iY9ILawQ23wUJMTDErf72AHBruuOZPKBa
	 fmkuqsYax3BDmTlkFOmDe6QQTXTZfirP/yQt23esCh+9iezNns7vR4i5f+zR5QUsIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
	b=usDPDNzx91+INFO1v/FO7PPA+FkFDCa7vdCNaLSPaFSGmvSCTHUFXIrFh80JVDvhZb58
	 5VhNCr7bxdi05A7CCKILuP1NCGT7R8kp3RD0FXg08TnNrvXcBlDvklyUQbntoqJGhVLFH
	 UkU+9/FJflNkua1kH9mryv58R+0jG6v+1AxbjjOYuzWeXq7dHT4QdnVJZ/I6Xqvsql36/
	 kgQX/1I4yTfy43CiRha6J4h8CTzty4IydLTf0Jx68oT2JSYwOdD5uEnG3+xSj26spNhRG
	 aFfU2+ZI1EySIlX2HJ5VovM5H8SYD9HbF0Hcj5p8XcpxoNsg7eSpXqBYSapChrnK+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4TDdETZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkecbTrV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81550606A691
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81550606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4TDdETZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkecbTrV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXsP2144152
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=; b=L4TDdETZLyga7bNU
	619cxHXJeDfGRFUReIGrPshWjX7NK6nYB+eTQBdrlujwZlNNcqxjaBAvNVpshgv3
	Kwy/zgB4Rm4imNhCkq9BFdhE2sJOaafX6jVRjxuFQYi5UfrH3RqVKzskI3QDJxMp
	326ZqUGp2omK7hrs6+P6NHdHH/jOZZZVMmZzCFOlbZvVUgdbc2RKs68Yy2fN+L0J
	zU93OoDwoD6XzmGR1luIr3AsDknwEgVZ3bJ+x5OZodIKuSTG0MyZBDd1hpC4C7AF
	K9zQzXrdrkxs8nD1dUlKYyiM9DLyEcTHPzfug4g6sirovUOjNSvwudvjJbiwg/Hp
	UZTy1Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1er1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 23:06:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so519432685a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635199; x=1798239999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
        b=EkecbTrV5JqCtYdtWDO1iPuvFePiTL7xZjRih1/QiAyW4fVaswW2BW4tNYojQcEaxB
         Pwc/PQhWDSpRX8Ti/YPC4tM7Aw+qaFxQuiPp+XKxMJT0vm02MVCgmQNEon9RyJybkJGH
         hHsBR4ys87aq1nGiYyRfV7YM1ooqUnc0gdGRtk2dKTWfu5iJ39S3qvavbyduKzRzfdx6
         71v0XXgC33WXhqA3Gq9nJTBp4R2nCj7mVoayswITYC0Rxs1Rz3BIyRgz/j2rO1BdBDs1
         SxJ2goyluHTYExjeleqD0w4tobRKzLPBtqweFD8oEDwJtDvMJyjUe6JvMNHRCUOLg26R
         ZxXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635199; x=1798239999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
        b=FyvSWyr3BMXvr0JDo0HAMVKV4AcMk7HDv0CIq2cqeHL/nrqk6ByMJo460NAF+0WOaD
         lk3FOf0ALmQXwYO/Z+G7X5XN3ZBaTvrY1SItocIdakSPygaaIytjbcXFpmVT0bSpID3y
         phDC83NEnSuUBKMoqS9Y7yzVPFYG9UldLOhGq/V11GFVm6m9gXh1v/eS64E3fXmtJCvv
         U2+zJry2iukMH+FuuaaTWi/QhJ3A6cUWgRSQlzdv0sg6bbTx4hXaWgNaLl4v4UXUqNNp
         mN/3frr8HdRxT7dIrpm+/cGpC4/coJEpNnSzd0gDNriIuk5mVtDMgg6/9Aj/NjiksI71
         DW7A==
X-Forwarded-Encrypted: i=1; AL+hErGLVp9f3u34cVLh6LByyqnPdskVec+G7NzV2UrvPJhfD5xs673hFZs9lG5h6LutXheVRn0ITQF7fZW8@vger.kernel.org
X-Gm-Message-State: AB4q+uF17Z49ZLateKK74IPRTxRMUZ8Ha7X7m6jSYtAb1ar27Mm8Aek9
	AViuGo3nkvwWSGkjyXCdDWSRKV2KNO3PnSdVFQF9XtjMfHV9Kq25JsSV0fTL+srYkL159vndRrO
	ZGCWlpRDVhdqAgkSTECPnFMDNMD2xsGMFNEmwdzApwa4SRxYKyy0iY9dnuMH3giWA
X-Gm-Gg: AZFdTZcg+nem+6gHYcy6zVKP+iXLRPYddA2CA88YcJTCGVOEo4J2sr+Yavxg0BCJoux
	f6F3TuqKTD3YwxIgARjuxHQIia8WSRHbz5hYUsABx6cyzykVvVoGxvre8vgRRScVaBLtpbl9dXi
	dNnmWyKFVCSsguDpNmNPxC915aYyIOZdFfAxKHGjeKjwajgLmjbAA40Wz6Mf9V/pwHrurK6grCf
	IjQaXMhYAsG8JfFREbZlF5+sPLBXs2nN1aJTTQpkDMl0hGl96LfB8mlGF3oejd+ZiFxIQvLzXAw
	GjLyBWzrVZ2QvCx+kxvW/+UP8V3+jZKS/qxumQpn7hNHzOAJ5F9tBTXhHMjRS/8qx2SrJ6p+ciK
	SJhBF4buTMPoat3knJENkgk96yRVuS8FkSpunrURa7N8O49frD4x9wU81x4xXbPaucHwCOrdnuO
	iNG3Ci15fSiev/yx0hXuP/Wu/stzr4uK2eRr98cK8XyfkTwtHydaxq0mQjAYOoNONdjnCfceOu
X-Received: by 2002:a05:620a:458d:b0:947:832b:5527 with SMTP id af79cd13be357-951e03c0569mr5924485a.42.1797635198631;
        Fri, 18 Dec 2026 15:06:38 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:947:832b:5527 with SMTP id af79cd13be357-951e03c0569mr5912085a.42.1797635197939;
        Fri, 18 Dec 2026 15:06:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:59 +0200
Subject: [PATCH v16 15/70] dt-bindings: soc: qcom: cpr3: add the CPRh
 controllers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-15-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13905;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dUJ/PVJd1G1ZCOEJV4/0HFRJDarAw+9q+w3ofXf5llE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwlYfhIBiKYBzj44bUJ0p9rpUsCuIO0dP+SJ
 XL57PeVE4yJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1bqMCACs016sdLhgAEtYAc3k/QBem5oYcjqLGpKVXorOVSuq5G2yVichtWbm7BDmeCP38qVMGsJ
 jLV+ah4KcRhVqqO+QEULMLRMD1Vo1vGYHUZLvv8FqPUk636Wf1EADFnTkYBEm+ejLWvnqXEQtjn
 uvH0Xw5f9Jm4z1NmbqiHgDUgbv6i/KhHYV88VYpijbY3bxB124y/M6F/899OTVPqhUWKHFXPlX2
 gtQ9fE60YlAP1eBZYkjzGppRNdn+SSnJYmReXvJ6+0rE5HE/ggoV6Lg6qAUVvj7SdE13Oi09I36
 R927C8cCgY7qajf5ir6zZ6WvVCLphAPmoLmXiEillHqVInD4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc7f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=tVI0ZWmoAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=xfd6lCCTELonq6WQ9NcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: ocj9s17r91vwBHxbINkn5USH67ZjvySG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8fhRstxdPvke
 4EbCWDX6rhIqQLfhqh/osSRNLFn5m8HefnS+7U+6ydJyOsqdHIM4H9IP5ErKsvR+t5X15oiyB5X
 sCxWysrxva0R/+Jv9Db4WN41hsU30E4ysFOeD3EDoOi9SbcGgEhxuT5O2zKzmfcwt9WGYL4GrBm
 WkNfyH4jVqH+aIv7tyDg5ZY8msTaVSB7cWhVwrG4vJOi4BidXNWIOcxOqVo2iYiPh5LY68ZxXeR
 GgjTlMnsgiz9LZj1oHN4Eb/1FdqyOi8mBS2MR/bIPMMJ1oD+kg/rzHJBSUTl1mHOMM6jvAmvi0j
 Cpv5pIfQDa/lXOtbAme0Lbz+Te9OUuhphc0SVv00aBvvWv7SKG+AAjcmA0AYRU8QQcX0Ujve5k+
 7FnX0hnWuYAQUnEIbCmXvQhglTy4iA99rWZuoVsaIuGz11AB4g+G5KbG9rxQMUXRaDNR3GRr3+Z
 Yz8sa0mu+APdl2cx5Sg==
X-Proofpoint-ORIG-GUID: ocj9s17r91vwBHxbINkn5USH67ZjvySG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9F3AmdBcDiSh
 JtfOKkIf2l16FWp0rLM9yeSv91gvOOjPjK2lAZTJo0bt0EG/86NvahdZDu+jeWD4qWRxkQjve+L
 EBHUsLVqS83Jb4iO9WrzADFHSSUZ6JU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

The CPU clusters of MSM8998, SDM630 and SDM660 are supplied through
CPR-Hardened (CPRh) controllers, which run the voltage closed loop in
hardware on behalf of the Operating State Manager. Nothing describes
them yet.

Add a schema for them, with the fuse cells of each SoC. It is named
after the CPR3 generation, so that the CPR3 and CPR4 controllers of
MSM8996, MSM8998 and SDM630 can join it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: Make binding check pass, some other changes]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: CPRh SoC compatibles only, no qcom,cprh fallback, allow a child
 OPP table, add the SDM630 and SDM660 cells and the MSM8998
 force-highest-corner and split offset cells, drop the unused qcom,acc,
 drop qcom,opp-fuse-level from the example]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 375 +++++++++++++++++++++
 1 file changed, 375 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
new file mode 100644
index 000000000000..cc26bddd0b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -0,0 +1,375 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,cpr3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v3+
+
+description:
+  CPR (Core Power Reduction) is a technology to reduce core power of a CPU
+  (or another device). Each OPP of a device corresponds to a "corner" that
+  has a range of valid voltages for a particular frequency.
+  The CPR monitors dynamic factors such as temperature, etc. and suggests
+  or (in the CPR-hardened case) applies voltage adjustments to save power
+  and meet silicon characteristic requirements for a given chip unit.
+
+maintainers:
+  - Konrad Dybcio <konradybcio@kernel.org>
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-cprh
+      - qcom,sdm630-cprh
+      - qcom,sdm660-cprh
+
+  reg:
+    items:
+      - description: Register space of the CPR controller0
+      - description: Register space of the CPR controller1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPR reference clock
+
+  vdd-supply:
+    description: Autonomous Phase Control (APC) or other power supply
+
+  '#power-domain-cells':
+    const: 1
+
+  nvmem-cells:
+    description: Cells containing the fuse corners and revision data
+    minItems: 6
+    maxItems: 40
+
+  nvmem-cell-names:
+    minItems: 6
+    maxItems: 40
+
+  operating-points-v2: true
+
+  power-domains:
+    maxItems: 1
+
+patternProperties:
+  '^opp-table(-[a-z0-9]+)?$':
+    type: object
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - operating-points-v2
+  - "#power-domain-cells"
+  - nvmem-cells
+  - nvmem-cell-names
+
+additionalProperties: false
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8998-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_force_highest_corner
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset2_msb
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sdm630-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset3
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sdm660-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    cpus {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        cpu@0 {
+            compatible = "qcom,kryo280";
+            device_type = "cpu";
+            reg = <0x0 0x0>;
+            operating-points-v2 = <&cpu0_opp_table>;
+            power-domains = <&apc_cprh 0>;
+            power-domain-names = "perf";
+        };
+
+        cpu@100 {
+            compatible = "qcom,kryo280";
+            device_type = "cpu";
+            reg = <0x0 0x100>;
+            operating-points-v2 = <&cpu4_opp_table>;
+            power-domains = <&apc_cprh 1>;
+            power-domain-names = "perf";
+        };
+    };
+
+    cpu0_opp_table: opp-table-cpu0 {
+        compatible = "operating-points-v2";
+        opp-shared;
+
+        opp-1843200000 {
+            opp-hz = /bits/ 64 <1843200000>;
+            required-opps = <&cprh_opp3>;
+        };
+
+        opp-1094400000 {
+            opp-hz = /bits/ 64 <1094400000>;
+            required-opps = <&cprh_opp2>;
+        };
+
+        opp-300000000 {
+            opp-hz = /bits/ 64 <300000000>;
+            required-opps = <&cprh_opp1>;
+        };
+    };
+
+    cpu4_opp_table: opp-table-cpu4 {
+        compatible = "operating-points-v2";
+        opp-shared;
+
+        opp-2208000000 {
+            opp-hz = /bits/ 64 <2208000000>;
+            required-opps = <&cprh_opp3>;
+        };
+
+        opp-1113600000 {
+            opp-hz = /bits/ 64 <1113600000>;
+            required-opps = <&cprh_opp2>;
+        };
+
+        opp-300000000 {
+            opp-hz = /bits/ 64 <300000000>;
+            required-opps = <&cprh_opp1>;
+        };
+    };
+
+    cprh_opp_table: opp-table-cprh {
+        compatible = "operating-points-v2";
+
+        cprh_opp1: opp-1 {
+            opp-level = <1>;
+        };
+
+        cprh_opp2: opp-2 {
+            opp-level = <2>;
+        };
+
+        cprh_opp3: opp-3 {
+            opp-level = <3>;
+        };
+    };
+
+    apc_cprh: power-controller@179c8000 {
+        compatible = "qcom,msm8998-cprh";
+        reg = <0x0179c8000 0x4000>, <0x0179c4000 0x4000>;
+        clocks = <&gcc GCC_HMSS_RBCPR_CLK>;
+
+        operating-points-v2 = <&cprh_opp_table>;
+        #power-domain-cells = <1>;
+
+        nvmem-cells = <&cpr_efuse_speedbin>,
+                      <&cpr_fuse_revision>,
+                      <&cpr_force_highest_corner>,
+                      <&cpr_quot0_pwrcl>,
+                      <&cpr_quot1_pwrcl>,
+                      <&cpr_quot2_pwrcl>,
+                      <&cpr_quot3_pwrcl>,
+                      <&cpr_quot_offset1_pwrcl>,
+                      <&cpr_quot_offset2_pwrcl>,
+                      <&cpr_quot_offset3_pwrcl>,
+                      <&cpr_init_voltage0_pwrcl>,
+                      <&cpr_init_voltage1_pwrcl>,
+                      <&cpr_init_voltage2_pwrcl>,
+                      <&cpr_init_voltage3_pwrcl>,
+                      <&cpr_ro_sel0_pwrcl>,
+                      <&cpr_ro_sel1_pwrcl>,
+                      <&cpr_ro_sel2_pwrcl>,
+                      <&cpr_ro_sel3_pwrcl>,
+                      <&cpr_quot0_perfcl>,
+                      <&cpr_quot1_perfcl>,
+                      <&cpr_quot2_perfcl>,
+                      <&cpr_quot3_perfcl>,
+                      <&cpr_quot_offset1_perfcl>,
+                      <&cpr_quot_offset1_perfcl_msb>,
+                      <&cpr_quot_offset2_perfcl>,
+                      <&cpr_quot_offset3_perfcl>,
+                      <&cpr_init_voltage0_perfcl>,
+                      <&cpr_init_voltage1_perfcl>,
+                      <&cpr_init_voltage2_perfcl>,
+                      <&cpr_init_voltage3_perfcl>,
+                      <&cpr_ro_sel0_perfcl>,
+                      <&cpr_ro_sel1_perfcl>,
+                      <&cpr_ro_sel2_perfcl>,
+                      <&cpr_ro_sel3_perfcl>;
+        nvmem-cell-names = "cpr_speed_bin",
+                           "cpr_fuse_revision",
+                           "cpr_force_highest_corner",
+                           "cpr0_quotient1",
+                           "cpr0_quotient2",
+                           "cpr0_quotient3",
+                           "cpr0_quotient4",
+                           "cpr0_quotient_offset2",
+                           "cpr0_quotient_offset3",
+                           "cpr0_quotient_offset4",
+                           "cpr0_init_voltage1",
+                           "cpr0_init_voltage2",
+                           "cpr0_init_voltage3",
+                           "cpr0_init_voltage4",
+                           "cpr0_ring_osc1",
+                           "cpr0_ring_osc2",
+                           "cpr0_ring_osc3",
+                           "cpr0_ring_osc4",
+                           "cpr1_quotient1",
+                           "cpr1_quotient2",
+                           "cpr1_quotient3",
+                           "cpr1_quotient4",
+                           "cpr1_quotient_offset2",
+                           "cpr1_quotient_offset2_msb",
+                           "cpr1_quotient_offset3",
+                           "cpr1_quotient_offset4",
+                           "cpr1_init_voltage1",
+                           "cpr1_init_voltage2",
+                           "cpr1_init_voltage3",
+                           "cpr1_init_voltage4",
+                           "cpr1_ring_osc1",
+                           "cpr1_ring_osc2",
+                           "cpr1_ring_osc3",
+                           "cpr1_ring_osc4";
+    };
+...

-- 
2.47.3

