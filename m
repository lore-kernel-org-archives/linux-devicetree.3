Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514564;
	b=U3M5PnDdMqzEW9Ch5HMneO6eKu/Muve1H+cYBbX/mYBf7Vf6zl+7n8cfO/ysJOxM4Mlq
	 vvQNaRq7mHsX5HiDyecG0IyEXjxn3CS6Iebc3chzMULJvu1UTDfE5lD09gQi0OgyCohkB
	 pGpWaiq6H4gE+7Y6BELuT1Pd5swEFKo6iHn4J2UoguXvcsZ2wmn6apUdzZcHR4KjhFble
	 5WZRc/xvyINRdW3hzvi5uTa7Shdh5UKUBhES0fBtxQQ4dUbsxDVTrjeuyREwPAHrU5g0q
	 b4msJV7WF7de57eUZbaAOq72/rpfkoYuLZyGVdnovidGZbTSUsWDxTXhk1aShqBBoyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
	b=B3FXhKuFHCjUTMGzD2HIT90RxKMW0VxkTFaEEMWRfzp9FiKPmRVaOAcN3hr1iiFfEU8S
	 jfHylrSgHEjA+q5Sr1k6V02PB3uWdQRPKW3mD2P9/VxEbh+cu6wQE/tet/g7MAqWLr7xU
	 MxLrZumnxbqeBW13kHnso1Gcst3ATskueAW4ySlHNU0jfIlwmWV0XR5R1p1EeVwPFbbv/
	 h/VH3gcB4AXulSTeVhLNgUZX05icHBJzM7oYd206SuR/3XZdYoB02c8o141NuAARHnPtq
	 xHTrU2k0BUeoUgyzpcVwzGqomRdjlLfGB0TG79io7BOPxibQ96UmL70KES2Kx++vOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTg8RPat;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YprC3NQ4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E14606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTg8RPat;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YprC3NQ4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXL83295429
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=; b=JTg8RPatpMwk2T8h
	kw++KOznjvqAoeVEurtwgcYZ22uz922a5K0ROqRH8HTV4dtN4xFipbIi8VZkKbOg
	G4zmHAM+5OM4/NpEW35lc4DX8WWMaw7roWeJJiQXxFXV5Bklw/Vm6tzmW21BG0lu
	CGcI0z81DNpO3wba9Iiel/UZGgvzXojJ8zCdQOzRAy9aeParESleQsl0wbRSURQO
	zJ7oss82fiuHm6KFVkhBXrjzL58IdugSWhQpoymOSaAvww7vWbe3T30fNRIEw0y4
	GPOgLh3dY+wTlJJMrI+c1zJev5plBMVlQSY2VBJprMZXced035ztbyEZFAf6F0vt
	uHrykg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44ca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so175763685a.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514562; x=1798119362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
        b=YprC3NQ4hxLm9jaciujXGrfYVZuwwzLcM5fN5olCDzCFQ3+l4k5ZvYZjA1qGNawUvU
         FU+GhHvpIq/rX4l+cOl4lrkSjqFL3hw8eW9qr+GJW6faJQYIEjVp/YRFhY+iXfdsm4q2
         q2Oh3j0eWm0hizBQt3gbjB2E8I84zVGyNHoD0LnVtGUnsuWh4Az5UxW+kCnZcvoXyfsW
         CitoHkeIeGaUE42Az45EkTClRO0EhTTDMqurftG8bHTNcNoYrbMK6TxTdc5uyXnJj5Ea
         vRcKstd1Ho3npZFJM15O1rPPoLXGHjYbQlUton+Z6jJlaJVQ0QraBCPkWoFo6oA1Ykbf
         6YhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514562; x=1798119362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N5Z6+Z3aeZjJROqavlx3UuyTOyW4I7QOF179BVlTyaQ=;
        b=FuJlip23guNCBRlrvxgH5uXCMqDliDiejsfx6VRn2WA8DLQoiG7RslOyBtoYeQ7RW7
         MAw0kIi0dMbgnRiZn84lPBtlBk+UB5EfyE4H0DrNLGl5K5t/9o51MURdBCEWN6hSfTto
         WazqKsDMdUvnfWXTE0K1qnEpTlCjUjGbOhPfMgiStOjkWky6aXS1dfjsh9A9BOfeHSV1
         ElB+0LZA4865gzJ66TZKVz6efCYtTO4F1lDCSbty0gnmg98cMj5ULnk+jQrAAcfm8Yyr
         T3L3m0ETqINYI2Ksr/NX1rP48NsmWYp3HpB5QE6CCQlCQy9YJDV0avI7v6pXzj3sn0JU
         1I9g==
X-Forwarded-Encrypted: i=1; AL+hErEC5Y0K7QHpF5twWMO5pxPZYfl8XyI4aaRRJytUpP3VhFj4Uv4/0e4Ww5+B5EStpkd/7YDIMVMd09PJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFzkU/jtlqDCkZclDj+3XaQobKYjhtLxnoOYoQ4Bhl/QSnlH1M1
	42HaSMYH6jH8Z37TnpdPPHJll01lCn1owgNZw7YZWm60fAg8qLR2vxCujcmc3RFQ9lAyTWcHG2l
	85vUk2v+J66u+iJpxJTgSQMB9OJdFFocD1M9he6BlyMzcv0gWz7KzX5p19iMUBbvK
X-Gm-Gg: AZFdTZd7kHTZikEiZXgoDOhusCPBxgFHTQbBHfZmtZa1pZH9oYoD/Ii7A+BTqCkJp87
	U71TKhUzcKCl5aPVo/jGxU9cgrIJzTCmL64POaWE+qnVTY1OmDsIO/HzjMXspxIMTRlXq+LK+pI
	3i1iJpHIVrscgdiDn5BBrMTzxobijXHozT0vrQtCOzg6QIGDR3l3DJ08HpFuWyM/wwnBajT91Yj
	9hEAlGw8UUWMnC5l9k2lGElbVrxH8ZlgLQcsiAu3XMPOCVYZpnuj5/76Be0McRUNGuczTY2+pyf
	+Th/fesSJlp6OHYbrBbf5fy4A2VSUsDpYWV4KhsTBnxXMfjSi8TOX0ucBH4zB42s0Rn5it11Aor
	/gZwUxHD8nNpjPLvftvWVlzENpk3T5Sz03H/DHXH+hfderV9+2W0Hl4Uu8QPx0kI96BuwwXyp9e
	Ve2HlW7iK74T0Br494E6CF5sRxifROu44L7pu5CTISWVsdEpd/lZzZaliV3s7091FTfIqqZVQs
X-Received: by 2002:a05:620a:440d:b0:94c:96de:9e5a with SMTP id af79cd13be357-94f0e884d40mr275539985a.6.1797514562348;
        Thu, 17 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:620a:440d:b0:94c:96de:9e5a with SMTP id af79cd13be357-94f0e884d40mr275533085a.6.1797514561790;
        Thu, 17 Dec 2026 05:36:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:28 +0200
Subject: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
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
Message-Id: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kEhsMtu8zttbHFUP5y3YCSXqeAVHyjuytnDByqIMo2Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uwt4APP5zWGIThh6Htkne0/W/cfLJryULqy
 oJC4XfFdZaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlMAAKCRCLPIo+Aiko
 1ZP9B/9EXdBlvYCosqcjPfiTzSOjwLcgV2VRl7nH7td6RBiuHmhv19DQacB5onh4bKiZX3PIXnf
 OsowrVUn/NBOxDg0EKyvWna8cUMjqdYfT8M+NjNTRAsj78MDHAoJOJVpFv+FVJ8gErsijQOnngt
 gVFxllUkYLCJRJ/Ku6/lp8HuMey29VlQL/c1Uk2HTA2PBvI2l/oIKpesOzozHQh4Ukka/4YiDpZ
 RX5wGGPkpAc0Hf8x6mgMdwrAgxtRYijZzGUgXkQc96WDedtmBI9SAPwaHCLHSl64cIUCQ8m53hM
 0VTBWvHwh6va0MMSq+mNEvaU9AcopKfdshHY/Ky9PDWZRA+n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e543 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=7KlaJU8cUhLX92bxisUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: LPZc1dkcDKujJi-xnI9Hh0h6m2AeWzcd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXz9gyxDDMcMHb
 GFGSngKiITSXCw952Yk2HCZQEG6bPCf9cUcCAO2oYqylbzEosD+BaPu36giGd4GdEq1Z1MyWB5j
 dejOjivf6aHWoqMZMQ4svPjbFjh1Q7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzpZW3BAPCiAV
 WWGkOnziHIJtDvDP6YSdSTZVT1hMnj4PRZM/7OFEkdkJBwFDN37eVc8fYe66pHkbnG1zs31dlLi
 b0Wa3SXlEVTEPdLKwLFR6a+LDJ+3Fp9pJp7J+naF1iNdArZ6pU1px7fCH4fBldLPHhITpuAIdCC
 fRlYSvp9M42sZPOyXJvUh1BtZSRKbl0lp0ChZerZjLLItlhHt4eKwDsUtkf6Oo9tqbXVt0iICXt
 Smxwuxgn/o/jIRkXvftF/1+p8zZSXw3/6r1/Jt7F+/1xhbdMAQ537Azc9LhlhuxHTksyn2k3dM2
 RCIF2tas7qzKSH3LPjzfU6xLLHj5BDlTKGRuPqDcdKz1TK5Z4TiPoyrIjU7r/FcWHBXJMOKSsFd
 VXhEXiBHc4pLqvkVwnYfeekUdI8zG88pFK+AfVmNIY5s1lI0fkwd7XYcNTmMW9+mY/UBqDUAIhZ
 oqrQWW5D/5KUJQfKFjQ==
X-Proofpoint-ORIG-GUID: LPZc1dkcDKujJi-xnI9Hh0h6m2AeWzcd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

The video core clock tops out at 490 MHz instead of 520 MHz while
decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
used on early (v2) MSM8996 silicon which was never used in the
commercial products. Both the video clock frequency table of the MMCC
driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
MMPLL3 divided by 2 and 3, so both come out lower than the rates the
voltage corners are voted for.

Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
subcore clocks.

Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index f1050d528957..6c5acce82a7b 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
 					  <&mmcc MMPLL5_PLL>;
 			assigned-clock-rates = <624000000>,
 					       <810000000>,
-					       <980000000>,
+					       <1040000000>,
 					       <960000000>,
 					       <825000000>;
 		};

-- 
2.47.3

