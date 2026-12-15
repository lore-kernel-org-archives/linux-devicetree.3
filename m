Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349538;
	b=NxnqdpisSMa1aK1Ub8w95BAgikn1KYV6AGenhBjZ6fsU5z9wD5lzRSZCxE5bh1HYg1vL
	 1pCmvWj7n/YUiSK7zB4ZP6yP20hOHb5W+ZUMIGQgM+RPB+JsDqo/erIEgJRieZ8Z9CpIL
	 n8o38INa3psyWmkWu5sFYYSAu19pugKcbzUSvTwlANN90uxrfEEVkW79QK7pRlVtEsv3S
	 JL2/Aj7QA+xRuZg2FegN2N7YAgSZhdQ925kfuhsnGQhfNtlsCc/7We76HqaPy4YaYeEa2
	 V4vg/dIBaoThCpmQyhs7sBe0tWZ7axxTv77DZqL2u1tkv5nPf3OW4pbQ32+DoYLQ+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
	b=eXpoijjFBGOyk/Dl1TtYG7t5IHP1vXetdAji1U2yv78rgfz0rG26RZZuQfxgEAntZ219
	 CHjS+7fFpRKuK03RxiexOvXpajXCNwLp8hNYPY4NtDSFhJupNCSL6C+PuDKRKeRMfjUNC
	 BsIj/RG7SNDYypFEvpwsqzJKPfJIxFsSGlvxEOd5aaL1wvRkNgEIKlfblRDzWP8YKoH8r
	 Yo2/fvh0qZRT4n5EAHdgFwM2quv99BUQDk5GXFADtbF5lKXmjmxZkIGVhuU+a64RdIUbJ
	 o5bqnEzWbfL/WNUmm3Y+0K5h4blw4X1OG82MmO9e3CHL1h8aPUvz4h+IRzSCJx5soPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihN9TwDZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB1B606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihN9TwDZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3i682187576
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fK2StTnocB+QmdhBd4plH3
	ksFGKxNIS5ZgbfpkqD4TA=; b=WuvRhM3JOj2lb2ll07G/+gBDXgYpzXkM+Jq08z
	u9KRwt9XZ0L7Py1hxJ+laJB4deva95NerH4BQViB99VoWhD2ZwpHBi6XMrj7urm9
	Z9Af8EzSS4ptRSk+Wsc8s2jSSDBTDQlk8ANvtv+blCqi6+2+uSqiC3P2VL8Mokon
	q/ejZtk7ytvvH1TYu0CfxhPBsHULNgZNZBwTd3LxkMbNThYIf2dQf5lGFPfST7p6
	y5uboQiTXHpmJRdAGeG5NhA7n4Fq+o5Ty2qPpk1LlSX6qdvD4PPkRG1EGxDVDQWr
	yHeSaOL2jmwKJK50Wuer9bqTyM+WlS1ZsWtMt/p8QlgsoCsQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8egd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso374225241.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349535; x=1797954335; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=ihN9TwDZwdFOb8+DoggT2+u0FvABgHlSZXfmORmh7vn+gkhA/bAUnYLh0WfOJ4Bj9H
         vV5IV5vwFvr9l3++n0/GgI64icMtWFWIgd0u+bz/mUQZLeexNlakvHZanmtCfXlY7ZyE
         SMUGLxmuVpsLToN1wn51O5iN/VS5ECYfnvW+B8cBSHugUygNkHUjg6kyFyQPbqroo7Gc
         SnpDbUDerixU5LVhs1C2Ma9Xp1u9RW4BaHfpNOZ4Su9WpuDPHK0l2tMgcwRw4FlUjEVx
         Yt5tRGH3vqtCbdHhamF1sgUFCAFf/ZTxENmVAb5FZw3VSsznWhj57zsmmgMRycDjRvw3
         sGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349535; x=1797954335;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=XrWOIJ9Z54+V3RSOaaceC5RVy9q1W4kZah/nXXTgw1HF+LirkiZqE2Eda3xHBHBQ5a
         jVR2h6jaBBQgM4gZgExhtnc+uMCh0O9KrHhq7uu2EYK4Awwty4QeBlF8oQNoslvx6vEb
         A31fOc8Ezk3ACUSPibO+4MGBPA7RZwijYneVhph/P+0/A9g1GeE4tx8YgS2kBcCRs2CA
         nSL+uNMZ+EWxlXoVWnrPrtwHbQyyyoNqzOtfS198EmGJcY73LHVFDyA5IwdDhRbLRvW0
         JPVix8B2tvwuJljanPpxa0feemjjBKFiXK8X/oEn3cfKxI6JWQ6JcuSa8NvpC8pA3hQz
         DG2A==
X-Forwarded-Encrypted: i=1; AL+hErFlyHglnE6InxLvGJG39Al3Sb+6O30Bdqpv/Z52cA1WCsQ+TFmV3Y75byf17APx0xTJ9rTILWoNu/ei@vger.kernel.org
X-Gm-Message-State: AB4q+uHz7fOnA7F3jhDMmWW9G022n+zkIY46aaFFzIWRWqVV5MY74BD+
	xBAqXX3jIh6/wpH/t+EgEy+uMpdqZUhY8IEMFNiNcxuzUEcTfsxKTrJj+IEOVo3FPt2iPisq9fx
	u73wJbSxngjSEkFKVS+XhyM1cRceVAKjQkHPTfjHc5XT/VU3eWOXY48QR7/ZCi4t4
X-Gm-Gg: AZFdTZejf5WcXx/fGpTKytgZPEPaVk7vdBOAtjbClBb0YxllQ1XSgxHPrjX36+7HAaT
	aO/pFwtmtvcs5Gmg9wrAmUT75/9wJke/Cqb94XzN1r7pl2PfwwNz27xWevg6DW8U1zRIfahOGlF
	kf2SiTkmy5dX49CIjuSsCKQjmMEKrtwfMBCKH8IJuUDU8jkhoFRbPW+k1muQaydy/Ag2DszQ4Nk
	1uDG/EFH4Tzt004bZ8zTsAZIkBrQ+3q80CD56j76LlZtfvDM0Tjp5CQ8F7tptouSlB112bdq7eW
	YkDg1+BUu8l0iW8yRSdRiFszkko7+4IjnnA54if74ydKT7g7Iak3mNgAHTYC+rfUW4tdoDJFqwB
	tFo5j1O1RJ+HkNOKqbIDmliEF1pOYyMGQ2MhbVhxZjVq8UFh7j1S0RUqb/ZyhoqNl26GZK43J8F
	oikwZdfgxPowy+I0vVmRZfA5YAcBTTNAUF1DwORjHy4A4ZFOWe4NHIRMVtgQ9c4Y4fgbd6TZV5
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128799137.24.1797349535452;
        Tue, 15 Dec 2026 07:45:35 -0800 (PST)
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128780137.24.1797349534915;
        Tue, 15 Dec 2026 07:45:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm555288e87.28.2026.12.15.07.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:45:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:45:29 +0200
Subject: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate defines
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
Message-Id: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJhgIWsC/23OwQ6CMAwG4FchO1uyDobgyfcwHgYUWRQ2N50aw
 rs7SPSil7/5m/RLJ+bJafJsl0zMUdBemzGWbJOwplfjiUC3sTPBhUSBCM4OvW2hdcZCx0WVNzk
 KWdQsXlhHnX6u2uEYe6/9zbjXigdctqvDt1iCo4dx5w8XR8yAwIGobRTykmTO98b79HpXl8YMQ
 xqDLWwQX+rnpSAAQRYVSSpVneXqDzHP8xte3JBT+AAAAA==
X-Change-ID: 20251211-rpmhpd-drop-f0294c41256b
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2787;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JfS9wUDna1H8M4yfjcjBz/dQG6CA7B22cH38rA4CWS4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWCb9SRQcTgrcKeY+As+3evyTZQQWzYrb0GNH
 Zp91YGMw0qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFgmwAKCRCLPIo+Aiko
 1TDcB/9vplqYdngYK/0K6Kq3L8tjYaLEnBVAB9PlQ7r/+AgSKFibx/S1W20jwq6pzl5EJeiu5e7
 hsUElxjpFm78306jt/6N1qDNvk7/bZ28YkktBdTUlUOj14QuAOXRatsDrIfVzogqxK5D0qey5G5
 DzEhaH0g6ALKzif+p3ddb4xDNcByKT3Ep89Ghnr/nGzxd8PyDVmY+aDn+zmerWLxYLskuPgrJli
 Z36KNoA3X/kfKmW2C0wpgsn6uTY8LP5Jrhmk4yyfiL67rYSyktETkb0KNwnpcr6SLmaVynLEVqj
 u9gMKPcVXMIe0ZEo8oz0gd8imfVUUqjbh3UjzRSBdhmfd6eZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b2160a0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9tJH_HAqCXgXZ5q4hMEA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: rTX0sNBOTTmMqjg_Kd962NyRTLVrsaoA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX7l4z7DizH/DN
 QFKQbcLeGrOv8c7y/hSMPs0oSgdyhCBPF5aqLbirzAs8Vj649nYevS5idtl2BZS2o1NaqjEJTYb
 QnYcqNLTNN8iiajEmfpqqKpGAbMtV/dzOmhaJvFwLrxgfGIUaa2UGstZHS/KSxNbmZy0tyvmpgJ
 0pA8Cg8klXDsSliYHMBf7VbvR1EvXRkxe6r9c/X+OagAibQPRnA5t5kvd5YUAw6VluZxrajr6bX
 xxfCWvSqM2LloboHdRPj6KuHLv3rlcWN5mBxvvcBumA5prpEEblQpOvW0aaNrOigvpPdEqt6yyR
 szxLb77Jv3krc70CTzVnKUu9WKOd/dG5Djlg9yOz4ehAN5XgZmGpoKwMYGbHctvhFhGDHHb4Dh8
 tXRa0YRSal+/0rOqnzaHZypHjGu3PxR2W7FzfHpkb87I3JTGBPQZ+B5tdrrQ6EyVfHQv54TZRXj
 tuXz9Kj3333aI9OdJAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXwAFUmDFGeq1f
 qrxMElGkE/TcLur2jXdg1YJdHUzcn59Ho3SMNw4fUKdQifQ6Byh4k4Lz5G095H8TGFPI55UpARt
 w5ePrfHWmGvhUX6zum290mFrXDQL4QI=
X-Proofpoint-GUID: rTX0sNBOTTmMqjg_Kd962NyRTLVrsaoA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

In order to prevent further confusion, drop SoC-specific defines for
power domain indices for platforms which were converted to use
RPMHPD_foo indices.

Reviewed-by: Bjorn Andersson <andersson@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased onto the recent linux-next
- Link to v2: https://lore.kernel.org/r/20251211-rpmhpd-drop-v2-1-569e5e8ab34a@oss.qualcomm.com

Changes in v2:
- Split the patch to a separate series as all dependencies were merged
- Link to v1: https://lore.kernel.org/r/20250718-rework-rpmhpd-rpmpd-v1-0-eedca108e540@oss.qualcomm.com
---
 include/dt-bindings/power/qcom,rpmhpd.h | 58 ---------------------------------
 1 file changed, 58 deletions(-)

diff --git a/include/dt-bindings/power/qcom,rpmhpd.h b/include/dt-bindings/power/qcom,rpmhpd.h
index 92c8408dbc57..9f4f6100d793 100644
--- a/include/dt-bindings/power/qcom,rpmhpd.h
+++ b/include/dt-bindings/power/qcom,rpmhpd.h
@@ -164,64 +164,6 @@
 #define SA8155P_MX	SM8150_MX
 #define SA8155P_MX_AO	SM8150_MX_AO
 
-/* SM8250 Power Domain Indexes */
-#define SM8250_CX	0
-#define SM8250_CX_AO	1
-#define SM8250_EBI	2
-#define SM8250_GFX	3
-#define SM8250_LCX	4
-#define SM8250_LMX	5
-#define SM8250_MMCX	6
-#define SM8250_MMCX_AO	7
-#define SM8250_MX	8
-#define SM8250_MX_AO	9
-
-/* SM8350 Power Domain Indexes */
-#define SM8350_CX	0
-#define SM8350_CX_AO	1
-#define SM8350_EBI	2
-#define SM8350_GFX	3
-#define SM8350_LCX	4
-#define SM8350_LMX	5
-#define SM8350_MMCX	6
-#define SM8350_MMCX_AO	7
-#define SM8350_MX	8
-#define SM8350_MX_AO	9
-#define SM8350_MXC	10
-#define SM8350_MXC_AO	11
-#define SM8350_MSS	12
-
-/* SM8450 Power Domain Indexes */
-#define SM8450_CX	0
-#define SM8450_CX_AO	1
-#define SM8450_EBI	2
-#define SM8450_GFX	3
-#define SM8450_LCX	4
-#define SM8450_LMX	5
-#define SM8450_MMCX	6
-#define SM8450_MMCX_AO	7
-#define SM8450_MX	8
-#define SM8450_MX_AO	9
-#define SM8450_MXC	10
-#define SM8450_MXC_AO	11
-#define SM8450_MSS	12
-
-/* SM8550 Power Domain Indexes */
-#define SM8550_CX	0
-#define SM8550_CX_AO	1
-#define SM8550_EBI	2
-#define SM8550_GFX	3
-#define SM8550_LCX	4
-#define SM8550_LMX	5
-#define SM8550_MMCX	6
-#define SM8550_MMCX_AO	7
-#define SM8550_MX	8
-#define SM8550_MX_AO	9
-#define SM8550_MXC	10
-#define SM8550_MXC_AO	11
-#define SM8550_MSS	12
-#define SM8550_NSP	13
-
 /* QDU1000/QRU1000 Power Domain Indexes */
 #define QDU1000_EBI	0
 #define QDU1000_MSS	1

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20251211-rpmhpd-drop-f0294c41256b

Best regards,
--  
With best wishes
Dmitry

