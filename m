Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902475;
	b=hxwYho560ND5SfZv8B6i1Dnu1b66ivEVS3NQy9GLPbWpCt/ae3x9rLL32NHeOw5osjIi
	 85z0UR6aTR02Dxwey1r/sn8PDcTRkaO7gQwZ0vbMPvIZxzkNsAghQ8C2CnwRbcoWh3Mu2
	 +Q0Uv81NjD3eG9WgAYyDEEYco9bhCBf6uhiQ/XZOvC4kKn3L4PzMxX3oFuuITPGPfa+xm
	 QlKVzgEG6FuV+DUmQn87UhBwvcH+giapgavG65Fkr+9lN0lYjQ2YLOqsmrxCz3j7KbKOr
	 YLcYopNVvebjWg0cU8G8erSP0i6n8ejfEWBcd7jhjdoxRPKWisb+Y1dZ8w8qH9GzMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
	b=rdU/5hul2LomC7+EEWquxMFmZYTEsWXNrOK7aiUW/KPtoBxcLwe4QUrsmigftqd5qwz0
	 UDZQwrfCXhK4ZngSclC63MMzGP16+P30HJ9pDHneREjpRdBoOxolxfYDRhn8oQM0dJmOG
	 +Cy0s+XaXQSGo+7q0Jw3zldmRts7uWs+JWqAEc5/pVLAXGZwAsbHNkDJv642pUxO9n7NV
	 u4W8me5CiRqp4A3D2YBpjMMbCNAOBhwAzNtRDQf+0lpV1lmAyPWxPxRiZAnsVL6vv0zRS
	 Hud/yf0jZXoqSGL+Ydvl3SiCT61XlKGHRqY6YBHFDiVsfyOdi5CMuHCwfJa5iLsR5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FAC606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq757h0Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nwe2n6dx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J0A73177839
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5PB2a7reMLa
	xMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=; b=pq757h0ZYM6Q+1ek2QCo0W0mCtb
	XJ3ba0RCadMrrmMakO6id0yUWTHcpZ31tjas77G65S/Kqadjbm5kAbbqdi3x7wAN
	1qEWpoELq3STJctxGsBkNYRSsZ80yMw81I+BR5QkKrFUn20vr8tSHKoZh/Dy9qxy
	OoKlKugkO3AT4FW1+uiTGMVHhiGH0/yslSzGNI6D6LjL8uJwpJfESKLtuVXMMoSM
	ZGdynQP2Yb9lNbpv6hwlqf9YHz726OjgwSZOucIWJSReMm123DJ6LLeOfjSmTVpV
	FnIY8C4JNWuOM0ngoSMYx1eKtMSlGMzFqFxf8hyTBEpt8/osltawJihatYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gwqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so25783545ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902474; x=1797507274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=Nwe2n6dx6+20T9KiJ4AfJUYq2xDU+2zitZVcDENsmE5ZRNSRYQicaT1luSamA5yqf8
         up8JAt0bu4eS5BmLX+6uKNDygkmgn/RbIZ6zz27FkiPWi+XsMj7R66ybAcoYTUXQiKb5
         i1yuMbwGmsjhFF923mNTZ+g1eb9fHOwyBWETTViSTBebGrGadGgDQkFquTlh+E7cMBkO
         sDnTQmQ28PHAv8zgr+dLs73YkUMQaQEQmoW/eLJq2UKnMih/BtS843UcDhB/v+XVdRlV
         Mh99RjvV+eCLNGMesiGXCZ+zSAAb/bPe3nIBIww3jcSlcefdFrJqR+NYJKPTCs6KzlcV
         4pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902474; x=1797507274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PB2a7reMLaxMtEqA4kPQSf2e+QABWPkjV8NbyoDf4c=;
        b=nQtIKyuUYnkS9WKpZdP1fxPIPTvSjkcGXIqEDxocvxUlwdP/awC6Ct6D4cwYRVxdEI
         IZXGzz8G94UQWgxKaJXnWg+EHFNrzgOfTNvxNUco3Or3dfyKtWm9dMfARP9W41tF+qR4
         Ossrp5TkQ/RRfd+LlV1mJrOyJqvHMbZK6hA38CjuXHpENlrH8UCFXAQQ/A3vjZ1nhiYG
         d8z/eXga/253UuVfTSnZY8shuQX0V76gkzaA33M4o7C/khOcd4jJBXf1VD1EugG031Ag
         5CLFG6SOjxfUEap2yHfTs2CKRl4OSIOHLaOqVO69s3agDSlBDgHbU75tLJFNNisMeQyc
         +KZg==
X-Forwarded-Encrypted: i=1; AL+hErFWJiFN1Rn5tqQdYcAoJmlqCap+hog8l/qnWe6TZv2Ag3GgW8upm4nB5Aju0+vHkJKwIhBxjd3hqGHV@vger.kernel.org
X-Gm-Message-State: AB4q+uEy8/m1hdUiktuER+UjPmVRnu6m0z9cFFDoNVtS7qERHtILCQsl
	oPYLYgL8NS8F7BCAxo9+DptIZVJj6D00HEWZsFo4fMNp9BfGYOUDFdLZlq611EB/OaAl4PdzT6z
	7tvZRq+jFl6n3SynHVXV2N4tVvZnaR+zpo53D4vwJ6BZ8RFZzLfR6C9uepLh+XPK1
X-Gm-Gg: AZFdTZfZ14GQ4CoOpCSsLJTalSLA+l3uECgFZgnW5s3P5byhg7q/KfE4MOKKCnhXs1w
	lK9O5xW1tfykQesqw75eIFsmOL/PP47zIj9PFxu4zKOjyK6RMKI29EPZ0namOt4xQU3jbhdPcRz
	/Baa2YzUq2lCv761fy0xkmlxDFhmOguyvj08/NW2sm4fouAB90W77Aa4Z047bS0LE/o9ICpzbxc
	YY6aTn9h7ZpPaknbXd74zbOfI9EG9fKXOrvs0+3a8fymI1BreEyEwBnB8pOsnOZegsyhgrFwcvm
	hDwFVHJqVM22v1HZY1naDNXrW7mpY5I+3scY6wq1da8fvF5ISK4OfvWkJvVa6wEd0k9WaHubCg9
	cmOF53IROE7JordLMKJmt+geQuiwsDz6DfpzmVe8E7u3PvSA61pOOpP3Hh6xg5iRn214NZqzOiJ
	4+BJukTQ==
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543835ad.40.1796902473612;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr58543495ad.40.1796902473095;
        Thu, 10 Dec 2026 03:34:33 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:32 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM protocol
Date: Thu, 10 Dec 2026 19:34:16 +0800
Message-ID: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8e4a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=4hTmCEPo4DQlP6uOs5QA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: Bdm1FwI_oVMXZaNa0FRESICDd4Jov51f
X-Proofpoint-ORIG-GUID: Bdm1FwI_oVMXZaNa0FRESICDd4Jov51f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7TuJLOtA8yu4
 lPEAfMWm4p4xIQrmSzDkVOBaRvjdyKWA7q38Ij9EjeiZlMtppjy8HhhJYateixKaOXCvWuFwfNl
 J8UvmOxv4LLJiE8YbFPWc9CcZ9y+tHANkearjo4oijZ65MlSQLRn/dEe1AjVaJAymc+xJ0Rjomv
 +LhkOyI9KGuwecOK3TlNUNGYBcNp/9Hw+M54yE1+jUgb89DUIcpngLyY0Yfsi3GL8WP/pjbwtdk
 VdYaKzi0DXp5HofCBDwbJmLWIDd+W5B7w97prEXPNpafENniA8yoJzVjZHNTo1gp72KVLzvIDg1
 E1BVS/U3nwLN9lF8eL2vUFf28Mp6kvRA41Szwo6tPyn+jAFMxjOBOt61LMEMpOzLEx27B2Wi8Ww
 rOd1w4TSir2hmelKDHNPhs6XnyuXAONisUO1k6X7Ppih4rUR3IaM2BEpqFH4qLdQYUPcT6QZFSY
 E+OnFuS13RidE2n8Hpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX+gPtpaxicUiT
 6QwDaDM968wllwKcTes9vDnpTQ9Y+NyX1YZYmfoRuwjxhSZxNdUSJBvxG1CyslweCmoB1ujA5j5
 w3zyye5febO9WOg3Or2ZEGxzDZiGvyo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
0x1a, which lets the OS access the registers of MPAM Memory System
Components (MSC) through firmware, for MSCs that are not directly
accessible from the OS.

Describe the protocol@1a node, so that MSCs can reference the SCMI
instance that implements the protocol.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
index 6fc44105f1c3..098ae3f74d3d 100644
--- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
+++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
@@ -324,6 +324,18 @@ properties:
     required:
       - reg
 
+  protocol@1a:
+    $ref: '#/$defs/protocol-node'
+    unevaluatedProperties: false
+    description:
+      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
+      of MPAM MSCs that are not memory mapped. The MSCs reference this node
+      with their 'arm,mpam-fb' property.
+
+    properties:
+      reg:
+        const: 0x1a
+
 unevaluatedProperties: false
 
 $defs:
-- 
2.43.0

