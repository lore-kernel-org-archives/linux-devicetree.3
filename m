Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015452;
	b=WmHSXjstpAUd9Hy/qeM3vhSFlzyjQv8BGUnHj85C5QSj793fqxD1CW1hC2daLM4V1RkF
	 TYp5DooNtCmCUwevkaXu5zp48DDb+Ga6m8FAbsY9KF8mBDJ7WlkIC+4biO6+T1rg0Lfx2
	 BsWD9WkX+RviUWG+ZXtvJtzDFKLC60ogTJRAUO12CDCzyvXAc2BfUKtOCkdRfRLBbfV/q
	 S1LRRcT2mTP1RmEEIbraiY1xESNohuD39uMkmNHF1StlBHtMVj460uByJlZQY0cwjDSIV
	 9zQbbnWaBhNcBD6GSlLtsZDJqMeaOKZICanlUD6vklg8NP2bRnc0M8A9D3VDnwcllzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
	b=zieT+F+Gt7/bvWGwgqnZ0ZuXxihgX7Uv2rWrnE5KHiaTip/JuPtwtst9YQect3wROV+R
	 0cqM2iZbuP63UIOu2c01dBzm9/8Sy8mSN8Me4vVd3vUCUzgv1LrZ0NQsYcRvRi3uCOyrq
	 3a06md0HdCDQuzRuutHOEhDzjJBf6HFh7GA29F+sYaXioWFcjNpSUh2B9nvS2Fp1KJdhk
	 piWJqONh9GqU0iF1oGOX8pdG7QeMV2wZjsvukSH7/ESf7c0tkHI0O3dsmelyIvz/CzPhq
	 6cTQ12ATclycLQltmUWtj5hDA76lgN0XcIXpoXnY+2GgqwUsJMCz+VtSemnXPoeNMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+yOGZWS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE+AhHB4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC86606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC86606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+yOGZWS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gE+AhHB4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU58AuF2022840
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:10:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oBHquJrvyJAj7GPeon+Wad
	bDBHPCDavrw0wYQta8BB0=; b=R+yOGZWSdmm9B0KvmcPSMvA3qFIKan8q4fhjzf
	KiiETre1GPAgLNeotb8dD7BWtrNBdz3pX/hryVh2c7SPHiTwF6+3cY5r6htp43UZ
	Oyku6pZbnw5EfX7DjnhVbgIsxjJajaL1/JcjaYhrDWxsuBHy0AvI7ybgnOd1bjIK
	CYVemEwqJp0Typ70VZqZbGBH0NpiW1cXctpS2ZBh+JrUTnIl/SueDIiluimExE71
	UXZ2aQTeky3D4LZFH4wi04GrcMMLB7JZnfN61336m7pobwBFxXOceVkEzOnfjJ8l
	D0uC+SpdtYiQ+Abs95ed9kKfECdts93CACXMhjAzGFCwekdw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qur08a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:10:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so7609209a91.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 21:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015450; x=1796620250; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
        b=gE+AhHB4Z8j4lBJPoOFKf7OMDND+ba4MYuKH4hJsFI4XNZFJshR170ezr2ZNBPkY5s
         KhNh2/Qw9M6WucRfcmyAolbmz04N5Rf/rtWfNy4Je6RodEPSVG2aFQOAHcLphC2LZeM1
         jzZK86+25qZF3bB2gx3iMztggMYalp5u/AJYqafUgKAQAxekysRBdzLKVB4rBTHFVV5q
         +HK5ZXrzxntOsnYF666CNTdALgh6Ar3TARez8N1ZMc4BnjQsC6IjxGHrfbFvgEK7R6J1
         PRWixyJk7Dzlq0/wBri+4ZJgUvSmEZxTGYSmKSdgMym3huHcZTDi47BEmz6jDr50UoIO
         mrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015450; x=1796620250;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oBHquJrvyJAj7GPeon+WadbDBHPCDavrw0wYQta8BB0=;
        b=uMEiwDsZI45UcaJEluicjrpuOSNalNsXz6rQO1PsBQH5SgaGRjaeworR7vP4161IeK
         kzi+a0ZJoDvW7KFFuXFmQvXYYt9LmWTWI3eyQUTnER2JBb5jqieOQfWsyYitwhZbVThl
         T+V3MH3GcOFV4Ha4JxVF1ZxhW09yP+y5klJYHkH2pae23lDPzc8YyEzJuwFYHPdCcHj9
         PxQYpdjlamf0LAkOf/CzQ9y3oQN/8UIBA3kbe2e4m/tZ6Z2xLuYh1BZ44J9zNWbgYr5g
         1dU75z0/hK9XTXRUPF4tyBRq9uKMCt+7D0OUBzDz2V7J/LLfPhUe3oJhIhggY3K/ibeT
         Xi/g==
X-Forwarded-Encrypted: i=1; AL+hErFJ/9C5YTNxIGMwOZ0Dv+0MMZUXnPyKOMUxrHCCz7c2SsSbX5DxF+stxNMMFOa47404De5LyQpLzIXq@vger.kernel.org
X-Gm-Message-State: APuU4Z+3j/BB+wEqQISg1qXqzWWi+Hfe9J60Ts4LTuzokBgZcwu4Ysbh
	PoF+GfklF988CI5XxBir+Gb5ylLBD6OsExt9gr0FWHsM1XkF1Ujl7qNugFq9M6K+P0LED2sx+5J
	rtihi/AsqTWj/NnyQ4Rywt3LctdzxUJFBlRa38iWhJ5kMT2tQWzVesN2cSFWjScim
X-Gm-Gg: AZFdTZcF+ybm40t8VnqxyD2GN0ouPfPKijHOspQu3HB2/vsgGUCsbaL3kd6CePbTaw3
	5k221GSv9+z+DOQPdmoCdlK3Sl4TEF4awm/iHRTYhH/Fx5h98isCZ3nemg+NtntnXSyxJ2tjGQq
	1uukUisDu+KiL+/pjd6sdnk0LXEgQxq/0b65J0LrHw5Pp4oqZ+TZ8o6A6bxZfz88WzwG6giFobq
	Q0xcUAWwugL+5AvBDpicVF6h2Tae5was0kzj/1+WRGmK0+FOXrimDca60ry5Zt7pPpb0ruCJdZi
	vVJJ7dVQSCeoJzB1l8Fq/g7YTJez+Ni6WcWOPzOwDrrOTex484xttSb2nBML3dM21TbrtFRY5/L
	GpOQEgRFdJThwTlXMMNEXOebyq34wdwSYB49HQCVO0VjB9R1ZhOK+SwdpjAuUBRI/SlkXsZ0WLz
	HwuV3Ac48/
X-Received: by 2002:a17:90b:2701:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b41c7d5cbbmr26790627a91.6.1796015450032;
        Sun, 29 Nov 2026 21:10:50 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:dbc5:c56b with SMTP id 98e67ed59e1d1-3b41c7d5cbbmr26790606a91.6.1796015449550;
        Sun, 29 Nov 2026 21:10:49 -0800 (PST)
Received: from hu-nmalempa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm53467005a91.15.2026.11.29.21.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:10:49 -0800 (PST)
From: Navya Malempati <navya.malempati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:40:26 +0530
Subject: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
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
Message-Id: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEEFDWsC/2WNQQ6CMBREr0L+2hJbFdCV9zCEtPQjNdJqfyEa0
 rtbMK7cTPKSmTczEHqDBKdsBo+TIeNsArHJoO2lvSIzOjGIrSg4FyWzzuuGggzUWKeRCSx3eCi
 Pqir2kFYPj515rcZL/WUa1Q3bsGiWRm8oOP9eLye+9H726s8+ccaZ6rhQmstOK3F2RPlzlPfWD
 UOeAuoY4wcK7+LtxwAAAA==
X-Change-ID: 20261127-nord_stats_node-2e73e579b864
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Navya Malempati <navya.malempati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796015445; l=1513;
 i=navya.malempati@oss.qualcomm.com; s=20260423; h=from:subject:message-id;
 bh=nhzJyhC8z08uNEac5fwcpogSHfrN0Wb/jrNpWRdM9Y4=;
 b=7k9Mww2afLnrQsHst6FWfPPy25tHlsqKfB7a3+nIch0erX2IbtoKAGG4i8WEhO9hZz1b/71xo
 mlKvzWbbx7XCINHDq8QM0ai2/9j0NxTsa6iWAZgJFmNKDO4mTLlPOqN
X-Developer-Key: i=navya.malempati@oss.qualcomm.com; a=ed25519;
 pk=XWkaQ4rYqw3tflaJ4YH+9iUHSq1kn9eQh+CAbSvNrdI=
X-Proofpoint-GUID: Y9btdHB-5NEsAqWKG2lREZDWwxGpnTr1
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d055a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Ko-DsIbxJ2iw6W0qnwYA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXyg8+A35zflpl
 hArFY40HF/7aYpId1Zx9fA4CHXaxN5fFUUy6Pcww1l1qqOFF1hEIZP7jVNBwg7+7Pk4BSIvGXHy
 G0T7EOb9ll/Et/XtzBGn41Gp4sJObgHXO51stiCiolEuQDFG2P1d7yWmUUq+SwFaXx2Yu4V0INv
 B2M6IKx1Wy/XALCc/hWYXrXkh1WUQqN/Qwp0QPxSJL02RacPoE6gpGvclXy6pscBSCVAZJeR2wf
 cOCndPno/EKIM+WD5R2i12j+zjAAIIwWYOjvDWuCPes3/B8t9m/1cmWvidHyQq8JfKJTQx1pwxj
 KMsBUn66c3lnVVO3Y2Um3wFt8OEBxVaghN64UZEjXInCF+Qy5piFIQ3O6GkDOzpe1tLd/WLSU7I
 y4AnFx6nikoWkfj0rVNK7a07KVoDBLG90pnp6jr6z8XfjpjmKFMQJsIVXCou7Inj4j1kRs3a+vx
 UmWLuBGo9QZOnoqN0Ow==
X-Proofpoint-ORIG-GUID: Y9btdHB-5NEsAqWKG2lREZDWwxGpnTr1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX7g3Nz/rA6e6+
 NnAdcJ0HWs0O3fHMpdyfxDxsF3m78TgsSFFZslCNZaf6cy6C6pmJI8GGY8h/T3HXtht6sDNXDw8
 0QpH7qMIhPmp3IoAXl/w1IzPQOWpDbw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020

Add RPMh stats to read low power statistics for various subsystem
and SoC sleep modes.

Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
---
Changes in v2:
- add the stats node in nord.dtsi as this change is not variant specific.
- remove the stats node from the nord-embedded.dtsi.
- Link to v1: https://patch.msgid.link/20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4..c4100208bde6 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2386,6 +2386,11 @@ pdc: interrupt-controller@b220000 {
 			interrupt-controller;
 		};
 
+		sram@c30f000 {
+			compatible = "qcom,rpmh-stats";
+			reg = <0x0 0x0c30f000 0x0 0x400>;
+		};
+
 		tsens0: thermal-sensor@c22c000 {
 			compatible = "qcom,nord-tsens",
 				     "qcom,tsens-v2";

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261127-nord_stats_node-2e73e579b864

Best regards,
--  
Navya Malempati <navya.malempati@oss.qualcomm.com>

