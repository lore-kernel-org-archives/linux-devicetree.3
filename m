Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148528;
	b=KqlKiJ6RtuxPQknbCM1qOaD/GhgsyB3lKaCuAbANE+BwEnB8+jdZQacqE1VFLlcMsTxt
	 AdjHUeicR9Xk9T3kc8o056Y2tBYklFWm8uy668k3TxDcVQgj/x6q9oK7CqEeisBQjMIun
	 o/3J14NZwAqxkVfeMN5iy8W8iEOr7T5+H7yTFYDp2GsyuxqKLCxu701GPf6/FT72B94Ut
	 6sqmYVbzEhseYT8MAZyWRAMc0RbVDvZlHB9eg6p1BeNILxf9dseVC0sJUja4SAY0Ff45m
	 tyO1XtrXSxAnurYozZKNGw2888atNJMOuLk24D4WlKNbp1dCJXh8XzxEm12NCs7DOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
	b=SRYGHWL7xRVrYsCqHATe7TatQgnpCzVSXr1/SwtlF/NgMqBzGbRCP3ymlre7NvYA0Qk1
	 lh6a9OaLls4u8PvvA3yUf/Ofr4GmfS4wAnyUPwWoysCLYg52Xab44keQn/MVq5ZlaX/jC
	 dcROe+NSywGczZC9ifTnMOCBrGdiPACuyx7LKbRvT/ecZHGAHfo3RkHgxaYlFzAYGZG1E
	 WObbRzrTHBVBWMTIhX66mItz50vf1gkPbtz1KZwNI4IZP3Po3/FXiLxVtc86YKoIHmi00
	 fLnkD9ocDfIRvEx7ZsNnYSfR7SwePWlWgRM8IUmNA3aj0TjXkC7OrkVQ5YCDFfE31Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QMJRST/S";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8BA606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMJRST/S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNiqLW3872281
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Pf7zCzNZ+mn
	SfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=; b=QMJRST/SfkoauqDAeBmkk33A1tu
	HSSjpu3mA8oRkm30f1yaGeiWO40XuT9WkdFZJSXmxa9LJRwLPBpcstKkxrtTlSJ/
	fRtDfKGwCQ1W+YapUoLVSam1wR+NKQsWUyx5B7bYgwZdTbkecp8UJpDeKncmI2Um
	PbUbh8Uq/HeXqkgbpmiT+DEBf2RsLb5hHvLG3cQoSdcOStmheZBHUW5/XT63kDRD
	D8fJUSNAiSvelIeGEl2RB+ydq3UvF1ck0FJAFZwaBS4aoqZJHK89dl5WyAs9Muf5
	VjpOotiij2tQiSloGlOeg0O+4bPHycNpW1NW1II+pka0jN00vx+iRLejHkg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnt8uj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3685231eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148527; x=1797753327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=ZYJ4GxVX8WMNPeeLM+9y6j9LYjdr+z0eEfHF4xK9o6DP5+tJV1E6ptXHAJofX/igQq
         fUjPL7w0uYLH+hDjivqKNFtBNGN8wytAbThVyuR+fmGpqK8nW78gfvkAnHqV5TiTupid
         DzWYrvOECzraJ0+2t60n32Kr/+895ZRVVexx1pI4aWdnRl936cHu6K/E/9kypr5ckIXH
         i+sy7PjzoBvoU39xK72veI96jWKpEUCXxmCBOeBvvZ41K62sPs3uapT2iJuuapdYt0z6
         hBrgXlfFZWEcEFFCU2Sf5dVT2YewT5qq6tbBg2J3xNPV3W8qrhZSn0PY2/D6W0BNe4xy
         sU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148527; x=1797753327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=ogCZaIq1HEfQ4AAi47UV+YTOAnvqNzT/Ur3wM2bxvXlc6nXB86RyCoYnLXkPd7eC6Q
         N/4ky/xR8/er7CfQ9zvuExIc6thSx2Sm0PdKwxUKwMMJPWGjvUCvwUq+Z/9H1XqhOrDt
         Tbqze01yp6QLf6JZVbNJME90jvBy/fthjS9ISzu6e4TdsnQwkWq0Irivy6BX8nexDhYS
         wdY/nEoJxPCccmg4kYWw5NNQix+JiMftg7DwXz74bWfOXPZCykZOY4vIU1+GndM3x2P8
         JwVF6Ewa23O0BOcE88sAa4eg70Imbp1C6bBCavil+XxCLCsw4JEqB9htgAPtJt0mkR3I
         swdg==
X-Forwarded-Encrypted: i=1; AL+hErH/F4XCb7veqk/9HnzX4r+0bJSJxQDFYhGIyLUupge+MNUcZG7MGpMaRJWeKiDtTcDYWMimTk66shuf@vger.kernel.org
X-Gm-Message-State: AB4q+uHomFVqRz0A/13ibBACJ/pmRBrc9tvi8k9IMGstRN8R970TU2sT
	3/6ADAEeM8wllKrSjba5Shg3J5qUsXCHRhERE1UKdtQ67G+klAUGrCStPvm7xxOMQY+vLpEFu+x
	3OTdnINfFEJxIg9ZfTzqb7f0RgVG/D8oO/a9Gc0EaKkWc0/UCwO9ecdIrOrEeFbgM
X-Gm-Gg: AZFdTZcFJgbtveB9uEsltyl5N2mFdIDBHJtYM/E4jWdT20pbzUEM/LD3wC0/GBHqv7p
	FLaxGS/xr8B3UE44820E2nImU8Dpd8r1tC0M/VxuKeyIedEhmWVCptLehGX6gfYiHKUvukOnQQq
	hv/8Biqrg0xFKSwR8fnTUFU1Su2pytk5OHrPAUi773uF1jlHRpdCJwlZHe29duN9JxG1ZXIrKs8
	9qkOzQbLtagWVn6WaWgRcvYQ138xvkfWqyk8l3t9Og2tJ7908Ii9bAMClGfag39C2FyDrhbCKq+
	xJXJKqLAzTENgD6ZhohrWsl95UdCKh/ww/CGKon3ezYXCABfXURdiND8gwIMpcXYToqWcAKVUkH
	7QmU9zvDtcOxcUgmyVf53DPk+vJWTp+5jJpq9p8s5QUnKzqhaELW4REES+fkuYJpwho2NAXKecP
	JZ0G/wotxgyoAsZXVddQmI0BRLbxCB3dRZvuxQ8/G8p2M=
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968402eec.26.1797148526735;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968373eec.26.1797148526180;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:25 -0800 (PST)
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
Subject: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:33 +0800
Message-ID: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxkk3B7mqsT3d
 n2Kn8Ba+wRYnpvgyFBjvkZc00WlW/LZU5cf+O+NRSSeTJTMVMdP16g4/068bKcPygW96Ww2j0zW
 8QwHiMmKsvr0SdjH4CETnDWEEgK3WH8uS2zkxJUmvGon89bUQ6zUN5J6QAO00l5G6VoqBMNzpoM
 OJK5DS/FK7uI2NPnQS8h6qkE4SjhO8fXr5B6W4pcUxNn6NGtiAbtMdJj0k1RMAbVR7gzxVJks3d
 Chid0QXAj1P4LFQ4WhJV4k9jYZV6dUdm9gfQH0LiOifGvMNAZal8UZiXCdr/CiBqAxuuiYe64ns
 bWQQK66SquKyoKU6/4+pyfrA35c5H4JPhDspKFXBtg6Bm/+8xexbDaXV/FkTK0E4/rVf3rUPTqV
 66puREHuw9wbtC6iZ4SHdIazDzhs0WgaDnvikD/xZAvIbGpvu2V2j/QMm7HbOc44Lij+azUlkOy
 WXtiTa2ubY538r0MXMQ==
X-Proofpoint-GUID: SbsFgWqdqbqOXfM43nY2OAiMCUh-D2YU
X-Proofpoint-ORIG-GUID: SbsFgWqdqbqOXfM43nY2OAiMCUh-D2YU
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e4f6f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5V7mLaaWcObZ
 ql4f28hRdsYYtbmsnJx1ju0sp/q+6fU5F4HUS0yFiYErq/2l0vB2rrbJ+UEH1dfRYOfHEz/za2e
 bAbksFW57UhIPWRZ6BB5aQ3gXAMlFKk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 7a2ca5698140..56c8a154fabe 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4917,33 +4917,33 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x11ab 0x0420>,
 							 <&apps_smmu 0x118b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x11ac 0x0420>,
 							 <&apps_smmu 0x118c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x11ad 0x0420>,
 							 <&apps_smmu 0x118d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x11ae 0x0420>,
 							 <&apps_smmu 0x118e 0x0420>;
 						dma-coherent;
-- 
2.43.0

