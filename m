Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148543;
	b=zsMunjKXd6buNGLE740N0SOqvPg7oarsXZUDt6Uq9rlODh+/T92ykobscoFx66YGfWQ5
	 V8I8vpiSDIjD21OwBLFf8WaeNY0C338wdfNibrevwGH23U/fnKgHwqb2wFP1ZQF5QlyAa
	 2JZ3LcXrLvCcKs8dx9rq+aeF/Hn1zYCEOi2saa7jjcv8gBnXfO7Sfucoc7QLOXuxdQU/w
	 YxEvQQlqyxSB/MfjX8ouDqkZATV3Jm276qOC4sgMOidzk+dBK9jIk1IuipUpGUxRkLpuV
	 b+Je/SavljetLL8nq9fhn82zN9qD01ijCy96UklpDTZVoWvin9mHSD/EJkJuOvSIAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
	b=WtUBUb2ix7xAtxgyT/qdnl+HwnMePnBqiY4eneOszMuL1hBu3weUzjQ1wk4BpcPDJExs
	 Nt/duLTpgct0de2ZZZeSveiT/CgOi48Cb1ZGDdhr16iF4n/ggqcv9MxVPgYxdzWBFngpr
	 dFcaodqwPmaV8csVyp9cTiKbsKFD75yKS4f10RkCsDP7cRV1D3qGquh2NbGmWh6oerolU
	 GK+XW8DAtb23cUzIzciq6B1JSEm074v2ndZnINuEU0Pxpzg7sjK0ItDS6YubYw4iEF9GA
	 /JJfLXw4lAqyK+vAtQwoUjVO9BOoyFi6Ywknev+szVQhFZFbuU4L2KWeN44TxJ/0W+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kgUvU/35";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1679606A33A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1679606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgUvU/35
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIatwt2225336
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KHby/7mQIos
	zakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=; b=dlCddOQ61Lzv99dhruwC7Swqln+
	EzGLwy8GMh32WNmotHlDdj8PUY4L1Vb09fEk+nMV2oX4iewA7i9BbfMC/BC73FyY
	r3qhgBl+CFSN5BubRfbyrlYACxs7k9SxETuf94DOzAZLBmp9zY/4YQYs7J5c2KYS
	MJ2R7tKZWgLdKKK6+eOy+L/BOkLax2wzUlJCHz4dhv+vRCiA4jT6seEgqJ2luTN5
	i1b1yaXhwgAQlkAeRr95NysQ3n0eBYIAHM7LJ4/vEFaNHjWhBgG10RuQ0c+b2wcf
	AWu3WIVN5JRAhZFGfEJ907Cw34ZDbYmu7M8jsP+pMoNNsUB8w9b0m8WNvxA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrj9d8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so1129829eec.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148541; x=1797753341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=kgUvU/35dVc3B0r0yGVa0vDSo6a6aPfTpcf0PNo7t2YunYUBiR83P3nqhqRnrS3uvB
         gdwwcFeTukC9OgYPyjNL1DPiijxTTZwu2YA7JVOsH9H4ZFLY6BRgi4vHaaccTIE8hw4d
         kPzTZ+wYo6hsjzYB7cHgLBHpRWr3E4Y54jtsh5pzcWN/AD0QNL6vYS4xA49LTZtKnFYB
         LzzyqR+CXcKSKlUkzRPo2dCQJ5cNKBfrfA2IFKy+vsH0vx0wqmXKxUuLI6E1fZP0Jiqw
         89Yml3mT3g0KExo0UDwbKojNr4IJRe40oFBgyF8wp4d/ps3sB2lYWyvx1Q5BJE5Lftun
         enzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148541; x=1797753341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=sO3XIg9VS5BAJtlTJwxZqCmx5t4IOKitiXwcDpChGgLTKPeSV42XvIkzZ/X2SAlMkh
         fGfigQ++hoVoYpXELjkYqzKH/eyd9inbvZAb0Ey6ZVJqY5ysI3QY5UoVkvym83C14phR
         Tb/5ydQwusBEhu6zBu/xW4wgapm5BF77A+HkQ7+tV/RE5jmZ9VZDfCUin1kwqWOpOEmU
         znALesp3M/INpfCo5vbpCYM6txxp88ItScwtZXOoN6E+TQNf53KJPzWM8tBMEcpudmWF
         mVcN9C/TUGXXX60+9l9sWJUD6KAwX9VwPQyKx+canc9YCaOQuTDa02YqExT8TfAc9ATh
         O6Dw==
X-Forwarded-Encrypted: i=1; AL+hErH82WOLwFoWvuIEh1yAeWhVPkFZOG8ZKByO8BB7T2dFi/aN/kib0VotiAbsX1wtecS422MVxeeWpXyF@vger.kernel.org
X-Gm-Message-State: AB4q+uGfA01R0Lz+m8zybEKk0S5c5iUZLzGrtMT3YW2Rb0kZ9jk1Oz4q
	WQWubX5/FL3YyVYjFxJ6bcO5F2f4CNqIfCXfsAvzPx/li2zrhwiWtwQ25lasJ+q2QY9Ey5WKCc0
	Y4cE3HvD6poAB0ZiVIkIfwEBYG5wmTKCM0v918liE34gAAr/JtWF193pHipA41m09
X-Gm-Gg: AZFdTZfwL7BX+7605RfFjpubPl8APEpmb02ywubolS0NzV/gmtNGKVLOVb9aUNXrsDG
	tuLY+QiSTcsT/Rraryoi7esJy532QhvEPE/TD0whY/PRi+OEIxQ/SU1NQ2S4Ox0UZFj3J6rmA94
	bsmHOD5aggD9x8z/KxtnTo0E6OopyFldcKArnRknrbzDPQAr0rB3plRAJ+nuHEBFXLzlEm7YNhj
	YkyF8ksNN9PRL+HrzrhkOVcYndHUkWFKfwJPpCfqUGL3BOU2d5NmmOQWNcklS4KZx+Bg0wSSGz+
	aHmpuQkK+zp07130kng5qLPrMPFaYgHcEqtl6gq3N/xqsXoi7fTLe2VrGZF7gSApo6wdTlIxQ9W
	5X1ULQlNubkVkVc1bNt9fC902F19miY2UNCXlJ/HOCfAifLYkOqXvbYgvRWVk7ufM4no6kgA32Y
	BOgse46p9WfH0CBZxakz32oQ7e84Ou2pG95x16XaTerHc=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852957eec.21.1797148540633;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852926eec.21.1797148540162;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:39 -0800 (PST)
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
Subject: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:37 +0800
Message-ID: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX0ciMxkj5Pwxa
 AUZ+KnTxhbeMufdjbRD7bk1z+tXgQKBO10OqXATUuEVEI1C5w9BZEt3keKySDdkYZ4XnssG0Evh
 /OIW0eSvsSB6IzdqmfmxfWJRn8FGMIdmmg1LN6hh+B0k6LsOoesiS7N2EghTRnkoIpJlGJt8NPu
 AxFXfzMPuJMA1PBe5w3XrtVeVNco5nYbDD0/spl/dyrRGWi6ZjTWoafxBrtbSZWqP+oF/m87NYM
 A6uxnzHzSApFZeOz6rQgcMoy4ddrZwwmGmFHt5EOio5LT7jQZE3htDcdIssh5mVK+qVS2uSX62z
 9iU4U5ZIFNELKWuEWrfmMG32qquGK5yv8krFiMWOoN7Dj9jzeJNxcvlwPs86kcwiwa1VKHKoKTt
 mIQAD9vzy+p4iQihp+Dr4Im9ekNAjL7BanulQHdwB35RlgMncw+upYoT1rcLtfrJAFH49KD0S4d
 BMPvBB3ViZqiiVUoXTw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e4f7d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=jHUApavneTHbR7v2qAwA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: iPWcsHG1U_7FPE89L0M_cJlhsqPWU7Zh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6ZXhg2fNQZQl
 ckznafhyNZYhLaUeYPc5XOFRJcDDQyMI0E8tg1MQ56+wZNIQLTS2+C+Pfw6gJuqAkLP8nkPbzcb
 EKrQ3Q1jiIA1Dx45d75kK520m0IxAqk=
X-Proofpoint-ORIG-GUID: iPWcsHG1U_7FPE89L0M_cJlhsqPWU7Zh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 64 +++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..3bae5438ba0c 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3155,36 +3155,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
@@ -3319,36 +3319,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
@@ -3483,36 +3483,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
@@ -3647,36 +3647,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
-- 
2.43.0

