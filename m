Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118792;
	b=C4KXK1o6D0Jy1EnFFVFuLP7c9DQouZTQMiW3EV8ljMaN+LhVIRXe/ZhcWXmNSTsB7A0P
	 CarJaz2wYRrCe5+AqIsm63MqJox3wQt2g84EYmVFx82dvdEtO9AT+dSteLxbzOdWzdaA+
	 l3CarP6dKMFjWDzF+K2KhDzRtNTXuP6bMN1RIBMO8OkxiuH17SdqmYStFy4CTVGyA4x22
	 yMdboHoyWd+3FPuTqTe3lSV/0t5XG3/im3H7Z9FyqZocX+XWpIFf9Xdl6jkeFofqdvrTs
	 L9fXeUxtiMMmkQGIgSJmjqWue5Hton1oVe96+KMjKhcbcNbfcSmkaX31pPJvKJgdSRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
	b=KgVJZ3pVXI0qpKEMeIFmjjA+1scGUBoW6sg7IIajNBURUQSgpSNJ20R8kR0wuJ7Nt957
	 BiFMbP8APYCfX/YDnldMIbIWOqClAB69ZYMzy1vJU7UtW4OioMMFTuVEaJYM3FkrCHK50
	 EY7VIQgkmQsBqZPS2LtnPHbE2V27HhIklh5+ol60cpcHkZwQK9QFlfw0Om7HG3n5Dpqeo
	 a0uBl8zcPwuZkSkdhA7OA4KSNpnnFn3Oh7ZX374QNUAU16bm9yaDXMbfbK9cbp06gpaq1
	 nH7nat1F901rgq+evMUvCqm+lDWrvekvEkrjcU20yTpOepmZhQRgmAxfauS65AgaQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E01606A321
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E01606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3GRP473942
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=; b=VARgn06uRaZ/gtV1
	1liLjAa4OHHdQy1D3fy8Djkzij0r7sc79ULp7yJrtQEWnz0lfttGrRjkWSjYlNzk
	zDuwfHp+X6r1Ez+jmtTrnx7GNA5pe2MQ2BPZWqzri7K+eS8c+qZrlSMBaSTk5YmN
	M2zwP8ivzsK4UgMatw9JRELFyU4GJ1SZBiFpf2piHUiwCz6E/1AJvKhFOgDozjNJ
	q7VZjoLK07psUVXROpd4jW5YfxN13iPuZBn7NbR1+adupDLmIuL5QrJnmcBHwNPZ
	rvbi/FqLZwqkiMAc1NKsjZEhkYqlPL3K/+PD15xQuxnZ5AIECCA1N6zLE6PeeUF8
	GiksCA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnge4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so2850388a91.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118790; x=1798723590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=eILknhOyjIv1uV5NgQPTzSkau5KkPuUC1+y9Dcb8iHhlXI4X+ltFKsYIOnXDr5RBNG
         uq/zh6g4wgfA73vOXsCzwMuFBhL7j8wk75UxoLnMCJ0DUDmlp/pN6kVynb/Jn58A9QgS
         UGxree81aTXC2R4TckCH6ps5zSUvTYV1kFPWJc34ZsINsFpo0qUyKWq11iNNE1P3GUmj
         tjLQMp5ay+3dGDUtCEcR5CEBUXs/gj+xWAUsIuhrqhudsvqA2PQDv0Wz0iQkeYCvWPAP
         iG4t2DUU5AfFdxAT7T9+fkBPAGPhYW0mYgQSkJs9stIjuqX0rvWZyr56NlIpVaLagN82
         IlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118790; x=1798723590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=xQp+ERlHDc2dtEkkG3zEDK0Z3GgDkXLzQ4KGuWwBdVAg28bftZI3uBj30vI5ebt/Mk
         P1OVaj47Px8145y1oIycfoQJVh2bkleEWmY9sxH1wc+YQLGfxY1ipIXjdI4Z30L/A/gh
         CjPI8N/uOWxs5GC7nVYHy83UpY37LIe9tnESi4+o9EHv+M7jpT9ElcGcHDfpOsZHVHZp
         MqGJsTJlaGBuKHFRSPVsbGUA8zwOkdBZTbS3gE+FMAnK4+oach6dq6xIRSPczOyFFIN5
         y5um7XNtLP9OTt1PqtHTVc1rcHxW+GtQcyS1phx2igXzSN9BQpa0y1ZH+U5EuHPXc1Fc
         t4hA==
X-Forwarded-Encrypted: i=1; AL+hErHLudQ/mlqpVOe562mPZ/ajux3ogfsBhB0PHnjBQ8PvH3XXqhMWMPWI6d7V5CrUhzGHpf+Nilsx+j2S@vger.kernel.org
X-Gm-Message-State: AB4q+uEcpqvb7AJOEWUy8jsyMCRpaS6qltgKtYnn5qiTaAMY3irmCzhC
	Vx83d2pqMdV8t78jxq65pLqjKScXa6CZQw8ZMk4sIOKD8BoXfhI/J5r5c6eoJt8gsfVqkaQ5QvP
	B2FYycSEdxic/0zZ0HrS1yERmtEU7HScFLqJCivmpqUTUiEgvUshXhiGfKvrT/FU5
X-Gm-Gg: AZFdTZduFyg0fDwb6dQFC/f5BTHKnR047pH0uqmBcD525S95XXQ5rwbNjAOmJPfOJ0P
	74ryw9DgEd0PBS8fXngp0hkOdEo5DmuCP/fk4q+nMsRKMkFzIkoapYbqPxdo/2AT+Hh7R79K2/M
	/zNYUr8LzhcJv4zUiobxEo2kt0DRStPTwpmb+tUfjqCIQIH+QycBYrdCtl4Gzh0w6h56nAdBvQU
	V91lhekw8zkTkLOhd+zs4ea1qomgxcQcdtMrON0wBtOhIKGqXMnuHyU/ohUvCurXOHWO+xZ4KL/
	oAIxAwU7EYCOpwfBP26tVCSwUIbntp0zurcrCjJIIsKOT7uIkgmSkXA6lBBEuBH11ub6B9VFvFb
	RP8XzTGcHutJGHKkVq04vw/UfS3ekfoyU8bDeLAMxn8moElWzRprarjbRfgM9I2aB1dwND+leJH
	2NK8wLnRqVVPVHwN08PeigkVs/UqzhXkofDRC0tw+BvBrN0rE8mcYut8U9MhoLtyYxWzzw4Gv/E
	/1mb7mc6Q==
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392382a91.10.1798118789558;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392372a91.10.1798118789101;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:28 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:51 +0530
Subject: [PATCH RFC 1/4] dt-bindings: mailbox: qcom,cpucp-mbox: support
 multiple regions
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
Message-Id: <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1390;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=cerU3WNHrkVxmgNRLAailYqMF3iXnXKyjhX1Sz+opdQ=;
 b=o8onMG0/fFkDiuzmZdPT4Ky7uy9f1zD5h8FEayZmOBOH1oLhaE+geKlaOJ4b5h00TYnhrJK1A
 iQCHJxy6yeUDJG6SMXgJD4hmslJl8ZVXxz7d638nXR+t5IBQo9c8OLM
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfXy+c3/SucMlZY
 z/jithXw5PJ7t6TfCNJiWKtVOxr0ZdqQ+5aYbawYY6UW6bkTRddkg79sQQluSk885bpYqOCbn1X
 3NB7ynblEPItUK7DfIvzmOiPgbfzJJAzIj/2NuYdl2cTJcEuHJPFBj6TG2zhfL+KcFr0kEm/O1D
 gVYlKMV1lTIW1f8pviV4SmwE8HdG5ZAVZV4eFHnLf/dM9ttwrA/xPXB43yru7Xqkrr77Z1frZZW
 ZTQqlRxmC2a8ftHVyJy9phSdmw+qpQoizJ58utodbZbB8X3d+Y/He5fXtPfpGfHyUkEgE7k5JS8
 wZwabDrjGmS11UdBL5mqjCfL3qSbHcdhfx2wr8/lY+cZ8j3nJsrYfZ0bD1HydInMIXnJE1YZlWz
 wp9uHfU0WtvfP4R4zx/xB1GYVeOBhceLhVwi2F7Bir0N9rzBQDA6GrLErrO89k40mRhpO9NPAIh
 PQfCKq3mQibC/wWB/BQ==
X-Proofpoint-GUID: yimPXO69jjLncPMJq1An_EZrXB4HWZto
X-Proofpoint-ORIG-GUID: yimPXO69jjLncPMJq1An_EZrXB4HWZto
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d1d86 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=xyU9riZhwRvQypG3n0kA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX15csvGaq01WR
 oNfPYUHJ6prLIBmZUWeCjtjZrxVw0zm2hw1rtaK6BsCSvLD6iJFZasB5WTXc//LVL+GeoDc4Tti
 9Im1Xykuup4kljYPtL0f01cvbDhxP1g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Describe the qcom-cpucp-mbox driver dt node.

The new representation assumes the first reg to be a shared RX region,
followed by 1 or more TX regions.

Mailbox client now encode the desired channel and region in the passed
cell value, the first 8 bits describes the desired channel and the rest
describe the desired region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..9f27fe9c0cf3 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -29,14 +29,20 @@ properties:
           - qcom,x1e80100-cpucp-mbox
 
   reg:
+    minItems: 2
+    maxItems: 8
+    additionalItems: true
     items:
       - description: CPUCP rx register region
-      - description: CPUCP tx register region
+      - description: 1 or more CPUCP tx register region(s)
 
   interrupts:
     maxItems: 1
 
   "#mbox-cells":
+    description: |
+      One cell encodes the channel in bits [7:0] and the TX region in
+      bits [31:8].
     const: 1
 
 required:

-- 
2.43.0

