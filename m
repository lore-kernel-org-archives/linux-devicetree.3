Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380789;
	b=cMwfXETwWT52qKrSrkJf8GfximkSJKj3bWRoB+VZg2c7j6HbufEDFT13p5ujV157a8/M
	 DtuTpo2/iofq7cqMhohZt1CkqENgtAwhe03t4+Q36OypTF/+UWKaKiy4qEKYBXTBC5zAN
	 z3eZEKZrFO4CPKun5DlEAcnnOwVXRr9xDhS97FivEQOM7j7j3vl/kx/iliIHlUVCWhY0e
	 kJaIRErQqtG/icAW8hI9ZY/VUJiRrIdPFlQNgiSwAUQcjU/RTENyun+wzCIa7MPLGnY1r
	 49ZazZlkn81GlnCXUXr1rHfDqeswYktRYwCZFW+bLM6fVwfV1LpRoTSeHoIhA+EmqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
	b=mNXfAQQpILT78h8Ci+tfbb5kxN4xs/v3Jlb1vuO8QO98FQ7dXl/W8U919Wjcx0mHmkIr
	 w/LT4d6KIG0CIoRbLXli6JstLNc0IviyrVSJRwiWi9AVg4FSYCX7NGIwv8rzxbnydlwIJ
	 SSg6a/ki4lrvYCiYv5TLWrSavXZBGU7+xESwvwpdMhu5x/K/nIp6GeB9sYkDj9Vc1djux
	 x5erua1CC6TMWQpbnCEhSKefk7ThxW2lIA3m9GcjB4MZiuqeQ898J7PxJDawxWHQ/B4IU
	 rdv6Qk9CajsMXoZYGqyXs7/B4JB5u6qoLGGiS/rMvn414VU2CPDvOQnHWPSDnXVG2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4fOKlFu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A4BpYEMz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5775D606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5775D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4fOKlFu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A4BpYEMz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGMKt412794
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=; b=n4fOKlFuaxNnD1p+
	4uxr3z9mcZaR8nX0gHBE3j6DnjXXjaXFpAjBAdUVcHhMvlpVcCB5gsPebO5ikA6c
	aLuZ9PdrIu5tSoUzPlOXr/o8r5Jcabx+UvDTGMvkXaZGTtECEq03TYD8H2H3r8S0
	IsRkdjazJJnJQmAn5oDDi6IYo7eSSucmZGdSa+RodMaaUtrOoTNdpfLzlYAmhNx9
	fpANhViZEjMRtUlqWmtAo5RmaqjJVyiIdtopyxESX3B1eN2wDB5eMIkYIBbRCiE7
	2/y1+/yyySNgTbRnaX59mGEeGzEUfhZOlvvjPAxzkRREO4MtQYyI0zHcjoY/U73O
	aUwO5w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e8d663d7aso27066291cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380786; x=1797985586; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=A4BpYEMzBEXALyH6W5Ei5otBBPS8y6XIeD4fk3ofZKzJeu1T9KYRAH9oXmZD+39cks
         vm1LDnbPUsWXd1syIDdcxZnlpLTc047dlznDU6/+pf1R9iR2bYKY/4fLFFMedfRoQzad
         HIM+waNl87WfEAjY/nZxfZEulywSEVnpkZ2vWdfWMy4N8PzUWB/D+hyJeFfT1et/5Ocd
         +UGp701MdtFEB1hyMiQ0aISD0kRW2UdTncS17vhgPlWiWBZevvEOfEhFT/ivAv5RPP78
         DqoFE3t7woalzHLE+19CfAGLKWLGP/yoZkMU4xX/s97VcB2fam4+V3W1G8fr9we/yVu0
         oeAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380786; x=1797985586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=xzP+I9S3i4WAS9FwFw7iU6FhrOd163UNIgEXrPdyikmcCCrsvQsEzY+O23X63RVN2u
         PX5JBpAol6fftbhRrqk0wzWEdNk6oym+zmU4Xj4gd9GR00Dfu++0iGgmi9sPNoY6iGv7
         +0+YhjmNYb4VWtR2vGDuk687sZcwYw1UhmjZ5j6jdNw5U6JAnp7ia8ExE0Dn/orvx7PE
         iIMVyWN4jPxgTp8Q/fMHRfAp1K6yQMLevcxkw7qy4e+11NWGpzK5YbAE2U0KmNMhnFSW
         VTt0FklEWhV6Wq7zIzJSFxEofUtuYGz9sILUd5tkxLUQMI32v5TuJqDEqvv+BAvqUVSX
         pfwA==
X-Forwarded-Encrypted: i=1; AL+hErEVODTn7usXjKvZtBOt1JT2ou37kqmZrA/rl6cc4I5trJEMu5hCyjdZITl7ODrawnOF8SV2lbubk9kF@vger.kernel.org
X-Gm-Message-State: AB4q+uEaM6oPyGPfPS9vuIYgA5+W7VtI/SX+nAC023VHQWRzGWGaELYl
	5vct16PoxdizHO8wNZuYXFQ4TDcsc68iB6YPeNfTHgxxsdeMT7FQPF8g66Jt7zioUwXlResuXcL
	b+0MdC9trK5C9KeEDWGbmdw8ky72wzkU1X+TJqtzWv8CnhSmosKnH8E/vHA7+4krJ/8UVyGe/
X-Gm-Gg: AZFdTZdpaXfUl25EGWAQuS9yiIVwD0Qq69JSCwwwX9u6q64H0wv30jtcxSq0yudWzfu
	BEKlzaUs6hGp4HIfP4hetNh+pX2eAwgmyjJJQ1peSCIqclCwbH83O4TGOrCTXV7G/tyvtmv7C3q
	5GaIe4bBUw70yRXgCAvAeGJRVA865Dpj6Fg52d2gV/CY6W4CVPO1mnZuMzn4/1EGDvTVw1eVJx7
	gUdVJCUcsX3hBM+D8tgYxvIEadinLy3oeTaiNJLzm3S6x7azMD7V2IkgICrnADwoIHJrenU9MB3
	vKt2+N9aehcbGHVhyELpMVOiyz5iz/Z6QcBns/X1H8A5otw3Ll01EywVj4/qKV2eZxzrGsk9kWe
	bHEoXhyIkQZ8qM9ekDiRZl11VGgPTov+wPTRe6zUQpn2sw+sPNSmBPVlfjY6gJDUNhfTiDyqjPb
	KBpL8zmUcK8F46LCbD6pWrEUuk3ac3cOUfTNwQttH2fZfyfA/oOIIVUjKf+6lMxk73EeqfMUeS
X-Received: by 2002:a05:622a:4818:b0:560:22c7:4247 with SMTP id d75a77b69052e-5604002f231mr6555341cf.73.1797380786457;
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
X-Received: by 2002:a05:622a:4818:b0:560:22c7:4247 with SMTP id d75a77b69052e-5604002f231mr6554981cf.73.1797380786048;
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:08 +0200
Subject: [PATCH v3 01/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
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
Message-Id: <20261216-msm8974-usb3-v3-1-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xoEVpfg9KpiXL4YBTeqRJKu5Qc3zvr/QAN8cmzDzBV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqkhzHidIWl1ZuWlFykHZt47OKn6s8fS5QIw
 19dnpamQDOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapAAKCRCLPIo+Aiko
 1YniB/4ixrkeijeJe5DYHcg/HZvjNs9l1EBS+vpF/th1w0mdx7fTr1sjIV4v2e+qmrCKfKZh0ur
 qKgogqhix0hrIyB4KcPb4J+Xg6jLJgnUe8Nm5L8Fm6U92ZDuScgKTGzeVhE3lRDzHiKmusy01lc
 L9oWo/U1mYKkH/C8e1p7J7ehiiJHq8lPMq0GVwBsXXvsflSFAPTXakEhtyV0Ti9mTDNqFuozJ5U
 y5iTP27e4dR0TBY+szz07d/45h7f9EXyHHaafBq6iPlzJcWb480GgoBUIIfllCCeNJzC6CMGOMj
 sWxnzo/Ur9KtIB9KgdYsJrKCs3po0uvf8KQkNW0rKxNh2Kks
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: rCUcQTjZDhdHHhyifT50PBswYspBelEW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6TC6nHE4idV/
 stLErMl6Jx+LbTai8+BjI3WmSEM2sUpM//58HiZCK161qRRankfion07ZkEHSn6YaWQ0/bduxTB
 SsuwLrbUNOKaV/d/HL72lGwc/zbfKyw=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dab3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=l4NzwngxL-zSgT35z_IA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1gJ3FbVMINHG
 9eyY1yuntNVH9nb/6PH37jpX54VfxtHUIiuRH2JJXe0B0sBjp7SLnFF6enYMRwOvqnWFSgEyobA
 0LzVjaClZSaJ5Iig2Kc00qncNIhuI+PjXK+oBejqFGVw7OARED6vCOvbxMlBh9/ScdzusHYa2LZ
 9GKqhd0FDIoteTD38mgdD4TjrgrPLzjEoZQw2bw7F/myCS+EKTBs+PavzxGYyIpmZPAWQ2aiXdR
 ZpBE9RzZ8ibVTAAwrxPCyiIdiPWqZRGY7DrJo5F6KHQ1SNlK93oBMZtucQmDSoRu5IZJ5I9jC8M
 e5D7LaMNGrVIdrzd43PKkSD11an06oSRNKYpeyEuIOp39pQUKpiO8OVgKwQOf8HIOVxvkPct6AJ
 gLdmTZsBPjhfDah8dOo6oUWgCISR8lQSG6nm59D2qGlqBYlkQ8aHPIvSaTtykQQPUAF7VjkcHXV
 4u/WbDXXxoeeWJYYmNw==
X-Proofpoint-ORIG-GUID: rCUcQTjZDhdHHhyifT50PBswYspBelEW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
binding only covers IPQ806x, leaving the MSM8974 controller to run on
bootloader-configured PHY state.

Add the qcom,msm8974-usb-phy-hs compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index 35296c588e78..de6f94997d5e 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/phy/qcom,ipq806x-usb-phy-hs.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm ipq806x usb DWC3 HS PHY CONTROLLER
+title: Qualcomm ipq806x/msm8974 usb DWC3 HS PHY CONTROLLER
 
 maintainers:
   - Ansuel Smith <ansuelsmth@gmail.com>
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-hs
+    enum:
+      - qcom,ipq806x-usb-phy-hs
+      - qcom,msm8974-usb-phy-hs
 
   "#phy-cells":
     const: 0

-- 
2.47.3

