Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741533;
	b=a7KBHNjF3IZuudM2HAuH9WdNRkK4K1QeihdWWUPN2L9bu3OUU+ue37XzHmYqAjA+UlcU
	 zb2yKjJ8sjVG6q+SThlJr3/DVi6dKhBxqOH9a219OiLBecwSDnJTvB8h92zEr6eJXgvMp
	 bEEy1metVsbcrmqkGFmSDiMUxGsgM9MBd/CcdWZ8XT2XieoWkrEvWbXkFUayhgLFMZVK4
	 aVgNhePk3WKgE+U7p1eIVaJLys1re9C8oIsJMc0hnfI4GNO8WApKWAEIejtdTJHhvJLSH
	 oTDla+v2K3WF90o6NNscq5+1SOjaX/Vws3d6lXDClNK4NQI30VAWoiF57xbT4rZ5zTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:To:Cc:Date:Message-ID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
	b=MkQORll0mwvVcwFlhEtfTJEMl49uu6IHOAntpE2x7u/gmfHo1rpee2wyUaKWqVtXZmtM
	 mDassw6sTslyENwS6dUaYm9+KP/+CVVgji7ErlLhlAlckKDqILO28rk4TeN+b+98pV/rm
	 euFGP9xfHhC7sLKMQ3WsF4snmwd7OKoz9Zx625dMti5RGnKUmG+7z1rgyXaRkY9asZSrf
	 RdZTrYsx2yPglYI1OBD2UQQBnUWRecUjVGbO4EmWu7eitUKuEejot7i9xinCB04VaYtWB
	 vSvYeIydNRQs4XCtcdYwmeTnsc6oHNelqKQuO3WJv1R+5tG9tomft2WFdJ14pQ0vugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D56606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D56606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2kjhm2361650
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:message-id:subject:to; s=qcppdkim1; bh=Ta3iFroA9jbe
	lk42Bt/TdcRspgt6AJoPoNpe9pCSomk=; b=d2Er0cF5UuO/8TtXA/gHJ+YNxIKR
	2rJuK4t1C0492jIsGqU2JlfLCvcu6gRJGnGCm3dT26GO39yX1seZLI/2hHkugj4P
	56zg+O9J9ynW87YS4gvsGZd9TfhpDKlFiphEhM+iRdwYhUnw0tlhN57Qven5/VX0
	gkQYj5cDc1c/HSHahBIBfVw5T6aq1NnQggy7DTSG4d2LK7qaE+HHD9YxXJOvamnI
	ttKUoMknFTsu1+rBwjC82QNeRsJ7/ukKVP6OtSKWRvepw3K9LKl3k/3AKL/PRjCh
	fuM9MD3KK/tRZA6S5pjQ/Q06U1jNrC/8aBPW5lNXs7st5NEk9n1tr+eS8w==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj542ehc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b74d3a1521so56123317b3.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797741531; x=1798346331; darn=vger.kernel.org;
        h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=ViYP+pT5HNfmNCt+koIahrQANXtVlULhjwtQMbOrVv8KKm5iHFHxhF4oltNzc6GUKw
         ccT+wfh4sMA3KziLo2tz5md3AG16vlJ17bW+yLX7VvkaHevEl37e968QRi15LHOXn0fe
         IG9XarwQHGKurH1wnPebQs0Fhdqu/0SwO/DW4mzcu7CMsSpYDRdMDHBku7TUVM1Pt1x5
         5BZlMOwS9dX9IND2kdMtAKG9wciPVnNfM3H6vkV7yRO+IRcq3v/SGEiT9NNTW9Bj5Mhg
         x2AJFm8SErFpaJUkjgAyk+l8ou8yIiEDsyBM8BRD9KXyDHY9icJi2BIgRKR9qLkgeyNu
         uDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741531; x=1798346331;
        h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=MqYVyWK9+zrH6M9SSBZZ6zRjChjBjr5yfYs9ETlh7kBtfSmmDEXMvFqfsefUFioCva
         PoLlSVsd+5aUhiPBnOJbB44Ql/koL59pPxwcM9rFp9NrGergRZvgI1KW462PzcXyuXt8
         ItocDlRn25CwLz6drm+iVHlA2iQclChvRzI3zmZANZ80BlLc3YIBZXTr5uKSwKnzp6Q3
         gR/yf2z665PEl0ZdSCGN/NOwHzOnqik/RWNlJCoh2o7VfCKUt3DWmJAZXd5hVfQde/7S
         +lMJnQ3nd1mICqWPEp+4IBzUQCduDHIzZ6mtAeD7omOHY6I3ZQgvR9fo506V8+BONtVK
         0Q4Q==
X-Forwarded-Encrypted: i=1; AL+hErGrNCE+3zE2CPoDbnJN+SlhxSt2whYQAu/RRhtwIgCR6X08k5U0SD5DPvVc+zdA32zlGnu8/BPYhjqx@vger.kernel.org
X-Gm-Message-State: AB4q+uEJv9q3btQV/EFORqi/KU3nLlw1FI0mtpQdqo6CQxDeCPiB4dCx
	HQZZxm9/BliO/AFby4Q9hSG13MdM70k0BW1MuN8SvBglytI7pXWAXHq9mBCRJgLkEd3ErlG0tA7
	VKC/56CczVNuhuPNXKaOCAkKRusoLlRYoqaw8O8dXN97iULdWb9MLbfEhEcJcrlo9y8pMihJ3
X-Gm-Gg: AZFdTZfyTi2p3WupGQnu7BcDSDFnwM8L+dG9d/yv5AmroscL6RyTTTPCtW06OeoXMSv
	8ej4xH3wx51Wo170Jmt35qhki6LNgkDO8sVrPOypoNcv9P6/C2eD3Y39GFWE/WX1I/Cvu3YPFEX
	zcko8wPAFPEG0vSC3hLWNQpHfnLZTDP8Vbfi85mQRdeF4tevvvaxs+AzDpXQhVTFt0yCojnojBO
	qJrUGt7TcCxNXyFKbQr8Jvu637lON10l6U7lSETb3ZN2LHsrmgY5vSUKTuG/oePIUXaAHtsW9Aq
	nyDE9LcrgoPhWDMOK6nLwIZBjLfwfBxKs8fKmNx3bkGyCwGs9v8+PZM7zYPR+uOcBB1jy5VKMsd
	BZmrVqeTTf74HA1dGiG2Qokww5Jas2DV6OATWs4ZWRe6rvAt4ftmyH3PeNRDjV+61kboLy+Tqo0
	VD0MuTuRui4Hhg4yKuLm2hCc95CWGmvxIwmaIiMTkpGmgaIiS+32quN+0=
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058217b3.28.1797741530997;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058077b3.28.1797741530426;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm16681427b3.5.2026.12.19.20.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:38:49 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 04:38:47 -0000
Message-ID: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfXxRI9M0diOTXe
 txLMNSaACqsiTrO4ZMS2vhvF6KkI1DXm+qkQ97clOgMKR0kMrhjmM0nkAxEglilLMczMa8JGa2/
 km3EJDSZuPabdJRA93F2ZLDBv5Nf0Pc0HZlWbT1Px4DsrF3Ewd4ue+TV1HH3doBgKaUucVL4aCC
 4FZOTm4wfIGyBqKFEHu12fbqPTekdEous0VtJVt2T09GgvJFA2TPT9Nm+bOZr9tgrO8pdTbUiK4
 OpPOb6wRkzwQ5+niulSbGnsYwSe6qGE2v/h10ocTU/Jro8VztbhC4PvrDwlzNMFRhZepuQdZCbo
 Wp+yyp0DnpxXM8biD4kg1eXMiFcNrvgw36sacAklvBvZH3VEirv8Ivz0JVZpj/foO7qTvQm+PUd
 4pJwv+SmHl2Gf8GqS0mHLM3gI5MXfRvKNgCr0Lu3RK+3S1R2SPLOfxQPiWGd7JgzJj6oSzpUWKu
 6xDoq0kEAWVC7XLZRlQ==
X-Proofpoint-ORIG-GUID: IbsoePdpJ17ikoAFrHJoIvhML-3Xi-Zc
X-Proofpoint-GUID: IbsoePdpJ17ikoAFrHJoIvhML-3Xi-Zc
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b275bdc cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfXyZCwjCfH+zGy
 UGGNAYDVaU0FfrmUJ4ilYG1x0RNUFoQGEd5ZzuX92O7lJMG6WsC3TBlYIh6nyDaHyMKqKNjzoXv
 W4bat5hr533fOfJkGsY3+F+Vk9xqO6E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200017
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.47.3

