Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324435;
	b=wjGjrznwde//sFQOYwC3H5EZa6MU+4CJbp3DUCWMxOHUo/f5ELo5O4Y+fDQ807SEKTdB
	 rFupgBcu4HFbvS9hIX0UUWaAw3jTUslErUd41pVG/LFoqat1Pw/FIOEdIZATtJJ8Oy66H
	 6uG7zMvaI3un8aT6smkWEwUsAGAXn+oRTZS2hbV+a+dOaPH+PE474nRE+3V9vQxjAmb+w
	 4/OOGQZdwlJy5Ls8q9Q/wbIXc2imr4DXjwd2IWfdmNhQMQOjFKRRCZFmfLYqEgC5Ss1R8
	 9Me9sZ1ElxBjgRUAbqmBOUwRCIUh7u/FXDAtWKGnJNhFfx5S3AlMO3qkgzhtbel1JLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
	b=PZaCpQEOA5+2Ir65VplQ6tC1CBZmtM0wgnQX4c3iVmsbjeWIZh1ta7R8v6LuFU82C48/
	 KEddMrZBxYOZ8GTmQ4PjqIUkm/GGRAbQ/pfLoBR+L6ugxqYafQf18g+5BmXk8J7jSdoRu
	 iQ8y0IOKLbZg1EIpF4jNFampDp66I10JkQbf83fR3pZ3r2gDeNbpHt4qFNaplSceqJMIf
	 0iWKPNp/Y7kGC5KGu35QmQ79ybKNSKFxQGPtR1whE6qxV0XocZ+6zuGjFm8UkrgbcA+SQ
	 vg5x9SdSF1RtIy5E17xb5on7y5djNAu+v46ckIJcbfB4A2YT+J3hyIeYT9ZHhIFPo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B11606A33E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B11606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GK3N3215680
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=; b=aC7pK7H2Toy9xR4o
	TzMn6e0IidrfFIkw0LdslcNjYJmwU0mblimrvURwTpvXInxsrf/WC+LtgRH0Ovzc
	vjPUHRSp4nnyB6pQLNGNqw6UEANMgrReS7vLhL6iU4jfxujZOO/tlts6fjYBUiE0
	u2DyWM4Uu6DGZdSdHlgo5lg0iA8yei0EQFKvDj5Dr9cUq302lVy1UGUPkWFRPVr/
	Wt39HtsiPKR2myczHGGtgL2dqW/Yb7QoqqAXM7P3fLLHwXy9Ot7ReJ2jyv6XgjC9
	zi0NW5J8490n0VZ41FXqnzYHq+mtX4uPVsuQ15zR7znyk8O88mybWUlGrWDr4wpt
	poXHJQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt8rs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:47:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91b937ecbb4so6454816d6.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324432; x=1797929232; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=H2rQ3eZxhiUZor8L0zMsM+zWGJkKiWV1RAXICIbToR2Hck2ffxrcT5lQtqDRg7nMEF
         WMq7SMeiHm2OnRjngFnXpeLE1mJ5ifJjwIswynLCv/0rwwslqgNBb4YAeXq4nxfOpEsh
         K4YPqDuBb9pTdu4/ufrKinRfvKjtCHHaTbMAromAAEjLU4XsnxkxVy1duVg5StdkflCB
         1KSNtX2qWgfrvyTZLu1L4Tb1+cvTUnJFT03a2X950pHem1M2o3pddN1V2Z/bEYY7RjpB
         3UXKC/0d+lH6EAfi65KGL8xWlVxWfrRBG2osj0Ykxxj1S8RuhJ3WUM322JSb1jd3VESd
         Qz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324432; x=1797929232;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=ytcPJuV6eKAeBY1nAq0ZUzZcNLGkNidxYUj526csmeMs+BxP7MM1DhtZXF6TETkmsM
         Z70s36iMSbleU4O8tKndMIcr/sursOkEferLnzcnxX7pxj8H4hhVipBtaw5Kz5JHcZJs
         UHHX2rFLZYCfOxaXOJLuMaMNRTJrxPQj0cg59mhZ+VtzbiOwPBAIgaKK78a+J1O1C6tN
         s4AB7TA+gImzFJk9OTy7LjSVV1VFQa7EXw1cdU3iFYFAPXLW4CHH0raWJXaH8usX+Jz6
         LIVxlvarg/QRWksWkhhAHG/jGGNSALR1fE198uc78dUjuornA20CiBVxxHAZr+mglTT8
         eZgA==
X-Forwarded-Encrypted: i=1; AL+hErEYjgg2eZYGmZHl0Aof1vxXdTQhiT8ehEZm3Tyd/r639ajEQFK6QvoN3YqnJDfi+SP/WPzIw3h+IcNG@vger.kernel.org
X-Gm-Message-State: APuU4Z8FLsJ5dok1hFW2Fn7pcd8XwHt8evUGLVIAPsEBKNizICIpTDgk
	eYv4lg/svPlAvT6XrqKYZfqiio4Qs583SAf5MMqaEov75jMHaK5ycOu9MR4uY8X4sJZJe6p2KlU
	nW5O6mVm1Ffa/BdvgZAJJRdMFhFXHk/N2F+HjhefETxqy7nGj0qk2tRWUXyoNYaPh
X-Gm-Gg: AZFdTZeqgH+H1kHMNSaS9BVtQmfIiN/Qy7xxjagS8YtlnZEPIH/3BB1+hWfG2G76Sg/
	aHuesLF7T0Q9qnFjuB92oktVcnK2qN0cvD/UpAB1BP04LEL1q3DfOhtTq4QKb6wOABO/R3+lfmQ
	LHz53nQM6COd/6aRBqmc6UbHJkVU3NbfIj/zisM+G5x5bBr3nqW7lcDcW7G+hJ4DQJd3jykySxS
	PNl9ukKnNf+PHCCT4AYeulhGRERmzqzbQua0wca799YXOgwIUnFUDjDS7o6Q/58dmnpePQw3doI
	+CGHoLWoSbjI62smbbsJLVkH8E8eyfAZxCwMwDckjvZWMvA+twF1xsnZCBqYuf83TKte8hHL5rT
	Lssw7PIHc+FSN3IpAB/6U9lrhLUwLTXcZ/pF4bykHYkOXyzjRvMC16GZHrkPcNyC2tFfCscwN5T
	g5wrzRfguczEyTHdSaPfKzT5WDg+nQ/Lkqmfxb8gCHCiXtsRatWKWGA2BtK5sAcsebp2TEdwYhj
	w==
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521651cf.49.1797324431961;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521461cf.49.1797324431512;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:47:00 +0100
Subject: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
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
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=965;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AaiapD5Jjsqg7fz0hY8qT/2anP5xSs4Hb2q5Zy1XiWA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6KIUpqYTvMmxxrfFculGffcEQ59ReBT0Ns2
 YhrqIamm0CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+igAKCRAFnS7L/zaE
 w3agD/9cTOjiCHbpl2fxxuW5qYN6bDi0ZMB7zZ1fnapVUJhPlnRC+mB/S4ppXif5Iz0wUcX5Osj
 ecULEG14eKaMC7kl4KAaofPYbbmizA1t1IwI56MbldXxdHRpI/C7HCbGeRi6t9v8Q0Et3j/chNq
 u/d68/FGAbRQPmrm3S1EL36Okmzg3LOXgUOlbPD9DNDrFQytQQajnLjbArqItcx0dnQs1+YGaRT
 oZAkRTRbUoFYdSYGVVLq+Wro3kNB6tqa2RvCH8VjaCepESuMRvE5+T/wtWKkhVE2KOk61vN2mNN
 1WaX+QS/pNTH9w7zAOuCCBEZRubliRWoU9nfNaZiQhbpmM5XyUgn29+dbrQ5n6qA/OFF5zBtroE
 XjcPV+hzaKo33WrT9U1pZ+HSrR2jAGBN7FpHWZM50sirO2HAg7/Jq+U4rGIyPST73jKUMHexFoH
 UQQzuEgcHEyln0L4daW3NOyxrnPav4a8fWq8RcKx+8wLweNhzQkQk+CcIDZMvV6sk5ykbZ7C4Nf
 DGocl8u3Mj8Bu4u4VpvWvnBPAwt3s/V8P4owEbeMdPoD+vSMSEHPizf1GX9VSiL9sD7XUJFDTRm
 jfIniCo/sxMwV9JgC3SUHm0ME/degf1SpYehcSQpnD42ft4SJGBg2U8DuXqIlI8DDUCqeY7XRmG
 3hgug3p8vr2WBfg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX5MJAbxSkq21D
 GaQkQ36uzc9LPqGYGiSiQa5i1CI4ik++/A+YoZf7+wiVkeH6nqTR03tz93KoJ7A9J7sr8AGaDcA
 XEApgdi9cFanTiwMBf7cz2QtsRcCO+4=
X-Proofpoint-ORIG-GUID: _JX1RzjjXjETLnHH77dhHoHV8TJHOutk
X-Proofpoint-GUID: _JX1RzjjXjETLnHH77dhHoHV8TJHOutk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX5T1C0LgXiQZF
 Z354cAQO9gPUyfmMfsGPRIgOm5qYUyRbmnaXaVQutWLbUSgW366qHRLdEZGoQQkz5pZn1XkMAoO
 rspaRWgpUdmAaiSpJ9t31m4A8EDd25vRih08Wp59ntwirMRId1natJMYa+ZDFYezaSCbd+e6dv/
 xVFBMza4w795FZoaO2GbUS6J5LmtcoD2vx+H+IPV65CDwdrLaOKzqokzT4IZJSU5qQNm5TUFZPt
 CCe1rw2SGluTqR+mdiqlMrQo+nP7wfr6LTD+1wf0GzL58fhCi290ERAoSQM9She1HusrtSYQRLy
 fVQvZqWUTEdNWUV+o49ebhaI6KB9s0HHS6YRrawiSdwOslusVHc90U2iwsDXmC4vJr/HvMvkgpO
 ImPBtv0Yi1gDQtiGS5ZA3ZT6AHHLD5H4dPTHiIXT3CEdzdwNfDlpgjiuNvV3A0bMeCO/knsDv7u
 U4mD0HLYFldN2GdzjUQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20fe90 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=6QoJnI3ZdfIe3QQvswwA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
the same as qcom,nord-tcsrcc on Nord. Update the driver to match.

Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/tcsrcc-seca.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
--- a/drivers/clk/qcom/tcsrcc-seca.c
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
 };
 
 static const struct of_device_id tcsr_cc_seca_match_table[] = {
-	{ .compatible = "qcom,seca-tcsr" },
+	{ .compatible = "qcom,seca-tcsrcc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);

-- 
2.47.3

