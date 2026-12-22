Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952711;
	b=Pbi6DG75Ck4Ue7tafExaUyvygR6TGCl1KDeE+sYbapzyiMxlgBZJBbVw7yahQZ/BSFG8
	 hSzOzT0DcDz9pjD01zObugBt9Z1YMy8Ry4zvxJ7wf1svJllBIQ6DyISzpc+JYIIjMUHzi
	 y6w7ttHTt02su5L6JU7SRohcmBFSSBj9cV1KOLIbHEeIX5rLEvK9gTIzrPB9Wx+fzG7fA
	 62kTEqjFD5eAEv8eF655PozcXT/xNb0We67nEV83KOuDUSd5Ic498+ePuN6s39WtM0qHR
	 OxNG/Lm/7KtJlns8ZNYGtYdE+Cw1yGpf2+5k+GodyE3FMtZvtDuVqf6elR6po25b49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
	b=idrn2EhczLV2zUC/6BAOLY7KYzNJn2RBTzKvP4mJVD74rurukzduyORkZMfJIFflC4ND
	 7R9cW2Ejhoo72x+yYUBrG10Qrpftd3yNKgYIKrlpyEA4WHdkHacZSwW8k+1Xh2YT+NxVP
	 mUYnHGKuJEgWnTqOrGoHeFX+MYgj4O29tFQZBIzKpfD/hX3pSK5H61+DDCYWcBXlSoQv7
	 xkKjOcdj08Jyfmvbb9vSrfmqXSJ7pExeooGsNqkKJOujX2+zUdr9MkEj1Ac0h5gb28Nt7
	 Cx1l2lvGcmkvPRVXrRUS0Kn+FCQijwBd4Ez/+ATtsWPO2smI57c6lFUtWFMGKXCOQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zwq+iPPO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gkKjZPC/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC596606A685
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC596606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zwq+iPPO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gkKjZPC/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELQQa1303956
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=; b=Zwq+iPPOt5EPK717
	8AIo/iFch6RFH0Ne3HFiKXm/+pWnna8oVC+UE+Qtk72S45iSIgJd71jL51G2+LKP
	Zhn/e4AcTM5rUKhfRAsBCI49U23U1Cw0FQ3iHRDANOhw9mCr333fBsRrI/J+0nrg
	AJjFmUZ8Q+rNszHf+CG/4Jcnwffi+OPpCsPvgz9ENF9eEMOyAGclOhjq5FXnyNsV
	QD5iWQsju1VHjEvjhLdkM7KMQYe3c5/xy4qKSPH4KFnOFKznjmsuQvsdhQ6Wut8q
	T+pihVeVSwiLoyEplJ+54v1tNqZIrLaN60xxE9gClWEYnArDJ0a31DUCUyGPApSQ
	RXYWbQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9523d235933so116333885a.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952709; x=1798557509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=gkKjZPC/MM5vy0kEuC0fBSD7funndP2+FUltPAr5G/ofarvFkDbzD9IDOvOxRaF/G2
         RHjTIca1UIfBmLKgLJh64xTHNpOSx3EyTcE19DyFrPcBp9lCnxs3anLRMAJskPVLZJek
         JgUEU8jZQhAvI0yvihuGVXD5Lvlo2r+4pK4mVG/3aoKt9eONgDYnfVOipvhtM05aLvax
         GGU/F2LpyskGOU4+c9O4jJL52FJeeHjHqrP0UaxiNIgytQuRTkRvW0dJCNV4INow1uVQ
         GohBzcLNCnDvXeZkDsryyhXiFh/UHGNL52q+WrOOURwzwy9OhVB42IfkPYg5nNiArf6b
         K9xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952709; x=1798557509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=e5zdIyG9cPFl5VtrfqXmlo1VkYoP+YsS9Noef5Ei1T/Wi0FSqpe5vYp1nVs5DKp13r
         WpQNwLb6rTnvD8RLXDP+XuVEpI+1QlJZANEv5K6r0A73VQL04O1xTIZ1deBueiT0tAL9
         6tKj2hCQSkMVbVQk32sCiLH29O0gh0uTcMBWUUXAScpx2YIh/LNvsaHRRPZcPfyFi+Am
         D3QN+81PbhHxWCTVj6AxJLFoabd52iDh/4JSgJ3RMYFy/OMQTwfZb9+tJUw/wvFnjD98
         qivVulbCJAGKXAEenyBF12dAgs3WgX6teNIumG9+gPQAUoJztVfijuk7VkHNkeY7mJnX
         /N2g==
X-Forwarded-Encrypted: i=1; AL+hErGe8nw0pyx+Vp86MDr4tKXHE8HZaY1g/wpU8hK8/a9RdnTMJjAfHJVWEy3axOkVomRb0LyVyJ/WrzPR@vger.kernel.org
X-Gm-Message-State: AB4q+uEYG6cqROv1MrGVILjGPD+b1gp35kGFp9TqExdRWHYmMEPlWxBD
	dosdbhj9xJ7IPhmTip2P21I21UgAzsLsuvIhshw1BTVEEEQ/3pGi1+FM5+fLuTIgXV32e5+7mvR
	o9rXLtxwNzFGbJ0dLv3N//lr7lZogrR2y4LrW8JFx5BjBLwaJWSDq/3nJGmp/8pef
X-Gm-Gg: AZFdTZdU+x9m6CGblEKhgHKmAICrPVWCP5JMJSByzeCyPoKkcCloscODSNy2caTign7
	SUV9eh5rP2c9kdksYXsVM/h9+qWctAhX4SAKHeeP+w2oFu0+cB25wJJPhlWabqBuXrJI6n5wwGk
	zfBr8M72MlxyGd4JdY4Vo2Sd7r9mVfp0u88BXNKoKGrQrt8MzgYx0/auJvVgM+MimiuIYpF0oaS
	Go5obFwtRUGAYTF0E8tIrvqoCGtSKggOFTysLf09ZvvCnmBgr301dG52GLFak2Ou860cEef4zs5
	yEkNsGqK+Q05Y4EWjSscaFP1iZHg2tUBjjW8D36Zi8HMcNNeKDhmhDxCyp1bKi/dEAQKEit2wjm
	vIUt2XV2inVXuIQmkpVaFfnSZeo7YHIrIXvDORIE95q3vqKPhRuovKwO8M4AlR0ZPffJihrEKUu
	8gci6Nvw==
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401621985a.37.1797952708900;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401613285a.37.1797952708252;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1788472a12.16.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:13 +0100
Subject: [PATCH v2 1/5] clk: samsung: exynos7: Do not define number of
 clocks in bindings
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-1-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5767;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=adRepIEwGWpD45ZMLxJ6m2hT9UfKxbqdVWLRMnDKe94=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS8s25n/GQH9CDOM569wUMurAXQC6QJcCoZQ
 yaDZAX99j2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvAAKCRDBN2bmhouD
 19QpEACFAs9GbwhyPMKuY3u6b+QYD1eZL/wLPWSEVwBoNqdGUAyDSw6X+2UJQqVabK/YDsdtbRq
 wVoXogOt3Em0xnpfzO+ym2BIgXbYdW1enQUJDdxHfp+P7fk2XZ2ETn3oxubdgs77vqD42E4Hbpd
 g3pZ7+PM39RK/pcRxoXR6QcTdY0TeGKcepO2Zr8UHHRj+/QguYWp/OTokyO125GYZ0q4DUkTf7x
 U7rkvHj5/VkDWWWJzjdlgiCtvZA/L8MKu++9EAJCo3NLoFHjYdsIzniNbuXHDHlUupJrmJJ1evk
 dauF/y3YBDKvkiiW6Uo/O093I6LbwKqQR77Fw+8/DUgo9I5i6spVYUirMMFpDE1IRGKPji6CBmN
 owcYNQxqhcMD+qE0kf8Uf43DSM3SEmPB3D+lFF0fo/S+NZ+C48GAZYj/NLdtfBW82PfrUBjB3TZ
 UKJgtVXN9JYppz8hgssIyXgshW4JkWTkMmnn+Uv1lz7FwutmRRwzzmeDQJxUJTbxGRLuiE2prSz
 /nI2lOhIlrY4yAUksdTMjPgdOJhQdT8OuL5Z6rbhtnmuY7B1phBj5omZm0LsxDafn72P2il0ZvU
 EBopcnNjh9FvV/tGHJU8BR7AFmZNlm7ZdG24WP72bXRGkOyFu553rBvBWfCVnClWbhbBhxAht04
 PIT1V0YrH+shyEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94c6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: roRIQ05ZeeH5XPjhfcFKK7vuuwqO8vXA
X-Proofpoint-ORIG-GUID: roRIQ05ZeeH5XPjhfcFKK7vuuwqO8vXA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXxT07Cx9XYji0
 DSz14iitaPDnw0LnGnt+zMr+Vedr8YZ26feTnZ1d/tBauDw6QKwLvptSuQuiMc/UyVpojUhhoXn
 8BpSlfGx71YKMyfXuDK1/v765Z/eJ0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX00mVHuZFalWa
 IvAETMBmCVuUZl3fcgcfB/I2po560VO0mxtf7ONOExcJHIE6JIPzQEMLMlsNTl6dPLusA6fH6nq
 B77iEK/coC10SnXFvAGbfiKubE6LOFtbUQW0r2E/lvILRxMihqdnYheXYSEqk8/xsawmQeaSncl
 9GY45FoUkP/ObAibz/p9XuUDd+RLZf7YVPus52pqnQxVzLjNs1U0g5PbbFGLzCJfEvZX3S26Osq
 shVwn7My93xqY/2ZmleTXEhFrw5kh3S9/h5edZzo5IwwlM9ND+iuCwVTOqw25vs81Hw361OSr8P
 ViPWpgCaG41PRCttXItRE0BgMvfGZeDrRyH7Of8A2qJRq8bqKP7XU0O7qyq22DN6qMKiuNWWGk/
 1pViuZs2UFKmS+PF9j0wi9YQHF7ET6GmL6wWuhwiOFS5VirUnMMiAG1YE7qYRvqpvOifDxOURHK
 MOKEagRmqrjXiRpzYiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5bdbd4b..99e309574979 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -31,6 +31,19 @@
 #define ENABLE_ACLK_TOPC1	0x0804
 #define ENABLE_SCLK_TOPC1	0x0A04
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_TOPC			(ACLK_PERIS_66 + 1)
+#define CLKS_NR_TOP0			(CLK_ACLK_PERIC1_66 + 1)
+#define CLKS_NR_TOP1			(DOUT_SCLK_PHY_FSYS1_26M + 1)
+#define CLKS_NR_CCORE			(PCLK_RTC + 1)
+#define CLKS_NR_PERIC0			(PCLK_ADCIF + 1)
+#define CLKS_NR_PERIC1			(SCLK_SPDIF + 1)
+#define CLKS_NR_PERIS			(SCLK_TMU + 1)
+#define CLKS_NR_FSYS0			(ACLK_PDMA1 + 1)
+#define CLKS_NR_FSYS1			(MOUT_FSYS1_PHYCLK_SEL1 + 1)
+#define CLKS_NR_MSCL			(PCLK_PMU_MSCL + 1)
+#define CLKS_NR_AUD			(ACLK_ADMA + 1)
+
 static const struct samsung_fixed_factor_clock topc_fixed_factor_clks[] __initconst = {
 	FFACTOR(0, "ffac_topc_bus0_pll_div2", "mout_topc_bus0_pll", 1, 2, 0),
 	FFACTOR(0, "ffac_topc_bus0_pll_div4",
@@ -193,7 +206,7 @@ static const struct samsung_cmu_info topc_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(topc_gate_clks),
 	.fixed_factor_clks	= topc_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(topc_fixed_factor_clks),
-	.nr_clk_ids		= TOPC_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOPC,
 	.clk_regs		= topc_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(topc_clk_regs),
 };
@@ -385,7 +398,7 @@ static const struct samsung_cmu_info top0_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top0_gate_clks),
 	.fixed_factor_clks	= top0_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top0_fixed_factor_clks),
-	.nr_clk_ids		= TOP0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP0,
 	.clk_regs		= top0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top0_clk_regs),
 };
@@ -567,7 +580,7 @@ static const struct samsung_cmu_info top1_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top1_gate_clks),
 	.fixed_factor_clks	= top1_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top1_fixed_factor_clks),
-	.nr_clk_ids		= TOP1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP1,
 	.clk_regs		= top1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top1_clk_regs),
 };
@@ -612,7 +625,7 @@ static const struct samsung_cmu_info ccore_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(ccore_mux_clks),
 	.gate_clks		= ccore_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(ccore_gate_clks),
-	.nr_clk_ids		= CCORE_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_CCORE,
 	.clk_regs		= ccore_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(ccore_clk_regs),
 };
@@ -679,7 +692,7 @@ static const struct samsung_cmu_info peric0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric0_mux_clks),
 	.gate_clks		= peric0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric0_gate_clks),
-	.nr_clk_ids		= PERIC0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC0,
 	.clk_regs		= peric0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric0_clk_regs),
 };
@@ -803,7 +816,7 @@ static const struct samsung_cmu_info peric1_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric1_mux_clks),
 	.gate_clks		= peric1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric1_gate_clks),
-	.nr_clk_ids		= PERIC1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC1,
 	.clk_regs		= peric1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric1_clk_regs),
 };
@@ -858,7 +871,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIS,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -968,7 +981,7 @@ static const struct samsung_cmu_info fsys0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(fsys0_mux_clks),
 	.gate_clks		= fsys0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys0_gate_clks),
-	.nr_clk_ids		= FSYS0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS0,
 	.clk_regs		= fsys0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys0_clk_regs),
 };
@@ -1099,7 +1112,7 @@ static const struct samsung_cmu_info fsys1_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(fsys1_div_clks),
 	.gate_clks		= fsys1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys1_gate_clks),
-	.nr_clk_ids		= FSYS1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS1,
 	.clk_regs		= fsys1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys1_clk_regs),
 };
@@ -1212,7 +1225,7 @@ static const struct samsung_cmu_info mscl_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(mscl_div_clks),
 	.gate_clks		= mscl_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(mscl_gate_clks),
-	.nr_clk_ids		= MSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MSCL,
 	.clk_regs		= mscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mscl_clk_regs),
 };
@@ -1301,7 +1314,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_AUD,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.53.0

