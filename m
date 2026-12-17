Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520751;
	b=rA0xwFQVdJcL7osCttGY1BqdNrjGf7YQwRpFBcy3OPn5/+upqqEYWcU78kJIcGoRZRsF
	 1RLAUz/Jwf38F90zZ7cudiJroK1dpHYNphxRukmtHaxyVrgS0BV8+G96tVbros//vv6f4
	 P0VhAkEjIQu+e5aBMFmbg3+4v8oaGY5hk6Bcpq++g1xf87rSeqCs/5CcZzbPToeS5D8TE
	 6zERw43WZ7fFht0AhAJo6e5Dfs4RheylTYvDB6uWa5Ns6m1EYUfosR9pDvE1FqOr+aNaR
	 xlHtMmjGlJWyS1mSWjnA5KB3MJQc9+3szYxdmPMzdwZZyp7ubaPVl9bkmLFDB6S5SFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SW7TPIZzPQ4WXuEXlC9G8L/vPPNdaiSje6VSOIJYJXE=;
	b=EbyDb8JU9Yewwp0FmTamcRebs5lbVkYqsxsIVz575WloS0wO2GzO6A3h/i+EkODIdqMH
	 1ZQvuO7gGKj1bZIHh/b7ZIk+liseGzwin2gLpNSTMytbw/ESpLNOLAgpu3OJ9MGiBi3z4
	 +sxBTeg0yF+8La4ISfJJFKFvtqk8WHDNlHhjieTmY2nw4SAO3NOTfXeuNtXtHJ5JJJuly
	 pZmo6uSHv85JMIGUcJzn88KDm7t4fwP7CA21FjTLSFOiDRHJ/jsHWn5NMfbVWLnE7RfCN
	 de+giYVvzTt0qNJNPSj/SC0xNM/JgvBODkKKr16YH4AdjQVVtDtxMUyOWAK9M7+A3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN9BL9hj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQxjw3Do;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D84606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D84606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mN9BL9hj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQxjw3Do
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFIUD91546139
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:19:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SW7TPIZzPQ4WXuEXlC9G8L
	/vPPNdaiSje6VSOIJYJXE=; b=mN9BL9hjIKDTm5GTLc+qc1b8Etb6STTLZ/NeCq
	1iRXx1sAe+yL3ekmVlnSdZiINLLqnmdPRBOAsjklqaC+pEgI/Y2AJFM6XetsL0Ls
	fowqvOp2HSQi+6qS7nWDjgWMmonuWI+N+IlaSZ/6wDteXhAdKtFWJAYBsSsA1W60
	Nbb/zXlaxe0lLYetfDHvwD0cm8PYKltGy0Vi7nVlo4N4TS22FGwOCpxm4Y1hguMk
	ZbjCRFputtOGiYWU1dvz0hWJxDnKIbo8C5sjjIH09uCAguhc/D/qfcjalKGZNRY4
	aLjJkjfQ0s2edXVF5Dw4DEvRi1vf6kXoB6Jj3vQMArT96oog==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90r04e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:19:10 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so260863e0c.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797520749; x=1798125549; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SW7TPIZzPQ4WXuEXlC9G8L/vPPNdaiSje6VSOIJYJXE=;
        b=iQxjw3DoKJld6KMDn11qZR4os54OY2EcALLtoCWPK2kXGrW6wFZDBmXrs5teCPLkMf
         Ss7CeHMxRKUr2Cyj7WwMXjsLwDt+bEN68HxdtFKgCXr5e1lEyib628ZcJj+grh9DDrRs
         DhcS/iywaM5PMg2r0pQP4WiaPLaKVag1c0cvqwGv3n5UELf20hO6MqkUSUxMnFcRksxn
         Jd+9bHCCMaZBt1JU/AQ6QcfK+CszjNwVJi87UvWAymVEqrsOkVWZIP/yduwsDfq6CBBV
         XBs0FRik9cxdmMsFVETiiHFCljmrpJ6r09BBnf/aOX8KWsWH1NSeq0pYyP/VRgkqDkCK
         K+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520749; x=1798125549;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SW7TPIZzPQ4WXuEXlC9G8L/vPPNdaiSje6VSOIJYJXE=;
        b=rFI5VTzSqVzLBOG2tEeHsb6kYaAlprURQ9QfMZ1B9ajwx+gJwod9SGIOMGxiozKAzA
         61cRXMqhLPxa4sCnY9CqLI1+z0JoGxc4dOkGRNI/RA6TquC9d1AI9fLVTqRVgm0GIObD
         0ldCA0GySxXsRmaxNAGjGOtYv5gUuQCHgLHgBVfLaJ3RyXvwbMCv3yki1ngXFH8Uj98u
         mSagM8/8+NAPjcOcNvqGg65NUIWTuDN8XtYAkHcRIXAfMrNoODFb3RrBbZeJlLz8s50z
         HPbMfgEz9kgkmU8qUCuNe1XCrxtqgXxClrtgAlpNZ4332dM90i6rewClxnqe5eZJKe9n
         cwEA==
X-Forwarded-Encrypted: i=1; AL+hErHnMWnhMrAD1cGB4VQI1NgvutbHrPJpFNI7Jev0o0oY49HaD9HypQ7yPlf/opXs5zarpX/wIeJopzyT@vger.kernel.org
X-Gm-Message-State: AB4q+uHOvEGw5y23joe/VvfQn27GiUmn+qiqmW2FTkHnN3npgc0UhaEC
	0QIls9uM/BKxE+1xreAeZP9qTLI9i0MIepAyIe2I/wM3u6brgu93GUA4spFHvkIjweVpmLWLyWY
	ccoT9sdksEjZkLohx693yVjglLxrUIT+Q1Py1PpDN/5/dCxHuBBV38q33+IsNskESpWgT8Dbt
X-Gm-Gg: AZFdTZdekIrEZ3XVyPUaWjRJJetSuGRb4FS6RLKTzySKQ5A5PMn3/Gn9nGV9VPvLLHa
	SJxg53CmsbuZiqTUWexurciytd4nc6jNBurX58+Ol5F/GIc++J8OvFKKNnqhuIBNHZAIXitqYep
	peG7xDgcQqAEe7PW2irnJBGmZBlZJCa9nMM4cTdwCuL4JTq22U6Q6rOegXaaFxhNxHYfL9b3w0w
	rorWTYtpd6H4o4xC+rHQAquY8nnYbaMGBrGHeKR4SuiLxhH4EtF1XIPeC4JK1+3ZX487AlYXhSS
	tdVfuverEPm6nXUG5v25ZOyTrYcsGeD+sOvSFBZk70D69ecbkZylS30AFx5fTJuWKK4ecJ+LnLr
	p2N7MtcI8fi90nGNVrHXKcWX5KKLeEFRBfy5AeV2mzNA/96+/Xn2hyDu3MQI2S4R5PZZOqBXcPn
	BQdeC7a3elfkGv
X-Received: by 2002:a05:6122:341a:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f1bfb90f71mr854268e0c.15.1797520748931;
        Thu, 17 Dec 2026 07:19:08 -0800 (PST)
X-Received: by 2002:a05:6122:341a:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f1bfb90f71mr854194e0c.15.1797520748343;
        Thu, 17 Dec 2026 07:19:08 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm8859927f8f.3.2026.12.17.07.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:19:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:19:04 +0100
Subject: [PATCH v2] dt-bindings: soc: qcom: eud: document the Seca EUD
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
Message-Id: <20261217-seca-eud-v2-1-0f77383b307b@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGf9I2sC/22Myw6CMBBFf4XM2hKmFSSu/A/Doo9RmgjFjjQa0
 n+3snZzk3NzcjZgip4YztUGkZJnH+YC8lCBHfV8J+FdYZCN7FBiK5isFrQ60ZrjyTVdj1b1UPQ
 l0s2/99R1KDx6foX42csJf++fSEKBwvVGK5KktVGXwFw/V/2wYZrqMjDknL93VuStpwAAAA==
X-Change-ID: 20261215-seca-eud-5b47d0681c38
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1632;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=+TtneVA3iK/o09HWmJEhfZDu39fmueiDFgoMLR9fbA0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI/1qYWeubO1Qq8mgRMZ4S7w+KJRnRfUllQWni
 1WCdtWfxoGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP9agAKCRAFnS7L/zaE
 w7yZEACbQ8a4d7LRhXxe7SrLz5AyHVnqAUUTOj0lHIQFf5MS8xdv7o7p/25HOeUvUFuD/pQiLTq
 s1pJDt6XiMqMajzcKCWYB2WvdRt+EJ6VaSM5+guqjy/aykfFeNgdOteMPFULp1EDOSE0s1Lo09e
 6SskzZWLJ2mAGk2cjn7ySq0X2ykKmW7XSMF69p7aGu53tq1RoC+QpbQ8SiIrlKXawchTCrf3M/T
 Pbaw54aXLKS9W6szRQK51YvydI24CrxQ8FBcBtTMsOVRovddPnJULcwcvVENGcUiV3aj7xPZUMN
 u7mrs4jfyoi9VKOlwxsL1gxISVJUhKvobPztPJuuVSz9Xz0uXEEqMNX8MYAZR8CFxgFql+kC2DM
 bNnKe8RMMSqdB/phDsfBuAG1De48vJvRDeTppqze15OUk+NbFcRj1AxFh1FWwg8LKOcdU+MI1Af
 cBRgXVUiy3iqdVAmObhXruaQZExhxp0dLnzVQEzXHmKg70i2vku6hwlw7we3AKrhmTFGtIHc+ti
 MlvnpWsq6yDf7HX7Sl3fCpmN9qRiTPDR+J5WhqC4WqTt3eFiRMctuqilYUV9SMwYS2bGCyOhrnc
 /85YcXyb+od0CcyxWaZlfVJHN64lPSGpj44mm8254/K2lH9HhMD2dDAdb+GuT8k2VwQf/n5qw7F
 bohKc6vV/w0IaQQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: Clvb4FI5kg5mvC4cSZ_3rsk_ynGPnKrb
X-Proofpoint-GUID: Clvb4FI5kg5mvC4cSZ_3rsk_ynGPnKrb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfX1Kz2SaAGlE0d
 P5LFuDS5XAjUEScQbreswA9WVElHEEM11mPjS4mF2+WJ52RVncr5hFLUWxChM4QNQfwy8ufd20Z
 Px3F1bWpOAIyYlMZU7cDj9zZi6BgSbShlknxzExRRHJAaOz6R2ar9o2RKvw/Ap++B6EcCeDluty
 5H2oL4nb7kdZxU5b8am1v0Igsz7h3VA18KIupJWVjWxuH14cVRmEyRgBq4NZV0j7WTDK9AevRvF
 +KMsi439uCNytEiBltgAGknHDv26DaiY/IAF3n+xnwCOp8mZsJMfG/t4FVGoHA8Z6JkxAvb8Ub6
 EVIl03lz7i8ff2Jcu5dg0Vgzi6dsVF4qqgu992GqeZLvt3lhUIoYxN6UhVm1a62PMGC/Q8UP339
 aM63dtt0noH5ZOQNkTwjjKC5y1/0slptbeGX89EohvFHCPWOSnZcS0p4yZYkQRzVoVkbd8dPD36
 N7cRvcfE0sd25sqMQVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfXwTv6O8R83bqc
 GbqUmlxxky6VJZoVbh6ish6BDb8PcivXShNyVpiTbUhu5qecOsIHDwm0ppjZIZak6aCfnEkbhTo
 FR8wfeV+AUGX8oOEW9Isq5lmBTFrU58=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b23fd6e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=MKR7KLCzZklajhNOTOYA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170060

Document the Embedded USB Debugger on the Qualcomm Seca platform.

The Seca EUD can be switched between two UTMI paths with EUD_PORT_SEL,
like the one on SM8350. Require both eud-path nodes and disallow the
legacy ports node for it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Require both eud-path nodes and disallow the legacy ports node for it
- Link to v1: https://patch.msgid.link/20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478c706dcf4b1bb7632f66579b1ca55..28d132a1c5f3f50941d2d5fbf7274bc191e1c395 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
+          - qcom,seca-eud
           - qcom,sm8350-eud
       - const: qcom,eud
 
@@ -135,7 +136,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: qcom,sm8350-eud
+            enum:
+              - qcom,seca-eud
+              - qcom,sm8350-eud
     then:
       required:
         - eud-path@0

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-seca-eud-5b47d0681c38

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

