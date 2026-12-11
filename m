Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992608;
	b=h6xLvIVuxLoHAQJrUxLcvnUeY9YGIoJuZQ9GgsaGJxX1fND3UiLKNRGda7E6SsXpcx90
	 B1OpVko15x5c9OvSi3kOAC2/BVhIObU4PVWt68nYyNEswWriOiEhLWAdjRlvoC8xQUlAO
	 qiYS0cceJqzE2XlkWaRtxVzEddHE9MfM4yjWvbnIKAmleQy6lOA4nPONH1Y+H2RdeLF1U
	 X1GNp2RaCmLvpyuaOELnfTPALBXU7APHO/9EQLinmxVyiHkJ02KAdzsYO+SyeOKgleWyP
	 RhQNdAFI0Me6VgBPDRCILQR6GSwq3n55bDHuxd7CBbXYN7iavJEhcMPvkrd+xkHN0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
	b=EXkQCsBPuJHeVN49k8eN2HEWTmG+B+dlZt1j/KI+OPQsaSyHxMYd+CWFFA1nkWD+vCfS
	 Ujw8jBN6cK7h6bZB7Ava8Uys9DNBGlhaLjNjRnLItC/ddPj3RxPIy//xFr4HD3Dcsyub3
	 f+7epU0GIA4osaJICKFayRH2zOKhVAZaJIG67FydE59aGZmLp5ig7MfdBhOFugcWRxC6J
	 zTVC+qSpOfuIbWjBP0JSrwYzv3+qbcpjR9wANF9kNjETrvXQ6VxF73UMDoEpUvTs+SkhG
	 eX2K4wNEkO1oHGRsqzNk6JQfgChHBfsqUwwLdloRnhsHSBK7VO5zQTcK0MvZy55NsCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A6F606D956
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A6F606D956
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHJb1474265
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf18sx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so14534905ad.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=gqwJsU4rXv3Mz5CqCeWUSGPxT4QdKmAySLw50d0oKet4fj7iqeOsXzoUJJLZ655xvM
         ULQ7qYRl7baTRjVnEKFMUnJNZEE2hCMgGUr1dZ+cC6YyOgn/WoU7S/3gJ3qwtnCUqdb1
         r9LuLDeLxIjwWjvUSbCGffGW5ll/TqLk2y8FvpG32okJb2h9yR7v9ylZKj9ONMmcoO7X
         dXVb1tFR4iCFzfc83dIsphHwZ5JOFtA18tg64HJl/2a4ZiZtn+0pyiLFLy5eP6GFJVk8
         TUS4zYbpyPlzOxZckH2bcpd7g1MIvoOzEnV7LITB8Zd8L4m6xvfI5hzWXSVC5bIT4PTl
         2U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=eYi5HQ+GR5XYdsIRR8lG5GH+9Me8SJ1x1n/2AizYzI5A/S2bCBRdpNJcHpPl7T7RKx
         7EPYUuqeAAP9lpEwCaDUUZt4xB7mRpoW6cP1sclKv8GbpH0m80F592phZDkMky1Fo/Vp
         O0Du3VrOg+iFvU7XpVdume8rNtG5DYDKd4SzcSOjCEY/BTpF4sanL86w6H2vk+1/73pl
         OaJxzIxosAOVsa0mbcY1hprmdue/rFSUqQgaeANGl7aEJv/mH4rrG1OC3/l9cNBrqV9c
         +jZdDF4F1pyIUKHuEzXYpUJKpY/edrmGu0K+Rin77XUQcytg1YyfDnrm1U1J+E1WBM9U
         q3GQ==
X-Forwarded-Encrypted: i=1; AL+hErHG0abB0bVmVzFQXsY44ihvs/3/AzqFt1B5mvJzHn3jnZtxAmW4K5NMi4512uYkGISYyXWuKqJ3kyw8@vger.kernel.org
X-Gm-Message-State: AB4q+uGGJ/cwyGEs/FSLMkdmoAPm/1IsWKZB8Wtf0jaSKfUU29YGgdms
	CCFozGDrn6b7W1Z/4rcXhm2WFZ0j2japFVNCDYqJnKMYWuTVp+QNXQzzqTXlqgC5dtLksUMTdus
	buBonm3KmM9HF52gNSKiz+COHoMDh3ETufYKY3WgC+BzJmr3E6J67j0Hhmh2DDh3m
X-Gm-Gg: AZFdTZdGnnqheA0pVwntzny1SiV5AVW5gs6Rp6I017vAkdEQBtp9HBC0m3Q9rm0e35q
	iHgdORIdSqI5TAFgpBFkyJV+bm7UazhSHkKx7GetVqwQtvxa6yAUObV+J1KnOT6noUwJMiM9iIT
	ceXgC5QFKGZKuPXKzLNwHLEuLdNTZQ4nNhZoLB1Lb3MmrVRFkrEBvx5H8M+o0ytrhkuavuI5yx8
	Esqx+1+KuGwnMTmShnxZbYlyiAOBiHFlYOVOUYos/6arMi490u1EXKDrue3HrElOPxOS0+8mr/O
	KAE2Xkkh9u75pLPm+diTDWU6PgG+vHByp/eLalt32NcMl2w8Qn8mpNIOaGPzJRsjrb9oy4ycHFn
	yAizWP601WAftTlRX2ERLH8go4YwqNZUFPhSJ3ov7XWI2p2x5xfgQchUlNEzGuu4bS1NrMh3/OG
	DXVSuy
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959745ad.7.1796992605175;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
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
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX/9sXoyOrGdh5
 fXBur1ppU+0rqsHJti8Ck/Eat3+65KoCoSZdD8bsKMZ7t4Erg44tLjkrMsFh8ddwJstpr3FFZM2
 tYu2hweKx83USc+cw5MII7CJMtaytKg=
X-Proofpoint-ORIG-GUID: xACb7_EMcgL4T3kWJOdvVSDrWcdGch94
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX94wvkfgtJzAT
 o5IhgELof+Ib0h/KzaDUNUOg5tqDEF1PVNf+tzmZr2ilpKJGYtd9TF/54JqRBod5WrKyGm9mINR
 ADOMwm3xXuKm16UqWiQRRtEJ5XvoaR7jvH5CvFeW0ZlIjs/1dRjZ5Olu+vtC45Zc46cIjNaxVwe
 uYXQ0jS1r9Db085VNG5WhQWAFsy5TVlTc8m0Wjyuca4gKnnrhY3hepOwzNa4ZF2+dNn5k+wzlXa
 37cYLypSZz+Q3nGv1Cs1WF1GxHIALTmXVaenH3ExMHnpIOw7IJc0EyaPSVAaXMImWcu4Oif76E0
 9/srsKsJfHiFD6bpt7Hj/CoXN8c8RcuzLpqNXRycsT7sm+ks6Y0t7pLJsE3NFVQiors7gF2m60r
 Ls9ICMBjJMsJxB2YfkNcp1+2afmtK8uqYu6XkNh+AVkj+w8KTZPTYCf72bXrPb8RRZndZ9zST/O
 cjuKQYy9A5Cmp7ThXaw==
X-Proofpoint-GUID: xACb7_EMcgL4T3kWJOdvVSDrWcdGch94
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1

