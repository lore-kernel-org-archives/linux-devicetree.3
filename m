Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599346;
	b=PGwTcstpARhmHK7woFfVuVNt5EXe3fio8WQ7O0VAeZuEc7pNZDGtkDRF3sQ3BRpAJJ9Y
	 1sFRvcX8I4z3gC1iRgDJ8e95PPaE3mUSE+2OpUUjHfd7RGusNBD0Fj3zMA17rN502K2uU
	 6wh3mTOn2pMMuKhX0ALcfkpODDaV/VTH3xDfc0W/X+zsSdSqYk7zohkCTwmp5haX3VXB1
	 SHtWE1hR/6s4w4L31moO5sv20J9ab9b3pmMo/w0CPpqhbLzUQHTYOkR8Thh94duRCBI30
	 ZegCuCDlkZIpFAw+cQ051PCqi58hBXhnQ3FrZmnG84CJbwiawlyq70C3BcYziSwwvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
	b=1Aa3+R7lycmfQTvNJHbb2xphdojpSeHA5HvZbiPMKkvZMFtc2YXIn2N577BSJrVmZnh0
	 DcxZABWLLABrxYgshmahtVU3+R70rNwVFUAlySgPbnvEDdAxcAzUvko90C0BmCK+pT+7p
	 wKnwG6EbSrfBBBSx9BkpnfvqgoOLA2A2QLbvt5j44eQsQcpZznLXgfjiymnIm1OESg3J7
	 j8tGXRzuv+tgEWDfUxnJ0Ck7PemsVHmq9y5PfOXBkOm6k2H7r8g3MmO7I2EEhsId4yzwp
	 LpQ1z70ABcxQe+7KQaZAjWGFAl3Z56rZeSeRJO/eEllG3DemO3J3SFxTGNQov84hgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA331606A6AD
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA331606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkVl3727298
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=TTv3PGcAIcxPgFM6
	hJtb5AQIWiquDK0+VnpKhYmUbOsgaosrKkUYD78qxFIEKKNRWtMaG5j2rcMr5cVO
	pmLAgvf9zqnUsTQjXIEutVWYiQEE2eE6ywpZvzT1Ag6Qv7JkDVtZ7kqSCryp/EIl
	veKouwVUbKbGBprso5HDd2OHfXELUciEswBVTXMmfi5HwPLB3JsF74+AdYEpENsI
	dMfLCLziJKai4zUDkbNxvHkUySfzq2zZ+WJLRza6Q2m94shAdsdJ8P5tqbwEZ8/a
	RFR3Xe8nC7cmJYe6iOQfXqoNRqufmq6W4WHCU68Dnp64zAQ6f9xXgUJGycVgOnSv
	jAJ1gg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9ken-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:03 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso1218404b3a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599343; x=1798204143; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=MEYdxBIln9JiTA+Cu6F/uzSMMwV3vzYsKi9bROVCYzqFPhpBce/j7CbNB2rc9Y77FV
         mTQ7/KolU6Ly/D/0/GIMORejjjgfaRwKR/gpDV8qR74RpSWDLBteMG1761ujvyKbS4kL
         smWVAfvhZFHflhLDc2YFESSnVLOWXNTiwHXN2bfbhDYv/NryMA7lJYAIIFzRJ0DH+L+Y
         K0Q9EESJpJZMhYaaV+nPLKsXKVlSRolc/s+8nY91lZ3cVQf7R4/ArCgJeYoev/DmiqOh
         sOko4E6pi6R/4eOyjUkBChcj0wqa5JUyPbhUuK0ZEUcPB7KfIn83ByjqLWI/fSQttZdw
         6nMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599343; x=1798204143;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=AgIZBb13X3oSi5mXdawHnN6+01kvF5w5rD7kfHkLWOwNW372SNlL2cQRy9EHASSbic
         pvcwqh2PcBiInFnB5VRHUBBDbEUbh+bdxEzAc97addpkam7X2krBQqnapmVoBccmXEKL
         LD+n6qNAAypyYFhh/oXnYHsM+xynInqmk91xHUm+x/3Zhp8Pp+4aBdefz6uzb6wQdM3J
         98DumLzRbZVPB1h4k4UTEDXos6Z6GFYBxffe78Gan93NW2k1uIkVunFtReEnXAaBC0Hs
         bEpyHSTFeBIGlBoDEie/azYp8y2RcPVS+t2fTSzXxbZHhPVplOKM182rtZRId3zfTkB1
         VDtg==
X-Forwarded-Encrypted: i=1; AL+hErGrJlXcKbFas25GBv/ZraDxDX2zBvQRcQdbEQc+jgeS4AzB6EGXUnC/1dG4y47qUP4DVXZH6hSpXdya@vger.kernel.org
X-Gm-Message-State: AB4q+uGFXR9WWZmZYWPUBy0+nDbqmyR8a5qbV7zNazDsASh6/ZRzxWSU
	qPcZvKE6WGaj3Fvlhydb+9Njs7o9GipFACNYVvWNXzlwteiTRdEmPhzdXwCEXXm8tPkFOKyXzYu
	vy2rqCEMAnZm7QxRyLI9M3CJM+JpK3wkpnVhw0RGz6qkv4eqWN9ZGvUDr981vmjfedBTyJmO1
X-Gm-Gg: AZFdTZdMEWRT46Xrvvx3J7HEqkR1Hv2Q1q+dY8kmaEw0LKGdpqT1zfazSpihvfUYhVD
	8NCCpmB5q4iPmf0N9VOpIHNwdEqei3sdRachNYO/1seawe8KK5Nc5i0hDR+KzePAE0fBIj+Ah7U
	pqu7WFsAOR/6HVitx3GvBYjhGPYHFtZXpqzfaxCG/p4f7CNHS6RZRVAQ4TM+Oe/2R3GnJO09td0
	OZzHMukKG/C7iW8nsM6R0TncQ3rhIh0NBNE6Br2F1YsIsJMB0bUfK/Hkn3ndv43BRFpDRU6ae75
	R3QcDkrFcxXWc8oJDstbPb0lmJYXEO0MGqp6bh7C7D6mwNmAB9WnZck/W8pqbSR4XpgmjXrbsyB
	tsWEv81IKhyteXaKa9DDuqv4QGIo2DSCKXRuYIjBni94uRQT8Ulg7DEFRJCDTPDAW4/3/FOqRd5
	sycZzxtO7hjPU=
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690501b3a.18.1797599343244;
        Fri, 18 Dec 2026 05:09:03 -0800 (PST)
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690446b3a.18.1797599342712;
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:33 +0530
Subject: [PATCH v7 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261218-nord-drv-dt-v7-2-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=ktYvlONEOnHJekbw6eL2Dv+2Xr7L3NK4AhFLqU800fYxCCmJZCheKst5E/jMPXJ87FSm27prY
 GqurG3GcY1tDwPxVx5cbYhAy9HlGuJi2vDrISAB23Lax4N4qn7ID1LQ
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6kwSSjfpX6KF
 wDginUhrJZwRMLZQN+SdssqO9VOZrtw3ujk8RTypIwKCrhT4h/u2a7lhT6f+9BfsvrsNgHYV1G+
 mbZFSKa/T7urBhslF9bu/b3nd4HZ2Uhv9QFFHK+KZ0jbvZaq62vBQs7ndeZObtzoqcKgO5q9SQC
 jbA5e140OUPGY1PyB8cmckODJtVkAxHOjrFVvSna0I6NZtAhlEfmnEie3IvdfbK4ArSk/a/jODQ
 P8YsmCIGGEbYeZB9WAoOA0paUTMTWmwX5Es9Xm0J2EB8SbGiD3BxPGxnA44C/tN27hAROOZvHZA
 HKrBmp8EQ0l3K7/VFg7Lr2d7lKRebaFeSWaK+o+9Twnh1jaNHnc2epLFYcgsdFd9GMNsJ0Qnpv1
 ZsbW3wBi5viNQum8ZKGH5chZUTNFyWruoVt6ANcLO/3iNUPYu2rz/z8jAXXXWGZj1KHKxeuuD/q
 yA/RF90Dw9VdRiPBp0g==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253070 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: qmGS7CJ0XkG8KGSRtt8cLBMKTsHSxS5I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7cCa6ztisM6B
 2BkOec4zGx7VHs2oKyByGzmKoCFLZkWccqTx9ZoB2t92j/nHikZeljal9B3GpWK/sw7iHnAHoBY
 la/meo/ZtF/axKa5o54jGZ0FB2AgYu0=
X-Proofpoint-GUID: qmGS7CJ0XkG8KGSRtt8cLBMKTsHSxS5I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

