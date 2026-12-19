Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655142;
	b=0GJHUQ7ye7tPgyZVMKjd+z2nW2sD6m6UWzUL/vYqC2sZcE7ogoI5Okq5EbJ2dXjUhtcj
	 iaMzuU4bZTABr4BXf5p85ZBAKODqYNMciGCYvTWVfvGspxy2KGzVY1SbjulBQ7kkXrY6J
	 948CZmVCHjWMBzpeW3qEKyGIHljmEXdAaSMQU0mtfXK3VFB/jiI2P1tp/xrimhux22627
	 ogTl2PGEIhs+xmiP1WV4XiNgZ77Oi2yGDHPO8Oommym7rVyZLbstVYvyDeJyuj1TG5Pz5
	 wxByMblAis+iLPISc6PMJDttmnyI5a+gholKwosauCvK78obH/AGUJrt3WPqFdPmXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
	b=wDvjFqcIV5UAzJr5g9YYWb2RoewkrP1TntuNDUtHE2EuXBpMOA9IYKk4aZfm5Qg34GqG
	 thO4a3rKWo+utCEZepjrhNMWWR86/StT1t3oPs0CjL0ZO6iHTNRXOepHYEkcK8X0UdHub
	 8411/NNww4/NtKyAIgW0WuQcewnuwQvFt/40i6gAQIedxX3qvcZ03zWTWYQ5FjtxWOj77
	 /jxMENqoHL1XMVkQe5LV2wS03wsVZZ8sNkDzZ2+lB4JCZcF1ow4xJIW31YQ0w5BTfUv0m
	 0Pamb6OPaCwX1Clw77yoz1WdgQYaJIjm9FFljg90lyqFG85g3M1aD81t5SdE1OqxKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773B3606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3k1Z73228756
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=; b=KHnLwYTLFfVdCz8Q
	eak9OhXWRjynYpGs+/YwChkEZ7MOenYaIhVZmC89TnT9cbxX3mDNps05i4OP3SMi
	ZvsGlCwBuxEwYsMoqAV7E/AyIVc8ArPXq0X1bbzYsRILbMnoeiTQX23Tk5nCd83f
	s74IQ/6EBgii3VXiG5j0VYFmUA4qWYEZePdMnNqgLvACwltZBmGjUsZJAhFRk9cS
	ysLV/uSq4zlcRkFZoEF2tFoDtK1SUk2RVL5hRCg+yF9GQNnTGnWkTnhsW9Zzm7ht
	HKszeNWJkt/PkYUyAM/ahegdTisDvr2Lq/acV88Hmct37x/O4UFmxm1FGyBD0DkT
	njF9jQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g31q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so2800418eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655139; x=1798259939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=DbDUTgKTQ1mtrZauv01Y3A/eVR4nVlAQE/PPgiuHor2ctPsZRuLvIKUb72N2iiOU3k
         HsUc8IuKLzdutBe/g/gW+P6UsqQO1mzB6skHGUJ3eZy2u19qS4UAcv3vCXebu08jbOBT
         0uMUDiSx6fMQgJMrL5WTkpv+Ok8raq7151IsCLaGUQ3ECplkjjE8ymu7oA2zVpUaL36i
         M67Wzk9TwyybKCxiei17R9cSDqOXy6ETlwJ5daXzPTdQyoHx0d15GaVHRUa0cWRO9GyX
         FsaASzS4O/klkE436dLH5YzP/qutp1Ud79nczAWnLm3m+SaR36y+rFmtLwwvEoJIUBnj
         fGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655139; x=1798259939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=zA1hMRKjQSCVRBucBnLt/pKAEg78Rax0EB6Y0gMBcR46qfwMNz+ge21eXrhY6legqh
         vs9NS7GnTJIkPcCnVkeqwPYafLADLYhJRTqXQZc7NH+yeM2z53bEJEiUJfvwTrU6K5c1
         aY2fxO20aCMea2do6RX1djPZ7s9n8lwdPeOu3jwl9SrFrXSC9mLEquAZu0kEXwiWOpGq
         4BPJUdaJT+hbPj2eCwAWUwFyioFH5Y4GiTswtVKXQzKDjNGpAu3QTlzNuP8SQhPYGtvd
         k0q4dffxFb/TUckjlgDoN/uX0S18eMbQT1MwDEJ6Fyyhyax5JA/oQSl0WE4fYKHylPLy
         y/tg==
X-Forwarded-Encrypted: i=1; AL+hErGyEBRFBRG5fyOBHizGkX4z03S6D+MYh5JNwcXpPz0s07BOg5wzve4k8LtgI6e5wt2Hr2MyDcVpueOm@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+jFFchYah+8G3BMFd0z5yRu6R1fmNsldDL23OOxG6VqGbQrc
	nEexP6iyH9xzcp9k8ggU5ggRB9C3DtxlF5wpj075bCC89Q+gBQzxvowsDOaz6aJvozjl4B/4v6k
	hjHUKtLb+h3DlETCLkTX27Dhu3q3eamPqTiUuUrFDyRprM4O+Q13gIWUiyWKfupVN
X-Gm-Gg: AZFdTZfVDhkGJ3vMauRHlUS6L1VbFaadA2iAzApJc8hIkFIyVx3SaTHdQwkYy/OHuBg
	IdLLenuUZs9HeaLiDzZHPtLqSexKBIqvJaIhTJyu3utrk/oXnIkj5NIX4VWMP3VpvDusj8LN8f1
	3JKCOMAWul5szf1pW6TUyDrDdTLIlImR6FehFKifgI7dXP1eo6XKBYPK0fMsfw5F7qJEGKukGp/
	8A5Yq41+1gC0bMkoufG4TKoFeH584puqGGq7Q6PDoTohD69qKKuvKy8DI4NQQaswn/ZMfAJHP7k
	QUQZxTJzlyQqzPvLxfYuueQTMxW5cbJT3aEc1r4UR+tg1tqoqMnILo1j/n10GMuCWufGlymtH2o
	uM+1vB5BVVWsU7+piKGenFxnizhc6o/R86TIhyji6zHlyXGBWnTdViPKTEKGHSGIsRHhgGEahJG
	csRN7zEMy87KE0E8yoXxbBYk86p4XYq8j8x8blQg+OlMpDY9gq+5Z8iJXjS/7szuyet3H0ER86M
	76TkE77OfzkUVRX
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667978eec.2.1797655139411;
        Fri, 18 Dec 2026 20:38:59 -0800 (PST)
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667940eec.2.1797655138811;
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:17 +0530
Subject: [PATCH v10 07/12] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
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
Message-Id: <20261219-08-dts-v10-7-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: NfpMeRm5NXjdGJ2jnRh5eRuLbAuKTo3c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6oqNkqHumBmF
 XXuI1i8Y4kHUWh/eRAx7uvZBJ+GFl1tAN8VtuHYslp8oG35x0mhfQaRB4RH7hgWj41/or15j9vp
 zirH7C4AsiRDCXn74bOXYMSrNAUMCg4=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a64 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oTQqOnWIMzOobJ4mAXcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: NfpMeRm5NXjdGJ2jnRh5eRuLbAuKTo3c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXzgmF65+1gUDm
 jaaWjwkepGZ06D9+7q8VZdV7bu5+0lhZ4cYvp7Mdh9BvyoTmCYjKy9lh9Z7tiH9LNKN56B/Dqvt
 6T9ykGoQriK4Q+r+8D8xUEyzQ4CQuKIIdI6b6eFnRJm18k0hIMN2pyuHp5rVeW5VbxvppMyp8td
 N/Umt4W97LdH9VRrlbflW2KvxeiiI9w9KZiz6uWva8t944rFlj2AUaMcUrRGc88JJjEZOnEu4S5
 lapq+h9sq+zDKsk9dAoR5pkh1qORgqNXwoD+W8+cgN+x8+Po0M+p9sNFT2d30TL4Wl1b2UaYPN2
 LlTYhKA+NWpt98XCcqCrdGstCdki4FaQJpXvL/c2OVPaGjbJGfhJbkuTAbgR3FfE8aC+5dR4n4n
 EmqL/TUx2fVKwSJHs2+QtvCo9wBxNpfAhBguNPCj5yAD2gD+tULk1PHAji7cF/GSW+qG+PrqLz8
 WyKhfqkOWKSE+XBJEoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Describe the SDHCI ICE register region and clock, and enable CQE support
for the IPQ5210 SDHCI controller.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 133a683144fd..1110362baedc 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -457,11 +457,35 @@ sdhc: mmc@7804000 {
 				      "core",
 				      "xo";
 			resets = <&gcc GCC_SDCC_BCR>;
+
+			qcom,ice = <&sdhc_ice>;
 			non-removable;
+			supports-cqe;
 
 			status = "disabled";
 		};
 
+		sdhc_ice: crypto@7808000 {
+			compatible = "qcom,ipq5210-inline-crypto-engine",
+				     "qcom,inline-crypto-engine";
+			reg = <0x0 0x07808000 0x0 0x2000>;
+
+			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
+				 <&gcc GCC_SDCC1_AHB_CLK>;
+			clock-names = "core",
+				      "iface";
+
+			operating-points-v2 = <&sdhc_ice_opp_table>;
+
+			sdhc_ice_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+				};
+			};
+		};
+
 		qpic_bam: dma-controller@7984000 {
 			compatible = "qcom,bam-v1.7.0";
 			reg = <0x0 0x07984000 0x0 0x1c000>;

-- 
2.34.1

