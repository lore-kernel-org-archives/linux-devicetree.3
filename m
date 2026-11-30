Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074501;
	b=H652VZtMqmXjz0m/YoghANIuZcq3rXSNtgrCEdZ46c9asdfoSgy8dOLKyFQPpkr9FYn3
	 QFSzZFDRiX4/WOHSx79s2VGIvxPxy5H/f0lkiFchYO0YbqhVScyGNFJtfplowOG+I+Y3P
	 xVZKvFSl9Rc3tDBoIKXGW6NSCd5gwAxqblgYW9PmDcGylZ61CKH0vFCwZ+jk6rYfE6YW8
	 vbRmxMgM81gH2l1YjRRfVnB69z25x2Lb+/1Rf2bIhXb+d6mL4jHikkZZAAAyerOe3pXN/
	 2iVtbv1LQO4UMsh3WvjRtI4OxLOwxf1lez+MJRhe2k1b7omnIIUS9MOFwxNOK6t6Qrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
	b=do6hrGdQR+UgiDu7S+1LmNV8o7B0i7+NlVvS8uS0/P1YfYvW7X8zyWC3eYUnqdes0Fx0
	 xshXcfk76f0xRXjOjUp/yM9fgWmFO31dxP0Dc/fsNdrepGU6yzLm4LbXPAum1lXdYgyX4
	 EUgQGCTD4V2PqSV0LYIv+PVPTD6p5agKjZ7cfOfjSbU0wOoobr5rOVj4DhxUEr5gw/GiN
	 BAIPgcqUEBtQYHSsOUghMK8Jzg2JRR7AzuVKh8d03P4Msk6qtgdIGiBRWNLd1Dyz8YlDD
	 3ay/Z5els9qxRJhBdm28Cl1zdyMBs7f0PDeCWT71SUS1de9lohFfehUE1AxP1FrUR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91086606A32C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91086606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFdx952F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrrwCIgL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQBUi4082930
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=; b=RFdx952Fd6+rB4VG
	qBBouI1yAF2I8x1/3PJcIubCtTgNFfjuY4/xlcuuJmkhMRqGV6gnpl/XEB1sk3Aw
	OYtYH66eYKwEANwFDJp7DjPXtJTcNkz3nCUNlBRjzMvc65UXJlH4ro8zBpeEQ6bB
	FVMJJ0lByIeV/5oUWkcr4wW8wixm5JEK55HzDrFDUazlfgWCqhYzFuJYq9enT49a
	nNJ8YZLBJ+FCEcL7NPRxdVy4YMjx4IlUlX2nJxuqFYREZKxtRosN1OqXSVT1SVqe
	tb3AbaDwLs82cnzWe9d4Pa0J89euDUwOd/SGTE72BmE7gGbxcO/GYM8I8PYz9Bzx
	0XvZ9Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:34:58 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso12699548eec.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074498; x=1796679298; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=IrrwCIgL9gFQlcbMs7VwF2tu5tWs9gwshrC4C7LhRjMkTCr4+Vr/8U/0y8Lv5vSj5i
         pYfQ+CYcVwoBZq/En2V0Ed7MQ3+qut4pieOUdL3hkzqZgXLxp2XMtVHJZXMU2RO8HB0i
         aVjJv4B59xP8ni93zE7mEvGMvbMvxnh1lBHpr7upi22DA3fJAPKL9JUIailTSP5iF3JG
         EDAGVi5DEJZq4K9unzpMuTgnKT5kdyP9x8i8EBHCLLOFwHvISFb25JLibFhBzUbWrSNN
         NWv6leFkeNFJj7NlNtbWELZN7VXMLKhX7xbUDl6ueXNgJchfZ1DlzYPmYAaqKATJACRd
         stSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074498; x=1796679298;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krb7fmuUodjiJSG3ATYhY+MaKfXPOyJBny5/yJ1tdG4=;
        b=Wtyf4pdl9clMT2ZOXCGiIKGe4HJnNMMllosw5N6Sh+tnkLTnhK6xhC/QnCjcLN5mZc
         I4U6LrXq9cEZ17pZhxt5fD2SS+VRMRxT4r/dOcsR6jech6zAad0/oJo0/dfG5ufOdNV9
         N1LAHe8HYMXxm67bnHH+K50wnyGTPjd4Y28b8yZ3V5NXMNk57OT5fu+52xKaa+eosfEy
         RfRvLBnT8X/VBumtQOp5YGHkvqFWJmFSPs30OJuauONxfal/pJc+PwtdiDY6fTu8IvE/
         3gdvW0nmFU54mFY/uHxI0WoP1qnDgUPlDbeu3G5wJlDUS22TI0yDmHapGLDnxcDHvi7z
         GwuQ==
X-Forwarded-Encrypted: i=1; AL+hErHC4onT9XayeSuZbQML9Oav3XNG/J6qoEAea6yPoH7xs2+BaYo3/1f4Wz56TgXToXo6A8ymGs3EWpRU@vger.kernel.org
X-Gm-Message-State: APuU4Z+qoGQHmbHC0aADr+hcMg3JE9a0gFJHxUwKaRRUBXQQA8nd51W3
	CqC3I+L+nZwmTpUOVb1N7Kzng0UJhBqVBUlm97kMWcB5kqpTww/yFYRqOAw55C9/YHrmrriw2ao
	/dL2pL6pGqo2do8TsKErtm8D5OlLt0mt4SJM2G38OAvMkemcqoRqk8PH8RtKtj/AA
X-Gm-Gg: AZFdTZf8saycNLw5oQyDsdKuwjTuiQiDq/FeBl2QFKeeUO4k6JjqhoWHcSPbahsyqlW
	rQ5oGdTcmVtIscVa1iGjSZscLAAHYAOsNv3Ws73alJmxyRPsx29gvfIHlE1z9YGxTd1wdh0LKw6
	15kUo7LoN8bas0jFBIxJdpYTVKOLz/U9ymWlKQkWEJtWqf9TN1CHnSlIRfi9MV4coBqISZSQFYh
	FHUp2iqnlP/yQ+Ifo58o8xXR+WKd6zqFg1F92Hnj2jjWAgNf6ZhcwLmPOvzr1v5u+IIOorCSF5D
	1x2zp6ZXs1fc63+YleU0kHagyDcMZUuqSqF/1Nf/x7543Ai4sAezOseichWhjgDit4IJseTHpTu
	NZ48E76y5DLJpo7iJRfDm529SmiyviT8d2iPqxvSqwC0zlmPhy4gNpLrkVKcDRG2ADi+iTi0qn0
	IYFAI+/61akw==
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952670eec.12.1796074497829;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr17952663eec.12.1796074497381;
        Mon, 30 Nov 2026 13:34:57 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:04:01 +0530
Subject: [PATCH v8 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261201-add_shikra_support-v8-6-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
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
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=4456;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=Yb1guXo0ANkaEl0ZdR4vtuSrFrOJA6BMksXgtuJBYOg=;
 b=UdNfBzcj5cSAz9khilRj3fz4P9qh1e4M3EPHZbJg1KsOsM5QdHjYsjP8KiKKLwNu/rwEgBI00
 3bGp3t5B4nQDYRrmEfHynTHv22BzKa02/rAbfQC5Iz87zMJuGTRKNM9
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzYNH4eNy9ojM
 YA0+mCD5wdOBFQBoaUZeiBcWQFRt7lzexJUFrllTJDhrZGuEiB2q+ROdaDFQCowcR3j3R90BFcT
 tZBI3z5br3ZJ4GcBpM2YIWY9n4H4Jcs=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0dec02 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXxSsimhZ1xHJm
 1roqmHIVEgK52nhCM5TL9Ok7o9fyh3z+C4rlINLQ53AQquzarRggz5a3GyE5n3va4MPdx35l1YM
 xESNJY2EKzglWyisqcYqm/kxFn8W5qMtqtuuJkVcSTYewGluOLr1xMrWNpbg9n5XPGTKhpOVYxw
 kmor2NxiCuguKLaLxFknGDEkP1iOFTF73m1gpGZl0M4ooyFdt90qrmPmyqoqWd6eYl4I8d+Z+ht
 BUa6rIEAfRfBvIjdjCGzP9cYenLw8CCmTmhHrkj1wRQCwZ74mU9X0hVtH6sQ5lpdVyCsJhj4zVj
 0ycN3LJK2pX646OyqcX1dM+jUA13O90kYV4P1zt7HeYR8iawbu/LiwhzAvPdGJFK9i79xVg/s9b
 YNxL8nNmlsGxGzY5JAi0/ua7W65xqxk6wODm8eStaxDPvMUim/BAyixL6OkDJycCmrwQlHXw7n4
 Wwj3RIuGf9tCb1w3TAg==
X-Proofpoint-GUID: nSrsgPNORGBLOZU8eGxqncau5LvxD5H_
X-Proofpoint-ORIG-GUID: nSrsgPNORGBLOZU8eGxqncau5LvxD5H_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Document the RX, TX and VA macro codecs on the Qualcomm Hawi SoC as
standalone compatibles rather than using the SM8550 fallback, as their
clock inputs differ.

On Hawi, all three macros use an "lpr" vote instead of SM8550's
"macro" vote. "lpr" is the consumer-side vote name for the
LPASS_HW_LPR_VOTE and is distinct from the LPASS_HW_MACRO_VOTE used
by SM8550. The LPR vote is shared by all LPASS macros on Hawi and
Maili. LPR is the vote to put the LPASS block into sleep-disable
before accessing the LPAIF registers

The VA macro takes an additional "heartbeatpulse" clock sourced
from the LPASS VA CSR rate generator.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 4dd3e4be8051..3cf1ddecc7e5 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-rx-macro
           - qcom,sc7280-lpass-rx-macro
           - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
@@ -159,6 +160,24 @@ allOf:
             - const: npl
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 6f5648a973cd..5198d3bfe110 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-tx-macro
           - qcom,sc7280-lpass-tx-macro
           - qcom,sm6115-lpass-tx-macro
           - qcom,sm8250-lpass-tx-macro
@@ -147,6 +148,24 @@ allOf:
             - const: dcodec
             - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-tx-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index eeefe2171c57..c8392bf7c31f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,hawi-lpass-va-macro
           - qcom,sc7280-lpass-va-macro
           - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
@@ -188,6 +189,24 @@ allOf:
             - const: mclk
             - const: npl
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,hawi-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 4
+          maxItems: 4
+        clock-names:
+          items:
+            - const: mclk
+            - const: lpr
+            - const: dcodec
+            - const: heartbeatpulse
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

