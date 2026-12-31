Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711883;
	b=IZ46cDJqDdzR2NTLhqn6Rh7rJJJK1FA22esayeNLjjuYYM3sMFkvqmA53Idp7gPjoByf
	 Zom5/DlGukDXjYayYVxyk/MJgZdUe84mEI8b3q2+oy2BBbpSh7oVEW83MYM8JzRBHucs8
	 AyEg2OMVIMRTHTxtiWxCGI1fFImjpYMpbqtpX87Rw0ja1N8r0ZmFqOkKEiD28gp3eIBbx
	 kgV8UEWWl6exYJkytn9OibroUWikVydmWMgwyze1c/Y+7vjkIaQCE7qQGsIP8x05ZWVUY
	 akwYHoYiWdzEhOFFh6Yza4BPrL35NHhitEqSg1ey+gJFGTxthl2nsL+dCdeTXF7qGWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
	b=ufeaJ+xdMxCpY2kwnPjhbAgCwaUn4iQioJGk++HfeuNPW46wUvBUH9snWPd3grMU0Ws0
	 1Npe/8d/nMYvbP7dmTA5JkIJ0HYT+gFzZ+F90siufgq7kWyXDc74NjC1Djnx2YAruPMqn
	 dUMCyCF3xNF0C/s6HJzRW4IYXgtVbkRMBRAZCPhZbxaWRMbral2GyYr4j7OyGDjtipaq9
	 gex6DkrNQufOe3jh2YFWKqYw71i98gObrp9PSxLBbtyc8XRslzZL5Mzv5ZCWwhkBIpC1L
	 miiqm69/unlKobjCP7guDQss/UlD19ibuqGa+Gi1e9z1Y6vo1223CP3cVPHesTK3wlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806E2606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VmWD1834543
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=; b=eXOc5PE9crM24ZHw
	pyd/q18A8x/wDmG+Qizh67BjCfFoh26lIYLmwpLSNdfhFO0IXCOLZJFPfPYXHM7g
	aRPsxwaqO2QCIEgzjebTpZ8lYM1mi5I8DCR/kornOkl3W0Erqo1E3T2HtvPPwU8a
	9RSm/t5tRxP2qyDAa62mIAT6jWjNpqiP9R5NaJdcAcp5ShZPsS+GYDCMP13bM5Bb
	hj4VP0mWJKRPusHG4ip5pwy4fBO4gA0jQsuH3nhRmADkIY2K3H4McQEzVuBVpgvz
	vgFIkGTbQCftOLJxN1pnTc8b43oQV+GayZNiHpD9YkzuzT8VfTd/r60isbCFij69
	3rcLog==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tjv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso9174732a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711880; x=1799316680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=HQ4aU0ClIGywoSZqwUOkDVumRJ3ZXCyaCHu91XrNPIfnTxHnMMYcOApqoKH39wrtF/
         8ic7jEoNbAeGVka+3gVkgZXKcQq526V5gEZNGECllUQ7K9wDpL9fZIQPQKrut9/Dpxr8
         BQBIKaR0iwAlTM2gjOcq7t1jg50JYwzCfZxAQLd3YvTdsPueDfaa2dBe6nF7JJGO+Igw
         hZP92PJnCoh58sxky5/7DqJBNaDEDKlkdWzKUrXj+kkaUhFhq8K6cJxrVcpL5YsgTZyP
         oU0mZWjzXnzhO4zCZTGrXYRXmkaciJmAGFdAWaZ21fDA8jhcoSdka9hf0eihgwK6vQYY
         Q56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711880; x=1799316680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=LLz/YY4dFHHzcsihi+C3WzNIedOhZUPsRsXUyjuHTwmFbbze1RID3WMEdEpwF5tPG8
         xT2aN6pAtIycfyo7Vnjbo15WyKGf48Yj51QJ926PDy1hbvKlzQY0IunrsmbIqY27zQss
         eOZSJzGeLzcixMXxexCc5MkAnNjvgQk8WLMkYiUDJ0tWZAVZpWcpkJYVRxmYlNwRyx5Y
         gDi1CgS2J1dVDR4G2Y7Gt+Digq8UOVBzeVMwf3PqqjSarlN21UlutGIHJt4QRwvidSke
         SyRrIUXC+TEzRETa7BiFTv29NLrIMrJqyxGkyEXXZMrQ5zQd5XG743HD+Nw2I8ZbcZzF
         KfRQ==
X-Forwarded-Encrypted: i=1; AL+hErFvjMElfQx7uOT9l2wQwrPU5Dzuy2XLPaOUdSYNQ2uPFv3ZPgQ9o/RLPUFX0xWAjUDR2sNtW3/x3PhL@vger.kernel.org
X-Gm-Message-State: AB4q+uFWM9BoTiwV16Cj9zTkY/ERT/ZBj1Cgl8V0Cm3TytqehfzzlG62
	3/SxHyo2hQCXHXf+dWeQhAy/6F7CFVlSENeAYwd9OE5ptOQsPAMKMTo5DK8BxAKphkAOXimji3j
	cJKQrntf4QNKhhhUtZ8F+wpNqrq98Fa7xCXJ2IPhcrwzs3mj3hMDfoTBX7cjUruDDj8lO5y/C
X-Gm-Gg: AZFdTZfpzO0cZ0TsmIOCNtgF4N6Q8EQJxb4UMwfXchPOrQ9sKS2yQIQrXRNxR31sBdi
	q7uJabUy5RaBrYZWyPqHLOp3xmpRuLQ1/M2UcQNsAQC0NKJ1/RpVxF3giQ5UsGa9i9U6OMnZhjs
	EhX4pjirHgIqm0UixZPVhHI7GstyB/L27K7MS0jueUuBwoxag1yZrWwiiqs0bgek9NAcUTlOgMm
	bD3R3NR37ZM+nNKXB+x1V/KA23V0+H7iIV0sU2gUCc370gn3fI7Ux5zHQq1AnP5OzFqPF6CpEgx
	aptKHzAYij0nu1oKMosdckHOu7ayENaAcUJkqGij6uWMW46n5AF+PbYZ41N4Hs+iB00LK92Gfsm
	dI94q0DggRkQ1Q2cKov1u8i032FbL8XQxQ46vuxaYUSkipExQsUinLWu/6xCxLy9gOAO76bUFVa
	cXS7ZRMrEB7y+vdBbILGDUG5gP1044MBnn01uHwTCtdRVCm5mA+WahwbLEYWvj5aMj/Xro8ikzB
	k0Pw/4=
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097610637.41.1798711880404;
        Thu, 31 Dec 2026 02:11:20 -0800 (PST)
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097583637.41.1798711879921;
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:13 +0530
Subject: [PATCH 1/2] dt-bindings: pinctrl: qcom: seca: add gp_mn function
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
Message-Id: <20261231-seca_gp_mn-v1-1-f180b71d9bf8@oss.qualcomm.com>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
In-Reply-To: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1324;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=jEKFwYkKlrdunqOm1cs+qxtG8vO+5xfmF/sPL6WidIo=;
 b=pQxAzFgKK82cv/VE19ItJOCN0fVbzFQo1nHlZG9wvIqn/RrRSfeQnjrq2/FTVg49kdvKYXDpN
 qzgFwT4uxAjAJmPQO0H6xdASN8EgP8EBD75t9ZIb2U+M0QbhjHWqvS5
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: Fz8ui2gnhVdwpfzqcF6KjuU9vHhFR6_L
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b362a49 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=e_FUYpkFfCrmwemJbGUA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfXz/hF+JV2zqGd
 3kDcqLZ3UmWoHQB6hhl6bf9QRWH4j+eYs0jeH7AzpqoWqnrx4HbVOhvdT0DPaHlGvanckwaTSlL
 6JdV0txnjHt3Rm8wSxYej2qbF1wT9twfNiVkPjw++ttkQAmQb1BVR41UqxG4+XYSDOqbE62gizk
 VMRd4Ke+i1irdmbI0DbaI0xWVEdD842MtgZu0yL5n+3fqk8RVpZTStvIUx0q8h1N3J0HywQlq3D
 +a4Ix//C8+Iv1GpprSd8xIYPTFQiLVbS7bF446ceicFRO12n/y/m8o/wORz314wFVvcBSzQS/xO
 KNg5MyzWfqrQ8w/GFi/wJO3nOb/mAWn2oieYn2Irhq+qtdNAQLtnPjKuMWsRwDdwjNC0GSF4zN1
 tv24dQ+RY5t//hR+3x6/1/QINvP9EPzIG/RfvvMwTzYxyXpG7cYFugFYtQWuicrUH9biKP+mvjC
 spNVudZsYjslcZyuTWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX3LZ38EWsYIOu
 XUwVHVbOzu4+tkt+W+bpt+6O7XhoUTrRAzijroYTLNcpBtwATYsu/zze9FQMAVxCNRmKUySCWWJ
 rS0Hv5B4Gf5Acdm+1EXLLRgtWoCAT38=
X-Proofpoint-ORIG-GUID: Fz8ui2gnhVdwpfzqcF6KjuU9vHhFR6_L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function to the Seca TLMM function enum. This
exposes the GP M/N divider clock output and is used on gpio35.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
index be683e31332b..59ea561c915a 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -85,7 +85,7 @@ $defs:
                 edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
                 emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
                 gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
-                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, gp_mn, jitter_bist, lbist_pass,
                 mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
                 mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
                 pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,

-- 
2.34.1

