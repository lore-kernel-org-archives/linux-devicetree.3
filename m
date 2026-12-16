Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380790;
	b=Rz6n+azw9R8EsHG5Fz0ebGRhSMA3qt3oHbtzPGnTUw4/hhc4V0U5xvSjeLr9crnpLTMW
	 uB7pUUR0G0fADc++E6eUU2sbrc0SI2IbtLF4BJZ55Dngs5hGOLOUu/f80UbE7jIMzBiVt
	 KGzisZUsPDcTPh2YIz4UmWHy84R7WkxeN24XTJvzCrmsbOV8IVQyQh+yuQybimCiP2sZf
	 YxfcxD1VPUwHrZUKnzrli5TXHiqMVF5bXGmj17/ZsgZ8PvzAVBFALoMfxiJXcF+VeUvXo
	 wt/1PG8ZaS5FVQM1yrudffa1uGRECN9G8jyPVc7+NvOhQTAtAwKtH3Gt3ynQ879gBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
	b=WuO349VzAtvvjJvdayoKiOZ5Q3eSqNrLsZDGoKTL0oeaURSD4bOilIM/fuhXDPrYHf8k
	 yTe6c7nDZMnHcFptj/GNiDWoa+REu5+MbBtPLBBb97sX6trwcCXyBCfftneViz1gkaoOu
	 IQa597l/2KPIn05jPMfyC+Mgj+D/wOxMxl/FZv7yP/rtTN9Q7N1Uzy/yNdafkuHrcOcm9
	 G7O/U9/PfF6L4H15lwLkorHOisdAmJnbNxAVKdz7TIeodXTS6PSy+aeqPhiqcZpm9sXDW
	 sNpxE/HK2Qv6Lmf8WmBgSMzi+moS52laZlMkbczxgP7o79fTlM6Lq08+z1M97rag6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7PNPHoc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dvjp4R/K";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B357F606A334
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B357F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7PNPHoc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dvjp4R/K
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGheQ1982960
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=; b=I7PNPHocD7ex8VFV
	W5PFQLfpQwoFsgNx81vlrTaMlp3X8ZBIDjETvtbemR2g1gNYlYm4RU1ICVDAmh9h
	vvNZW6rHddOl/x4HrfEalcvecaQJcmF15lhg2tHUKP2SGY1E8+JQWGqfULiuOG4l
	pot+2KwAqr+ju3ZwwkLyVE/RsZe29exSpnvwz8ziUMmtwoprWcvMRfSdmtKRJlms
	bdp+dSyGNZ3izT+Hg81f85p5TZfhz+QXT9NBpQO0vdAZaR1sjNNlEJTVNlLhbent
	oWWQo9n7llclTgNOiZ3WiyjzlLZ/xQ39g6daMbaF1e8qu81QZ3KE6lM9eTbv22XS
	+IG8yg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:28 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso17424361cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380788; x=1797985588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=Dvjp4R/Kpj3Ljyh5Ui51J5jvZlyiMhlBuYIjm1E/G6knpxoIAz8HJPaVgWliuQIhMX
         ueR9SXNg7je/ocWty9foZlsB7f98tEZzMxS9EtDllePnTKnBdKEnB/URYpEbLYxSO4Av
         R1dZfH92VhjSjOxDWRTkYddkmInQYKXmYYS7/Nyrn4cRYBykns1vnWlgk6yP7G3oCO9N
         09vNt5AUiwXUtCtpM/duv/MgGS3BfcnEQHuvgMMvRz9VPnmV0Qd6WGR6ZR/HBFN3oEIA
         3jWs7i3OG0aFXwIq+9abDSDhEkHg20H2sqGV106dANqUadpdtduWKxAvvulZZ3FNLRnG
         Lf9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380788; x=1797985588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=JU4JU28pZaBZahu+mBuROCreTa/ghH+UrGKU0PZYZez2D06xQKYWsPYn75IZDBYuZa
         MH8/l7K8EvP5xm7RCh5CBlEgSAN+hPuB85kXm1qcq2U9zWSPnjnx57VBDaWxOhhpEjWM
         58BO8CPFzeCyMTYI+idbLJxl4uL0GwLYgXXh7CFz302v0f/MkwoSzYQcFWCF16/EIonW
         1HHeXHDOqWdHglhhHo9iTpy9dmCOHe2Rt8TwGbSTZi/Shq/HnpcIzwqAWfFnUJMbILPc
         Zg0VwK0RbDAWqA7RJZ8SF2RdnRcAygsh/LgGPqFnt6Fap13D5NFzhO3nDi0qXeOJQs4X
         89cA==
X-Forwarded-Encrypted: i=1; AL+hErGGHz3H7YI6PI+6NOIwwz8R5ihPZWszwLKqJSjLRqMD53ivAv2+Lw3v5/HgDmEgVVkhMKfzkkbTe25i@vger.kernel.org
X-Gm-Message-State: AB4q+uGPXa6GV0K7VYzhZg7LZh6bv4ARTZA6V+jGS1YYOkoOYhb4ni4d
	43DaOBJDNC70CXWO5Sf8fCkQRS42pLc/qVLLG7csMEqpwmFHrol3GrAoFMgXVh3L2bE3uz7hQqV
	1CITfnfweP2EWMxlvstgqB8RXKNfuTXsrP0HJlITQ2+8E2tooIxAwkl0bw9SKHWiW
X-Gm-Gg: AZFdTZePuhQOV1FZQbYArQG685qUgpMeB+GcYPieRCIrUhpeedCk0OIKvvlwZgY4kmC
	gl7eU4oGfzmDdeTlfBQQ9ZwCudYTW57F8hwhdUHt9yGygzHRhDX57byvQimUSnG+q7HqMBa7BVR
	QHapv7WTDUM4R0GBVj4XFVj1zBhvri73afPNpJz1iO4nWWW97yeY/FpHl8q1jw6sAbOF0PK6CRQ
	73gO2dxlOjKHGgwvPvTOylky8cYCYeB7/obnNamqHY34LYb9WTgQ2UkxUCJ3ok3R7YU3hRGKJ3I
	kqOKgb9dobxWKYd5bUzfqJHxd0F80zxOEMLDM5dId/RbqJJ5sxyzKbr9os8BLo9cbbt3RxtaKJZ
	OeTgGMHdB2lBzztbqBPXCxgfn1Cx+NR3/mfY3BUQNCoNxZGJHkIejJ8/hiMKDfUABp/sC4gnSD0
	HWe5+TWFf4t/H97wnPmr6M6URcxigtGIjlvGS+7R6IPbVDHFEJz2bTXrOxHTc6xGEocE70O70d
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255351cf.64.1797380788002;
        Tue, 15 Dec 2026 16:26:28 -0800 (PST)
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255071cf.64.1797380787511;
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:09 +0200
Subject: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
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
Message-Id: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1527;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yojOW2tqB+aFTQMKtapqnxJozv/57DuZZAcGm2eFRbU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqlLrWPyFR7v8R80NAotU5WNwe1B34LRjG3y
 ROGkxb7sVCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1X+lB/wLWU63qgLsbQTBu5fqaITnZIMXGEaI7Mbh3FNrrEF2RzDT8vtV86bKihpQybs4Z/Of3En
 g5jVHWdyjPEHXvOQiVtZznoQDKdoVDMS2JHnKTztL0iYH5wcj/3EVuWXNBY57sj9qudkWlB1yde
 G+u5o8A38SeQfdRQV60wPV7W5MymXGgFgeRsThD/7xbZSj+oa1g5wjaoEJHtzk+m35SBsr2Qrfg
 nB07ZZbzSPGlOe0h/XvKtpupB+Kh+RTQfC7UJ9uJ2WiiUcVJSii6mN298oU9v26fphPX1/r7v1m
 lJaWqdky0G/+8ucYynL+d4cMRvKYZtzN+IuNb3nl2K9/UZjw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX12adQeDRR4la
 5DIUtz5HEjFFpUfc86cIs0Tp9X/k7QAhxY6vl4pbOngEdMWNZ+C8j/QOkXTQSVnBxmoNuM6OeSK
 Uog92amulkgRlHXLlvl7ISpLSBgsPR1mUKiN6hexShQ73al9QD/DLP2Y1P8M2XqBh7QLjbfX5Jt
 uzkMNfg9j7W5m9FANarl50a+LSTbv/IcQOIdM6755oYQ61ihYlRzSmDyb8kU63U3TY3zMlWTgQH
 9ckjCkxxCOWiEpjQBXFJ9EeE+pcKikGLDhMnZjhGTj8cRk9gtxJi3rSp4X/wNdlrZrrutz+kQ0V
 gHRWd1pb9kNTWUdQO/VyppmJ180T+ldbDcBdNVMOu4xBNBD73s/bdTBHIIf0jeKxsLGzA+E2h/j
 shTD/I5DAjVyWsGE5I/84NSOaSK4EH4p4PkdjcZ/W7B458tQJ8WlNr5EIu+RuL2driI0rIKPsJ6
 BVWEPH4H/kc9mubgqZw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dab5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=AUoWcYD8bdyrgLh9QFAA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX0mcVurSRuuJu
 kh3+OpJRZQy7+6y+2LU0kL8GUxic6Rj0rXafOnX0uoHzBegxfi9atu++J73xcktwn5SFOeH2juP
 ai2sNAEGfnJvcI9OCOqxRJ6GWPhnp4k=
X-Proofpoint-ORIG-GUID: T8BEdSyS8K6gMhI1xi8QcYgxZHym5zX-
X-Proofpoint-GUID: T8BEdSyS8K6gMhI1xi8QcYgxZHym5zX-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
supplied by the PMIC regulators, but the binding has no way to describe
them, leaving the PHY to rely on other users keeping these rails on.

Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
software-controlled, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index de6f94997d5e..6e6ed9734d96 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
+  vdda3p3-supply:
+    description: 3.3 V analog supply
+
 required:
   - compatible
   - "#phy-cells"
@@ -43,6 +49,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-hs
+    then:
+      required:
+        - vdda1p8-supply
+        - vdda3p3-supply
+    else:
+      properties:
+        vdda1p8-supply: false
+        vdda3p3-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

