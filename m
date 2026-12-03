Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294217;
	b=dJQAKSCOY5FAH/8BBEG9jv3bSm/5ZHa4NJWZj8W9rRVMWFE9dmROkbWayMzhRvECctUh
	 V4gUZvpIfPXGZW2P5aj/S0kBNtpv6HYUGggOirDzCR3BPjeKTcUcoalbK8k9idlBI5bXU
	 ZvkSyh9F6sZwakAVmB6IIBNKPO54ydzZdnYlQHHwP564gQGIVnxThZcba1k0RZrGIqlVN
	 4oWZRzhYKy7ubjWM4vDf5cU0m06tp1DflsOoct4tFebA/LUxQUYWNQc4CKXZgLDygWrxN
	 k+XvHPAfznS2k+h1NbNmXN6oA4f8qmm9iDTTLV/OrO+dwN51P2/K4X2jdy2UQ86mvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
	b=jSEVvlQFQ5L8LTbzVuMyAKAgdOxF2JC4wzH2x4dKHFIqhWTrAIDBmB35AQ5OC1TKV24a
	 4t0sELttYBFHI/JUL7cKmX28ylFG3ntTO8KLvQx/SPQa8IeGrGDbbPM3REDdW+ZXkBjEh
	 qI12C6jQV+zhQOBIGIgYj8fZj31PC1UUpxgFcW1+YNPh7y8GsyuzJlD7JkUhqq27rYzyw
	 FYnL/47q3riNu2h6m3mGf355ID1SM2n55H5w27siy0St+t1WdYWbWYVhSkq1xFBNuqMWe
	 V6ohZL5npZth4oJnj2KuKplw8xH/CUMEFNuPSztHMgMC09YNYd4CVKhDMb8Qjd4+JOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6B4606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGCgg1873718
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 10:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=; b=QdxrF85sXxP/ANeE
	rKMCx+62k3+O+jwhrv3wD3YmGIwm229FctXwykqqvHYY2sx6oYQzW+v2tmMf+zAM
	UkwHo5GOsX0wPrx2+gDa6w6J6flVx4GdYe8xLa8mTV32Fp3x5gPBtLfpGlNN6Jlu
	2qzYOTpdJsSkSZDEzd81Vy4P2pszRQtxtDqK03DLJNygWVqII7/h/FAArC0SGDD+
	jzHM4TQBph6HZsMaFeHJL8pzlmeQQBAfHafYP9pKaRZMP7fX26QAxgudGWoVNb7C
	HdmZbJTX47jjYZcGafvp+WegUR1Ss+wFXNAbvXBYUXMXVs/ewKLef9pvs+IfyIWM
	S+ONrA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28y9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:36:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cddf142187aso7907864a12.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294216; x=1796899016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=Lrqx6PfBhXYcOlahEgosxyA6LiA//vZTFKNwY2wwzVcrfqitLTYDh2bK4Av09XQkps
         PUH+peAVSjV0P/5arFOvIDIoOiExORmAQNKAkctc837JAu3UpMxRJxtplDY9LPYSxYAd
         56TL6lSb6jwThwy1KWiYHB44gnTRwpNKd1UwHucDPqw2BJVSigyUO9uaD2MQpr9XgX8A
         DhhJ1qS0PB7xDyLVjNJ7tTr7OJ3M1F/ctL3J5djSB+8HE+Tx9n7lP7dRXh4GxB4jylQZ
         ygwbL6Kn7rE/kACCB/x5ij1SFi9sSMdt2paI+8dYL5BFGyyAPIfueDeXIgXVoFxSn28G
         mPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294216; x=1796899016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=oDpKnAeVpymy1pEKO0xOlsVAELP9JemT1j0l0VG/h19tgWEEIxyir7PfmoElJQD4PS
         PF0R8nEmOLZ8/AUxkPhJcJ1gYWwfFWoPKONBeqbbAQES6P3jh+lXYNzb+z2eTH51wVBG
         CUtOP+MNE0K96soUGrbH4n6mW1LEai2jZD5bfLgwC0Q/CJw7wB6geOxbDgvBWda9ZhBP
         tY4K4JlnuzEPSKmMCkQPgfZ0kR9mScuffnQcGRK9x6a8S+970EakB6R1JAAWT7Q0ksT4
         HRouWUvahJEh2Mj4k+CkEC3pCCnumdAXzLOWn3SxbRwtfpe/+QfKC9jcXZ17JbyIC96A
         RtkQ==
X-Forwarded-Encrypted: i=1; AL+hErE8tm5J4BKJkKfz7tH/99TNH3oj9zkII7xUkAu9tZJ5qK7j6JiPQuYqA7RW2Dag4iQ5t7bP1zxiY70n@vger.kernel.org
X-Gm-Message-State: APuU4Z/cmtEutTN52+hN2VUW7qHB4onrMgb+pkzdoXAhWHB2PrR1lNX9
	3eZYk2gT4yEy/bu4i1k0w+CZrf9qirWm+O9q5Y+mpYyW9HeqaN0ZiQ1MRiQ10kiUt31/RuMe54B
	OF/1Ff8zVEbmDbGveeJ3rWRKc3UmZRugmYFJdRFBWTw0SYtTZ+t9DGwkAQ034YWNC
X-Gm-Gg: AZFdTZcSLQhT/nduS6GflIreFOoaeVvWKggRb0hLVJ6zgGT8LfgqmosxlxUN4bEXYVX
	4d7oM3n2x7/M20LunmIGYDarrTOnZ9zGLjn7Rz40HSbIzmhr1OBeGxlhikE70SkKvmOZm6w/pe+
	fznYQqw+LMuWYW8gAUOkMSG9Szq6GwrrkA/4jvXVFHHt/uRWU81Q22K+CRsIe+IkxCAt1eVxo92
	XIBE5Pxcye6RQd6AgVyXSBpAG6m2dWXJ4GdR9X3trjGfeHd5mb4a6lOFOHW9evHmYGjLTeiSpKv
	MmvXlMCVbBKQb/hFJhV1p1dTGVwwf+LQIJlHZLzRRrEHCoH3Ea4QwXLtAWjOJ/e71gkjg0YFGYp
	HxH7xNkk2PCQcQES5oP8Mxo/chCaoWRq6WIxM884hdFC5V+Lunx/N+5Eotgra4yCIQe0B/7hf+G
	A6
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458321637.35.1796294216109;
        Thu, 03 Dec 2026 02:36:56 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458300637.35.1796294215619;
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:12 +0530
Subject: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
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
Message-Id: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=896;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=qoLsula9OU7Li8/jIy5V+B+v5ScALXuGDHJ4z/HtcXc=;
 b=pM53Sl4/EnUPqHG5GnurTqah0qz1RJPhPAvoYQqdZhBWhwyacNbSa2Zf12wpWMbeXIN9qQAWk
 hl8Ju9z4j/YAPnSlBDqcx3uEUc85cdiWWeeorfj1BaxTff8jsYCnIPl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX0UO/iRgvnhzF
 sjK9Hr/ButfkcCiPHpPKpYTTIdo5S7sCwOAO/SJyEd/NDY6FxjYW6j3br/lImrQJT2no0x/HrjW
 cjIW5OPZ43IYyrPQS9iRlKppdcdCwFXD+tNMVgvp/Sz6Bp8WHTDrka30F6jxyryZyLZyO4xnmg9
 OPiT5BSvW7Q9g9okQPZWCKfYM5zoKY8kUJjoIlmUs/WYW5SYO7+XJkx6OhEE3cAnRDM46fvW2n1
 CuVgOIcdmxexNfzrnWgc1/JiydD4eAWU337V4wI31/n8X2y4tuc3U+1uMY6BNZforLWX0IfWdC7
 yJBJPhN9YCZGsixLiHreibZ8j8kjrsAt6Yg+MStny1xuHISab1T90R+K0Fp6Z4SfQCC+LVpYcrl
 Qz1JVWCvYrqX4TrsYvoIH1O1yVcGS9beRXaKZS908l23VQf3i2ZqKp+PDIIAZwZLLkCfihdbZ3r
 e1vgWptZSgGP0CfN9Vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9k7UXVOsNldH
 Nr8o6aUddqpCODS/+McctC/rxjbUZwb20kiL4rABCMDKyDzxD3vzcSlX+s02pCMY6kkgZ18WYsj
 7R9DiwTsX4iHtl/UfyGmxuRbWN0D8aY=
X-Proofpoint-ORIG-GUID: A40X142fgYmqFVJS8i4J4k0dAF_TO_Jb
X-Proofpoint-GUID: A40X142fgYmqFVJS8i4J4k0dAF_TO_Jb
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b114648 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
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

