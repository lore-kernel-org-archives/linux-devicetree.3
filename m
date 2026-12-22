Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952710;
	b=bRvsjSSNRg/8CnUqG3daKFExpuDKtKXEOVx1zbXWa6YVy5mDWtWW2b+SUXHSgcz/88x6
	 dxNTlEkY5gkFebfm1CuJTPCW0w93FCNwxi3UnB1E237XAV4sbuV3i27KXvfrKcLGyXOnP
	 dS0MqXmhC3/RHF5RCoxfz3uLlnliYlg79U4yxkg2szbdEIOA/ycJ9AsOSSYR8g6RJXcBE
	 CVNLnd+fkuQLdS/evkHfc8cJK+JEidG36E1uaWgfpwqjcprA9sLdXN798myYHfiMF+pER
	 zQj+BXwdqWlkuoRC4przlnMtTBMyQGmwIMpFj7QorO6Nj7iixUJ0kT0yOYvR8LWDn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
	b=5EAC0KSyHm50cwV9MIxMQG+mVrXKt4KceF1Y5lZ061QAQf5Soukdyani55HwUYr44zLw
	 P+zX7Pcpcac4jexkLGSIH1wFWmy8IGwk36/t8VKjw5SGdhXLu+6A0EsX+3PatwK8zgjYF
	 8IvOx+/Dci4fbgQKwhBHcAoFOvvnGUZbx3Bd4mXMZ1UDxzesP76uxhj2oxsQKr9n1kOWZ
	 WWKqFx0IhAwWFMLFrmK/kgWFkNZNNyvmVz/B+n0FBRvvPTO3glyIYlNMqzxhcLygwFL5T
	 C3ylsvZdNcmv+49zVOX1HdKut7zUig35tZBsEgY8mc1OsVgCwUntToBGV9XzpEOEeSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liaqVziB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bn2M3Ht2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBF5606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBF5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liaqVziB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bn2M3Ht2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6USi3584707
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=; b=liaqVziBap0jx4jo
	owkBotQ3N/TlnjjjcHsGqOz52VzA34XDeLTNjOgmW7Hcpu7/GB2Uun69PQIy9fnP
	IRmr56mC/dG4cRM3crNUxnTOqXz9a2aPfBAhM+Soos+mzT7RXVvr3LStuboLSWRa
	jHBaI23dHjT5meQHA8DqP4BTPGyJbaXJqHiGW5X+wtDyn/m3jgOuk+45DkdYcH04
	/UC8KPojxTNOG7iMxhlkBj2jgszSnyZv0ZE/fmk+Kxteus+O8UVezaJeidt95G5W
	OYxMM3m4JRoiSPiJwzC1tmYgVVZgz00iIkphOnwADg/DASQwlcmt6MeDzyjQSSBU
	9G/acg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb01j3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso171864185a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=bn2M3Ht2g90RH46GGX6POjU71Y3Iqwei213m1YpffEGFVv7dO/9MkoWORFB+EN2R/O
         bHwb29hvaQv5OmoC6J1jk9cjKwJinpiSQfzfvnvQc0UgkFWAKrFPvUkoaNiCx22i9bBY
         s7yOyYDIFSq6jJixo6g7+o871AuFhpBb+EZCjmNopo4b1M98qzt1g3KQFu2VKo3+Zrva
         UPbmxoKffIlY8ZQodOhsjhYbIdaOvmgPPX8itf6YkPPqGL+Q9KELUVn9rfNOOeQdWNR4
         IfNgFlJW4oOBl5BKNj3HCT3cKMez3I5lc5Kgu/isRrp8C46teD/rixuAHqV0q5Eg9CcQ
         b2MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=dCvLXwLzO5/ITi6v6EGG28Rkm/h+W08rJKAda2XOEhQjmdgKH35s1Wedjd7WR6O6Mo
         av1eKE3Bv6plZtshidfKq5/3p8lZdXpwHISDseZfhzJzBISWqgmxogemI2kunWgOTWQ+
         UnxL6RXq93azt7AZOgn7jn5vkF2zUzE6RBwe2ypcWboERafSwF1km5ShyCDMLn3OpMBw
         KxS/1WqmYBbnNijd7CLG+eqC9RLY68hs3ijxg7QXhJB9jOEYTi8T/lyKreIXN4c5oY7i
         z4Jfu2E/jpuDxHCgnjFIxOnc2hW6113hHbZGgz8NowV2I2OwcTqFkt2MeqRLSTSiT6SK
         yAOQ==
X-Forwarded-Encrypted: i=1; AL+hErEPmgBBUvyIwrvkKX8d4zBsWgZ94KcCqPqRCmHE52gwN/c8ryK1Kv364ro0nemaB84BYkhuVzKJM+W/@vger.kernel.org
X-Gm-Message-State: AB4q+uFWzuUuVxQgGwDrMF8f7ZaeR1cm/GJz6dLvbQ7Ep/zdzd2S0ZxW
	8x6Kr9WpyhDjDDYRTMHBd74Nvi6iyIH+tBzSwoJR710uvN0Dim/S3SoXSEtBrMAvMQN51eBXYjH
	5+BgM8g8uCU00iQ2ItmaHcC0ZHCwDRH7JTBeGqM2YGq69zIqY5/m4KDDuCW2n2jPjmcq/ljpk
X-Gm-Gg: AZFdTZfcpP2pn5XtoKF4XE/792S2aZ6NtzEUxkXNa9MjeSn75ejkcLGXbLHkRrKIJ74
	NMUet+0x7u+vTfuqaBpxsshSlpt69bYyucn/qQtwKr9XXNB3E0oamY6eJ0A0OCQNbHuY6sg//WL
	TPOeAR6CdkuKQzPW5PEKcxnnxWUejT7vDmVw0Hq+23U2p1HySKjl4ZxQTqsqzHi6XYuInyk3hGK
	Q+owH3sXy/zAvf4skntOaOC0vJhM/9hmIYpV491dhJ25yA9NBrOcxUpPKKcOi1JqJfUd21atJjb
	xjLPejgRj8fx+gmDoOzx1OpszpKr19kfaK19LRIiVO6SIUMqfe+QspqRGh8z29jOXn2oGiV+YY9
	y2xRQN43zNCZ/PTrq8GwE03x9DMHLqXNFyKsGz74D0LllAxKYlEsNJBSPGIuk+mxpDaJ5XRtxz1
	DMKM2+qQ==
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397275585a.53.1797952707383;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397266585a.53.1797952706922;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm257969066b.50.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:15 +0100
Subject: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
 define with number of clocks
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eXs1AXe8fMg1QBIcwPBAUS1UyMuTTN3zo0QYYPOv85M=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9OBLPYQN6wjgH7tBvft5ML1dTQ49ryF0d9
 Z4mRK4q3ZyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 1zgzD/wJq7P1XRGv+o2WdBSKn9kug/iG3B8xy9BSYQKDJVMQKu0hZkX3XCtJSOw4aFQX0KnUnKW
 LhFu6JSScgCUyfKE2s2Vu7MsImmp1mapsCINN8PThB2JQA+3L4j5GXae33YGlEP7KPCU/fiaMHg
 q5Q0FplIL9nQEwzRi5Co8wBCQ4gdbzLqr/VwEMBWxsUvB2UucKpYLv6Ggv9vqgdGSK9g0Se6of/
 IMWQ9wFplqA/QIn9cB+19awonJyLzuMBN9dKfz+aP5czpx3uGNe/E6YbkOX0AZheJjd7AophDql
 kT3A+/ADEiJGKSU8b9sPh+ep4R0l2/q1tqjuVoqFKUa5EwlSe85USIsNFm9COcMBX3fvVpuKczm
 ABZ7JQXGuboPKLWz8d6fS0QfvoNyNUjqZO/80uSczMDmhAYbcJd9VOx6M1yymLnauFL+Pp0zF9M
 /J1r19xfpf3+nlgoaQC+ZmdQO8RGBQH8uoojkQbT7mTSFPf7WMlgjWjYCrOu/I8M3wIfyRRILjp
 vOrhWduTKvw/3hCFOpBOqRbgsu+ybe6ggO5MS7xa5UGCGf6hUbNf8k2/KMsjXTC8dyrENEqaQyW
 xnAU3Apk4EInRuSPOl4c543nm3n83raDbEi8WaZmeDUniBliTcNt9HUSZdazC18fzyXrbrcjSLL
 8tk9m4KYjfYUXLQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 7SG8Sy92RXfos5BWRXBIQVnI1cbLp3z4
X-Proofpoint-ORIG-GUID: 7SG8Sy92RXfos5BWRXBIQVnI1cbLp3z4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX35RnnpLofMlq
 6qEc3vgQxBocsKPrtm8vuQRPaYn8enDDPBxXv6QuCE/GCrzRAMjydBqF36BBKVS//IU1elp2OmK
 mA6HW21cFYHybmXLzkpXMXQmejQLMnk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX3FQHyiblxdRl
 Dy66b5e69fMhXbmHZ5YIgwR4z7Usp8TsGqVhnbnLb4zd8JquoMHEZ5GYhfXiHn+k9K6B/Q4SqjR
 0BIK4E+54GDobeM9Da7Qki5O0osZifGVx9GkxNsPFyUcwtNLYVClPcZ8mZaK9o02MNxyLFFw7iD
 1o2CtNFQbvvexhP4eEs0urqNjvkS8H+nRJU/qLEfWl1q9ccgiOy9qGMTZZnW/Wt9InYieLLUp84
 gB/NMkhzi6xx6YSyrWamL58ZkRTYbCJ/zZm0hWUhQEFfl7IwptOXPIHgiUnkcQeFfYCFuoJfXR1
 JtjR+gnX1Ryuw69xf9g6omSq7mKr4YM4u7QGEpjjtUXicaXyNsrx1mVn5eqUmFmeCo/0r9K7mSB
 arh/pHsyJR3fqd9RdfaILgregD5TlUEKTYAv5VPirKJWWHVp4uC6PoSOtMQv+GCfy3Kzbj3EgqU
 IbkCe0XUcWeohTnOh9A==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7050c8..fd1324753e35 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -29,7 +29,6 @@
 #define SCLK_CC_PLL_A			19
 #define ACLK_CCORE_133			20
 #define ACLK_PERIS_66			21
-#define TOPC_NR_CLK			22
 
 /* TOP0 */
 #define DOUT_ACLK_PERIC1		1
@@ -48,7 +47,6 @@
 #define CLK_SCLK_I2S1			14
 #define CLK_ACLK_PERIC0_66		15
 #define CLK_ACLK_PERIC1_66		16
-#define TOP0_NR_CLK			17
 
 /* TOP1 */
 #define DOUT_ACLK_FSYS1_200		1
@@ -68,11 +66,9 @@
 #define CLK_SCLK_UFSUNIPRO20		15
 #define DOUT_SCLK_PHY_FSYS1		16
 #define DOUT_SCLK_PHY_FSYS1_26M		17
-#define TOP1_NR_CLK			18
 
 /* CCORE */
 #define PCLK_RTC			1
-#define CCORE_NR_CLK			2
 
 /* PERIC0 */
 #define PCLK_UART0			1
@@ -87,7 +83,6 @@
 #define PCLK_PWM			10
 #define SCLK_PWM			11
 #define PCLK_ADCIF			12
-#define PERIC0_NR_CLK			13
 
 /* PERIC1 */
 #define PCLK_UART1			1
@@ -117,7 +112,6 @@
 #define SCLK_I2S1			25
 #define SCLK_PCM1			26
 #define SCLK_SPDIF			27
-#define PERIC1_NR_CLK			28
 
 /* PERIS */
 #define PCLK_CHIPID			1
@@ -125,7 +119,6 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
-#define PERIS_NR_CLK			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -138,7 +131,6 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
-#define FSYS0_NR_CLK			11
 
 /* FSYS1 */
 #define ACLK_MMC1			1
@@ -156,7 +148,6 @@
 #define DOUT_PCLK_FSYS1			13
 #define PCLK_GPIO_FSYS1			14
 #define MOUT_FSYS1_PHYCLK_SEL1		15
-#define FSYS1_NR_CLK			16
 
 /* MSCL */
 #define USERMUX_ACLK_MSCL_532		1
@@ -192,7 +183,6 @@
 #define PCLK_PPMU_MSCL_1		30
 #define PCLK_AXI2ACEL_BRIDGE		31
 #define PCLK_PMU_MSCL			32
-#define MSCL_NR_CLK			33
 
 /* AUD */
 #define SCLK_I2S			1
@@ -200,5 +190,5 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
-#define AUD_NR_CLK			6
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.53.0

