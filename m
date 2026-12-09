Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846423;
	b=xlfaDQzCfRfZR4ndDlmTHm5TAjm0eRcuNSqQ7+uKwFvIhL1sP5wHww3SVhJmalh12Qgc
	 OEYEEVaEXyZpuAevrbNUIWwGSCyw6Ls/APZnC+/jGhYLjDRdVeUR9x2AZE0Pvr3UyFoN9
	 GS3mP93yM6f1LPJ3KbLHc5HzoiMk2/zsS7jA/+EH1J9vesxoXntZy0FTndokrbYJlzU5j
	 yWHp9K4z1LfY7OFc2GdgCLbAeF78tc9WGRffwrlpL7F1dHG01fkbl40nuq80GQ95hyN/T
	 2obGLSHEmpNLj7O8lQNbny8RxMlgc/Arbb9DJpCsz4wXG23tafjzajLOEVwsgWnUl7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
	b=E0Eve6zb7Pj3kXnr1Z/25w9eGcTDDg3Zk9jh7NFu9UtrYEaLjQ1cIzvPtUPWuzkLhL1U
	 Z/Ogfk80efB5PHjodxoe+habuYp/2jbwdm6kMyR3tO+bD1QCFiphjnKxgvVnz9xnWkVG3
	 bGATv0sOYGYyFCJxPPiqivSi5iAdBxdhBi18/5sU3o6JdUp6fv/CVOVMIws/Yk3uJftiE
	 +AY1/d0wzn2Us3ZmmaGFy7OEYuPh6nYSuP1wiqK12vWI9InJ+viMue/cSPd7zSEbynA2w
	 IQybefEtn9zmkYqxR2Y5pd0CbLoD3NlrkR/6zOOqnWLc5F3QOtMXdGadN6s32B79+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyCDgzUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHlFBqrG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF102606A325
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF102606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyCDgzUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHlFBqrG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JXYrH1658558
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 20:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=49+QhYxoToW
	N49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=; b=dyCDgzUHgBajw2Btn8uIfYPaT3s
	IIof/wmlzGj3NNdjI4LKu539LowRuIZGenw5Xi1xlnxLnhf5qa4FOWmwqJEt026b
	xBTfLB6Jxc6hLbjjNncBfLMqE9ZZUzjcIDNcGldtGO+Tn2ysJiyMVLN8sm0NkDXe
	9oQC9O2s1Sh3BfFXZzaOkYBQO4uoBweeO/lGC3/630H/Ou+40w2oeOY2oFgl/f13
	0LGL0uca7n3F/d9Rt8xBROxV4TquMSwemSUjNBM15Uzq2x11tFMtNhxsAmkJ7S41
	L+A+FL4znfw4dAwOi+4wAZaZPlM9Wf8WAwJRGYDbQWbaAw06CLj6+jF4xSg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9nhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:00:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so999754b3a.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796846421; x=1797451221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
        b=QHlFBqrGj2eOghBZFfm1atG18ZpV9EbThWUgRKQiUU+4F8He0DBw/XFM3kiXzrAuVZ
         WJMOM1wjjnIl17k1nNdEPOuRWEIA7pg6UmcwHyZJCJ6mjKtKhRu6vcYpT7G3GCk/dLUv
         IAKvUQr8OgsY/eLSojuceBWQsHQxVxxE+PTBZf/YLaZ35jqoo0/Nczt/BHXNILFauivc
         DK4d3ZFNZhlKacKKXh1hg+R4LUwZKOXUSLhbruqlKcVW/U1XTpxxFViJAGv/JVFVx+lq
         oqRJPyEX+B67XIWToMkeRgk/PCyJ2ikuQtWswSR8TxadepOT0L0B/s82Vui8WfaDgyOa
         5ZNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846421; x=1797451221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49+QhYxoToWN49HoPEUHp8fE2baqBfvK+Q1aqd0+/CE=;
        b=r4Qmg/PVMG2vqxWkO+XZ5gdy8DmhtNrdFw0bqoTZVwUU0K7fCv5AiD5/o3oFQnQbj6
         x5yx67eLWaRL9xousuHb0e2DnkPD7zzAVpSVHcJWTWfLhPchxUucN3nTxfiH7pByKrn/
         VjTsQvqdJn0sIW5OtqX0sjbcbx+BFbTVw6Xr469s5+4Qb8qMynOsqHQCRgiU4LHUJXov
         /Vjpx5Su/GJs/0xmChy9sqGCr+gyPTgfV5YUK0czCrQb0CdVZiwwrUO3rUGt2nWMNGSj
         +YM6s3eI6YKtTUUgwUyVSsQdcqkqo+Eaj+VqRv+O/aGnz9OOqGnPv/hq/IGZAnyn8Bi+
         s8Pw==
X-Forwarded-Encrypted: i=1; AL+hErEf7isVL2UF/wHQ/pgI76AJqDpDGlwqSD6Ni4rbXK7OimFelhUa7VL8FoflC1NAfz84xFdBz2SIEppc@vger.kernel.org
X-Gm-Message-State: AB4q+uE1GYIGRBI8GqlQXP1b5LQSL0MkwBDFgNVmix7FgM4WuHRgA3jd
	6rMIWFw2pK3hIK+bUVTHhaAlH9j4Kx0n/yl5R77V/TMViGAoG1R4g3zbW+Gspezn6lJFnEVrrbj
	oasY3B732yAeN0Qn3Nch44OBuR5QYpf+K9JvclseaW+eOHHqBM+EQeIFwmwVFiQeD
X-Gm-Gg: AZFdTZfLSpIualvZt5D9uCOACX715Sf4jdlRgmvP90mGkG03Fw0d3TsiFr62lBNT0zY
	FclTJIryj0MYET+fQylAkI2l6183KhbUTORWXOs/onpnoRzlqQ/WPni0VSdRVWhiPWv889sM3TB
	jcHxXW94In20pwtCOcOM0oaWcGMWjLuq7toHR+Ehmvo/DhgBHZOZtmGYii5rwGd9fuVFvUx5piZ
	x3NhlJUWjw6ZXahugCmayhXRvTPAK1ZoPiYhwy2VWIK9LNAWWH4o2MPlcfoHOVBJanBCafl40GN
	uTisayw1g/qHJpUzgdS2KwrsBwB8YdlqQF3lo/NO9jW3BiH46uPikNEv0ZsOfoTG1oemJSzEdLa
	2jIqUcGu+zAuJaX1unImkeHCpkybyJoWXCd5LWYxWOBVebl4xhWRJRcxEVuAe7+EbymHaFXPDho
	K4W5PJfRlr1JAGLt19fKnByjSk177X8Vi8FBIKspTJJg/EtBOtLQSn3Kve
X-Received: by 2002:aa7:88c5:0:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8e4f88fe75dmr3870067b3a.1.1796846420649;
        Wed, 09 Dec 2026 12:00:20 -0800 (PST)
X-Received: by 2002:aa7:88c5:0:b0:8e2:78ae:80df with SMTP id d2e1a72fcca58-8e4f88fe75dmr3870018b3a.1.1796846420031;
        Wed, 09 Dec 2026 12:00:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc477381sm2355024b3a.41.2026.12.09.12.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:00:19 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:30:06 +0530
Message-ID: <e798e364af988b8d3a224fd84b214dd5dc942c2c.1796846406.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX+WpxczLzl345
 6jk5cEENQzA5MW3jjkfmn6cDF3G3Cm3eQxuii/zvbuAcIcMhmH1l19i5kjnaAhDeLXWhqbqUA0I
 kkXaZz4xQ4VbjSncuoWOtxDQzrEgEdA=
X-Proofpoint-ORIG-GUID: Wty8XVXnWTZpqxTL5yY_rSTL-oQySn3N
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19b355 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=dqOj3osSuYN_vYh5zBgA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: Wty8XVXnWTZpqxTL5yY_rSTL-oQySn3N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX0CEhu5iFUUi7
 iFeYUINcpC/JmLe8iq9vmCzrh9qEDCaiuGmEnJ6nWs8ZFkd9mx0eTVJOzdolAJ+QeGHgM+zJaXv
 WcZg59odql1HjK0KvR7SfqH9tdwGj1HPGBh4DBAo6htNhgURtVbZUo/47W+AEXFs5Wq475l9xbc
 ucnELK3ns3IfQq21nEpTfqaP1jPkpNAXgGUO4n8AtY6MA4H0ucjrSx1BHl7TfnuyRxoixomWRk6
 YIWQlehmsliQOTmSDxh9c5iUvRtViD3wxVRjTttG9awNo2n0y2rxU6QyEmX6ThuMxIZSlFfjOt2
 aDWKWhZGSaccuUbCPj8TPiIQFLox+bv/lugUNe0SjRZ7xm0m2F+ynu6l11H9jBr0BL+nLsXWdRu
 PZVttbgAs8Gi3vJ+kg3Y73L+y+mjqWZAdFsfh28CAw1AjiP1WiHg7yZM9mD3iylvTqlBtOiOYH3
 MTo/sVOuNx569xbKqjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090075

Document the GENI Serial Engine QUP Wrapper Controller on the Qualcomm
Seca SA8787P SoC, where it is managed by firmware over SCMI and is
compatible with the SA8255P one. Also document the SA8787P compatibles
of its serial engine child nodes.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..dd770cab892b 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa8787p-geni-se-qup
+              - qcom,sa8797p-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa8787p-geni-spi
+                  - qcom,sa8797p-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa8787p-geni-i2c
+                  - qcom,sa8797p-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa8787p-geni-uart
+                  - qcom,sa8797p-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa8787p-geni-debug-uart
+                  - qcom,sa8797p-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.43.0

