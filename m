Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843901;
	b=oeiwDpf8N6xLkPdYXkVAT7yjUNm5aXfXOOnYkNUeLoXZIyXYpFJK09AYcJcqJfTx4Lec
	 XEXqdG23AfQA+ZYlgj9U1cm9ASzgbSyMvyULjARv/45C7D9AVZWB9styXeOAc6wrkOyrf
	 vE9LijgiZYVUBvErKMjfJnafvh0nsxn7BasCBsv8P1gBptKXxZ5bAHXcpDbXhcvEkVu+p
	 HcGeKxPUjifW3JyYfePiVB4bcwN2SwpUl7XIwumhq2CXGzDVniXu8IUIpSRDaMi57Zzoh
	 gd3jJrgeHb9Dw/A7UsiSJIFaL6GnHl7A4P15fBCW64GBUPNOuAd7fXkCiGXTFI0RhCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
	b=P+H1nEzPIoFWt0youSfcQMXbRWYXXYZ1WHE1Bd8grJJe7tEdvSwew+LsEytNQvrOrYQ9
	 Pjf8iD4AhoUh/pKgg1tVr8ubNo8FgEys3xAvO6KcRYbUV1u7xdk+WjkiENzM4Y1ii1mJ5
	 beEsoRVdO2RMmD+s+neGVR23pvTLEGyIio4zlCyo38ovCz01rU7FQSAVFNu44pxlFi/TS
	 irTazGGqsBSOHGAf/EECcWvpDasdn/SMwmNSFkSHMy8eL650pAJgpyHXPLKYjjF43Ig4H
	 Nwdnq0Jnxas8EVHExNHXyF0BoxwQ4dzgnTGwSMjxj3mh+qDX6L5s612crkW4DcudDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB770606A687
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB770606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqMfeus8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9DNrgQA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qrI2749070
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 19:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0
	EratSuAI=; b=BqMfeus8LXj5kJQ4VX6qmjETiAO79cKfdQlEaijVoj0yxFZsvKH
	8pDcdAkBT4MspKi0/NQj/+nSOs5Y8RUNbpAI3cIWWohidoaNgKCVlfPsjsU6rZZM
	4j0BpeN+FNA/JQ8I7ahwyot657TRikkChsd3bMsktHh4fGhctiT91l97FFjpXxiG
	oGOyByZgu8d4+jZN9sY+8wxCuwF8HxoNCr/mXf7DgFMW70bsotxF2GdglYy4yNEa
	Gq0Vi0GKXTz7JwcV7XmXZA0X2Ts+sfAuJHBT6DgjeIW+OUfsX2rHRYHKcohllTux
	Ry+HAIzrgAwvcYlFVN/gI0TdQZzRytSk9PQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8qed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:18:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so873972a91.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843899; x=1797448699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=d9DNrgQAQjznHASClBEfMnpcF97FDsYdRG5xqoykER33bTGf1C9ANgNoBk4eENnwpc
         GqypXN8CfxoCrJZCm8lqC3SoMIf/AMkPZkJpMnQqCof4f++T9ON6xic4U2ztzMxbC9co
         JrK8lL9rNn2DcDlvDXzw0SExZ3jGB7/ubz5NCIApgmo216e6FMWwmoD1ZVgUFi+qPQto
         nas/QV/mqBvRaO8/SYOh9BExdbPtesrIPIWnMxkJCyB0stjoknrEbzLv7fQVAA2apO2/
         Q15v8aYAgVJrLXiiIgz4epeUqHby6Zm9DJSaqLA9+ZA/gnWtrrLYeDBQZMjNTKfR/Sfi
         APLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843899; x=1797448699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/S0fi7C43WEDydiFhv2lAniYJJJQCChnn0EratSuAI=;
        b=mUXBcOoWbLw1y6Y7rflfuK34TNa3ALd1e16sHWa1m8sZQMca8y1DgsfRmkw0hjGz2S
         BFZkV0fsvd6O6xlw6UpkuXv6f63lFEz+t9KZXvrQLTrfStxi5DiXxgiJwYH9gUR2jLAE
         53l2P0dWu3onG7G1VzVXyujsZqfPvjlikhdE0k2jFVa7MypHEW9VdOUL/5O2D/lubxSw
         UlRpTlUNQP+hk6volx+v9JbCE+V1cLxU4mlSs1dbeuarNIhjnKWI6sDJ2dEqHkaM/Sgv
         4pDcr9CINji6AGy8xYerCxpM6q5uwyqabG5ntl78aEhovCPBj06dLtXhy128V3ncIDe2
         zzxg==
X-Forwarded-Encrypted: i=1; AL+hErFxrxBJ6oh8cVW0zWZ8CHcGplIlPyHJp8wtbOA8DtdU17VpPpC/VQYCJfWyproZROLiLBhQimskYanS@vger.kernel.org
X-Gm-Message-State: AB4q+uHsLvHqhqWM3EXeb9YlxfSOWMeEy/DjZdPSDVCT1Qkz9hmUku8+
	S1d9gdp4XkS/6PPx5MmzVzj+7lCEzUCrJElK4dD3WTub49Kc3LSLM6w03adGePv6267Qclsd/Us
	8ONUGFWPVfLEsoRRJTvgfomt+nBKdCHt19O+G2oWk+mF4JCyMPBOp3tYb2x7AJNQd
X-Gm-Gg: AZFdTZcmfjj3hz4ju4r1AoqIrYYRyhwDHncpSv2V5G4auqn64vP95567C/2tvPH+FeR
	qLKpZD0ewm6ddBYJBIdq/3JjuSPZzHj1LPTXgkyFQ2HQEDyzkYU0HFP2bIrqcsqpzBrVns/a/ly
	6PinL9HbT1WBJ1o84phvg5mcaOLBt5voXTdaiclQiqoH7WNACUq2wsS6uWxiNO6pHwJOAFJB75G
	8g0rjGRkXfRIEQ0wqdtT2aa5Rx9X1mONEMTuKV208CTa0C5zsGQ8oFWv0IUPakIh/WkuADiHdOj
	ief2wgNg7mc/CFdxz/0hNTmWo6IYpM8zTiQnvGfhEMxgZIMni22eaYHCLOFbqHtY6sFd1LXtBsG
	18Nq2D08q9/kg3lldLGA9mldt7WShcUMrGtYaQIdI5vnm9VENmhwXmd0fAJP1GZH2QSo+dW1an6
	r8HMUTtG9IWPUsAC1KG0PEs3OM6/cAChv8o1RmkBT6KKMJ9e2iTbZDPkQ=
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605152a91.7.1796843899086;
        Wed, 09 Dec 2026 11:18:19 -0800 (PST)
X-Received: by 2002:a17:90b:2789:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b86f39c68dmr3605133a91.7.1796843898506;
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d214ed9sm524387a91.5.2026.12.09.11.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:18 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Thu, 10 Dec 2026 00:48:12 +0530
Message-ID: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXzttQSUEY1HPs
 nUeELyCBV/WRXcmHzfg5x4EPYDAuZbp4GqT/sRuWa8tBsFRnLrrZAgoTh4ZMhwyWMS1M6q0216G
 NSZaMMg/93rS8Q3iqm/AR9SGseEIfo4=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19a97b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: u0SYx9-IEpzJOczUIGcG2QHm72NCsX0v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXwn3vdpz+gbB6
 vgB+x0DUfNGGXYQe8Iknt8iYNBN0dj3/rcGoVxa9WU8R7zlK5ma6+TShyAAOZ5UBPA60SsDDi3N
 UtF3nZrtgqZKaFNiulXM2YcDaZJFi/WR5U9+uXprhCe7Nq0O/MSknOGNpGlOI/E/i8RjmHfQBMm
 MOWs5m5OvdCaHu+QeMAWQKoUggje2t4YjuhwQlgWUzW7hCmD0bu6ppOSE9gv55mZx8H+fYMA734
 pPYAo1G8RP5JK2yMKXc1QvvfeEEBlM5W4SeY6ySIRxKNB+sXualpdfhyacR94uBYLBk57D46uPJ
 yjo+8+uWumVpoYAckO4USW04SoPu5MgtLoxnJXLZJt+bLVA/zaxNO9At+UV5NNuC2fAhPyFAVZX
 zK6wiY5s+kVbQy9aczKQY/ArQpDXf/dyxWmqISH+La5JfaU6vo4u4DJEnEsEdJlsHU1UIbqSD9A
 5RbEbgoyiQIyjELjzvA==
X-Proofpoint-ORIG-GUID: u0SYx9-IEpzJOczUIGcG2QHm72NCsX0v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

Document the UFS host controller on the Qualcomm Seca SoC when its
resources are managed by firmware. As on SA8255P, the platform firmware
implements an SCMI server that manages UFS resources such as the PHY,
clocks, regulators and resets via the SCMI power protocol. As a result,
the OS-visible DT only describes the controller's MMIO, interrupt, IOMMU
and power-domain interfaces, making SA8255P the appropriate fallback
compatible.

Like the other firmware-managed controllers on Seca, use the SA8787P
part number for this compatible, as done for Nord with SA8797P.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc names; its v3,
which uses this compatible as documented here, follows from Bartosz.

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

