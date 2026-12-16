Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407283;
	b=0KrVVdzQfWwr6sYmjHLxXJ3MslsKZoQXke44rHdCRNgdMl1BjZnjCROmqoCAEIR6hgT4
	 sKOwixw4YllUj8dgks23zVPosWj7TsUvC+guUtK+noxayMFDwd/k1pNQ/6X3ufOSB4Wae
	 TIO6Cc2g/fC6cRxlFj/BbG0tJiGxHgsJALOvF/BdElLJEled0yLnhjlQJhr9k5vSOqoJU
	 QRXSgg2MsvyEoKEqbRP99hExNAsoHsrOM6UgOsAH9eSSF8wJPNOC+Ql9imCLbsUl/3mtd
	 QBAkRsQPsLsjYNh8pD71EwoRFSQVBoPwv4vApdf6nScEE3WjhF6oe/FuXxkQwa4BunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
	b=zJikf+ZMbnnlsyXotXhNa5hs+mpoUR3Wjo1obZWB1545XcwLnbGb1ZzvHkcM/AafLX+f
	 lPsR0UDAaNEmhNRBP+rH5nafwXCWcIUpCwxNzvzqn8oavCurs8b2rAlOTGBhbZ558e9Ig
	 XrL27P8k36hhYbCA5b+T/O3iykkrcSJwDiHAKpspLFZXClBW8sGTmKFlYkyxkuDYnyILF
	 edoYVPoERMrzMERAWD2Gewbop83aU+0hNLPgisebWipW0eDMn1ajZ5xw5HzNfgkKu9i/W
	 lOaF9lJaWDo5RWwOIpWiqYOGpjS5zfoERjU+xzJOuN1xwTDY9f8E+5Mj3+PFi6vih1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ri8pnRH8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i29BOBg0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08887606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08887606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ri8pnRH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i29BOBg0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rWSr106094
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hVZFD15qJwv
	U2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=; b=Ri8pnRH8TSxa4PPeRxLqgmfM88W
	q7BmAguDTkSQNitvvI8eE+4f6ccs3BzB3rezrYJOXMGpN7kLLdyXf8Xlp7CCMudv
	IONnDtDWPy099pEHpLeSuT0SYax3/atGBXtE1wbgdVBAqAvMIzFu6QTN7zNBP1FA
	xkWTL1kGF0xlw3CZZegGRoSTitcopJFFkUTE47lMlf4/n+uzR96Ohvl0U3Z1fuJQ
	X2xJlP2TtkYxAuufNeFVJn6qfRn9ibC+Ur6gYryLck0DEgELFr6aIG/3F83EETx5
	t0ZRLP6PuqBeMEpEFNlqPGObs63Eys61qx5K8PUBrnp1l1dbN5PNJTd3AsA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ref6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:48:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f01caa8ab9so3069075ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407281; x=1798012081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
        b=i29BOBg0Xz1QjTqA/vTXwxXa7eEX1jukmwuNT2AfmowHCszJ/+3I5A13M7VxqwBSil
         geCkqhkYjNj23w6abyKiW4dPfY5ABvVGjJ2U9ylCV6ZKgoc5p6OrZKs/uNueWJQH2jwc
         iXibmaLVXL2FOZMDaM2II/47UvDk1Uri8tXjRrZVaO1wZ9V6VyktGygQRjhUPTbIWaXz
         dH7baTisbs9NcE/0gfvxqsY4eFuP/6uZVprOgZnuSPm/rgtKGgTLmh8Hl3uQp4W7sQU6
         QeENsGG3ibaQC7uBIfbMtIXpyodd6NlkzJUr10CHqFqHJQZkucesBfZPsB3gVur1Oc+2
         7IJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407281; x=1798012081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
        b=AHWxczWA8xQ6bxWhkKcExqVHvJ9uDJRrG3dvtm6Uw98P3QTGgHN6UR1S5pBlrNI5vQ
         EJPaboFD/qkaCND3WLIwdvgQ9W+LCcerHEprDfIz1zBWgBYLlIrWQiYELSpcfo414JTE
         tDEWabmIrEXUOEWukLpxvqYsNvesA7MwS8ykPg9u0pLh8362rCr4Vi7EfDLBsc2Llpls
         3NbOgGg/rgmOBwqHxImi7dCqXDlxDB4xeCQIFPReOJx+EN1DPgL/xeDHMkN1a8C5ony5
         Rxtk9QjgAitbwg1+q3e3XsaB/D58XYGX+aGelez6p2plKtISiJtWaagj5gOa2xzUgWOF
         4vjQ==
X-Forwarded-Encrypted: i=1; AL+hErGlhlrF7Fx3XRF5V/x6R+0A+ABDIc6qnVFqEqzCiUzPTdhE9e+WKd0/Aaagjjl1ivuvcZkY1dDZFhoH@vger.kernel.org
X-Gm-Message-State: AB4q+uFdOZcxzipBImPhK5jAcDx8f1vxKzEoK4dSJ2s2iKObzzdXZzJM
	NPJGV3LEqL50i4pZUuuKHzW/BSzLtTPCMJi7bDLBDYRAOWE/e4Nanv0dy3WRlBVGFbYXf3vCCIx
	X5dJjqQNOVeFqK53/LbcXJWG9rEZiI2QprRiQMjbDP0YAYNo45ISR/okf8Z5pINAq
X-Gm-Gg: AZFdTZecyzJF3kwj/AAHrQS2C5gZbnnSDHOcJ3nEcFstavmkXczXDE/EM4RiKvdJMhP
	FkseVrUYjkVTuTMpG34Raqup2/JA3BrxZ8RKZE1bRJ9BqUifyJPmPerP5AcHNt7jeDYZdbBKhfZ
	FdRQM/nJsspYRS8Yv2pfXPOZLkkCPKc22dfk+z6051NfGlfOzVDC58VvkvuvRdmXbhCY3Bb2+Dd
	7ElbaBxt9rDlM/zqoljCWzFdNur311Cm8/LGVHF7Ky5T+fIsBJiiExg7pCDBeZekn7Z7qU7HWJl
	iA+VlO4DEZ2BTNN/NlgCmkOEgIvwyKdqEx6EzuSMVzi5WMml+OXA2BHDoBxuWVo0V7FjeHTC5Tm
	YoeeJ7c1EQ/yJCq2jzUgP7jliCAPKIuIbPP4+GGfVV8WzHXvCGWdfVPYhdKWOK9zg63eqVmSprV
	3zzgEAQR/2IZ3e93l8x8J5SCUMCCaQLX4Y0mOuwOFjNrm067XBpWZ9doQYEm+8B/q1WgrPX4ajN
	QJTOQ==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27062355ad.1.1797407280855;
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27061945ad.1.1797407280241;
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for SA7255P SoC
Date: Wed, 16 Dec 2026 13:17:43 +0530
Message-Id: <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX4UJndNdtmZHp
 H480rH2ZnGavHR39PrsOmJBVuFwrc0kmelvBR7CQMiKyjLvT1843YG33TtlonNYKV6Evxq4xMf7
 JB3Bmt/YXWMv9SaOG1y4H4+zFjJ8Bs33+7upop9znQX0U8znseZpYx93KZGAwteQV6tF/9b0Yyz
 O0sdUzZe4e1JhS8zKF2PPOM3OAMf969LrpNyXZsmN4KwtYYwdI73iPIgKxI1hvfmnF2s3brlWvk
 JOgq2glw0Pha2L9PBAG+a1Wlbbves6e6koVwswf0kT6KAi2ZjtGObVjWEG8TpsONR+HVxhVmH8p
 Opp1SLDTvzu+Qxk7OMKDauZNjoUw/vz8MqmmC8mCTuxlcneOcC8x+nCfC2SJ+n3AztSlkSdLsGk
 p8cKfllyGIzFmExad1mInHNkOYlVObp9aVj1oSoPai/Gs0mbQUE+3JZ+IysIAUEZrOw2s6Sqx6X
 132NPkk02E/dO+xyByw==
X-Proofpoint-ORIG-GUID: Km9Xatu0eum6qCFaqln3AanWeu9mzujh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8W8ZF8qrFVs9
 tDhEmewTaAjw5wTmMFFKSWuzABjwUZk1CGWIUWP3bMwViUefm36eESt54eD1XJCBJpMKboxi+u+
 +9wPo/RZgoSckj17M1fuXqK23iZagzs=
X-Proofpoint-GUID: Km9Xatu0eum6qCFaqln3AanWeu9mzujh
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b224231 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=HP-2XRvapDmW-c_L4eoA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document GENI Serial Engine QUP Wrapper Controller on SA7255P SoC
which is compatible with SA8255P one.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..4ce36780c183 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa7255p-geni-se-qup
+              - qcom,sa8797p-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa7255p-geni-spi
+                  - qcom,sa8797p-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa7255p-geni-i2c
+                  - qcom,sa8797p-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa7255p-geni-uart
+                  - qcom,sa8797p-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa7255p-geni-debug-uart
+                  - qcom,sa8797p-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.34.1

