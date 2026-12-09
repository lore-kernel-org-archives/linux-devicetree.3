Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843200;
	b=pTcUS2uFp2qSFQKLv+4rSTTygPXTYhFDOJlfIgus4jI0KBSMY7Yv3O4fHcFYQm0OPsFd
	 UlzJrNlHh5Iu3i0sZ7u1ngam8H40CSe6TesAKWmSPJY6OE0ClF0gOIRuWWPHsi1USzd2b
	 Ef5mPVbb7cbz6/7k+lYSbiBACy8hezZQ8zcev7ee2pvq6DI9v7rtOWEHX7n0Ys3CVRWEV
	 f6t10p69ClVOAAMofwt9GOST48ULVpTqUwgoluY8zOzo6ZGlwv1u3mtlSADzj5fHnBv/u
	 Mw5VYYLym2NVBGLDsm/zOygtuXmoZXPdBUIOH8LY2yxZvN8RGcKVqm0tlNpUH/3qZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
	b=eBdoNzNxQAIGLloxUeR+Cp3I9OYerTc/WSMMisbNy3FCaR4KCXx0/elMi/KukX/G5Ihn
	 Lx0Q0oDw6ujMuaST4JmSSqemXkoTDaiVQ64oiiorbC6DM9LMSJ4Ziz4mB6quj5wtyXEVo
	 MNeE/5AQ0ha0X/gle4Y30E9Vmm27NNjh/mBiFg+gzsEqkHPPaE9sBK4LzZR2rb3OUSCIl
	 AnzjutWoRVy8SE1n/cQv7+oVG6IfIlzYYGGmyyoxpwB4qJtUCjEiK6s0D9Ms6QgBstKOE
	 7keMtS3PbcYc3FJGY/FtabetPRtKJUEQuG7uFPp1nc6JMoDv1zL4ShwcaHkpoVECzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIqwqs0i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F6C606A33A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F6C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTFKyPO9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIqwqs0i
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8DRi513198
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 19:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD
	5o/fobNY=; b=XTFKyPO9Q7a9zGwVmMLpePCzKabq5z1IVRvoPeN4sQOxKIddG/b
	aJtPuribKp7QFrL0OmIGOLPL/RLq8jUyYMLewbVEHnSCmZRUxrC5oQw1L9GaU6ig
	t1NyGwtdP3WgNB6jLU+93ERT71RNA5TvsGN7m7lIzrHei/DaAs00wTGh7KqFFZwS
	jZKh5hxSbMRtn3bEzw+7hi/BLooR2rsCHV0q6+N3dWZOvFLNXwCJORYWbphnznNI
	3CWc/xGfxofX1aR2kBFDRnkwXLIOCi7tPAJ9EHJNe/JrTINQ/cySq4+znJ4wWgqk
	PfpZUujiJMKpHgfeS1kUt17EQMtn8WGO/1w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0868-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:06:38 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso670645a12.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843197; x=1797447997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=NIqwqs0iO5QGoAezqP3oSK6y1JAlgK5S1geALzoB3+97u1LvGpBbI4yHZmlJqI1LSE
         smSc/oJaduKoGn9///x373zTgV6lHL6hwykEHxgqQtVRLEtuYEL/487wD50alB3J54AU
         6ESSaTUeiuQuad/WZW/KPFVqLqV3WObzf2T/VOwkA02pqMhr7p4Ccz1zbiurPLFicV0O
         c5IqmpA1oLdCOGEclUfCD0kWpprE45ThbymPUVL+cWEutXlSAlMAD3C4Ntd63zjd4dDm
         6NkrZIl7Mv5duzP6P77BtfiQdd5khmlwKLeYne1pEH/jTSG0MvDUcCNM108FZryUUUwM
         mZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843197; x=1797447997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TIc/dHDNZCS7NTe4TRtSuDPFLOidTsldyD5o/fobNY=;
        b=NR6Dpv2mykWXCOOTL3G6zHVplcgGcwB3aiNDnULDg6Bhzy5sNDeG8jj2K6ab5kfBlo
         WAAI/omgjoH027T7Y/59alMtnJHMcPwZAAxALt9Y80l6cnh8QNi6srn1cri+bWSPqeU5
         25wVNLa/bSQ6LaGd42CedrEU9LdjOOkmKfVmpLhB3HnIfmHw+IGQSkYySMpNIl9GQhi0
         4HNp8Nnh6P7tBHVjy3RADRdcZuURm57Yf7RR/i4KxiEy1LdobQdrpR8E4AAcr3PikiHY
         /5YSy4MsGHHY3rckO1zwnktsn3nZxueYhuuPCMsy6tmu2sXNj6ssIBihJ2PJMh32gnjV
         gBcg==
X-Forwarded-Encrypted: i=1; AL+hErH4g6G1/99n6+0M6F2YsjnAICWAiT2Tw2o1YtRwMGR9FJ8ukwBKyl1ZggAguBgSi3h651NzUK67lndf@vger.kernel.org
X-Gm-Message-State: APuU4Z/CFkmGsXMOdErKHNYCTsZM05tgoG+bK7cou/8xuFs1DYAvh+LU
	lTioskigCJJ28odvnHw6wqvO5vvKlv9aWVH3Tbv2w4pN6zGUEXFqT4Kjq/t8KR9yBomOrscfK5i
	O1NLLhccilKJy/+1peV/SJd4JGit5Vzek7L6Nl0e/VQ3wLkS60Nng9svMDYJr8NB/
X-Gm-Gg: AZFdTZdHh7tU2XGTMVNZ/PCRd8pS/TX/RGRZ4yVvVWTdLfXS4d+n0mH7wn0r6+DQPhs
	Giqw7gGb6Wi6kzVVWs1nN82JFLFpcwVRWQbuohaL7KodJvFGbnnbQSiKxVBAzSMcr3geRacwPPx
	/1b/dVb9mwdaGlepqbwwmWzp+uiqaZsNEzg8vjlU4RrnO8Z96OcI43yFj2GFvGW8QCYfqX/sRuA
	ZkrB4SWMyk2pcUkuZATWNi9bivUSJPnNYUxI5X52fvR9z5xThXPeKQfQbc/fezkBXs5dx/rA1hw
	3oJLe8tgnhs7wdDljivH9slZkcZzvfBiZ0O5uEWD3vR4elOnye3rrg6ygH2bFAaYkcybUIufyp3
	Ri/t4MRpW6Nq0iGqVUxCmAEFak8LJ8TdinZEDXHIi5WVTue1+SLaTPZCR7ELlgAqf4Nanpkujni
	GOEeo4XSQ2T9LHJnZl7o5UQ0+CzcUXeDmVP0NNy8oXKZw7E/JHjyQM3io=
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983853637.53.1796843197505;
        Wed, 09 Dec 2026 11:06:37 -0800 (PST)
X-Received: by 2002:a05:6a21:f115:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-41c5bfcbe30mr2983824637.53.1796843196862;
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2016017a12.13.2026.12.09.11.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:06:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca SA8787P
Date: Thu, 10 Dec 2026 00:36:32 +0530
Message-ID: <4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: l89HnL28FDFDLkJZrkj0ZtyykQSkIjyq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX13hOLopWn0Ek
 q1zKmfYoTpsA+E9nbD4nMXCvs5LWFKHlVaxYhPXzEQO27NB/iA0B0sqBYh//b+H4GF6yCtX1Vzm
 d50SIYy7n4qMFvC9sKBysbRmK/FVinw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXyWAs0QxTQEq3
 JDQBQhtUed2E0Q8R10eW6jLRPIcIrm2Q+M6AsJpyBRpdu4Wb8nzfZePsu1I6UH8aPSxz5pjaYDS
 5s6oeJhFUPCoPaNl6gFV990zRkfSogbH7q0ssEsKSCoRFRlbxzv4r0A3VRa4yj0MgHBcC+ymEX2
 z+iPIx6/rcNn2QTLIXauOOhuDqF/Q3vCxAJ5f9U00XESKpzCtYVq/2RBIQ/2NcwwoZYe7JM8K99
 aLj0kUgwpqJPVVysSy9jrKUovEozFcnkiauucnhLwLNaUNbpXztiVY8a6C+WDDNB68JCF6suyDC
 Z+f7zl850doRWC8ay0dBxeVJ16xM2plAGWRyGzXVfNrKnNzikSGFyqjKPJA2xUWCWiaoE60cEIq
 qRZtcwug+O2xoZCDaGDx/JfAyC5mIO/K7gVPpoAbQZBqgqMx3o9h4tWhN9wmvHehJ+g5+W4sPEj
 3ggL0wEWPdTg677aJug==
X-Proofpoint-ORIG-GUID: l89HnL28FDFDLkJZrkj0ZtyykQSkIjyq
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19a6be cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072

Document the QUP GENI I2C controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 04caf622b3ba..4b2acddc23b1 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8787p-geni-i2c
+              - qcom,sa8797p-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

