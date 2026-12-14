Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263063;
	b=X7mPyW8uzaF22IorG0/Wa6MUTtLmR1d/FP3YiP8xTYtLS1VJlP8TnmeLw93LprqjJSM3
	 DBKYmVeTSiUhnGib0hgkWfZeeS8kHcx+m1cuUyVjEHHq8+PmNHa+XwxYsnYYByO3KLfql
	 4jWuVYRHzED4SRf2NuAFO2A9bMzpiC1+66iBre/c6ypbjxqDh5sp+gikE7qREW+4Om2zB
	 6gtYTSYmuhA5qk6jAgKXpnxOIr1bA+Ix4dH3LjaFBBO9HwZz7TtpAKEzMR0TSsRZ+wqYs
	 Q24CpB1OIM1KvrNyuhKBEbSzofeoHnuO/58TSbzZVHyfzQD8egnvNuzvT/IP77ovNYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263063;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
	b=V0s/9oM54oD+x73GSLaMu1DWj/N1TPHqd06LGQxNoVkLyssNYWTfMYxAkFLlH2b2cJxm
	 n7uZ5JwEWpjfhecdYSqmnqddctUrs4CIvhwh54c3mxQJW8c1AznniGvA/Tzm5BCqV3yyN
	 W80FQx6zCDr8BqwTBsnT2nVhLRVRu7dj8NSmZi3CrWiKqv74I9gEbVC2iFg8/fpxRMuTV
	 N8jQbc0mfYlU1CiMMB2V9oop46k2HlWdc+lgfiJAMCMIF4CNsCgXVM4FCNThuT6q/9yKH
	 G/GdJ4TcUbV4s/42gPVd21PbhYEfWB7WbE7FJ5t9jVvP9lHDhkshjlFu8ZYZnIxaI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/izVQYE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K6glmcO/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9575A606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9575A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/izVQYE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6glmcO/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk0ML1919351
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=; b=V/izVQYEeEwctE93
	1eYfSefYobR/rP10N2OzK82uqL5C8ETtQNB3U01LmMsCiItOjCq6XeloH7icVAl7
	BwiudL0cYavRlg/XvauHDi6h+LhDgdrZmnBJ47QZAneiyr4+O7AI5xj0PhvuqauN
	+z313gXslnii05fMZ7twwm9xgszqdofGq8wuHfIVDcplcE2GrXwQaAGgoYeXNwQj
	AwM0FVTTaq+pogcBeTJIYlHYW1WLRRyvix5NvdTTXIZnsxDBwukj2G0tXQQMSWXM
	7GBNrhhNjyMPznE2fwC/dLqWZZvcp8XQf5m7z5LRQoCxQo/mw5lHXqVBwle/iZfb
	ZeHATA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989au0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:44:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so2767911cf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263061; x=1797867861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=K6glmcO/CN0C/BVdpsAEQDcoR0uT1nmccAHBldUHmXVP3GT61BEXWsS54ikI41qN/C
         KuJhq4TvidBTXHiMbUDwhJpC+VVTROkWKsDJ5qpT8OpDrLTvt7pZ/bygjjh20KC4hqBC
         uciCJZLw6lZc3udMTctHbJyLMeKmoO4XXTyOtczOyXkd3ev4JmjZ+F8GHgJ+S3B62NTy
         vW5rkMiYVadt8PV5m+rZLqUSzbfZueK/wwH9hDjGygEHEEL03BwPnqcAsbhr5R9l4WU0
         rm7B/KzB9WrfuAfLj08crFMn46NNeXRICgmg+Qyd7z5JhrrkShzUAA50RHdrhYwZ6ZAh
         NGmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263061; x=1797867861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=SttTPMHBlX1QTLbNBKe1ZB/0b73pUvQPr0EHZBsUyz1rnTEy+CFacVeLYNdJkScyJo
         z35v2UH1JrysNaG2EfqgTPLzEvf4XpUC00PQzdJX1x/1Xn7ucfgvQhG4UIFhl3SABvDh
         BQ+4F8+vXLRIli6LRsQ6Qg4taWxM8b67iDGkJb39s5X3kLuTKFED8pFoQjpFpyYRkX8S
         /OUt/mvvlg0OJYfGdZ3/YXGe4oc3ytO294EPM++N1GuNwXwRgAanD1S1PjBdDTXcQ49e
         m8SOgSVIaTsz2W+G9ajMImK23zrAOGHT6LBOt3RqqQ1vCTVYnPrIBUwO8r4sACsWHTbg
         KCmw==
X-Forwarded-Encrypted: i=1; AL+hErGep8Ip/rFbjuf6MQvfEhgEiZJqjicOxjWAjHtm1cqVIr55cvow21XokLbjK5H2o9eKOX4uK8sP1NHN@vger.kernel.org
X-Gm-Message-State: APuU4Z+LDEvmkSn1czbPAKnVqCcD4dmckJfTgqi3akK0PG2lqrXutlYS
	4EgsGHCdibJC70NKu/TpcO8qGhod3WuyAm8GM4NkWGezcWu+TBkQSECPBVYCH/r573HsGYhgCXk
	l3IBA4Bf0s8Z18l1M7XfWC3Gk1TmtYPv9fpz2S9wfNnYc2NMFopPbvQ5w8mkerLRG
X-Gm-Gg: AZFdTZe2dfU5Zy2ZL1Xa2Z0NRTUCJh28mWjkx+qInM23u/3ka9h8GeA+wUFXsAjXpaf
	To98bkUnArOgXaw9+Gh4oDeGD6EQglTOfuvu1RlgSKyR1nGSRoSYkmzL55j+nLalMv9o0ilhDZe
	9073j1hZ985lqcs/S1bNvW++edBT9tIecgDzh7o2HVAYcJIs69wUhYWVBsLiMoGqqlVPNvvSOHi
	VF8Qm7t85+xFsEVMbH30zscHu3Dpt/l1tNhjo1PVOaDpLzU3uFeWMHPXLB4OrgHIvWrarVcrWDE
	vI7t79d5kB9ffvf5sz7KmMZotzoUoJd+rqYxWZ+47rWUA5bwS2TRs8jR+ws7PN+4/tbjEatuWvt
	zmXKkS54dTCjyVW8TrrgxIK3Te7nQiSvqZgZce+waKniPBHcJluxKsMtHXoCJiFbA9imMn3FPHU
	ALqPnb3vFdbkghpcaB2GNiWzznLWtTOcnXE+RPxxfsUwlOeC8XHm+/DNOmny7w6g+mzzE1a8wSE
	A==
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781761cf.43.1797263061061;
        Mon, 14 Dec 2026 07:44:21 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781381cf.43.1797263060616;
        Mon, 14 Dec 2026 07:44:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:14 +0100
Subject: [PATCH 1/2] dt-bindings: phy: qcom,snps-eusb2-phy: document the
 Seca eUSB2 PHY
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
Message-Id: <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1523;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qJ0ULc4ipSW3JqWnepccOBbEFZDWxVLr4imoxlilxoo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QVaCFrRcsFDlNInsw6TAzFAH/LDtobDSF/
 CgmFsjfhjiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/kRD/4muA/I1sP9t2WVirpry6JM0ZiHXxFZg/ejh9nn7si7ujMpnxYHenFo+sJjqO3YaGCBsQY
 SXOB0ScYXoDG6g5fi83CCKdD7f9+V9RjczL5QlCwygK8+gbb1J6vRA8ef8eEG3sJYJsjlEJIHi4
 sbG8AwzS15CO1Vi8H9aTabU3irDrZTi6IK5MQdIAp/InyxaRQ7hQf7pMEQvQEmtiQgwCfwSjyit
 p6YOG20bj/sxg9JQASS4cNRCnp4taa0aNrc9U3UNITHbC72OcbrJ7IqHzA7XWbXG9HG96BOXb86
 lsxWwlMgs9Ppqe6h7dzEgPXJqfpKGwupMTZ666o5XAfMPkmmn9uR7KfzJU5a+SoNUAAcKz7wDxG
 P1iil+zwKPNPIvCOOiDygGjleo//Ikom9/Zj0QvaSPH+Fph3cBbcCA5UlAaes8nUEZgMdFCQqWq
 644B79s4pD5wl5VsdygYA4ov9NKPOuZP2D7Ss+PtRR8etcTaLmOH+gzt+mWZ+7RpSGvpZDPXN+Z
 vkKvpiMj0C4rajNC+si5zd5eEErkkXQGC1ky5gyEG7WwNGTXCWxdzPzda1kcKdOeOee5TZBUmK/
 kDRG4brrcTBN/kCDeGDmCcNWPiAtw5507Q66r68DrM80KB+ZOiIwE8DRG5zGzWltMTJmjOiP2NO
 NyYStR5QL3lGc2w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200ed5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=QVTCv0efmJ1lPhStAVQA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: kAL1UyyJxisVJNzJRbdBZcee4O1myi_W
X-Proofpoint-ORIG-GUID: kAL1UyyJxisVJNzJRbdBZcee4O1myi_W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2PP/pqwrNa1c
 uDixt1z0RLIElSQZA111igJwHOn/Md6+tQL4jnQtHAXWjeBhMO4VyinQ3rFgdxsw5AO4xClDQ7f
 TTdMjNgrl4lmo2pkhSfLTia2CWPiORaQJdml4piOEF/eH5I8Huw2SXL/L+qMu1jimYn00SNcGHP
 kVx8MOTjqPBEXwacGoRaenfrE3ZFKRk1JHHE93jQbjF5j6qOZePPxwlxQHyy5rIa8cyiDcFHr24
 6TMztrH0WoMnDfRl7n/lWGvaYHe9W9eXrfjZAuji4Wnyat1QgMAyztCuwUgjjvG4tdJNYrOQbKB
 zQNW39jDJc5Yr1ky8uyJhhuJvuCZ9Nzk07TLoSSDXkC8UXgPxmXizgAy3v8bgvwlMKhE6duZsOr
 t/yczeMjVAL1HP8DtQNEZa+x3FxMBrL0m/1CL3/5Q1YAHLfiwk1DJUDssjLbLLgl6HpRFJz+jo7
 MWpBm8CzoWUn/0bmx1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX1Y5o8G5Epfc2
 2A5OjpCkWbE8G2GjYr/4EkcTCckLqOeTwJnN5SZ03CR8BSIixKI4l4+pmmn3VOyjHNO2jpDetA6
 K7Vn6OEiOemaT9elN+/4QTLx1uVz9F4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

Document the eUSB2 PHY on Seca. It's compatible with the one on SM8550.

Like on Nord, Seca has three eUSB2 PHYs but only two QUSB2PHY block
resets: the HS-only USB20 tile is reset through the controller's own
USB20_PRIM_BCR, so its PHY has no reset to describe.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
index 931cd0e7d297ec06ae0a1b8e7189d669072b661e..9a028dcc15b8e7a2a1c910d3d8d2076702ef9b66 100644
--- a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
@@ -22,6 +22,7 @@ properties:
               - qcom,nord-snps-eusb2-phy
               - qcom,sar2130p-snps-eusb2-phy
               - qcom,sdx75-snps-eusb2-phy
+              - qcom,seca-snps-eusb2-phy
               - qcom,sm8650-snps-eusb2-phy
               - qcom,x1e80100-snps-eusb2-phy
           - const: qcom,sm8550-snps-eusb2-phy
@@ -72,7 +73,9 @@ allOf:
         properties:
           compatible:
             contains:
-              const: qcom,nord-snps-eusb2-phy
+              enum:
+                - qcom,nord-snps-eusb2-phy
+                - qcom,seca-snps-eusb2-phy
     then:
       required:
         - resets

-- 
2.47.3

