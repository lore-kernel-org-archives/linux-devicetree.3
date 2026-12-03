Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294235;
	b=0mW+AbPEzIQ8f1YU434/7IfAnJkS9kZWx8DtXt4hk7TxqgnI0sEdwyE7MdI3Sb4WslWE
	 +MCLFoRdQWp+GwNVyhSSAFTqvN9pseuB+4D57wiseQQ5gx2C0X8j8Px3GIwonZ/Vgjm9t
	 nmSTZ2JErrIm1H5xl2rKsBxgWwkEuVqBL4YsuXEM7MkoulpwIQXStoKLXCdQhnPt1XCu4
	 HkN3s5d3foqDWECadJiu8b1pmrltty+57Nw9b4WtXE3uJoSQxNDNGu7V//LxcOcpY3p5V
	 v3RXlZhdEHQesO/Mp9ZSAYC58RdSqDATsHC7W2qYt2V4jQYplLnLUSSQlYXjifQI+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
	b=fyOjluk0sLUA/CRZuWELo//vY39deEifE5Y4lhlIyiJLBeX1RWNF/So5kASE3EZQChdX
	 lEgylneHICF2iEl4ebhZiUTrFybrstYnw7q6sUP9YYUxB+kQEHdX7o3muV/EeantODVCO
	 LtnhF2iH3kft9nYORUB3qQhCXqqr3+YNmCVHfciGij2v9rXABmkR/h5wEiFjiXzRLxp2q
	 0k4d95loJ6yHeRNHoyzmSv2mjzFbnipUIbKjieydx4NwYHqEQxPhnmVgRbKWB+vg/h28U
	 UTm3R/3xn1cKjv/Ob7ro+fck3lRr4HzAvliZiWMspX3ogZ8iWQt1c1XLBsR2PjxPXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFj1poCx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D29606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D29606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFj1poCx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFwSU3964857
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 10:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=; b=Th6XhCMnTRBljtFp
	g+/oipY3iNjMy9LdQjO9ar0Df8iBJeuWCBWf9eYv8hc2MUFowv6T+/voJ/irAu4m
	Wut4el+O3OrTskHHHREz5611nIDTXTiC+dkmcVC+Q9ch5xktE9Hsp24kaPbscmVZ
	LzcRZIBXxUvHn8cEoTsSyIhMnq7DUD4i8FO7Kt0idbhIaxLbwfqRvWOQvpiIyujq
	do9Uk/+QHcV1YSDt1IFNu1VQ1ozuIza+xTOCveUe0ALH3VAMgz+QRxPOd+lhf15d
	2J/2lsPBZIf8kQ/7+vNkbmEI5IKykAapJbVg+/RL1Iw1h7z1fLog756MIa3zYPtk
	kpv7cw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:37:14 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a08903566dso663226b3a.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294233; x=1796899033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=TFj1poCxF2mEN1RlXB9T2y1Uu7kzSNbtD1FJHLPSJTMB6MIE7dcSEAHY4D8gLnfwCR
         NWwAN/wo0Ng2AU81KFTN8SwK4gyUROcZJJzNMFvZWV/fn81f/LUQWLztMmh/iykWJLoh
         mP1gOsyHxMpSe3d4IE97ZwIo4LxG9ZyPQK7YYbhch3p5w8/VGW0K8JJenAaY/bt/lkOz
         BW5IhVBLviBxdEpk6Fv1Ay5CbK4wRvcZn2O8Vh37pR7PJ09Y0HZ8u8Fq6AzMfeVrOIpm
         rDRSheAWkQW1JahanVpQiEN+ODv/B5SWBsIs6P7m5hDmFvFFBXStn+HmlwHcm4vGzOEY
         XikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294233; x=1796899033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=c2rtveF9ZKoQpSETOWu3OgFDRpa3WmZZ5UGEl7gxZN8dDX2ZWFPoUyg+g5kANt5IaW
         9DXzxAWKmkfBjf85yIvOlSVHIaYKrucWk/NxqR38RujghKErw84mEf8rgbh1QNxIrSVV
         fww5+zslC6O60Zh7MnQGAp2C3YL4snXo81pThfpfY0oHFPCE0oXE7yVW6YeSYnW79qNg
         zzJ+O9Np/KLBz0yv2P2id1GdA5kdBz/cseFz3l8zmhZEG/9SIkfHMkeJ/cHAvND9t4ux
         PZCkjmd4gDcJHOWJmFJKpjhOb5/4NogCul9+c2yeEaecFNI1jq47lHbL5ekVwGiEL4eO
         JbCg==
X-Forwarded-Encrypted: i=1; AL+hErHyJSM+6MstyeRqqiylazNovysTaLHHf0iNAOBR3vasTz5T75ejPvlRCz7tJP053oaDIHLLallWlBHn@vger.kernel.org
X-Gm-Message-State: APuU4Z8cc0Y90IxBFcyoM/qTg4hkWJsXLQ1pT1JInZ7rruaFnsupTapg
	XhskoykD0Siifr3nxT6tq+vFit33cvdXkueGxS0TqY6PZhkUoTEReTZYuGWEXPcYiiipoQt9sZm
	8My/IMYLIVDAtSMr7NMJom4EABLDethBa75OIqGTnYRiN7cSh++t20w6ct8Gxmdxq
X-Gm-Gg: AZFdTZcA3jhbHVXMBI3i4nigbd7MKcxX0hWBdXG3yCxJga9IZCeDuB8tZViL69n2IaW
	t6kXSR9f664S+VEAT8glmXD5ZNhbtEY8Zduba4RDtdYcMlEBecfdwmZNZgpakEVD+DS05NWd8yV
	AjhWcoq5Hj8oAHi+kW0384SkvwXYApEawhl9LHPrNdb4xajX/wmduY8LISXzl2uSxOQdiweGgE4
	zqIg1sdignHKOUxWEDi1f6YP8wYGG9L7S1GyhMTPUJBE5E4wGo4XBOe7GX00fLOt7UdfIpF5Cgo
	gVdno6WmuXFmb5dksbgCZ4IlCx8pVzHm+D8CAIt+B1Ua91H2PtFL3/LlXMM9vwhk10vfmwoVC+M
	Kq2Wh/B0/Eku5sBD/FLQemTmNNEqf4TWHh+oz1f5a1yjGbKvyadATf3dhsk+Xe2008i/iVvT+/u
	Gm
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240879637.22.1796294233413;
        Thu, 03 Dec 2026 02:37:13 -0800 (PST)
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240857637.22.1796294232931;
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:14 +0530
Subject: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1016;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XpmlXHAXMBqmX1oiOMHmWG9k7h7oWVdLII7Kj4Y9tE8=;
 b=8mKe0a+59kyNsJmMQpACa9Wn/y0qge+D+UxB8FhAd3/3jZ2sYDFyQ0jhs/vZlE9/r697+07cr
 eA1jNC1b/FIAFJBqLY6ktL6vuvd1tV4WBe0C9V4jL1zXe27IRmlK6f1
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11465a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXyceZmFcGVcGo
 W6a6SGzAxkAO05UJXVS8ISsUVYvBglM3cBEK5S24CXpOz9ITlwVlEukgc9jxw5YbU0rgAWjRryf
 nn9Oq2jshZ16H6Il4eUb/fv3QFcwchAe1fnxtOyTioMONYNsw6lzLvwMGko7x76aogdDZiXot1Z
 bqiX/OTibDZ5nGl6zMtwqPdgAQFcz67cZcGh9X6axVQeXCwhOIcnCHIBz3n3iDTYfl/Ion3LJwz
 VfZkE4PmmKoJkBofvL5zGD3YvreuDkH8em5b2tR4MgsUHFko/jaXLDEVacquF4zkHCaj6IdlMnH
 L4+QuZcSmVIsl/Uy/lQsDqBmqxlbnR2d3VNRTTynBRqDw+mCSuOLP7+DqKovWNUnfEN4BmOX8ZB
 LlKZSB/RBpMuY2UnuoleLrSlkm12TFmcw89bOi8kNT1Dg/xH3tlPVghVYCIzUnULX/8BTHX9e5v
 JSJFOVU5Tz2ScZCr2Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX+JafKmpVQjq+
 8qtaJSr9Lj7Vw8wYbENZiduV0ta/0zNC3xh1Rbh8/WSTHC+VGMHsJUWlarmi0ug49zvDa9kmuR0
 oSWAdkAwf0I690BQCzXYdy55TijMY58=
X-Proofpoint-ORIG-GUID: oxKsSQ4X1lACRuVBSGPKY9INuItjO6v1
X-Proofpoint-GUID: oxKsSQ4X1lACRuVBSGPKY9INuItjO6v1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added DSPP blocks
 - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

