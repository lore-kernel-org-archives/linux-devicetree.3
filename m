Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262932;
	b=a7KxFgr+oK1Zshjvq0tER3BbOVAwgA/PIc0ksNwpVAk//rjgWHss/fasqnIM0V7nGJyg
	 5BBLg2Nk7QjCyOjaWs12XGHv12Ci1YCliYuXhem3kyv7wMENFhmMbQ7R6+dF2hHwj/zVD
	 vq4Nv56XcNJ5TZxvajOePVcrA6OZ6o0/j6EiikBuKHsAphlQwfMAJXNPVKjb3t2Jr5ni8
	 gQYlGBPT+S1j5wL7UxOD6PyLDVaM1vKXp/dmCW4zjQtKcCEwGa9MDW7SMmiAz5CMDMF1U
	 S+C0hBUKPELuM/LJ67R6gnK+gt9Uyexi9sQJHdH9WLgXb3rjBln199XtBO6lTZiajWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
	b=12dG7AMfqo4dJCRMssEK7uR9zjITmY7osE4Ys2Kl7Yuc//+GTIQ/WqfCB6UUUY20JAFO
	 rNes+q2PGr8Zv4ZJKs8xocGnHA79xuP8uo56SJwzRi2WkKNA1PfD+ImLV8Na9nlAw4MNs
	 Ao49vPiqLot7BMUuwThVgBKef1wEnrpRFf04zfCounuFxFyZyZvxMim+uGta2B5x6ffdj
	 ZPNPeoFmd7MdFXZo95zCv4DAIkg0IKkGO6zYg0gp2GLktkCI8ndKPGDafs7H83QmBq2hI
	 1OHAmMVg6p37ZdcxEvK6NBUn5qkARXRHaRiL2Hj4QWj5YOkvIqPtS7oZvfNWFBSsJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2xyHd3k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnhJAV3G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F17606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2xyHd3k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnhJAV3G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsjf367537
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Nktzj8j4vNRQ3PeqkXZg2/
	lPdvzBxBAIPHDPn0uV8U0=; b=B2xyHd3k8bxX5EQ95i7ZjePji+nXUm+xV6oafA
	ykdJ9a0KXmQmjqg2SVxxYtSQMM09re3c5JHLV5Dno2BgWea5j6TaVEcdgeQMcW2i
	4BulcujZoClqQdv94LcskUlCJ6MAM715wcxYu+xa4h/og52HoXqg1Kthn9lIb8P5
	IvNGxMIfD/CNUwS56uH0Q3uQ+FTXkZaCS5QpCrI4pcoeulVWeLEppksEcWOEoIgT
	KUPN/KZ26TkdfMVIsA5YTito3SD5JpzZGUO54+3xmZwALEEyh0/prrUaeLpYyuU/
	utGgHPQxmPbu30Bozg1HIqxxKjmy2xRgUIKE4qQ5O3B1NVDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hk7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso35298721cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262930; x=1797867730; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
        b=DnhJAV3GZDVL1/wPxOQLBNuqq6xx4kIij1kZDP+sUXBCgIkr9pLVu0oaY7wYsVp3LT
         NpU+XlkOb8mJUvSGUXfEHAP326ZyC1m1Asa9LJmbCq2Su+ARMICCdNd4SmIE5Bm+q1G1
         20tT1d/HTJuBMc3mFmQMKl4JSd2CAr4+NUnRTNJsp89Y7qcAX2Gz+1jP9f0N1QsvpdRp
         kaV00shMfBZPaYpgvUPsUR6/rdQQJky0QNc9v+0pOMC0nVBVCstvc5mPYtAM05PxgYZu
         r82fb0+6bBKoH+JSN+cnJHmNaXIy9Q8YdGGvgIqTei+VDG4GU5+3S/C0McmCycLuv7of
         Msfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262930; x=1797867730;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
        b=pjrmlcemAWCYzIfMJIlFzwZ9EOxOSEnn+d7RlO03ReX8ekAmCPruVFU2Z/44n2U7th
         MyceV+IKSoaauPcezCKQp4oGWp5eBUrW4UyH3ep5h3GyeSiq1xWnx2NDW0GuiUCu8qsl
         Ggvvw9T+ad4kCA5lwFRlQsMww5TI+XFtMqwyooO903iNLgm3b+GX/aPZdBZpMMf/4sPN
         Mp7Y7rCxgN9RpaEXjzID9Ip9slbWwdgM9xCHiKDdYFFVBDDHOy+6VsW1QrE6uoOC/QDP
         1+RaA4F8hRziXBF3r8FuhFOVCgzlqccNHr7KTlWm6A6RAXfnbDtuSeKKKk7qYSJTSxjM
         ZliA==
X-Forwarded-Encrypted: i=1; AL+hErGqBZL0tjAv3EkPEHY9MF8WkFqkc1oS3AT2gp8BtT5z4aLL4qJqIo+2VPO4BRz4AUgR5c4jjkcWAK3h@vger.kernel.org
X-Gm-Message-State: APuU4Z+RbxMKcpA8VwyvQvQsyPESDCyWHHsrk/Jzg+3bJBLZ02OrQcPH
	sCildB0XmU/6yhrxPiE451v+auLSc2df2hdDIH8d/LZen7Jse70aLWDKkjae/Wm4H8fBVKyZb9/
	UJoIHrW17Zu+hH1o7oJgoW2ryMNG0yRePxMOS7R3PaFs9fHYDFNY+N6nUFyIjM9la
X-Gm-Gg: AZFdTZeyJJbDcvYBjqTwmNdFh8C+jLSHOyD0UlPncYB8tCsGKK8EsUNnWLuVpHVKeHM
	+7aJLPjuoCcZxn5oPMGnfxsMduMGgNGQ+gw/pk79KHidyuJr/Ok+MatzbCMxsi3wInHeg42PG8i
	UZl6Lsm/f94WYdFDiPZ9s8MKy9i6OB/hrjCF/4d5cmftudIrBSnmlZvJVRuUysu1QdFZKAQR+6s
	YsM1zzMD8tWPQCVqyOonR+k6+DZ12vnY6xoprcVWIUawbHyTKMXWZ1FdJZQ7uYblKt3RYswNPeq
	zv6HMaZsCivlZIdDQi8UUXdkM2SqUWSvxEXmWrzLBRBC6oK8xL3+l3bvYG+tDlaKG82SJLzYHQI
	PmP3svnHCVm8UtOZvQEVuiHUpTEJeXLE21nFkkgJf7A7fIB96ZlFqS3AaMqdsjtFfrkUgMWkInl
	JVlk+nkhMlO7dUflpuNSkjO2ZunnyO1VDU9WFRXb0xMkPbwkNJn0XeZjF2gaAn5TWJAYrunBAOY
	g==
X-Received: by 2002:a05:622a:1647:b0:55f:e8fc:6ff9 with SMTP id d75a77b69052e-55fe8fc7105mr72638981cf.60.1797262929586;
        Mon, 14 Dec 2026 07:42:09 -0800 (PST)
X-Received: by 2002:a05:622a:1647:b0:55f:e8fc:6ff9 with SMTP id d75a77b69052e-55fe8fc7105mr72638611cf.60.1797262929094;
        Mon, 14 Dec 2026 07:42:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm17355685e9.1.2026.12.14.07.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:42:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:42:05 +0100
Subject: [PATCH] dt-bindings: remoteproc: qcom,nord-pas: document the Seca
 DSPs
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
Message-Id: <20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEwOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETdlOIC3eQUC4sUwxQTw5Q0MyWg8oKi1LTMCrBR0bG1tQC
 RUc5zWgAAAA==
X-Change-ID: 20261214-seca-dsp-cd88d1d41df6
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2097;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=I7zO/KAPnxbclCluB3fbUbqsi19RFygbLhhY4fXiQRI=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA5Pxc8bfFD1ML/hpCA+6P4w2rJJb+Z/CITGM
 LmLObYyqBOJAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOTwAKCRAFnS7L/zaE
 w7uDD/MHjnFcwVzz/4oNBIHiYCrTQJe69wqE4qi8Yp3ON79lXJT80RsZkt64jwfX9ImONEsnd1R
 B+Fr38v2GMSq/XqC8o3cpNYKrFViYSE3uQgvT6J+3Ca51wavgYwiSucO22Q3ioxX+TGZspsdXVE
 TtsDrZ2MDzYphOqWV4hufmm9c0BtXIrIhpzT2Ix2wMyPDeoX2vCnGiiylweFJ/MYwj0zbfI8BUb
 P4Vg55oMGAEVsl1Q/8Pis5cPkykjD8zjFC7RuwZZC/ar0XEqgHebJlXJGb46HOKClcD98axjbSB
 V0uzif2DumIWiDNeAuX8LaagjSRyQArWspFIKYBt42aLvlJOQD717qURUP3Q3VrkyNJ8K9k7n1f
 Yqd0taRlz+oIOlN2ItDkWwYYu1+J66Z+vUh9Earfk+iXOm6PpgVDeHHkTK2VYvr2slJJVSh4Ahv
 4S0V26fBRoEd7akoZxizdwX1e4USprmtyTv4zaPhynVtVRkFZLgQnbGKMm8ItsRAmFCjW7gbbOL
 b/FHsRRV1fVxrQG/IlxE1AB2UGO8DWjTcl8ienJ3Uw5mdUnr6lXOoeInlrGxSz99s5tO4ogRSFF
 LdmMlite8BeErcJtOc1gvQN5mQdwUCb9eUDJQMULutk0dX1zKjKg8Ei2v40VUj6F6DVf3TL5eEP
 O7E2WDpEOr5iL
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200e52 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5ede0ENAALofko4pgEcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: wtSMQ6Anth6yYKdo7Nc4iapwxdQM63kF
X-Proofpoint-GUID: wtSMQ6Anth6yYKdo7Nc4iapwxdQM63kF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXyaL81wkWXPLL
 S/Axg4ke31FdWpsAFT/RMtgN0FMKtzS7cmdmxUhHDL6VEbgm2jXOtHWeGZuJQnr6KSpRgDk7P0H
 keMCWyd24xSyyZRlLe0FXL9GnbL7vblwFpsttXtltIUlBUhpJH4PECx7Erxi+CRT2BuEy5Ze+H7
 /zHPRzHA3qF7IbSCKMsYiqZwBJ3DQxZln83m8DhFbuEcWIGxWd/asd529MHQ99ALLmSCXby7djp
 JyMQks67P9yXjt4vEN4s5ir/YhGjul1d/iwvBfvusaQFnGFU/Bd5N9Odyhe9yL35/PVzyys89j1
 o5eEzHL0tQVlBI6Aancc+56geFcZmG02Oaj8U/6SGI1S1HyipP9VwoGFI5RaZ3pbSmjXseBaZgI
 LIQOmdgWawePy1+9kPyrJmo3tuLeQCQUbu1o0Y8370Nz2cHVOW1+zozP3Zj2JgL5XDXU431pO5/
 C234Pf0TzFwHNxBAHGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX0N/Ljtmb5tZQ
 x1iaUa5pSP9H3HzJ29Hb8tqlm4Xdwd45DaNh6ZeCCyKUJlxt0TqcWS5WatnNEuCiRBdsqjclhfM
 Q1pD6EPuRYMCM6scx7L2zRbdMaG/Pvc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

Seca keeps the Nord ADSP and the first two NSPs with the same registers,
interrupts, power domains and memory regions.

Document them with the Nord compatibles as fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 .../bindings/remoteproc/qcom,nord-pas.yaml         | 26 +++++++++++++++-------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69253e02a485fe4f23b1c246725574..7e9ca89500f20e32ed139542d45f0d0ff3ba46da 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -15,12 +15,22 @@ description:
 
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
+          - const: qcom,seca-cdsp0-pas
+          - const: qcom,nord-cdsp0-pas
+      - items:
+          - const: qcom,seca-cdsp1-pas
+          - const: qcom,nord-cdsp1-pas
 
   power-domains:
     minItems: 2
@@ -99,8 +109,8 @@ allOf:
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
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-dsp-cd88d1d41df6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

