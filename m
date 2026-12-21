Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842158;
	b=QMtPvqhNve6DzN9TPGfLK5/GYfDli2LuePtGM5q0UNAK4L4JlgHTFq66YDnUXa4INNX3
	 T6USnHdaTvs058cfNZKA1sRl9Ul9Qm1X44vkMzBjizDFRj7pz4G9qUFQDto9z/r588CX2
	 pXrq6r4qBXc4jk2vLRjyU3/B2T8JLB9ax3A5BF+CXYQ6ZLAVyEklVQR1XHw8kkxAPqVhC
	 5oWFzi/Us2cHRZUEha1lFiXmWPYMGJbtKBdq5HU5EtUonpU5rVPaAhyhKaxrX/3lKgxv+
	 exwtEeuWU3xUrZmA8a6tXXHV0QN13UiIqMLSNfCgFjAYT/EcZvCkHIKFJChjBR/Wusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=;
	b=DbQ3uvzdu0Nigdi/I1dhTu5Zg4Ie65FVX/E7NPg8MmLSTxDUFzmXiLHIsIYBM4LFjEW0
	 wCpao14XhLhgKGPTd3B5bs7sGGfNj8br/d7VZTCufSueLC3qvNfo05oYKgUGYFlrTbrFa
	 7HY+eaA3Vt6KOmonHnSrLW/VIWNhb9TogFiJbmjuFO+6QjPtXMhwIIQ54B1OBX0Mx+cjx
	 sIIx6b7D545UYFf1km65FY2GQzDQw/rB/iakKFg3xrpQvplWRkO4xKAXyhmIZP4eUvq77
	 TQTreNA6Atx3L4Qy42ulVubg1nC1Wb+NOxEymasoq3Mzbt9mKdWMCDwOXmO4KcjomuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYdUhmt7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6YcIErv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E326F606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E326F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYdUhmt7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I6YcIErv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7piDC530531
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=; b=lYdUhmt7HPd1a45R
	3DT9iM7jKRmiVBA8X+wppvvrrCgLHVbWqLaK//a4JkXXWGZOxE9kkxWhUeuS1rOa
	Md2bzmkL0lQjsfu3ZbyfLBfLw6mJ0edQplxOIUzxD68UqR2D9iZrV2e5VIlIWr0+
	wkufGPlAw4TNnCZVTkB/6QOwxeVK5IjdGtsmwhVvOo75IU031iPoE3DNG3fmCuIe
	Cb/lsATtoR+dY6m1qRhzn8hANvF6R84C3gOjgaihY8VZHZYbD7EtoQsQoS/xwLSu
	CIITBN2ANd6DyaXBZi4NuJlEt9XSl4u1HkU4MHWU0bzFEyuOM/xhU45RxWd+If7I
	iu6tag==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgcah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9541f7a9888so82335685a.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842156; x=1798446956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=;
        b=I6YcIErvoWk2dxlnZKftbqlBIN6BlH9e9lt1Ep+6OM3JjEAtP3z68I3EYwcr8tumKN
         LuwbJ8qbZy/D0j8oW0UxWmBAVjTvKi6ezrF7RCWkcDkYpcCxqxsZeVoLyn6tyqwCJzQ3
         iV1hhZQD5p3nqa249tiF0ltJvf8g5U4a1nqg+N/rbw0dBZNElF9dxQQO9WMviKQWhQMr
         3MiiinfVouHoC+zyGSAMrPEfv/glJ3GXeoj5zw2EZTO/7dohZsEZDt8WnoyAgq/cTJh9
         AVxYTJoIQCq7KuKIBU76zEOYUjEvdumEsnBg7lj3UjfJ5lAYYXd3pGHTQ++/583wHXMU
         TLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842156; x=1798446956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xy7TokTKxD4jevVaBvhqJP9eOGDv+zg8LSSqr8wMUvQ=;
        b=dyBcw++pES7yFBJfjxnZLQp6t6DVcud6YTyZ3UPVn2QRCqCzbBFCL4QfL2VmBLT/+j
         EI5PhNaGavd1sUStaJbNxQArhwdy2xx0wFbYA6w6P2p+r8DE6eM11DtRV5O45F1ildFw
         6bNEArt8tpBdtQaiVuwd2OjU99CvYrrSbW/LU259nRt7ju2LeRcU7tUut/KvEgc7FcGg
         9Sj4mstqBwbiIAdhrIrXYSGDjZOgosVjnPR5uJ1fkIQKIOc+uvTFeYhe3LT3TZ66jZW+
         +9mZaGVA3EysiVJWzth7NGZta2M5vS6fTzDSS1O2B/JgS08ny3mHPIA7e7Ys5gamCiZl
         mLJA==
X-Forwarded-Encrypted: i=1; AL+hErGmDSO+unKRTGzR3NlmMNJEEMWSf5tjd3Bv2raikh1qz+HJB+3E4hlrToqsan98VHZzkce5aneEK25B@vger.kernel.org
X-Gm-Message-State: AB4q+uHxVscWot+we95eLDe+K6QRnWxyyJzQrx3T0U32HqGP5/QfgGv3
	Q317TJKoR5u141Al7Xp0xetg/f9cE+OY6MZTqPd5VK/ojYLqEhqKWqoa/l16sPg1JlISJ9OWTEP
	BK21TPbaKj+Ot5bSv1qi3rZB5moAUShVTE1IOMPJGnh887OdaqK48jV1zZmW+TQgX
X-Gm-Gg: AZFdTZdDhODRh3MB7S2D1UWf79QMMgZnsfBTQUVe2Hza3gu4ReHxPYed9NdbntPVHPP
	zu/5Q6P+FbCFAlqEvnHQRK9rh4FXdHoMcVCg0PviIM4xfKYOx3xwQot7u0W12ruIswCIJa6KIEL
	UmIAHYIMxHDLxMQ7yot/nfGjTbs922MBttNOydx7v55WD1ORcG9H2JmMp+hYF9/kR1svwkmyw+e
	nQE+KJE2moQU1UXs6d1Zysn07Lakev4g0gf0fnx6WL3qAI14ds0UNA9PouVPC+2Hg4Wd0lQ58B2
	DhERVZEX6H5XPy4rgtOXIlq8EUc9AZ5uadabg4R+2HYJJ+/Zq6tznOm+sy+8OVjddj3WRBBG64/
	GL5muplaCzgcxedf7vil2K9CF0GDJM3tDj+IKmSz7Kfn18JMw79mDxJRvE+sNtrR5kK0ul2kTvw
	SxetcR
X-Received: by 2002:a05:620a:701a:b0:94d:5ad3:f737 with SMTP id af79cd13be357-951dc634296mr1092087985a.25.1797842155792;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
X-Received: by 2002:a05:620a:701a:b0:94d:5ad3:f737 with SMTP id af79cd13be357-951dc634296mr1092085685a.25.1797842155274;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cbeesm160594766b.67.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:45 +0100
Subject: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with number
 of clocks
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
Message-Id: <20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4547;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=5iwoVlM0qz2VGBPqJy8L9A+IIdx9XPuFQ/RPzKYZsPU=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTnnYjDehwrz5e38Bq+E9R2uYFGJ5N6hM+cY
 ekgyVsbLu2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5wAKCRDBN2bmhouD
 1+3VD/wJah8CU8V3yksvNCaZw3s8KScvwFPTEeN7iQhcR5g1pnWa/sfc4nPJ+kfe9INOXvmLFO2
 euUXWSUIqwjD8gHm5lIaD/T2EUQ0vmzZ+aHSUq/EmFPqRaWMtvtpNAlFjbXycQ8Xqlpm1Eca8qB
 QCw1yRXXndrRp0N8m9pa054Vyt8RryEPIELb7CbtmjnbT2RFpKJOTKan8VJ2g45QdNcigYyVQ4F
 SVdPJnxz8+n99XGMrkDdCC0TeQZFoZ4XBa7/k+GxGpAWysbaT8fRatCybqpw63nTDLn6lqO79mu
 kzfXRbd6Vu8n3TIiFwF15KWRSUZYUu0tktqZkh5qis5PID9xhe//GnsYD2jT0+dJuRTOvUhXITR
 B9Lhy/Px/XsWxPxvblsHRe//XrFCKufCgKhXofwjDh6yuBqLEP5DOGUZz7WD85u9O6QbccuNTWU
 +g/olSkdsF/b2NE6tty+B9f9dewTzSD42J0+oF96ZYb7o7IsAP6r16maFpzSKvgYY4AQgMvALou
 QoYUDSUamziOaAQr5nwcTpRW0lu94kXzeTcXW4Eyw43jTMIFwPbKaaEgtcbG/+ereG7AbBqnEbI
 knlA15dQcky0P0zhSXedl5y4/HkUQCk3tzCHW1+Biv5T5LoMTPpEKPXpkpCxWYab+fwZOv2XOVL
 Sqh9zl//mWMl4Ng==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXwKo5zCFPKMKz
 jrTzPM51N9P3Xy/anzWVzktcNm0u7+RL3quR93THWIsCT1uOjOCKmini6JZ5f2ooaX3MudNlzPp
 /Jg3AcHL4ilqaf/l5UOo3w/hOK8kCVykOang3zLAMiJEF4mVJa+svO9a2O/g0GN5o+AHadA9kaS
 4brSNKdiVG1mzK3bHASlwmmesOYv9aTXcYQYrGYG1lMbU62SPk/JVjtUnrNYmIooyrGkwVeHvLD
 uvN3DMn5oq5yOsCUY1xI5kXuwhvHsWUuS/52tuJoF3L5vFa5+qtwJDhBLk2iLdCQ7Pc/uewKEVx
 7RclD7xh232JGWfhCJXCGIE95S+N2KhxORheq6bK9BEbbfcdcS1WzF2CTYOq+0ofgKYYTavKoyR
 wMjKE8Cnz5vuBt5N+BRqOikDcA8Hz12/cxdhhza/1KQ2LIRVsYtiKH4ST/lNvmtPPY/laLBugTi
 cHaN53uhkXADkVj1ANw==
X-Proofpoint-GUID: UsOnkf09ipndo1aM6W6ypM0Ttp_ulw0u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX213S9mafWx9J
 p5QtubnOlAUvZJ54EBLubEiR87r3+Tbxrc1svuvP13ZCJZOsr8P0tp6D4w56jnsGw6coyvs7hXX
 yb1AFVwp5UEzYWxstt7q8AyctN8HCoQ=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=onEvgejoLxs3dw4BOYAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: UsOnkf09ipndo1aM6W6ypM0Ttp_ulw0u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-----------
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -------
 2 files changed, 1 insertion(+), 18 deletions(-)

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
diff --git a/include/dt-bindings/clock/samsung,exynos7870-cmu.h b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
index 57d04bbe342d..950db40aae5f 100644
--- a/include/dt-bindings/clock/samsung,exynos7870-cmu.h
+++ b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
@@ -138,7 +138,6 @@
 #define CLK_MOUT_MIF_CMU_PERI_UART0			126
 #define CLK_MOUT_MIF_CMU_PERI_UART1			127
 #define CLK_MOUT_MIF_CMU_PERI_UART2			128
-#define MIF_NR_CLK					129
 
 /* CMU_DISPAUD */
 #define CLK_DOUT_DISPAUD_APB					1
@@ -183,7 +182,6 @@
 #define CLK_MOUT_DISPAUD_DECON_VCLK				40
 #define CLK_MOUT_DISPAUD_DECON_VCLK_USER			41
 #define CLK_MOUT_DISPAUD_MI2S					42
-#define DISPAUD_NR_CLK						43
 
 /* CMU_FSYS */
 #define CLK_FOUT_FSYS_USB_PLL				1
@@ -203,7 +201,6 @@
 #define CLK_GOUT_FSYS_USB20DRD_ACLK_HSDRD		15
 #define CLK_GOUT_FSYS_USB20DRD_HCLK_USB20_CTRL		16
 #define CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK		17
-#define FSYS_NR_CLK					18
 
 /* CMU_G3D */
 #define CLK_DOUT_G3D_APB		1
@@ -223,7 +220,6 @@
 #define CLK_GOUT_G3D_SYSREG_PCLK	15
 #define CLK_MOUT_G3D			16
 #define CLK_MOUT_G3D_SWITCH_USER	17
-#define G3D_NR_CLK			18
 
 /* CMU_ISP */
 #define CLK_DOUT_ISP_APB				1
@@ -254,7 +250,6 @@
 #define CLK_MOUT_ISP_USER				26
 #define CLK_MOUT_ISP_VRA				27
 #define CLK_MOUT_ISP_VRA_USER				28
-#define ISP_NR_CLK					29
 
 /* CMU_MFCMSCL */
 #define CLK_DOUT_MFCMSCL_APB		1
@@ -269,7 +264,6 @@
 #define CLK_GOUT_MFCMSCL_MUX_MSCL_USER	10
 #define CLK_MOUT_MFCMSCL_MFC_USER	11
 #define CLK_MOUT_MFCMSCL_MSCL_USER	12
-#define MFCMSCL_NR_CLK			13
 
 /* CMU_PERI */
 #define CLK_GOUT_PERI_BUSP1_PERIC0_HCLK		1
@@ -319,6 +313,5 @@
 #define CLK_GOUT_PERI_UART2_PCLK		45
 #define CLK_GOUT_PERI_WDT_CPUCL0_PCLK		46
 #define CLK_GOUT_PERI_WDT_CPUCL1_PCLK		47
-#define PERI_NR_CLK				48
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7870_H */

-- 
2.53.0

