Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418707;
	b=noS2R9ZJPzdLn80lRPW7sp4iadJ72Vyljw4K37dvAFVTut4SbuIh3wiSdxevPHELv0jA
	 7Hf6oZZNUoU/pWQVGesLyp716njYyOqJRNJ/Dx837fk9ANOgM2b7ZeUGyaLX39ROtAxid
	 GOA74sN26A/Xj2r4a3esxDgYbSmIxD3yXWg+NtqNtVSMOtcNjhQe77U5ZPyW7wY/+Up6u
	 KtBghrxLDdLdDHgvvJgKdwPZ9j0aWQoQchY6eupLgjh0/N5AlxpmVU0uHRTfOHBTJ/eVJ
	 ruK8Gp+ykYKIMvGlpitVGzTPIMSW2WAgR6267rghxS/VIF5wai39l0ByP+UVEQn1SwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
	b=SRTf9tBDQaIKhmpxaDxweL8GN7jMJIWkoOsLmy9rGgYTDGe30Q9wbnwn8r75FHIF9roc
	 UGpt7IzODUcoGybpoPtMLoPMs5xz1p0Po8mTsG8cHu4SomPyfP+Jnz7yHj1O1VbuzYwKX
	 m0BIe1bX/8cdqaKpJpGbT76745/oP4hz05cnM1tY7RL2RfyfVBRJlUsYtqW5br8Wg03j9
	 16pgLzwpxEqdaZuW5ycQ7DXaz0Z3Kp27oCXNFFh9Tc9pXtU0JHR9e0kdiv8nuNbbrZ6sJ
	 x3kwPTKuva/ZQfbQvoroMtJpAja19+P4A4ena6xHNuakltl5sI9yo76SFwY+1rEmeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVjKGDAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcUb6wV4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E9D606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E9D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVjKGDAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcUb6wV4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBZ8423373
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:58:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=XnTjKhXFprXrpyDPP4AjoJ
	JO1MaF1C7txsLtPWjqTEA=; b=JVjKGDAW8KSqVCef83LOJyvzOJVfBzjVlr97vT
	ct10AJAc6YQ2485zIW+pDjPCB0v6FNeQzKiJFyf/Hr8vJRpfDrv7Qyz7vSnYKIZE
	IVLrr+SZv2704R3S6v9OMD0VBcqC63bsXuaFcz076PKXsA4PS6pvIEkax1BjBTta
	Z0Eclu2DLYlxeAH0RaOs9QDUY6AtqKUntQ4l3Fb42y27la3aQKfp1q1pwWA50rHO
	/2he9A7KIXYVwiMlvjFXYHEYDT9gd6t4YcVzWioxam9GHkTr4bDPnZYXoeqZL5Fe
	pZ2DNwmo+bfNND8OAuwntCK0Rd1PcJtwiwldkHWPc1/zMCIA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1se80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:58:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so30889891cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418704; x=1798023504; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
        b=LcUb6wV4B4vR1y0nIgoNMiaPQDOy6FAjndIPv0l/m/yFOObZJScuPy4OddzbdtA4WP
         UixEoFkdzL+EH4hgskYg8+ASEdpEJKovEXwrsw5FND8rlVZLfOnfKg1URr4i1NUZ+/7I
         YddZA/FfrSH2R9PkyYX7PqDUIxDEL5xivNfOqWiEhQLyjsnYhByckqAGakiJdYIupSse
         oj7jb9KN6oDoAkCU/bfCEl4ksW/vlIKgLoRi5v4xo1U2MhZPQ1eB22OGDzv6/fl3JQH4
         F+xlqORt2VBsTkXesRygc9djKb5MiTGJ9m0EXJPB8VrK8AFMU5nzchTBLw+HEkeUnsDZ
         a64Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418704; x=1798023504;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
        b=Bh+ZR9SJoD/o0hFaF6xlXi1T6WLls3+UkzZh1YhqAQKBbnhSCSm9Tld2u460FSHZ+z
         t3XvKa5Dq38k5nti5zriamji/AoW2G8gPdAodLHvv40BDvI3wwuSVJwIK2k+70Sem3pQ
         P926msHVnZJUhPya5FZuVUQmwRMfA7QI0OEQG+bULMTCHwFI26i3WkWCaJv6bnTMt7aL
         pESItABPM78CfqhdQnqQMqH+GFtkrfQrBWpgJmgLWrPDwPZ7pRSWuIwZ+c2BVTqN2LZG
         +jiYFcETygAQo3VYGpKUjQOIWCMH0C/PFys0tSDUq8R9TVq2vrF+q0rDVmEIyg2GBRHS
         qyHw==
X-Forwarded-Encrypted: i=1; AL+hErGCd1VMJM94QmiX/aP24mnsgj2uDMcSiO+96BcvCgUNoNusHzZ/Xx1mL26cS7R4ieTx2u4ETKtibllk@vger.kernel.org
X-Gm-Message-State: AB4q+uFNmuqqZdJuqJ6athB0NuQ3g8K5ifd4wnTHsqjiHgvneHPm5NXE
	U96Jv6VplFa0nxs57LNLOPhNBOvTBHUWMPK/7S5XuMD7e1P1mC/lM+SPxH79Kx2Q4ZlcVcx1CkU
	C89LMecalk1iUVsiiOupJW0XXIi9oA8T8hqb0aR6TsmvWitQ9jYwCm3wCMisAP0RR/bHGX4bB
X-Gm-Gg: AZFdTZdlzwhEY9t3EGkUNfOCFuVpcNFfKbogRfmtCfk4ZhaJ5GW9eCvRLgCztV9CdGC
	ba3GzwLUxP8PgSPQtkUiK4ZWonE+QYDJp3ra8vCwgEvybYwEZZMy47v05njpnMQt8nHz2v1Yyb3
	TWb2wagKbxyONNcqDdh5gOVH9PUbIAZX8BkReM0S2od7LOp1eKqmLwF4ap4+jB/WWA5ZezDFgzM
	Ugt3XwwJnXqFwYhNVpm05YnuzesZSotlwKtXv9kE6ufPyvbCbTxn5JSeWPHLw/hj6Lp1h3fc6cj
	ui3r9OHci5GC693QC2N8/5KaOCU5a5eyjmvIKkheZ30bI++cMazwPnAs7ueVVdp+npHu3Aq3TMc
	uvBLgxSRsoiQvezAYpZDyLVSw9XnGgGUipvPiXrpI5v7Gnv6CI+HryaySybc9t6rpL5gSWIHc2x
	vG2/VCCtqUevka
X-Received: by 2002:a05:622a:514c:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-5603dd93c34mr38617871cf.20.1797418703965;
        Wed, 16 Dec 2026 02:58:23 -0800 (PST)
X-Received: by 2002:a05:622a:514c:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-5603dd93c34mr38617521cf.20.1797418703416;
        Wed, 16 Dec 2026 02:58:23 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm140061785e9.15.2026.12.16.02.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:58:20 +0100
Subject: [PATCH v2] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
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
Message-Id: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMtuImsC/22MQQ7CIBBFr9LMWhoHCVZX3sN0gTBYEltaRomm4
 e5i125+8n5e3gpMKRDDuVkhUQ4c4lRB7hqwg5nuJIKrDHIvNUpUgska4XgW1nWdQ6fQeQ1VnxP
 58N5S177yEPgZ02crZ/y9fyIZBQo6KX9U/qbNwV4ic7u8zMPGcWzrQF9K+QKvfdSYpwAAAA==
X-Change-ID: 20261214-seca-dsp-cd88d1d41df6
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2431;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zGkd9VlsNmGSf2Q5/A0gQR8BUViE9xwfDD8ud4ich1o=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIm7NLoofp6zCoB1Ge4sxERnnJG1gk0kKpnlVZ
 +s95O8WKuOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayJuzQAKCRAFnS7L/zaE
 w+HZD/9ns2LzrV6sL9xOg05wAHkxT23pRSYw+xJYXhm5RFWLGOu63a+HV7Gx1kkoNr4jJtXoqKu
 ZcOInXZXrZPIzzCMQ/BTg8iSG70EWtcTcbcIGvjSFefCF40PlUDWo92x9WWgNJdbI2dWcrqrzBc
 8it4VuletGt4iHbrc9zAsugfhvi70187/xTxcVKfmztSoLv+nrG+/gxN86ODhjBgZVXBo0m3GtF
 9nngB/Yf/VOPB9RLn/upNaAbsXFvz3TPyupHNB3hRu6NFpkT+axMcSYqQBu0U9dYJIafxRiGsDE
 ybx/wLiYaKxm5wTgegHSeynhl9k6MSypHksMyyNpOQQSNbUrCygRO277xKBCyjMWePiUwOJG8Mh
 UT3XzEE5Y4foBdYd2yRsYfRvOA8qw0D6yq5RhIwH3U0KRcb7UplKQ0YNC5WHn2ZjnrULamfLy8k
 u7M7xWSOvr5JbaH0+fkDzgxj0nxRY2TjenQ7poGKPxx93lj/SYGXhlufuifKSv5awhpC4M5zH9I
 sKjZseOquJGAFnI5uXkJ2F9OhYU+lEeKAqPLPS3q6SHC6/BwI9Pa96q8uuD6F2sXRR/5bYZrK1D
 xuIHxCa9FY63PHLollOjdnE1o3k36aWzhakKknt5eJsdZAr9aOYOBfsObsHbGLZgc6McrSMeqad
 dA8Gf32jzy50ssg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX5ip+q4zsDxK6
 bfuXWbeq3Drdc1/2o6R2HMJYOok7z8EgNWgUFRx2/12NHiJK4mZifOjw69fku1CX0wJ1kuEYcZK
 odJi8wrjZvNGsVNUVrXpA7fMzQ6vGW3wNXPLLkYXbWNr7E+cDlQ504qS8CO/28FxFzP7jr4d6T+
 XE4wh4VJLB1YMK96LC+70tB2olr+WU15GKniHOxvVrBwsytio0GMSuIRihnkxUtQ25ex9u4G1TC
 0/d4hsOJwZFzTCjkaO2+a15SHZf9aYxv/eTl66bhHRXdP+ZXH2oSwtoEovpsAq8uKucvIR4prGR
 SRvjpuHKTahc2ZFaeYpj3Z4oMu9SchwsbWQ8h/Ujf27DAqLrG9S9Phblhrl5yDXnYdOTjHgk4KE
 5d2Tf9AOBNErvWryg2tQB9bR/7I5pJtPWhoFpff7VxzYnssdHOTvYs3KARvRwHaS3QmLoHDiKx9
 BxVD6fcjs3QrbdE+tFg==
X-Proofpoint-ORIG-GUID: K756PeVpwG_6BJr-ojZtzrKYMs--rCa3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1zYb6gd1eYlb
 BL355PoR0JMP2zeGPdqyXCbFJHYW93PXMMR0aIFJZre3/wStIxfBgQqgHgD2mRBN1upBGNTvxYR
 GCj70OhaUiVDqNKzQTRB6CE1K082JtY=
X-Proofpoint-GUID: K756PeVpwG_6BJr-ojZtzrKYMs--rCa3
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b226ed0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=5ede0ENAALofko4pgEcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

Seca keeps the Nord ADSP and the first two NSPs with the same registers,
interrupts, power domains and memory regions.

Document them with the Nord compatibles as fallback.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
Changes in v2:
- Seca has a second HPASS ADSP, add it as well
- Link to v1: https://patch.msgid.link/20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com
---
 .../bindings/remoteproc/qcom,nord-pas.yaml         | 29 ++++++++++++++++------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69253e02a485fe4f23b1c246725574..80fe9fc9da74140ca29406f850cae563d93817bb 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -15,12 +15,25 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,nord-adsp-pas
-      - qcom,nord-cdsp0-pas
-      - qcom,nord-cdsp1-pas
-      - qcom,nord-cdsp2-pas
-      - qcom,nord-cdsp3-pas
+    oneOf:
+      - enum:
+          - qcom,nord-adsp-pas
+          - qcom,nord-cdsp0-pas
+          - qcom,nord-cdsp1-pas
+          - qcom,nord-cdsp2-pas
+          - qcom,nord-cdsp3-pas
+      - items:
+          - const: qcom,seca-adsp-pas
+          - const: qcom,nord-adsp-pas
+      - items:
+          - const: qcom,seca-adsp1-pas
+          - const: qcom,nord-adsp1-pas
+      - items:
+          - const: qcom,seca-cdsp0-pas
+          - const: qcom,nord-cdsp0-pas
+      - items:
+          - const: qcom,seca-cdsp1-pas
+          - const: qcom,nord-cdsp1-pas
 
   power-domains:
     minItems: 2
@@ -99,8 +112,8 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,nord-adsp-pas
+          contains:
+            const: qcom,nord-adsp-pas
     then:
       properties:
         power-domains:

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261214-seca-dsp-cd88d1d41df6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

