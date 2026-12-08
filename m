Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737571;
	b=i+EXFAjuGtjQ0mJyidVKPJPH6PFz28TiMiCA0gHrtZnwqX60bgIOrCNAq29WyZaNWTe4
	 gGxV3pHO1xiViz2K5HH1p7yKY1z52S20obbnBUFTtyT1IUhSKKRGI6C9rR3i9+lJJjoGh
	 pJCtz2b12QOHiAjAmfgRNJbPRSCqAEiKzxE1UiNwn4vS2ZPVqBGF5AYQ77GFxvvquO4N2
	 564nMRBWozakxlJTPwQA7lfKxFjtqDd8FXWQXWQAhjdGRyR6hNSSqZ06sYrDFFOS8okXo
	 49i7adL5CucWXwfOk1MnbVPhL6j0Gk9zKJSphRZum8Lrn4S+VLrRo4qkKCg+VJ8YMtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=tiaa9clCHCEkO0OhCSmo50isPi8+mPXV/XI8M9k/p1EG6O4MD+9XvBNV46Kc3UHe2x0j
	 wJC2Hp6y+0Zm9d1ANRVL/kIuH92vfYryEfLwQ/EU4vgkznRoiPsBsO5ploBTzeXIOgxkf
	 oKUmyADqxUlOsUTHj3dLxWSUOacrRYzRE3+D8MrZFR/KAMGq+B18WCMTSD8qFyqIV6psg
	 kc5iFm/aFJL7maiJKUM2jId0SIvlFMcNsz2x8zu0ywDvRMpbsflEhWXWJ9TBXd/tKCMS4
	 9LMB0cI4F+vANkMd/9tWa1WyL0iSF5gWg3vtcJ/7CMUjACXzd5R6eKbc3/VInNYdvug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJBJX0RG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9423F606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9423F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGGtCg3o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJBJX0RG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBmAg228918
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:46:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=ZGGtCg3o1vkoMGYG
	MLFiODUNXfe/I43stsjoTpijRLPiDqzBdKNOaHV9TOQAQeaNOYKehyMQXkTOSnHR
	3LxML8TauCZOEz/Ksk5jbBXSQKf78vn2cpKD5P8Pgdk0c7XDEM8+KTniOEBRunDq
	v4VELQUREOigcUmRPIUROOf3QVKufHkaNV1IqvBvNw8i/eLFsubG+wmfp1vpHYYm
	f4MrFtpOKAkf/ngehF93NrZbYuGfKN93fEyflaXkyZ5wjQDGj6iLGfwW5GtYp38z
	dBSUykCi/7jSa84U53NGi6nL5xlrjObMYvFPbGK0xwXC3HmAm5Q3s1Uz2ZNsSUaf
	ST2ptg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3btvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:46:09 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so655525b3a.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737568; x=1797342368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=hJBJX0RG65VZ+wnNa+SjBtOqp81qiQAyj4XipuGHnSRjc5baMS308kvhTZPaiNJx+R
         vG2mZ/8cgXMwQxu3P6TdbRnuDY+rTOZanQ7Je2gZZL4kEANzzapur8luLbf9znkXgKHT
         Og7kUn+/Xyl2nZCt/U/0Znrb2E6HIDSc3iJwwXhcwEw0MEAVFDp8EssZyORX8+r+Bhil
         srwZ++sPjKDbiDB+BNrB3kWJlIHPwp17JhbDgUDI1LUeZkbYC1pi1Plugu96PTiHTSJ3
         hDzgScmiRgH0TQZ9htUEtXgLG5ODi1mmM6LQJ+gdC8RGIE0yFZwVJTZRwd1qJ5YsH5JV
         qTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737568; x=1797342368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=B+hvQBtXITIofFOPCYjz169LApKHt0Lie/MbfmWa2aqwTT3bEdlsDwtuP+pUwOQ8Q4
         IpKogd3e5RXA3CzvoZyEJOsEXqCxN4nxxPSChSSGUo4+NfdyS/U1OYCxHagvU9uo2Vgo
         kMVKVx7NHBJkXfb6RB0P/k+geSZY6Z3Er/8Fp3pdEfxgmS/Rso0vlPoxqUnn5Ie6z0JO
         pyyzcajqlXx2FFXbmjocToMaY5nu8wCJlqYninUOcQSt4rdrsCAHhCZtZEKbKxC84zcR
         FKeCQRGBUYlUDvMjy74aBcus1tZGr+2yVno3V4rMBLlFVlO0QuL53I+QJ6avDthDs3on
         rSig==
X-Forwarded-Encrypted: i=1; AL+hErHgzDb3MnW+VTNagvfCqOgvWnIMDX4o56gE9c/SSn9FYZbaZ5UjJq7gZuxUHM2D0GCgBFR0vY8osMA8@vger.kernel.org
X-Gm-Message-State: AB4q+uGoQO9SzlEjJ3NVjiXk2c6ds/NK2qAoRxMvCkSayxLJZC4zXsLl
	iCdmaELycwi2Ruxrl3bvax5M82Jn0drfeFG3yk3yPvfwhe3hmfCQoCILA6trtbgj/1Bl/ta7VWd
	ZmvD7UrtECq0lwQ5B7p4yQBM78GSl7FIUTn+6x2VUQGXpkTzde0brxaZgBJdsT2Va
X-Gm-Gg: AZFdTZddg7SGS4TdbnDAU7AP7oEpuaLJvo/7fYVIXiJMM8F/5jybOHF9X54ANHbgUw8
	/8QRNulVmiV3onL6C5vufzMFv30+RNtd727cb7yTnBT8hQ+jz36tXeiLac8t1drqm9r+nhcd0/l
	iODl3OpiWOmiSbRN4tWqwbrZoZj/KRbPXm/bSSjoVzyvItmgUVxuTGFgRsvzMUIx68Y1MKDh+lQ
	MTeCFfC7L2PEkeE38nPXhVfKJZK+7tdzIUxODv/MhOJUvsPFchlcpxzbqQhrYSkuZ8UYSG7EeTh
	cA8VXKBItCRoBp71OiIvPs6ho/Z/lhNrESdrNnoRcyEmrBVICSrg0+yn9agXJV1lASv8QcNwgw9
	sFFY7rLv/Hjinuvp91ddjR983LM1L/Rip1Uxcg139Ds3tZzy05m50EIVzidR6GZXWkjg6yxDYNg
	vPuOqXdQs=
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285758a91.60.1796737568434;
        Tue, 08 Dec 2026 05:46:08 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr12285741a91.60.1796737567910;
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:15:55 +0530
Subject: [PATCH v3 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
Message-Id: <20261208-nord-pcie-fw-dt-v3-1-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=S9OBwKRhpNoxqmfIn0vuVybUZ51Cr7V3ttgYugd2PBCcyC6r2vHjWFiEgPaZoBWZkLOyQ91+E
 PvY9RR/Z2NkDbZ2VuQfz6sgBw+rD6tAKgeuntOLJIxX/YEh9m0KvaNv
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX0WLSiJT7HeBO
 mPaEYxgEvJ0XBUgzj/u9SL4Urfm2PeozcjpG0hLyoGZ0fEevXIWuCdy9hcoYB2Qu3Tyi4niG7Qf
 DPIP1CrzwE5p6c++3KBoqitZ9nLj2I96OlMJishDztea/f37wl5uIO+ThPt9US6lUqnJmpLWn+Z
 x6UFQi4FUxKYViPbKCRoAjXu1CLJdd6hdgYXI+0mC24fxZXX0pbvfB1lf07WpiFP6LfRwOeOt2a
 //eA1basYXZfMT1z+VAy3etAtZ+m6hPQBUAi2DNRjDDnKttPLFtrz8lED1wfbWPH9nrd2Ixjge4
 7pFEVcC8UrHuVpUxKIwpZ0504VDyxyp0XrFldgNhn81g6h07Y+LWNpd/G4RM392emM+3zXUlrNL
 YVYTCN5WY/pZcVUPK+Q9KpNubzvXBLfvovhuFk/uTlI2g7jYvmF+Y6xAcboWf6lhJSXZcKAPAQF
 5omTtUqgNW8fYPowfxg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180a21 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ODSugSX19zISuibOmVsazVQ2BLfuWrGz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfXwYyq/8eQjq0r
 dPOLnGE368tF1CSzSxqq1JHvcYhbZi/TI6KEi3jMbdv4QRdShExznhG6HZ4AQle8JcNASZluBYj
 HcthqQ4+5zhpQq3N/IMiSWvDFDq3bCU=
X-Proofpoint-GUID: ODSugSX19zISuibOmVsazVQ2BLfuWrGz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Document the PCIe root complex on the Qualcomm Nord SoC when the
controller is managed by firmware and accessed through an ECAM region.

Nord's firmware-managed PCIe controller is compatible with the SA8255P
controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
fallback compatible and reuse the existing binding.

Nord exposes an I/O window in addition to the non-prefetchable and
prefetchable memory windows, so allow up to three "ranges" entries.
The controller also provides a "global" interrupt, so allow it as an
optional ninth interrupt after the MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..349099e300da 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,nord-pcie-fw
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

