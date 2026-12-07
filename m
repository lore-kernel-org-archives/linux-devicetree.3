Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639760;
	b=L7fBY5g3xavejt/vZw3liH4+uKLkH3QmRriaH5HhGD+FVHsV5YvZCZBr2Ok2OPhu376O
	 0drqCAIf5dBh2XuZszl7Hn44/NUZ00rOnnQ35ct9LrP6OkhS21yUaqiM6ybyWdhrOC2X5
	 dBZ36wGO2IPZGlk2iirQ5Exiiete3+JYNGL29MJ4Trv79XQQBGU/fVLbiSf8azAi0/npB
	 Kx/Nxmi/l5h/jWG1X1IJM8gVKBbwvy/W0MXwBwepD11DizrGfvaJAQYDzcnWLIyXznSRz
	 bzn3KMXQO/orXzSArpBoyPahrRHPaYeQ7eLV8fpNC0+sqq+KR5dmrncVe8Lwu9k9ZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
	b=f4aDQu2ikyUfJ0IyXhDEuv3IiyNgt21iMEzf1dFvcW2v9f/5OMcmiGkNaGzXUD7sq6ta
	 aUWfRNidrgSNtjfXdqa4yKovGAUIpHMeUkzuzTh7VoMc0ALhApd4s82pc1oJJFZG/1bpD
	 o6qctTrjeYxdj7DZllPXySt1809MVsH4awTyeMr+ACUQ2Zl8p33Z1PS+939FVDLAs0vJI
	 iP1hwzn8bhch/JWKWL3bvok/6iDAm82LHuQ4tUQdpT5CXbBxrtGB0PknMtl9E8tIIAvNG
	 AoVwddbGUPFhq6mwDJUKff9PV7Cz1iXinGvcQuQy+NI6roRqD6086/nVqhx9DNXTh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C5C606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQIDr1409074
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=; b=WdXhMD1A/jGbaRIN
	LxgnHfbfrB0rFvkJsI+UyegjBGwvdgb7oKkEcBA1sc3pCFgWVEqm2GcFRTLx1wzV
	JE2xSD9TuoDPc4Mfdj0T1GMftAumAftZFMtd+zmlbdCz3go05DfjDt/esEDn/c9D
	heGhPf9ihFRU/5hDBgBwuDSF2XtuPTPvY+HyZ8DA623hDG7OmCJKO5UGj6UPf4CR
	xfFvy3qAkK9mZxRX6vnfOh3dVoQJoLBx+OL1xC54SJxMWi7W+tSEOhGC4VWGM93G
	WOghn77mSLcEHgtCv5y+sURPOKlw5G12bb5uxVR13F9wquKc1U4mYRDEo5yuWdPr
	UdncJg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy1ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:35:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso31223525ad.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639758; x=1797244558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=TCpj5xLRkgeFghY0xGpKlqFNhKQ0NPgPoyKykBsdu1ibBinTkDftunXLfJ573zFaoQ
         PGk01AZt0I4bb8bSbNYkCUgiIRbYi3+jldDT0qIkbGh2P3GOVjU72O7X3T7ysI5agcyp
         DLKWLfneG3LFuZdIkmLhD351qPPqiPR/x+oZUa8HKoNprHVUQLEjYad32egpU19eFE3J
         DN/U7mW3GWH13IAwiRN4feactz+tyfSir6HQjtzk3FSpNwqVPX6Mnw/D6jdzIX2Nn7G9
         QAfVCRnrM5ZxvI++3bGad/hZ9K+rlqyfsabpPxETaWnez06zM9mH7gJ+jWq2v7KAX1In
         YjhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639758; x=1797244558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=Fzk2mEu+ud3x8o2FLGsN0Jdb2hEZiN98Ucg3tI6TFMG76DYLpy+0wtiEN388fUWzxY
         ZeUMiC6cjyrKDOpq2akaD2o9yxTbsSkUpFLRUhYHqurLDuV8+Q0fbNAaKPW8a+YGaFi1
         uuM2NxSBa7/KVEUFByataIJcibPTqfTy4bVCF7XJ2CYZxSN+3OiKTIGci1d9M/StM4Om
         xMmhCvNfYXPR2h8f+nkFPkkTmd0xb3nS5cliLdQy0M9JLF7D6jDdpRruparZ8avJA5xE
         zBpku4KcAMXd57sla9A+2/AnogUp4FpCt5xVkNIIJEY4dCJk94ChZI1GfS/+zIcUrYuR
         OiCQ==
X-Forwarded-Encrypted: i=1; AL+hErHqSgsh9pb13THvkiYke0G5a+SzCCnoSgF5QjoXRjxWAi4R3bf8lGJ0SU5rZO3h5lpn/Y04yipnw8P2@vger.kernel.org
X-Gm-Message-State: AB4q+uGMFV8Li99NTfQeh9KBqgAOqSRqWR6N1FrOHdeMu5yDw2wC9NA/
	lETJeC+7Rwa9dGBYzIoLKwiEXHnGru66xTk5IvY8lpUCYnoLYmAfzcEQmzZkW+tTsCR083ECoYy
	EydaMcvtbKHke2WdyvnaqYTc+rRQ0OuWRoSDipMfPpr7jVBlT9ks6mTBemkvLVzJW
X-Gm-Gg: AZFdTZc1W+9QbeX4VXdS6IWQvWl5i0JsVVrXx2cemOXlkWqt5kT7ouk3zq9Fj9q7kQ+
	+uWMbmP9zjRgzMfQt1IEzzFWwQt5i8nOl+tb5+mt3oQVE0xY5ix6/ce3/ayrXAMi/qWyZfo2sSS
	WA6BWZcJ7HqlJHV6GfbfaZzDf2m+PGvRXSofEbpD8nrqy5okqMmRyOw+0IofhbG/QHJXQ+qj7Un
	0EArLG6JepQK1aSFM5xxGPiANVJ5/8jmSiJeugUzii8CnZx9hJvrPV+ARoxZb+8Hh5iah843v10
	3D7XnE4xaTvcb+XPaGxzAn95sEQXBOrUHddl6eKx9XoLTCoAZ8j1BAA2Otjw+LguwCUJneZgFA9
	0JlCvv3PE/KHierNMGzw5FMIRdjrP9RK/piatp5GzeQ43JDyWzxF7bCDSmLVE2R3aYmjoF3vlLt
	dER4HLGkaCZaoEYIS/UM8QI7kYT9OedG++c+36AnmYR+h9xBZEx5uvdhxj/tGr
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507385ad.43.1796639757783;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507135ad.43.1796639757279;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:56 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:33 +0530
Subject: [PATCH 1/2] dt-bindings: remoteproc: qcom: glymur: Add secondary
 GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-1-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=2497;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=TIWH4KyfFD4KJ9Su8WCM5n6ewetK6W3/eCxznE29n4w=;
 b=jDa/hKrH5zBPahgrShRTJGmDFSIQ/6MJ0DMcHT/ILi+YJ/MImKe4qX99Rxu7UOwcgN/qgD3jt
 tYtZ8y2QL2wC+0KXl0APuIwqnhhC0RwJACy/x06/DFRQEgDZOJSg9Nj
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-GUID: WhVwM8yNIGTexOXq0PrcI9-9J6shO1_m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX+5i8/unNTEJ1
 P1psHFpYJggthZZ5NGanzcAWDSY1q1jn5WKNvr70MDxb5mOIMRq4ozuw/O49gL2kyl02kqK7wRz
 nUhifOvd7y6OAh5RqTeQ/jYjqZc2k9Y5OPaXX2LCq9rNNaaOoztXKBSTTVI5hE3SGDXWyETdZUk
 hSKMR0WZxLRVbjwXYlM7wkUsDRgiD1fDuhCcETbGWDdwdt+Mh4tMP4X+yimHMn4OHCs6E4w8Mgk
 d1R7FCfBQnOFl5WPa08bQDNLtLTF5LYnr6UW/dWyaWwkfHozR3ejcAibrzToLZJOjTP0sRnF2EM
 7WQqTFzBCWEejcb82JZ0TjpTFZlZ5w8OVkqMArwd2/dXbkyGAi+bFUZ8iWL9H9Iiw3d/dQsh6HP
 3UztOGH5jrv0HCzFL2wPGhYkIPOhJLSzJmdnBqDv2tNyWYwOUp19vEkrVJZWcGXsrkXXwaLn6JJ
 KDiDV9/Nj8tVhznWkvA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168c0e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=B3H3sj3Z_bBaOepo9eIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: WhVwM8yNIGTexOXq0PrcI9-9J6shO1_m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX7vpAsfU5UwWP
 6mO0C0bkxwcu1lp4aTeOdw10Gx2Hs0Yww1ubpQtdfQjxUMXkcMb9d/7G8uKaA3vIS2yFYLifING
 MV7fkcKHLbYSH09cBAFxzDW9YntmvcI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

Glymur OOBMSS contains two processors running Zephyr, OOB-TEE and OOB-NS,
managed together by one PAS remoteproc instance. Each processor exposes its
own GLink transport, so the auxiliary processor needs a separate edge under
that remoteproc. Describe the optional secondary GLink edge connecting the
auxiliary processor to the host, reuse the generic GLink edge schema to
validate its transport properties, and extend the example to describe both
edges.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 .../bindings/remoteproc/qcom,glymur-oobmss-pas.yaml  | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
index 3aa96d2262f1..c74abc0fa418 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
@@ -24,9 +24,9 @@ description: |
   OOBMSS is booted by earlier-stage firmware and uses an XO clock and the
   CX and MX power domains. Shared Memory Point-to-Point (SMP2P) provides
   boot, shutdown, handover and ping/pong signaling, as well as fatal error
-  notifications. The subsystem exposes a secure GLink edge to the host,
-  with doorbell interrupts provided by the Inter-Processor Communication
-  Controller (IPCC).
+  notifications. The subsystem exposes secure and non-secure GLink edges
+  to the host, with doorbell interrupts provided by the Inter-Processor
+  Communication Controller (IPCC).
 
 properties:
   compatible:
@@ -94,6 +94,11 @@ properties:
     minItems: 2
     description: The names of the state bits used for SMP2P output
 
+  glink-edge-secondary:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description: GLink edge for the OOB auxiliary processor.
+    unevaluatedProperties: false
+
 required:
   - compatible
   - reg
@@ -151,4 +156,13 @@ examples:
             qcom,remote-pid = <20>;
         };
 
+        glink-edge-secondary {
+            interrupts-extended = <&ipcc 55
+                                         IPCC_MPROC_SIGNAL_GLINK_QMP
+                                         IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&ipcc 55 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+            label = "oobmss_ns";
+            qcom,remote-pid = <21>;
+        };
+
     };

-- 
2.34.1

