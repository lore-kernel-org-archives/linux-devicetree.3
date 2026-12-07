Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666566;
	b=HMGLSnHUTOsvGGuLHGlb/h0Kze4ibtRsdyAz3gieWbw/2WRFPRCq0ktU3CabvF3n2vKK
	 iDkczBq+F0FQBDT22HFdII41uDx+CF93N4C02cxfxszCUHYWNIgy5znOBmzFuy89A5T9k
	 wumBZAq7dKDJVdXGrAbdeZSfTIwNP+/YijftScKP6m+/PKHALcez0b5Nx+sDLTn2/tDJr
	 0uTVrEErWPl4q3z318X7abFXHTV/yfDdVWpXbl+WsfI5WCioGEAnA7ZAu1zDlslgEFsNn
	 iNv/NM9rMB44iZf+fITPbAQ/VN1QncHslxLpd1KipTX4QC0IoNu/RCnzF+Orj6Tod6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
	b=Ywp1aLcOlYweIyKBL4TU9tt60YD00OlgvJsGPCVrtKjv3/X/3+51t5PQ11K00323SEF+
	 R4I9aROuDLCR4quiOiHjnK07HUQUOzFZEvqzOkMgr7nZRS5nKaUHMwT7fObpiZmoObXCD
	 fNYvv1bYxRr41g4NCvgWcqTxTniyVHVt2r2OXunUACNh1X7v5Df/pChpRyjeFStzYxi88
	 gHd6SIMFoyX1Qq3Sj6YFQrykNr84eRLlfs6FyEP7cHreDp3/CbL8/NIr+vr7tw1QiLLSC
	 ab3pIj/M+hVhRYIDdMgf75Wn5C76s1CUBEpFUCKBfOTosLSvs5i87it1qFrQOhve4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65D8606A6B3
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65D8606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y2yY5r+6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCE2F8Nb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV4qk2225949
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:02:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=; b=Y2yY5r+6w/rj3sFt
	omEY5A6EH/nwwa6ZqMj0ycLZ9JUQaESEcl0jsu5pkKwaU6Xox6jArs+76wP61r8h
	6tADprG7Jlth89JsloubTasyaUJmJq2O2+YTtV3XSwJYCm/nI/dYJr4r6PycW9gf
	26KWWUxt3mKWYfTFVtlQz5NqkOB9pJKuNsfzceo/dguSf8wc4lAhkUVBKYQzoYpL
	pFN//G42m43bbgdRBPdwzo8QIks+dA9PrQJs58mJHKdNJTeDq2jVg/MZdyxBCFv5
	mejVTwlYm8CjqN/yRir0ypgjrDnr7aZNFzZsbkrIPAVVlG9vIOEtSILhpSwKbGEy
	urywHQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsc6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:02:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4786712a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666563; x=1797271363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=aCE2F8NbEzvmTlxAcz7TaSBzNkUfb1mOXzr2CWszlA1HSUmM1C0wR/0LRgvwpEuyRf
         zB/C+KOo9rnhrjRxoTYuUqV2VJmjPLJmZamnC/DL5goIfa96LS6Yletn/nxDzp5N8+lN
         TN+NTDDO7zbfvZGDvkjKZ4nOkQ9KIOE+nXkxl8HuifjxOxdGMI0o6W4HmciLssOXZjqY
         55v10tp39y30g8Yy46ehaEU0cQX0pWhcHRuKdYr/QOasfJOrv/zSRfNQ3lMvd4AM8hEr
         cvT9VN3FucXWxgKFJMTMsJoyVg6Bm8A6HyKhkXgZr8TzFWni+HDh0lODUF60K2FpqyvX
         pLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666563; x=1797271363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E63qoH/qorjQAE57fyRrTqoDBIr519Osbjad1KVzj8o=;
        b=EJC+rzVLIJX0znhtUX8AlnrR4qD99wfhoUIndjBRryMm6Km4ZDIWLut2q5Q8yzuiEt
         k1GAednhIsPsoVno3nYEaP54GNLans/Z9zgWG+9Aq5RtQtAc8ZrPH+67D3nVM+Ub3nGd
         lO86FL1hMyJJ5AJKtfGWTBQ7av7mVN/3nGrsGMWCW8ymFaM3nDPegazblRuaFrW0/j+G
         hdtjSRvP+m6fR/ZKoW9CBpHFY4CP/K1JKM48kB9o2dO6Cdv9krK9ulz0lPdidAtaWXFp
         MFfgcANdt1cImMpVgJIqFtu1MrUSl5OHYr4nWw6dhgzVX7VeM3h8qn8B15HjOuZcnatV
         TDkQ==
X-Forwarded-Encrypted: i=1; AL+hErFfaAgy7J3cOHgDInJtyOBxsXI/Q/UnPV+4c9wp1MObmRt9pdcLuFGTlQV98XzCki/eAtUa3bAbEpO1@vger.kernel.org
X-Gm-Message-State: AB4q+uF5R12X5X53NHid1mb5JEgN3EVSd1wV+PEYkbZz4mUVNItmFgvh
	9Sus7x0KKMKls7kjbPDk2cWLx72aQ6h4YaxZdtMfYizONBcWc+3ELDOFncaHQLgi2+UoaN7GHzu
	miiBQDKmnuxnVqTz/EQ2M7L4fu8Kh62YzrqOuhPPd8zicErk6VDXropTfKLD0fwQh
X-Gm-Gg: AZFdTZfbI1UX/68AvK6ofwi6vbFo2Bz5yBv7SQzbl3r0a3X0697C7VYdUSmH1f20a2k
	LxR+E7XKEqfckJ45O/r0laLVgzVTGBW3hcO7RYdgTHEBeFCcp3S6ATvIEC0PSnDyRQ7372trVId
	E5p/7rQ1/jlspBybVwtJAeVfDcgL0daqI5JoKnC/vVOveCfaJyapI7T5W9KV08ERxIg6S48QNzL
	B4qlOywis6iR73jB6RIlSh/8J3kGfSjyBreajgJfq/KD2qo1n+HQgh+1rNDyiB/e1OECNNHe+uv
	i1oE3NGEkHllrkP+sbKNODzzlBZw477xIdgAyadew4rSnvoG6TWj3NCt2iu5AW7lsnhEYM5DnuJ
	gUwwgUaaIJzMmvDtijmDXCbO5ydmAOtf586pINyb3eweWBL0fDd9kXgJ9vMHQxhe7dFeZ7qU7am
	ZhMAvvc2zvEA==
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430990a91.61.1796666563291;
        Mon, 07 Dec 2026 10:02:43 -0800 (PST)
X-Received: by 2002:a17:90b:2d0b:b0:3ab:b39f:41b9 with SMTP id 98e67ed59e1d1-3b5e06aae44mr10430967a91.61.1796666562713;
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:42 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:44 +0530
Subject: [PATCH v9 6/9] ASoC: dt-bindings: qcom: Add Hawi LPASS macro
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
Message-Id: <20261207-add_shikra_support-v9-6-0de030b0b6d0@oss.qualcomm.com>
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
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=4580;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uaOWSI1mT/AKvDFjhjq5kWFoQyLzTacTmiM7+2lGetI=;
 b=hykOcgKbzXaWTfr8njb5iwjEmMW72HVoXDISnyqDoak8HndBYC+pj2vJ+lsS5MjvpqYWPT2Rr
 I33OPuBauDdDbCog7j+pE0DGCDfg5JYPiJZUcICO1Q/GASJcmHwNFPf
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16f4c4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=QKLxUzbeBypczxc0BNYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXxqyH9wJXJPW2
 pFGfQR2Ay90mtgrl31WqOvy98yOBm9g1hneAfGaIwqje0hBez716o8OAAZuZcAeWIsG70937jRR
 7lyVajatS5g2cfpXKXLUu3Fh4n1aFLu4tfnPW+LW5W2QMQlXvV6ntnvIMiCQK4Dkz1YDBYi9HAt
 DUr9votmq8K2ZwLJ3wM22nE9u7hbpU29A8GE0D8HCTPHzHf7aNyLR5WLfkgbBgBQm3ykwgyxON6
 dszTKxt9xQgeShGhFx7YEbt7O7iAAUzeaQjqE3E6ZYrSHDqBa6dtvKVRbxpvMuky+ESF7v/zR1S
 JBejajdldXbvcaV0EaLEGy6KWcPQVxejq6tK2BA8dIABKrVxYV8MCsyGeTp8F+sKySBcoOetC08
 gUZ5h5dtZCdkv9Ws55lGKyUYyEU3JZeevU9Ocwaj1m1vCradkcJGC10hGpcjB8Q0q5OCqtrvTSU
 ZgcSLiV0cjVVzouQxVA==
X-Proofpoint-GUID: sGAbVvfOc6k8ogOtm2RX9kE42MkY6MQr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX/FdAP4CgC10r
 BnKokn7lCRv+lgpXsAr0O1TciY872YYmJ3XC5oz9faD9z/SenaD21ADD27K96DHuCErYH/ULoAZ
 6YlXBeTjh4Fu/f7/KACxuURYSQF2m8s=
X-Proofpoint-ORIG-GUID: sGAbVvfOc6k8ogOtm2RX9kE42MkY6MQr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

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
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../bindings/sound/qcom,lpass-rx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-tx-macro.yaml           | 19 +++++++++++++++++++
 .../bindings/sound/qcom,lpass-va-macro.yaml           | 19 +++++++++++++++++++
 3 files changed, 57 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 2c4792aa337c..17fa54799d7b 100644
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
@@ -164,6 +165,24 @@ allOf:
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
index 093343f96f67..77323fc2227e 100644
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
@@ -151,6 +152,24 @@ allOf:
                 - const: mclk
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
index e11bd006557d..373b1a0c9066 100644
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
@@ -191,6 +192,24 @@ allOf:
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

