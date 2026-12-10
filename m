Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910047;
	b=RP+ZLmqtPIFTKdhrc9ZBBXuvvY4HssRoPWPKcknLUHsX3SZlEVu86zGqGomvWNnf2InP
	 sWIo1Y9IhPTDhjxXt3fBZEJQEMHHsWxr9o3aI6bNBaoyzE12x92WfecBDOIxssN6DQ5wX
	 bopihofwvq1Ucce2wUvb2eXM9kjyR7r3Y7JFg3RHX4Ad8I62QhG4cumWXmt7rznPsVnMe
	 BqKhMfFVhwBGkEao8+R7vEo8qHv9zOASeaHNSY1gZAdMZZVi6tHtswI9/JJ2KiWds2olM
	 xsqDe0XBQy2Qs/tGGpdj8IrspC5YmiWHJfENayA6uM0yl1qaGE+ol5B0ZPAI/TJvOxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
	b=Ye3Eh89goZaY0POoR1TQ8szgAJkvYB/bDdrpWSAGFQwG66ALI3yC8MtcqQK9cQ0ObErx
	 IVJD69VN3jQR06kxAxUTwngZfE1Ii5dgzQcxqjfgwkbOzUT395hzfkcxTIIxJSABUgybc
	 57X46W3rU3/iP8sMKegZ1mydzs0Fp2Z9AluBQZJx8K0n33qps8tOZCETYC4MCuLn8l+YE
	 IvVAxtngb4ndIQ0d/gEoDvvV2tCD67RFfVbLsBlh17jXymgPT8+7WcQuEmrnS6UVssz7m
	 lZQhz/ht1mUTc5MK12cgn2HziTI+TKSzhx3v2x+f9bOOvwJJa0O4yyKXgiMKTx4xyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlioFYMW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZh7xim7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDAB606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlioFYMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZh7xim7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABvgox4013013
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=MlioFYMW4tBcEeqL
	9lGgUQZEovjJImekXfdZDqMOH14t0R9F4uomadDX/poqTTTNmlHnYWKdTag0x46Y
	yajd4Tf1N54CyI7U9/ANMOekv2U6xJlRYQJ3IaM90eWot78gjtaoyJQvYIdOC5g9
	6jC+YG61f0HyAPaGvldmpG1Szi2qjokdw0eOQQBqONs51m9KiVRKloLJ+v8aCCF9
	ajqAMtCM7zKZLx5TlCbaeDiX+Mm6NVPrr9e+qdVKINvJsEwuLIyWr/343rWaNhik
	Yfv5wIYpENRioYchA7bgu9kaI+090eb28k5qqLCmB768hOWWKa7PryxLSx5R+AKq
	FAhNQw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9mg6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:40:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so27322835ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910046; x=1797514846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=WZh7xim7sJ30FtknYpNCx0IlVGUumsleudbAubiyFHZZR7jpj/gP1Qw5U2J3d1Qy0e
         dg+BCmeTWj98PG77vFtk0zgXOxHiZnkcHKsIHWDYCp5TE5+ZTam3Lm4IPgAM1jGwGWeR
         ji/HfkRbkLix1W2LSt7J+YluAJ9K7oBPeGpmQg5thSb3aRYmPRHHKg7TlM/4x78HZF2B
         BvRDMw+cCiQzdic+31k45G41tf7kouJh06gyGhcGgICWSuRglmT10Wz6szbn1zhhInAL
         932aaaS6cpYGe9v2ZqsqLXubZc/AMYM+XDl3xdW6p8jyb4a4GXOXYIyZt2/4vaAQhIwr
         os+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910046; x=1797514846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=0DMbDzJ1ls8paZOAxMgeyQkTARy+xesunofjDjJRl5timFoZcnxfE1IcqU0ckqRys5
         bT1jblgKojTROJBrTcX5Sx7mHI2zwVsh3/ayumTfFxKhtoZ5OWh67lUyz+voRh2wWBMm
         Xi1vzE5YiWP+edc3TRvbTTrg+5UsadbIYK+bisvntawQ+KnxljD3v34FAkQ4Gw5UmvWK
         YrfIDj+fk5dIQhcIdTxwT/ELVXjKwdzifaxiN6LByx9ysr1w3m9TtUg8/xjiYQgOwEFE
         MO4Xc7PZQonKiNTNusaAR/w1mJ+NHoE+5HbbOHAUGKzntdVbUEZqpEhpJ22jWSLyhZI4
         SZIg==
X-Forwarded-Encrypted: i=1; AL+hErFHd4oieQl8uKHRYaFLeinBCYlbKHulBSput3u2jN6OoW5PP2SO6dyz0EuRsu7DqiHNUA3ZmIDR8C0o@vger.kernel.org
X-Gm-Message-State: AB4q+uFcaknugtehqUfmMWTynHkq9hdPxR66rCV13qrhPgTGO2vvpBpI
	EHoMfWQaNhZ/hBlk1MlubPjfOWw6CreBWvxXOmm53631VyP15h9LbclG6vbk13AZ3B/JoiuZ9yn
	bIsqmT2tjslLKWhjRWJzfGEkRkVscrC1UFGp6Sx9E2GDROqhnhmEyKEy20p1Ll6Jo
X-Gm-Gg: AZFdTZfGKzioHjUYmkt7QUsxRWBbDbuKy8sHOy1GxymZ2QOulvyj4DmCCVTKlcSbpF9
	WaGclsOVQd8spQeFsRl5M+9RceAAKfipD9m62+Szeqa1l/V4E6YkIF9fS1xhuJdXFlnbIpwfYEr
	dYrYAcvbGLnLMdE6c98/fBuutUEmVhNBKNWeFtzONO+7yZXifLw1g9fLtrd+SjNBuy9yeYHcT5M
	F5Lb+IAcRlZxVwjAGDN953Ins2XGeZ+ZfbTFOpmsduhemR29NBpRUXdnztQq5k8e/Q0uzdLk/TF
	5keoMgwK4iUmmPyOmIsDWtsnc+fvrzwXnqTByvnKh4/mQuGuyEFuU0k/BQrf0oKy/lxsehcSrWA
	s+2AQjnx4pMq+JLKhjU2k4Cw9sbbE9ne4ljTUB8vfYBWy26IGJxxRtLM/roGJblNzhMOf6tmUQP
	ou1Q==
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66611125ad.54.1796910045915;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66610825ad.54.1796910045461;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:23 +0530
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261210-nord_ethernet_serdes-v3-1-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=e9fUcKDKpN7Ob224AZr/ThUjIuAmP40+y53z2OpzWa2clRV7OHAoYTfvw1nT6z+514SXq3+SR
 E6nV+McWxOICtHT3SGasC0/zftJg3LgR60ruKAaDKfJKAk69CNpYkJj
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aabde cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ooAGkHTbCekuIyl5e0khSVt7IjxtaFB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX9MP13USHKv5s
 4NHYPartRDBqLL/xfbdInk5KwG6EmmyYz36M6zQop+rVRq3pEUA+fYeC7vJj4d7pb46ZQnz4BK4
 YZAXSM+GPSprWtU+wJU4PGetaBDXCePktAx6oIwvlrekmOSbNJSDtkoWIcqEBhtyfQdf3U6shGC
 rLD+wIBCQKUw88ug2S9ZAZdUH086cLORXIZpE3rxl/raX0wWgvINNgNGeseyY8cMko9UKZZRuoA
 gcK0hlfxCZo7E24V/18+6ihInzqGSCu/2V2njY6Kj+HlZAPqQFtkotgB4P37HIrCzBglpMG8xen
 IX66A3CBBPR/e5wIvlNtZaN+z6Ks/rTi3cR2tZUTgpZnPAKJSq6tGF3Zusi8zi7btBKM2Koyuk2
 2gB3M2/J+2ncVrSiIxBCN6s6KNpXLAvclpLA+P3B/0oovZIKVm5LcYTZ9mvPv3b5QAt9lBeTpRB
 YLLYfBdifLX0wypn6lQ==
X-Proofpoint-GUID: ooAGkHTbCekuIyl5e0khSVt7IjxtaFB0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX6Qgu9KfdkXki
 jtiSI0Otf3vD758tZwinlvguJSEp+LODCZq6zzsnz8tnEdqWX3cUdF0eHgN6QFIClgN3+zXJHZ1
 Rn1QIYOjrqAaWn1xbOCaUS0JxKDTpQg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

