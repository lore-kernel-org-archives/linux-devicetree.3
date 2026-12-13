Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148532;
	b=J/gPu4sOIuW6hJ7Tr4uedvHulyesnSbojlG9jcjo4HxXawP0TGYG2seP0DZOeKSI/t7z
	 KOrkRHd62wnrUp+q7RBWu7UTLcP/3MRSgsMiJulBEfagiMJNtov1b75iLCqjZeI/dM6eF
	 OW8CIvreuoawCh6mfAmj6DiLjkAHHpn/8VPZ8VzqJQBpVwZ7laVMSvNwGnW2E+DxrPH7B
	 mVgmzHoro/5W+xBpgt17UEjmgZqi5mJMXYMTqMrWZLNQtPUzPk0BzyMvqNYu72RXreKfA
	 hHLOTxJRxT+KXuhd6G/wNvkmzJD6orsFCpDdTxoPcMYIVc9RgxaX2pX4Mu93HvQ7z4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
	b=lPn+mshe0TF7aiByQUEvgJDzPqJA14xWeqDkXR3GwXzJvRTcpLplOCiXJ12JYXFuUi6+
	 kGsom8g6Or6Zn0H8eOFCU/gZQhqXWaR+24lu76V+eMr5RZPo3W/qbiyDDRHElzvAVe4Qz
	 eErCBXnraiC6J1olzjJDeK51qbmBSxN8V7U6jsDvuQ1zVGdtVJJWW1zED+SpEnBqFoopl
	 dj5+2xgX3psFEFyX6rSax+UbrM3zHqrpA0Goxc8Q0OWMBeYRLKN5FWBhcNLkgn4PJ7nRM
	 nAr5DV9F2pOYfrI3hBzqHm1KdYfm1CUEPAALdbGD6FwW4uXW12Ig2zqGuY64PYnjx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VaZF/b05";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48577606A33B
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48577606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaZF/b05
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaEwc3859349
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=aF28VMOkARv
	qpJLYEot6fS54RbfAXPxbeDiARGMHcO0=; b=E0fLQQSTMedMRwrgPTnWRgSelzX
	N86nSYfhfbBYF1aaGd3a/DEwBzWI4Ic8h213FCoMt2rj5YMeK7ciACgFzDpp9HTA
	JI+oxujBNb5hsmLnKiaHKZUZ+KjXFSWr9sRb0sdqhBmzZJWWYRezOKKsq5qRHGcF
	j0bz8YWgMBx5ET9AWg6i/9IXgN035bZDT0K7qkdGNKvLGQiOPZ6lmZxDApeB6P9g
	1lysfftmMUobymCEh1MGre7TynwhNmQfntNiAd3YulgNUm8Mu3sSQZvFkVu3fQ4o
	uDD/Hf+OadavyBk6qt8gD5I/dpHWGApY4+6OW042KfEoB5bVz85T584TqCg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygda7v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso3065703eec.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148530; x=1797753330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=VaZF/b05YkCt62+Anw2/VLteD+ZwWwNn8ypTSRWJlR2hF6BB63MS2H2n0P3QDjcKXW
         1xq0H9TzPL0CdvQPKULd3GPZb/d87gZIuC4AGarpjnRcTr8ywDuTEErB+In4Q2fMecjY
         kgfBccK9VTXf5WKVnWrKI4+SXKBROfbIS+WiCP/APPuSq5/Wa7RKghvMJkiqETLforGX
         BUT/IpGHM0+8PyKO/5Y6rdmD/bVZhQ2MpxUS83j8+PqA4vkvC4GXQ7TJMQ+vNUlGsQgJ
         Lug0JG8pJE4aYsrweXs409vkrHXURhgH182PV0LqVzn4aY5GPDZVHNfpiTOG8SiFtWOe
         OoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148530; x=1797753330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=hXQNnhmzBh8F6YQYrrPgD50s/zczIwnF0tY94LM+wCjM5ejF+F7YqdxSFZQoBFPXx4
         HLw1Q5Yb8jDbVQS9my8ggYu/gQ9elvp68Vn1tv6XVL0WAi95gjMDM22u4eUY4X7LI7Pg
         DaQxk1vIBS/JfCBsQc5KhGjc87dm9ulNoPIGlt5DaJZVrcCiGJGStpg6XE1LB84wrl8B
         Z1M9Rrn0TDJkPgevuuYE5BORh0i6WZ+p7jIBozkNq97UUXLRPQdrt9qxTJd6ZfZ0pVnR
         tG0fFOBjXjKD/dhWQhIwKA3rXpAdHBaQhecOVyY6BcVn2M2H3YLbZYMWH80EHeX0/xAW
         qZVQ==
X-Forwarded-Encrypted: i=1; AL+hErF8KR0AGXgUNS94SAUTzhUfgDjRxcjKfgfwr7oPEtdfvc5jjykwoEW8Zk7Tp+dGLYdHzwrKnr9gTgnj@vger.kernel.org
X-Gm-Message-State: AB4q+uFiVCZ1j7Azgrde58FhwWedGaOmVuvf2xrTaCZARC3/1k3qtL93
	Ycf/cRDpHdbocy8WzCE0wmRb+A00ZM4R32ZH7XP2ciYyvCMlpNeRJ83KwHDYb8ym2sSZV5o8q7Q
	YfTGGFoEYvhVpn65DHEnVHLL2wQTqeKfjXsJAVRqvqYvT3w5kZ/2OlHBJDvs+/3Sk
X-Gm-Gg: AZFdTZciq8Pz0jfW+03c/oC1cez+8LR2e5s1E4JOMZtarJgMrqtVlTiHou+Ib52nEp8
	btl+BLhT+foIk6xxeh2fU8h2Ot7RNcewUE0Bema6pDvKMtbC9fn2N+HoEBimmUY0zo6HLw7Txmu
	Fn8MXEjYgZIBwcIj5sk9nhQaGxgNetXvw4K88ahmF85SVf+lgRSyw7yFEoOYk8yLOvx9qzNv95U
	ruMDSwziheXuXK7iCb7Ga7dM7GvIlykuwVTxORCOSEC22b0dvkV3sR+A/8ZTXuMg57ktbx/sSmq
	29zl6FaKv3ZQ514Mz8r3Z6f4gGIOCx0JWK4Nxi2WfAUVT1cQW6//C9cq8tS2U1aVHkfoueCqwS/
	lmeHZ022PYHzCqFX6KU4zh01Nv1HEOJXK0DaykXpkbv930K9iWYF6CD4tSPYLixSL8Te8QJFgwp
	ExXS9X70TsQ3pOT4+roqVIXbpn5COaWYVplvP3qp1ev2c=
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166637eec.1.1797148530149;
        Sat, 12 Dec 2026 23:55:30 -0800 (PST)
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166594eec.1.1797148529636;
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:34 +0800
Message-ID: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5WalQSMFpvIu
 HrzX60tT9tA06XKCsAV1uNvtJucVLrLUXL9WUZ/hWu7dGDNB/jt9W3jttTVBlgHAFLmZg44y18u
 fEvhJIr0V25VaI8mTsBGf6QCaC36n3D1bMeSSAfvWgPSqSsuyUqD6q/LevCw6myIV1g7fMjegQf
 qwhWes84KUXLeqqlEC3Z2YLuzvbntgVSQ+F2cshRNSAQPVjHtkoYkoUUNiNQKFpkSpZiaL9uXtt
 /tGz4MTqr9/LJ8lOrhPnREmke3lZcl3vfzkzPYw8//WJTfo64/fKpUbu/YhcbF8ZCcgRHtABBlF
 jj8U6q/dKnDz67SWg66J1bo8nDEknsWE5sXtkZpHoDFI7G6jE5sm/imM+g81TMGTF1RQtRuZWbc
 c/mreOZ2xwkGhCrKLB11k+5sC3mMv42LzJgA8oTyitaM9vSmc4zeK/Zc0jOzdbO/rMp4Hvq50pG
 fty4sdfbwxPNZEq00eg==
X-Proofpoint-ORIG-GUID: TnmSpPKk79bt7dwNSXF7BxiV4fSdL8Dx
X-Proofpoint-GUID: TnmSpPKk79bt7dwNSXF7BxiV4fSdL8Dx
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1e4f73 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8fkkffmflURd
 rhUOyrGumS+p8iv3KyWXIqc9s6Ji4RFeRWszrhjYoZ7TyFRGWZ5IFRrQH1JqzxfTT/PmowhHuOq
 y2i/6sdJtDnEdOig5wgzWrUvmiWPhsQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..177b5630a486 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4545,9 +4545,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x214b 0x04a0>,
 							 <&apps_smmu 0x218b 0x0400>;
 						dma-coherent;
@@ -4668,25 +4668,25 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x294b 0x04a0>,
 							 <&apps_smmu 0x298b 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x294c 0x04a0>,
 							 <&apps_smmu 0x298c 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x294d 0x04a0>,
 							 <&apps_smmu 0x298d 0x0400>;
 						dma-coherent;
-- 
2.43.0

