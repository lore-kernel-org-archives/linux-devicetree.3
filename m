Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218523;
	b=nb+HCK8V8Z1C4/1SQCFLvk5BfZ+HU84C883iOUoHD2ncEnSL1bOyoi36jAjgsKwu6kjw
	 h9kRzHn8HCuitCZs+o3zejmewJZoXBwIKM9f5QjHQnuN9IK0RG9TxqYc157Js4FtvfSrx
	 V3y4+oPCFenKvYvF7RcKRbMJ6svl1VDuSXcDqmUkdAzhdjhWGuumHQMSsDRfambUz27Eh
	 K+BIeVuE2L4R3PqkWRK+xtz1fboPjRkqcXC7kQDvpCA4qWqMgXvR9sdt9qHOM5UsYikJt
	 itE864qJmENLHosBJ9AtGRvvDiSs1BNkBivrACMUiRifxGJ3y7xxQpsrcC4H2yX63vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
	b=cIWZTpxn6YUqElHHPfj6W88cqiaS0dfC1hvWahjTioI9UUNbdMZc5Qgld6qKkE2nG5/l
	 AQjeiqHh4cRlNk5fb3MuBzVfvnR0iJJQqkqxKFNRAbMRbT873M4MDnB7ySOZIT+1rPwgT
	 zMWzUHfMRmmKPiWru25DDTWaeXEMvNSUUfTASodUSF/3adCYNGYgNiH6lu3FmYwp2mpaw
	 qRgSRY5IwLeiDhJWrZuvd4ypIvrqiSFUODwNBSwq3LjFWOQ3fiXNH9WIfNDwU7gyP3q9U
	 yh9zaz+2gSQMzP0VIQx9B0xthIshnCuY0joYmaJhsQKTYhPHLMrRnNbi3c64esvP5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8cpEXqX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E49A606A332
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E49A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D8cpEXqX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAeOS361322
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juh
	u2mjHNJo=; b=d9Z15W2gr8ojR1nzXZP97ml7L5Ufw7igWlYG8mYCGBqa5K9GRCZ
	ks9L6zyFxctFoZqm7zI2jYq881dfqDBBPZY8V4xGOReQjCrjAUZYf0L9KWMkoWSl
	VaQ3bDo7hwF2IHD7ZndNFzrxHPoalw8TXd/zHwhMPWXP7xhE6JrImHJCD4Z+PY+E
	1zzlZ26UWo3kD4uic9yYYNvXNeLKL9c1oIKIgm1ePAnjNhkdTBleSAnR6NyOevAH
	ZIiMGRmNsTHewHKnlC5q1VT4Z9864kB4dCmNgZeyE0f80nHuHiksNpOjzYrPRPR0
	JeBctXvShSXcRma/MoVFL27gb5HuCGlKMHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y09vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:35:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so1325275085a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796218522; x=1796823322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=D8cpEXqXNxPF0YA1rbYMWjp7lht6apY+2zHJCmGgRSvvejKciVosMpgKH6xIYBumWU
         UTe9QSP+aZ7iUHor1cUX44mUyIGrDlnZfG7z85yiSRLXsS3WSYPqpZHwNkur+SHYwTih
         IHauikHl6g4+scGAnHOZi4om+5Zw4QaeepeZa9ODIGYE6dOKhVtwbFQc27z5XnSwxfoC
         LQWybfZ1Fio984l3SwCvF9yffbUxsyiD+hrWUYyLm5Ya3rbyI6eHuzNBYF1G/FTN/u/E
         kJasZcMI81Zc18jVX3c0CpEr5HZua0TUm///L1I1eNKKn/Pm3cQGD1cRSYSXHPFqJoTW
         UCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218522; x=1796823322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=v7tuFA+cxGGyFBtKGEKTIvnoVPH5IQTz2VSjMOxUT3SCSn99du3FdbdLJ5pWUllRae
         6lOk/muV/r5QFPplkKpS+/jhrmNOBNRg+SjWZfKO1uhK12kEx1HLKutBjoB7CxzUIQQP
         eLbZHa/Afl3riFESexZMsT5vN2zUCflmEW2xbMt12IHKVJWyGV4Gjz5fjI0Gdcf1DDtn
         6rPksKD+mNaA4kUT1xR/iLPNJjmEbSq9f0tjLxqT3fbjzhXPkwlcKIvntmGDuMXQT0ho
         eRcPaJuqlBKHVs3CM4egbsbIWjJBQ5mLcJ+YrWqzvCxE0CSHNdodvUC53oToJ2BtSqxE
         j5Aw==
X-Forwarded-Encrypted: i=1; AL+hErHJvegMUYNuf8OCCGZmUOaBIjoiXfzCEvxWsMW4VRN9nbQR0YVkuxywakY0tpusMFmzudt8+6MR6tCj@vger.kernel.org
X-Gm-Message-State: APuU4Z84inPRcWp8ntjZRVXwtnEl8abSp/9pFgy8i4eW5TTwxfmSSJbK
	fSCDLDo7t73THkTjr4R3Bl9LTcHz7DUJ8QYfZgx5mPp2syFgLtj1Rnjfcpqcww9miQ8UfNbqU8L
	a/hGDfC5o0ZmcFBI9eTpV9yadocAd63ilqMSKJNZZ6pMkElTN9JYNlLilONdrLPqE
X-Gm-Gg: AZFdTZcCNs9eZORjqLg6k8rUMJt3fGDTexVC2YDOxb6UrJYQjQgf/hh6ICQ9lXNMgNJ
	fDXF6xmcksVFv5Iu+BS3/5Gr3WtM4e/taP1r2LKelSLYelLuNAI09JqtV6XIqI13p4hjerM/6+K
	vehZZ6tlHPqpeTykXn1+uFmcSjKVPprU2B6gNtomXc0jSyj1z9N79Xm/QXXtQduv7ZXFOz29H8Z
	P0l1tMIP5ivryftt+cNU0bSvI5fsDP2qQfULvOOKTSAeGVlQldNcyOQQwAHidt6vUQx2GxEwXE2
	IfSLxFNijX+vELDDPefVCmPl0tTaRHsHPjERden4X2p4A7KOVf+gUMDR3fXd4nceE1ThPQOO+i8
	WdmNRkNBTZEjajfMXXE5wdN6NAOe4jy1UMeTcqBoOevnw36sWJHvSusqu0G6gi5XaV6H+xsqlIJ
	t5LmeFrVdtvF64zvUlrPF4QLbzf130SIPk+fcTPgQYPMkooWzET69yWSc=
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838549385a.43.1796218521341;
        Wed, 02 Dec 2026 05:35:21 -0800 (PST)
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838542685a.43.1796218520790;
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm438047085a.1.2026.12.02.05.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 19:05:13 +0530
Message-ID: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: KQ4gt5Bo936K5xmbpDmv3ijBRPHDltOI
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b101e9a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX70rnu8eSR2d8
 9aqk6rzSV7Qo8OJ4D2TpVwg8mryCRuIpRff7AZnuD+IQlLh5m7+0g3p/OxNj63nqvbr8ZFlaAKF
 zyD5pyItmeXNh4X+Cta8Yx5Rh/B+CrxJ4XGB/YISPutmCsA2itzI59ClyFcVE5eDaKTmMT7Y0KU
 uPJcde+ydKVE8SgGz5HuXONhO1EabpxWIQOHh5hWJn1Uq9YdyGnEqINEe+3Oy483yKW774JPHld
 aDE+MUEPpHhUWIQFEQLkeyeRupqrMXXOUKvGBt+5qGp0foKm2Z6oEPS+lCAyd/OPvkxDN+ZQflR
 c4OC+uhM8eU4gWDS/vuYb2eDtbo/wgv7ng1KBOj2BTmZaq4F+57szVqcBWc//apMVUEJS3BSrC0
 Itc8eJm089L5xbLqXolpQYZVfUBcM24KDUAWZHFWySNBGCNJcbKuilJR21bbh0PlJV7dmzqlE+z
 V4F4D911D9u62/wfNRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX8KycW/oby39t
 umPyWlHHNKZbJfmiXhIWmzag+8QWz/9q/V2ZkfiOBa16zV1VmhkkMP1iRZlmwiu5GCVUQSBH6dh
 f4/6cLBSSJZzL8wgDfnGJD/FpgFxxGc=
X-Proofpoint-GUID: KQ4gt5Bo936K5xmbpDmv3ijBRPHDltOI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020053

Document QUP GENI UART controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..89fcddbd6adf 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8797p-geni-uart
+              - qcom,secaau-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8797p-geni-debug-uart
+              - qcom,secaau-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

