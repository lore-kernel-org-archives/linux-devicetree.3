Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318809;
	b=MX/7/+gWWPpHiFJwttgmtxl99/JJYjI1K6RBaNPU2h3MDBsj/HoVZ5DZdU109EQecXj9
	 0m9zvqXRApDfYg2J3Kj/Hzt4EYYa1uz453Siw6AoX/K9xjFfyiryeKZvo4ojzWKKsEUV9
	 KFUep9j4W+CTFo/TdiaN1PNMUHv9ofeOzdjUbBv+aeKk/gRHzL18GTEWcmcr6S8r4lSbA
	 48Sy2Xby1CQr5TzyKc5e3dvXou6P7jOAMg5ApS7O7R3lVdfMIdVhqkL+ZDFpowOj5HB3Z
	 3NpVkq9HAULa8iGQi+elPuU2bWyaYq/acy8N2oAXu2yVc7rOIGX5EwNfHa4MSE/o2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
	b=n74u4d51Vq2YF5Jl4cAMtngRGdpQtf61jqbbysSXwuF198gVrKJFnoOe7DxQepvFVmlF
	 2/eeWXWU9GW4SpFNMeTAc9tZYpMp5lUbyBQgd8EwJCHCRCdUZsqB2VKwHYFBJ6lpfTvo0
	 OOjBGSzcI1DSrghgAYR5S2FHtk0HyyRcYdJaHq8pxyf6u6Z2+i0cMaxkv+KkV4sKXYGNF
	 TZ2+oBQE82HhkkHygUUqZcLHF4kaLQO8/EUtH290vDk61BvxMdo9Fk6H7OvzA7TWLN3pL
	 KXy+wlXceaDwHR1G8e0vZtPNrSbBfUYdGxV0ltOEQlEE9BJdT+PtrEFdrgaWKi2ul2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25538606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25538606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsdBg3xn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GEYC2932279
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=; b=dLE0E8JAomKFSc6E
	mnIPCaoNWjZ6vKPyDSI10jl0bttxeDj/5xQTVskLnFnEMm1rvcUon4148c2Xek1y
	J2UM75yGl7wCPyTDdrfItetJ4Aevt2FJJg3LCj/l63YkbjkqxkrbF03PXLzYmT05
	wuqec4NPQ/wDJNEzfFKQ83JEK3CXknws/o3sfR5Jr2JjH5LSm/+l/f7U5viv9IIA
	y9zAXOJ2HVgheHPNXDzF48r7puhKRoJ0jA8bniwGND9NoIY9lSrJKJThQodWrWN7
	jnlP5rg8QygsMHVg4QX1wTb+yUtWB9e9JTA6inKzLSNk/ocf65Uy2guonyw5Rh9C
	21LJpQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50sbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso384339b3a.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318807; x=1797923607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=UsdBg3xnHDiOw8MPTBfJf/Wcq4C21HyMyvkqB5+KMKuvXnu7tmh2WNWUk3n/8x9jQx
         kLMFpmfW9b49R+ca9lS4N8lVBNhGed2GWqsry5bD7UxNffMR5kQmy7VDIHWR35zzXnck
         SVqMcigHqxrXmf5FATl20VAScpU197DEzx773NZLZUNYZCs64AOtBr4j0XZrwKmVh1Fr
         L4PFlGmCd+usMY317S6Q1jk0odQrDwkkYFAIGtjrciQAi/1p6u14R3HNKoqShIn+LszY
         ionxJurHsKxfGLMWwesXLHtRTczdQc2xgT07VH4dfMrFN3X9VHt/h0aM/peODeW8j4jN
         7FwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318807; x=1797923607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
        b=akfqCHYMrIXn4GFhg3iW19HKvA4OplJI01Pwu6/NKpfemC2puLU352Gdg0Esf+ydWs
         xTab3Su1S8l/rOA79s5grLrmX9abpMkWF+J+D7Zkk4PBSpTmbKUnmKxSCL74Lg/C+l1I
         TpztThoH+CtO7ul8sBCjVhc1oHGHgwCQ5SzXHK/2+K2ievY+cGIpk+M5t3AfSecWHJ/p
         q5uxGHozmY3CNeOj4/hsrunHVAdGME71T7BnM8Fo3DLWWw5y/25EKx5si/9qKMFtia48
         3mBPsy97q6vaCahY56nOZwpnDXZ7iWrUh/dKaV8qZIWtubqHyScS0B80qvwxsSulXjTC
         0YBw==
X-Forwarded-Encrypted: i=1; AL+hErEDbAOU6OpjlVkKEILNteuegQskmtAAQc3y62w54OpwDtKak7QristbWMXt6fVF+4Wp5a4No98EJkDo@vger.kernel.org
X-Gm-Message-State: AB4q+uGEUhC3FQuMm49JLQu7c+MHaaS14I3LzI4R8GA3AF5FFBfvoyRt
	Hmvipt8eGQNE+1PB5cpvWjFpYd5BZTrF0UflnoNwtgKQIhiCjZFKEm3XmAkzc5Ho5QKL17EruDE
	Wh4oUrkchKArdby/vNyHDg7POoz7FKPUxdAmUfTKqgJYJyhPkMkAi5aswGx7NpjGt
X-Gm-Gg: AZFdTZfZZ0BhZcCc8MJ+nztco7CHWtIV1EQ9JRd9FXQGlUVrKWYI0EnHRGV2d/tYWmE
	sXBtjxPOlw6m0CKtpUBMbVWK/fGFktgcMsDCIn5IjnJzH7QxV8TpWDGXzDSMqq+g9BAXgu/DlXz
	4KaWF+QnvHiElXGvyojuDq5Lxfe8f9uw16gsKQw5QoGmDQ+QVfk+ehYZC1MNXdA9pv5cOo95EpE
	C3zfx8doHXk9R7zW0iMX9FrTS5T+eZwSRgQtRgWHsfY/aeE3eTrB4RlteMQxc556jZxBjmRE9Ou
	zIuIpgH0srnp1i95bApEiDZXf3T06GYv9mBBZ+wGkbCCpJ/vRAw23iNI8BGXJjZGmRQvENOhLj9
	/65euiodsq24z4zDeJM9a1MFdhDhlNWnda/V8VK7jsvIa61WCdRs7vLcq2j8/Mnve0Rd3YpiXHm
	wO
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230173a91.53.1797318806809;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id 98e67ed59e1d1-3b93abb2a9bmr230154a91.53.1797318806314;
        Mon, 14 Dec 2026 23:13:26 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:45 +0530
Subject: [PATCH v3 3/4] arm64: defconfig: Enable the Parade PS195 bridge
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
Message-Id: <20261215-mahua-hdmi-v3-3-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=836;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=FKxQX7UeDzLha6qL3jpfzYSb6NRxwfKHXYHCtkutfMY=;
 b=ZOmfNTUecfnbHHl0i4tpCFvGZ3FicM6Of+Q9yQ/jdFi7r19tiD1WUnkc3XsX/zFttJhQoGNBV
 pZJB1HeA9jeB9KNV7lacKU3x2xcTmj4DpDg2mVWnk74zpbeGTPd+kNf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e897 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9THlnupo0N1hDek0eNUA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX2jLkaqyFb6VM
 96w38j0NbWJbg9l/5zJWYUPlZwszSQZD8jHHW6yIOWEOy13TRx0hGU2mfOIPQYeWI4fT1R7qnA3
 0B8yFwaesO4oy1kRrcuzj2q61YBwJ5epwKpJyerDWMmjoo4SmcW6KIXUEhKmFPjz46syeitg8PZ
 LD9UH3hcGsA+MccXNhSqUz5ODeeZ8y7gcqRT8ChCiH8KtQQPpoBW5CwAK2eaut8r9J4R+h/lo1f
 JXRX3FJ1aBMnoIh7dh9MF71zFt72UEeaIESGu8bAnCm5rFyBUuVT5Ibr86SzXWEMFNG4r+YYPXN
 c/BYBnv8yFi8BD8GJrIdFpHFvQqq912ST6RqDRkdVtFOy4DTvR3KHokntn1V9jadk9y635o02QJ
 zg5Yx9lBYtDDCqeaoG40EzJXyeTZRG29c2py6NDTXOpUK/sp/yNBq1QinsAJk4VzNN1HKGv7/or
 pW1cgM2mw3MrN1B5FkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX+dB/P3vkXKzE
 74/ccebowf5ypBNMJbZiXVTis/fjjVyO+9YjeSbRAldk4SA3q8L+f89FvsZeTnJuiin2pDx4s9V
 Pgap3ns3gjwKDV0aPeh0t7jOfxVQThY=
X-Proofpoint-ORIG-GUID: EBEMYtMenXzdJX-QN6C8FKBlSZjKqi4x
X-Proofpoint-GUID: EBEMYtMenXzdJX-QN6C8FKBlSZjKqi4x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable the PS195 bridge driver as a module for HDMI output on
Qualcomm Glymur CRDs family (Glymur/Mahua/Kalambo).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..45c82b7d59f2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -994,6 +994,7 @@ CONFIG_DRM_LONTIUM_LT9611UXC=m
 CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
+CONFIG_DRM_PARADE_PS195=m
 CONFIG_DRM_PARADE_PS8640=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m

-- 
2.34.1

