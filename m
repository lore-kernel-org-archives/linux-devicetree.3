Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666538;
	b=nYhx6CLZ4gL2G5jeFps9uuB4HGR1/qadANkC8pMZG1e4DO9c5awhpbn3w5IaLympb5JI
	 5aD5TAdRMwPYQLUVOxMLItxa3Y9zzihd0jNngxvU+XttMQnKKigGADmL4dJokBIe713zC
	 ZS/hbtaUZ2lapmyHIn1jqzYEXdnDizRg8na4aQ7n7qDNqmBEipMb9ACAspwo7xKZlwdZz
	 gDGCz42wgYxbudibzVwLyDHcxFm5vb45fZvf2923fcEQJ8QdWYFvJv2JAGOalgzWk9Fs/
	 askxMdL0NgeMkSMKeS8hVPf2MWmKWARfnU1CldInkGAZsdytyTDoxEdyCQCafMj2iGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
	b=Kqp/J+ZwlSYi+WiDT7j00ubqQwdQvPA8MGRoDsYF6FELoLrmk77YFXNT6PFI7rq+3Vzp
	 Ty+c2zNRpQFqoPk7+G2PBkHYEMDpIG7KEnj5WFOeVDT5YrjZY98H8I50NTzAVagLUwERT
	 Xq0qDEquSLodRm0yqPC9jR66O+sJZRxGsqvpan8BH/DuKLXu+tgSPAukM6eVprlKqWQkO
	 +OddAXZYphYPdtkZK3xmDQkm999D7uOoeUGvaT3hixWV0pJNd1LBwZUXnFhOueOASOewS
	 8XZibgPheAIWeO7jNiJ2EB91b9a0bwJljW31yRWA+bMMIgqMRmtBFVSsFWH59tSQcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D4E606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D4E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GWFpC888351
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=; b=j3Bxw1LZUHCKpDl1
	2iXFwCiGgWNM9to71BDqLCkKMcOkVlmh5lX0b5L64RF0Rit7E+nJTOHUyhKxlGbL
	lm7jyHOSxfSG2Rv9lRe25j9TV9UJyIZ0GPKe+e9zqxCbEmTqJG9Z4Ad04yXX0Pz+
	rklxIcVvPpRj7MTXWfXFLunIJPHNpGubrt9oFJm7xH5a0n365cbl9lMq6IwhQ8G+
	sWaRKdZ4TTA/692HXaM0NLZRXgp9uAMgk2TJ+Um20wKQlaJ4QN3simCyuntxRn8u
	UI7B9yT9JjFKFJvtZB0N8o4dcXIUjt+UHhDkQPjDv7CDAFGFcgX7UW5lJCg80CjQ
	unBqFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j8x5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:02:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso4361a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666536; x=1797271336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=BclQLD5d8SRALMJfFmsYT45U5DW0Sh1arvmcQHVHzD4EvApFehLua277H8T8h0MiOX
         yXSwEWCAlGXWf5l2uRDZv/iw7XrOOj3AHOx5GmTMl7mMz7YRme4J9ZSW5z0yIT4rL0oD
         k7TR5SWEXJsxYnOHKR+WRJ4nUg6Uzq+Jf5NoWgTA1KK1hL8RxUcdOffM9Pu4TrHsiQNz
         6Rydhkz7s3aY4qTBXrNtGHNgPycoaI6dSu9PuYbRmzTeTpKRsKkS9QINSiLqPI73l/ta
         fiA4T7ETyKVslA2B0fFs9JX8YvKCqUyvr+nteZgWJ6oirypsGrVauBp0/HRz5LLot3Im
         TIiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666536; x=1797271336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=NQgDOkrXH8u7NxikVEDpWl7HFHzeXxHx7GDdrwnA8y3LzCCDOsJEkn8iS/DAAW9gR/
         jTbribpIcp3bSWxD8vM3PSbv5Z1622qnwXyWDNMJzWTbwnFX9aHpvLQP7GZw2IRaJVyb
         G+sFpUacNt6KEyA2JjPNtXcOovJydOkMBjalAVuSYvtAqHAIrwjoptQ/ycj22D7MYCEK
         CzvWaXXzuhSGYmqVFGEWlPuQpZwrRcS2KS9NhDMoyh7yZJGfZ4aRmGCfINs9RWdAhA0V
         ZDj24mHKbwVFpTtdcUxTVOdnfRYYHTMxhoTPjsghRMCMehuXDpUsYWBd7MsuZTuaEWAr
         LG0Q==
X-Forwarded-Encrypted: i=1; AL+hErHazr8Tpo2fkDfDs4/sw5cqIyM29PFFo8CgkQVPjsd/ApR1PcPdig3lQsM4PlRSIqQFV43CzLf+pyXm@vger.kernel.org
X-Gm-Message-State: AB4q+uEQUd64oHCJ8pS/MZXIORqI0tCdZqTH6YA61jWTOdEWh8HGdpjF
	gQ70OpVtvIEnrKn7X50Ci3vit2TEB3nLH/scjMa/A5ZemHq5UzT5VrjqrACspksfc3pZbGpuNL2
	1Z8ippYdnwp3AZQfveM9mMcUgRIuXihyt4lOCe/sJKYdM2yErNNv4ielIDXhZFEQd
X-Gm-Gg: AZFdTZcpTrrWRe9wpgcvuJnP7XfLL/kNZVjNixDZbryUpA2l0ZpbF58oauHwodtj4rN
	c+dJn7XXxGnnZK0DWRUX7Y0wG0zI82hVCTw3WRHOKbIKmEl1MbxZtJOi21Cm64cUrEUn89CGcDi
	ZuO98umTJAKHJ6QHz69vKk5VG6p0YHk6q9XL91gsV7tZyXebxU4ynt0Cr0YZg/lCha3NPcuXuKR
	tVyQTuGE+A8nhw5gl+mPtKaqKz9D6r0qRE7MmG8s+jPJlkVthd0ta75LbvScPAqU5TJJoqvVvAd
	l67PWBjh8PxZEliOlPRf3FS3yD/C3y6SumYpP7l+91TdztwgiQWvtRmbEykYUUhIi2/cmrJL5jq
	2RuSTpmlFviGhIoIvD6KNHnApgGODPE5ePFkpEZwiplOi5z7C+aEq1OyGSRbteJwwk4bVfCx0ZQ
	o/I4yGe7EOiA==
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106795a91.25.1796666536288;
        Mon, 07 Dec 2026 10:02:16 -0800 (PST)
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106743a91.25.1796666535721;
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:39 +0530
Subject: [PATCH v9 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261207-add_shikra_support-v9-1-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=2916;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=5utJkE2BiInX6PC06lJ4ZNS8ZlY2+uuBIKMGo/UOymY=;
 b=kQdS9yTwHfFkEzB/lwBK2Mq/Cxm5QoWqiBfgZH3uyg2kY32gJreZ9A8mPrIglfWorxQgXsN+X
 6ZiePJLauc/Ct/Q2XlDkKczpu/dYEOc6r2xgnRC67XR+cZIPQdzGdsX
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX2MN86zGXk9Lb
 CweP+3Ym4G1+e9HbVExCIMSlYjoPUUlWj7Hvu2uxOuXaz37qcbkTxjOC+0i6d54/lf0aYOMMYHQ
 L8g3Lqkj4xSV3Zti8JNWDmIhav68/wg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX2ayudn3ZI3Gw
 ZiJISlx5CIR69txWasiCKfV9ZKgsySHUCNmEyMzZKDEmDJkR9j+jQe4mps0MGbdsqhnjhE6t3vM
 kEy/seKWDwvJBzPblL/zkQLkaYBhaxWQyqZHLaY/DZP+o/csWdzf2wUyfaHqRSxsEcjtvBic+2l
 GKIRl3opDRymo2hrSL6riloa5I31vAHquOwKAuqJ3t4a6oikx8jycfr9c09OkvXBJeO4Or6CPZ7
 mb7Fco7GidkyuTqr6DZ+XPcfs8pO2y3zmTPYavRuHaS7K7uJXhIkDe++poB9SP0srRJyJ+DLBMz
 3lnMpFHQiswZav7Jfkdw1xUxeuWVDwtciZ09NPIP40r0wx4oSFMG3l9xHzqHq96TBm2/ySVWOKl
 Vr897cN7NdIyuHl/IeaOIUrSvgk2oaKsr5nit4HTBp5pZKZ+IW320HOqE9oTg1nbAquD5GV1TRH
 5TnE2mwmi7CrCrKsZ8Q==
X-Proofpoint-GUID: PftGLCc4vaLwlhBfHxTiwiJm26O8mN4c
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f4a9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: PftGLCc4vaLwlhBfHxTiwiJm26O8mN4c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index fc00ce1e739f..2c4792aa337c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -148,6 +149,21 @@ allOf:
                 - const: macro
                 - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index 3f8d0b4cbde2..e11bd006557d 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -174,6 +175,22 @@ allOf:
             - items:   # for ADSP bypass based platforms
                 - const: mclk
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

