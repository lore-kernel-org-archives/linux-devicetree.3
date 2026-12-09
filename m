Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844757;
	b=ZGBmzpnM/uifXg8VXJpa+B7dngwBruU9BniCt74Hqn8DDgu+RuUMaw4lO/i2CKqcK3Lb
	 PnOBDPNOQdxv2dqWU3rG8rRIN2zh2893o04eWb3QLnf7nSlVKcSrE3f5tTqm7ALcJUOFc
	 1tsN+c7nwRqp9EBAKGkohtTSwlpKSDCXF6dC9c2J2lLCWCjPKnlP0ggFfcHPnlS1dyoQv
	 W6K1gcnQdShA75il/kvENDrJP1ptMOUYNKbyRDAuWQi2/fxNfXtG7ow7zNiVDTGbVYRs4
	 NaAE5INQ5mlg2gdgS1JcS0B60n5tOFX1l5K2GvgQa/l3sM2T8HQEE4npxal7FksO9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
	b=WkqZYeg7tUW5Kwhb7JkOOLI+P1/uFZzVtKIUTdhwqrT2/8fdgT0MNJeoLHgYiS/YdjBH
	 8vlGif5pJBQi+PfiC4OfVCWL6+bWtxqF8IFeiDTenb+oMrVKJ40isij/WzjNVp1fx6scX
	 +7FderOz1klMKAFyrJgidhFp/vk/HPQLLXG857boFx4V7f5AXZvIUQ3VqIOU6NGCD49UG
	 DDidPAUB4iFC/H10S5t3iwuFLjP7ipQqwMzoiiJA1t2Bu4EWSaiCgbNuaQL6aSRfkN0SV
	 jfTih1mTcHlDOPJB75QnL+nhUVtg2vOGAiyt40nqIioJKsVkLVU+lurrs2UAGu/RkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7256A606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7256A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T7atUdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IETquMCD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgJCG1114471
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 19:32:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4Hg
	yInHjjvY=; b=T7atUdkgMfdUKxpS/q0+n274kMP6BmrFb5hMe9MoVKImlwRNgGU
	Xv9ZERaUfnwNY6voHC/qLrs7R1pO53CEYAe1eUGFGE/vKVyx9zfFBTQBuHUNpnlM
	Cfn1QgkHmbTA7U9DLrfXq9BCz2yfZPG0jYGgkM58nFCmW0yu0k+7Cvi48VCemVHa
	FGdZpGxe5R5QeNF1OCUUd+S+j0Kz0l2HSwNei+f+vJKmC3CqLYAD7By28aJmZ46U
	5pBwzPiI4nQkeScGLEUH5jRiOhhYeAwHxrdLxZ4O6sKZsE56pgf0D2pyvMzO/1ms
	rSQV/u0uCX53itynDlAp/VqxBAmwDeqeqDA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr9fab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:32:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so974875b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844756; x=1797449556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=IETquMCDE4GfAEeo/fFfnsZL6aYuqMxx65YScr4zhdf8CDgl5N3P9J/g04gRb1yIXQ
         Dzyexv7PWfXnAZRHl7CMVediS3rb9HtMVzZxgCQhxGUSe8+GTt+jrSTNRwX96125cXCU
         pvNI937rx1melJUdBpbBWNwFkcW7VnWTqGnt6VvLODHtuqh7Zsjk74i4eTdXpFzRNuml
         1ZMteD4J1hf3vOdET2DtXyKZ1tDxaGYgeyXFrebZww3g69bct7crNURsadrMaKg9Ubya
         XzR7gI4KjlUQSMHbb60ZpL9PW7/DN4BHBqn8Ra9Ll3jmu8rse3aZ+ZlG1p6YqZ6tR+RW
         rvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844756; x=1797449556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRGeB8RttodrmpY7WcRIRir7R+x7L4FC4HgyInHjjvY=;
        b=cUv1EPmF63yHQAvw6tiSyOLkSBLqRcxHfC48xeeWKpPgu0H1ZjAsl/AwjCwwSrdUDa
         BPo8V0YvMTMcI1kQhQhf6U3PnCJ3Owh/3Mh0jWL102M1CUqC6ldIWER4DSt1xJCpzbkM
         Bmeo/fCPYyJ9ma8Eln/+I58GO3crs0x+GypWpo6cI7nXJv3mL+PyaeISmiTBi/zuyq5Y
         saLG7OGyGrwCuDjEEmZExdYVnFt02Ip1JZsAAvNGwiJZoRmYWyMP6pDUa1T8mWkjQhED
         J/kgcPpuFPZBzLr6OfP2juhqn41+Jw8RS8mr8SqHcJp2bmQ2MssKJQEdsf21ofSRth9D
         Xkvw==
X-Forwarded-Encrypted: i=1; AL+hErF4b+0NBXXsbfpUrm+7FWs5WgmLWlOu4YTqng8cFgReRX6IiIWfTaJaabMViw6Zja4OTe6JEx3T8x9x@vger.kernel.org
X-Gm-Message-State: AB4q+uFL9ffSgddi7FN8YbIQO4NV0VR1eIpyS9AJGNmzsWNehw6OlNcN
	uVR895aFK8wIsu9Hb/SBpgAvbzTfPDj999gTgI8Jpi+9l/5JtHnkVyjmJXjBhfeUm7KCy8wTYmq
	SdU6NrgwKra5eWlYeecinSlffj9SYv1N4eZ7ya436wH/l4r4kwhSsNFJVJVHPnfQv
X-Gm-Gg: AZFdTZeTnQUfKzaSfNtIEy6aK8qJM5A83dwi51iwr0WBa9RJMlQwqJahHelnK9J4L5B
	EcEAZJwZHaM0jRvMpIC6Z4V9sFShZaQv88ii7GOVAxevNKHJO29YUdFL1ODA2G0YudUQtpCHLG8
	P/s3+iKJ4W8t2rGL+UUda0JSCpjEGkRYCUr43szpV0F8/Etrl7ht09F+WnfuMr14m58Q72HAV3Y
	BB0UWOBwLaecjj8uRJCjziDQCa1O8uGBAQrnpzbAGzU5ovZlHNwpksqzhQ9AG+ne7fHh1Ql13uw
	wb5CHPMozoonXPzexHid9kFtyq8ms/gnifab4JGGZWZeerIoRwbqR9dzd85f3V6TyIYlGWNWWqw
	Mim0LdYpIY+bZhLR8tfYhoz6mU2mEb+rW0i1Nty0YjMD2aEN5jS7YQ63gHxZJ/CKV1mxuoPL3SW
	ARQ+QCLTQuRqxHb+4wCv1gaFIaCz6Phr9BteRqkyfWrcNdaf20ZaPNM9k=
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946809b3a.2.1796844755906;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
X-Received: by 2002:a05:6a00:179f:b0:873:e3b4:5d4 with SMTP id d2e1a72fcca58-8e4f88fe73amr3946781b3a.2.1796844755422;
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d50d8sm2365059b3a.9.2026.12.09.11.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:32:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm Seca SA8787P SoC
Date: Thu, 10 Dec 2026 01:02:30 +0530
Message-ID: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DmiQ9HKaty8X3KoJqRadw04Dkyq9ehh1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2AYQPnqVHECG
 Ph3/kmtIaMzjLIykWwx3r1Cp8DL+m+nbglQTTT/jck0G36M8tVF4r/thwoLBde9RL+ckJtz/5su
 kkvW563aKS4bbKoUJHlG3nBZ9FvN+1o=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b19acd4 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: DmiQ9HKaty8X3KoJqRadw04Dkyq9ehh1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX5sWs60zsRX68
 zxWpTy2e/3cdSsWYoM6EYSmpAnzK/AKt36rvgDn3cY7J0wbCySYh0FKgSzuuUdxftiIswyex9ZE
 qEeGZboMXgoYwmBobRNqBnH3e2hLgJEk8B2vITgaTTEkIJB/z73iNcSqtiwLi087EJjEoFgWoST
 4Rp2dhd6zOsCwXbDEEquIzqAn3WGf4A+tezw9E3d/u5YSHC2jOKCyLGRt+FBPa9zIm8ChUgpCMV
 c6L+QyRddwGSPKJmvzu648TPZDSwAIH9hzqiKuhUC547E0cYU2ZQ4CVW2//VN1N24iNSRWQO0gj
 V7ovTz7kjUQ3ncE+YWK2S7QV0YES585+Y+Ry/EyaBmouQSweOI1SFfk8TrsMzHHKEJPX7sONBU8
 DcwqkYb+4r5lirm45wpDiQODTrhxdncvE71AdCwG50VZqVb51LCEdW/lBn7JRqJh6CUr3gPjRnL
 niKkaxfeAYh6C1Os5WA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

Document the QUP GENI UART and debug UART controllers on the Qualcomm
Seca SA8787P SoC, where they are managed by firmware over SCMI and are
compatible with the SA8255P controllers.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using these compatibles are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-* names; its v3,
which uses these compatibles as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-* instead of qcom,secaau-*: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P,
  and drop the secaau paragraph from the commit message (Krzysztof,
  Bartosz)

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v2: https://lore.kernel.org/r/d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com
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
index 8496f822dfa5..cbad726163e3 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8787p-geni-uart
+              - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8787p-geni-debug-uart
+              - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

