Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354899;
	b=WIV24rV0kYf9FuEP5nWFUmK5SdZQxJYXsCtLXguJFj+P3J8wMAVE8Tg6LPjLPrg1vVob
	 ErOq5ZMm3Zs/LdAnDVnW+RgplHV9LLwozKIAKjupva53Vo/SdCYJzZD2rrPVgJd+lVXqZ
	 pyE3yMHw0reiJTznTTjT2nZofUcTGqVnXKd3vI0qi4wrslo+3e1UbDM4k7iqyTNoJyFiC
	 EfY4blS21RP7pvm9wm8h9E9OStRNYuvrZ/FQAuPigUf8hzpyKF7Fem8qT21GO01GV5VPf
	 wlOAbXDttXyEp70+0cHh3cgHFFRu2QmBWPca8kIN7XOfvRWCp/p0kQ3MHMUvexjW3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
	b=wHhDrh3qvco5EaMDy6VSnKQ2x52ew/Z1oJ82U4iC6VK2dqsONblv/wV6TiL4bakMRvx7
	 jDu9s303FIV1epvnSreFGniURTvA3KsY8MC8P7sTYd3wOBliep4XmmVNrGtXSDYiDQ3dL
	 pdXjzXX+FORZEDXPeR9jhk12+W0aLieKOTalLMmfoNX9GDzlXzvlZOFmruPkrMjy9Qk5H
	 Sq/e/GHWIJk5+Ux2U8bexb7z4YoZ6GjMA6yfQ4NeLjlLLL5U0rupzRmDfX6aYorVOsjt6
	 kKHKj44gtUitL+M6FeSMR/DaTdNns5Hv1jm02h+Ypk3LuSDyrBtVANdfP1MhzI9WNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWtFHNSw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnTH2BVE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51501606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51501606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWtFHNSw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnTH2BVE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwopa1802387
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=; b=UWtFHNSwjTlMZGfi
	y9lUqOFXpgkNup24Upo/UTz0onWUYwN7feqtr/pyqnNTMco/QCDz+3lFE5/XaRco
	PFqCxdEfTzBEwUYxmzcKvO1LLLLSPHtDWVsT1tNPTYHsdKsdR5e4TwXNSfn2z3TO
	40yvNhjT4ofbR1wD4q39S82qLHrXyKLmbsKRDROsrGVBsDt76aLIL95ahna9ieCB
	oFScVWSKF45j3CPFUZqXKcf7zGN3mEjt1iBuGDKB9WRF6kTWDgRBVOulvLRMpRwH
	af7CaHZNnsuZSyIcna6JbGpCHOIfXD9whWLxMh2SdQLGtwJO3fHAKAWUIAEZZnKq
	xgnZ1A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:57 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db39149cc5so189417137.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354897; x=1797959697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=WnTH2BVEfCmjT/jDj9jMgiVXwrpKstHoOMwVRuXLqXd42+JNMXmoPm8PBcmq2gZ3EN
         vhRWIe+IljUtOlruQ7OjYoxW8DngEN663l1QWipoNceodpFs0YDoAViL4+N16Uw3R7v/
         JengU38+8BUSOruvhNogbW0O23MK/e8B7qqaJhxQ51DA+Dsl7yGxHFrHh5hs79Y8l34r
         h/NhNwBG6fcGp4zb3f+Yi/b0YW055YRuoSd9Kvt7Ewj9vfBa8tpDSNKeWEdjew3dsNcF
         26NrNqZ0ojLi8098KWND63JGOszv3HyBGcMVdhFR846q/sLmVgZic+WfM+2eaiMMpKJd
         uqvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354897; x=1797959697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dN+H5eI3sKYkTu+gpdtBX3kz4i/sF9udC5NG7E6USZ0=;
        b=XwmB3AjHpEEaiH2NzNUmGsAAb2TovS+I8KzOBjpiSQ2J+AVHilPzW2PiEt9GGqafYi
         RjIoLrIM46FPqPUnPvsh8sgwLBoHsqzPv+j+IVuU2AA1kWp3UXXSxTvQmiy5gjjwsf5N
         9OnvsBDUoi3F48SjAYiBLljWZvVTXL6fDsEycK3MNxzoIEva6LCYvfMhiGWqTJ6zZFNT
         eUudfLlD2zKYxpMxQKbACX07J7eztj+wpJ4oqA7eZrDrCP6U3iefNDF7c5zSqcKoISm6
         R8MKDkQ7TIGBFpwzY554elT/Yxqk0FwWOZKPHv1ybL/7/lrklmujcDzYqfnAtv9uvYjM
         Q7NQ==
X-Forwarded-Encrypted: i=1; AL+hErE7rhkzrSSWfKTQ2Z/uwUX3xpsmWn0b4nliE0BBuCyXgcOYJ+WBpzJsYUfJgTWsUn5yofwHvN4Jnzip@vger.kernel.org
X-Gm-Message-State: AB4q+uFgZaM4BtWn+ybiF7wX0IVRNKh0Nhr5Gw5sgExHTTHXHyIDRlwL
	qzIRmt023aKBIGYp+wyjfoTP4bJ31g0yQY9RsSUWc0sYdX/A14XdiOBSe8z0IQq7s2B9LpOU1ME
	WBmOF1tojt/VCTmNL8Y0wHQb3We9zD8yRqzGYYwrikHkQvN11VvIvoOQa9dyjHIWi
X-Gm-Gg: AZFdTZciSfmKVBTJGav1cVWwN/GxJ8/h1G7wX323x+ClaDDRpWLX0eTYfQkxMzRC8yG
	Gea13uqfny62gosQANx/QDtFtdABOaxuWqvBzadMLbOyjFwhRKNyAM4f3q5xg9zHcUdhIHkAGQ+
	4G2b0ZrpPDSEdEqwg0SD5FzOcLyD/yQN0vjJjXNv6ZaficfPyTTDno1DeDhstuSknDzWZI7HweS
	QR6dwrdOBQ15F90DLkaw3pP1Ou0EFhUmqx3ixdNyMe0TMWdAFvLDXZTVxrPF3X8iGGyGDppA/Vp
	3uywof0LvmNIqRHhij62fmNyrBTR69zkjkQqZPJ8FoKfmuwEDNL9PsaGWztnCuXECjPumXcybbc
	1g8TipLM8rqdmRHrqkv54eF7VDnlVq9Egvu0GGlsGRYp9QdFcWtKhuI7PdfLMNbANqFwV5a5lo2
	quCDTJWM0RJ05ptFUV0UWLIcM/RMTxF4XoJDMWmtL2hJsRG4gy4T495i+B4NcEW4k31slnSN8r
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101797137.16.1797354894083;
        Tue, 15 Dec 2026 09:14:54 -0800 (PST)
X-Received: by 2002:a05:6102:1495:b0:7db:24f3:1d11 with SMTP id ada2fe7eead31-7dbd0262c85mr101754137.16.1797354893505;
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:39 +0200
Subject: [PATCH v2 01/14] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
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
Message-Id: <20261215-msm8974-usb3-v2-1-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1467;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xoEVpfg9KpiXL4YBTeqRJKu5Qc3zvr/QAN8cmzDzBV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWC9mp7THg3w8JiZljdv6Svs0jn3zLHMRffm
 2mUhT1TC8CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1ggAKCRCLPIo+Aiko
 1Tr/B/9V51KkA4udThS2GdNOOk0F9tU/Ad1ozp2YZQSsgk/JCzYrIbYlioL9Lneh71zTgVQbW6W
 KL7mpXMxunvEEdW8JkKClZHEeL7DtB98Es7Baot85YL5/Vxj9hCnklyFMLGcSO/6X2yCYAOop8u
 Z8yYcVCZ3fej8Cejr5QgfwfclCh7Tr9NLqKlmM3VI8rvwnRuASTom3gIS/oePs4OItIJXEow9ph
 rGvPwawATA8RLcITC+eQA0VDrgrZPhpl4O4d8KGPLdBwBmx8BT9Q1HqO+yMWOE92P6O4/Tsggfq
 1CxExiTAaNr+YxawolhVrf+AtYc4ME0HwMPzx38yFupTo7vo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b217591 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=l4NzwngxL-zSgT35z_IA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: 2SVZEa9f2oLjz_UYL6BWDkqjFHKLdTM7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX57PJ8gQFi9L6
 rNhPu33nmiP10/ON47LBsA2BfgtCU6NWd88CLyuOZ3pjPdxA8I/Qhl/tD52JCzGx8x9QZLbD9QN
 zwnVAUgKAt417KwxoxVHcT7gzc64c8+KsiKCMDRqV1a9UuHN++QPqhO2PKuoKaI1aDVbRCnpE1F
 pR44O2dLZQfWYfVe8TF/KJJ+4wZ5zKEUOpz6vqEvXz/iDy6Ko6CHERnstDIsvVzpUhraAe7ElI5
 SZJsyJNCEMoMlnzIBm4yiOdWXiWVWA20rWYKe4uYcM5KnxaJWMeajIanvXn2eCTObEz8vQLhYEV
 D4XySNLnoKzu0AhDJr4JdNtIv4PTkC0ieq4sXEAnUKKv9Ps+tMFHkN4YsCqrD5MUNGEce6qrcCX
 BfVUCKMDFSQSeQCsn9hdRUQ/NbJ1m119uKl878NWpKuU4mKfzkaXeThMK+8L3WX1wLVrrmL9YIv
 IRhfsuqEZrGtj9xxm2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzfrSlpseGGtO
 mW7kwQ75+oiI7APUdoi3De+b9qJccV3d5cpp6vdV+STU+sWvPcZygSjo7XpklrfPbUZ38zbpJAG
 Vng9b69W/wDmQ6u5AZZ2ob0QNC5gShc=
X-Proofpoint-ORIG-GUID: 2SVZEa9f2oLjz_UYL6BWDkqjFHKLdTM7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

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

