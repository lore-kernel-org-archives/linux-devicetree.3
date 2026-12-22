Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952715;
	b=TWEVd2UA2b8rBtO4utWS+sJkwH+Ob4iRer8N1o8nAKGobvXOa2l9ToeNppSHzY+ki1tp
	 SL86+X/0vNhenX9bkhKypaTxwCY1oz5unpoh7Miqh++uPNBvu8HTbNrHEQCRWtK3bGkrC
	 j+3TCmA0r6t9GtiA+bv9n/4MnFoeg7UBd9JwILbe1/wcINndEvXvA9/Cnw9hm/5Kjlfey
	 /VIDMVHQGzd76DEmr/4Wjud2EByHizC9Fch1/KU4GNYOEe0uqiYbEA5qd2DQuFdCupH6a
	 +o6VAw82rFtHMav3IP5lyNo0FSF0Ixzx1eQSlxfSlIsRQmkAa2P87VYhuAuEcWOU3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
	b=oL6zJu5RdHWSQVzCFLOY5D7VxleBOlcr1VL3Yio3k56KizG7eNTkVbUqtKmaGhmaodIg
	 UDrDXOjI86Y99nAdjSDBoWjiGjoXSC/f/JRAPvVEhvdEHM+k9wXbXLLYpqZZw+n8owUcq
	 PsOnYfrFOJmjd8MwDK2nBtFm5o3a4BG8liBYogJ0PF9fjSqN3ceQ8IE7eE9kzRyMvK3uz
	 29r7vghbWylTrcYuSIJUmH8yAUVPZT7NoZ3JEqI/+do0g3YmmK55ONxivp5v2wfcWWzWN
	 aFKVAz8x/sDgeRtjxAwYiqjOHgjFUEnD8RT7V0bB3NPP23poD+6g3Uiqs0cCgiAUaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40110606A33C
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40110606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSju1303997
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=; b=oiBeSTqnCxrtYfx1
	CDodHeCLBaUR1zM8APgx5n1TDeWdKcxISAjcI5VOpJLYmRf6zkDcfxietbjkBpAU
	yiRTcecm54H8b7bF3H+91kCUkk7qAGvDNj34VEXqhCbx6IXYhA+3IwQFlN70sjSG
	Fhl0IPjhMx/NsI5YjRsJVZZ08o9uLco/BozmhU72xmINfAPl/lPND0ECqSxepyPK
	/MYCiBzH4raQ5lY5VMHeCGM4it49aXyaoRIKHCjtteacRUw1wMKVWRNcrxcNZ8v0
	zOnQM9Flh2mqcv9eZtnc9/WcOsNnm5cPIrXsFiOJxM2IeUjC5mpyERmcXuF9L6rh
	eiEXnQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta5pw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so571303e0c.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952713; x=1798557513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=Uc648VLGkJJ3Q/rRwgeiW7HZ163wfA928HRj/vlk1PgoJKS+jcUtMI1C7oxhm+wUex
         ZfKfmtvW/JdYwNjQSsFi1+eiiF0BwumOaW+LcvVp0nltZt+tJKhkq3sfvHE4HWfqG8TN
         Vk4KzGKZn66cHsHbV5FJX9go8OTvPGx85ln1arpqwDJ2RjQF67joz4D/wBb6lkmdEeNs
         HMGAh33kxnM+BKpTEDMj+2d0LB04KINopxHkMV0/9p3LfEYGBOn4cghs5Qwox8EBPjxi
         slnuiskXLHjlJahIHNTLn3AMMKR/XoJ2A0HXVBlYgUYG8SSBxRnUvRyYspIOIcecoSaQ
         Am/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952713; x=1798557513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=o70ZKMirX7d1S0QNN/ch9M2cEovSwD9PI0XaXDKhucBOgqQIJctdcSuU3MEIMNuEDp
         hSCt+0jNTpthgyOKr4uQvVmCmn9JHbTugIJSMK2dsnzSdx19KSyS2V68m5rIUeWT6v8h
         IrOcuU5BONsTtUlDIkQQ9lWQ4ue47mtkAe2z1qa3fwnLzC75HfpbBLt8QWIQyVPs/qnv
         DyLxeMJMZVtqz0TlY5mJfnxeup73zUnTqnHbFOrncGylhLndlRg8SwjUWWtZLKLe+v4w
         MHwRvCizQ/sPE/Ghpjj5pA39x+XFCUv3ZyyqgNJbjYYTbQZVfUcMmGzTVvxQxn0fkA7o
         i7Rw==
X-Forwarded-Encrypted: i=1; AL+hErFU2y+SdVuQbHSz6wQ/EUh7Y81rszn9OFB05zbivSn+sTDSXAiJlLWF+DPh5p9W0LULfqMRApDjUPHj@vger.kernel.org
X-Gm-Message-State: AB4q+uG8A3jvVTWOAnRiXWv4BYRohDjGBEZkHnICwSYu+2Ku9nWu640D
	THDSqGI29cUt7owJZUdrIVu1wtqX+7jdy/1sA5nLpQGLsTBGFSkxkdT94uJlOZc0EVs5A8Gqt0p
	v38vPnybfUOlBKqO+IN+FhGxvCqiZ2M6PjXEXe40SQmVKZY1JWmpBkH+uG6KQ54M2
X-Gm-Gg: AZFdTZfRXRoa/elX4MXtwbvoh4mo/uuJUGTCPoO4EhvNfd+4sQ6By5g40SARNqooIqp
	NqdiFwN2fqbpVfxWvNJUD5G3IlMQT8nwO81V4jS8k0OqNb3y+E0ju5ZzvyVSgi8Z2ZBp4IEtUu5
	TF6Mv9n80W2YEqLJSV9IqDrYkqiVNG4f9AGGQJHxUZR36AQ/3ZzbLiFrI91QzFjiPo79FFW0jnV
	nCAZsIqgrLTuSuHrnTDCNtuZW6sLD6nOyd9Pk/gC3C7mmIo+kjmL/GBTN3fHGskzcf3MjZC1zXf
	8KDf/xRaDGwLpVk0ffHmbViKtAMYmVwiKqfEesljZto1G9G4DY0MXjKiR31ttlbU4CPGX2y5lxk
	MVW7L5pJRDiaylkL8+qeLP60xhByZbcdBlmdHx/wngjX+HY3KvuHI3R6wQkofmpRNrInVdAhNfk
	wy1ZTzdg==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841915e0c.8.1797952713323;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841879e0c.8.1797952712847;
        Tue, 22 Dec 2026 07:18:32 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm251412566b.29.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:17 +0100
Subject: [PATCH v2 5/5] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-5-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=939;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZbH/cpqYdLFdGFKn79eADaXb2zei03YkCC0/y/vHQss=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS/9QFoZQYprO+0TTD7a774BlKalOzRVXq5w
 SyDIk0WKMiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvwAKCRDBN2bmhouD
 1wKCEACIH5vKAMeUCVSmCgxFcQilPImSaY52gur5wYm0LfR+plfTc+FpRP+pLFFV4QbVgKoliby
 LbudaOKwucy8yJB/0BCD7MDLrl2wuCy6bUzSYaHlJ4mkb9RR1uMtAgfL7NFxYFuaddM2D7MAgyL
 DKqxJWJa5CRxRmC/t3dD3wtRWqoa3nabOzapBCJpu4g95JY/Frnpvie2B5m8w0peN8d6vh1ZT9N
 a2KBpCOZVHcyCNnGUYIhMmI9OoFvG98ntBmLFG2/eEnhUQjjteq4B8coNKY4gmgLv9ahEtleZPY
 hWQM3jfTGPJpvtj+ucljj7tiToJHWNkotKNojcZwmDhqSpOskrQITizBX2PZ1+kawD4XCPI51Z9
 sJwx+5gOZoGzrjpBNLNFvgfbGY0pgg2ll5+YkMnBrVivXQSqrzrAZ5QBwtCw2XOvdCdhhYlz8g8
 yx/HNs5aZOGt37ehs4kb8onmKXVUy7HPx8JTZwYvIxHwi/toLk3n7Qf2HKghKUS0koPUywgLvHC
 ACT7wV4iW4368CB4igBkFyWxfltVE9hnWSAjpeeSjrhv+3ydGkHvNgKpIyExGpRqrhY7DQo2m+c
 aVp/i24K7RfXPtP4kzRtSd94+Uw7WL5hiSXpbwSA8sn3TtcdIQBcknWMktyWoQD+YkygnFkKwmk
 PAlxbjHUO47gHEw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: 4G0Me_Wh1NIEj2ZoJr39PqJjHH9ri4G-
X-Proofpoint-ORIG-GUID: 4G0Me_Wh1NIEj2ZoJr39PqJjHH9ri4G-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX2buBFlvAr9OG
 zNwWygzUiuF0aJ72cGFsYYShiG+oAiDfKFoOWogRffgXSBzPZqU2XndzfSfsGuGqACYDoo6Fqqd
 jrFNTPws7cxIYLXWtTzZT19dzlsb7Xo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX8qcEHOu66YFV
 ndFxlb3tUrZ/HEwBlmqAswUIPBRZHBk+S7ndFzGBYkJh+zPpbC6CCuw3iHzyouXZ3ZwvdZkHjF3
 B+8dkC5TEX+S87z+pQkJ84oE00u3ikW8Tod7Xu6z9H2KbehdpImfvTXH8kT5ncLWEcHSjcxZ7qU
 EklZP7oPFGCtPJN5GAqpQpU+fUjCWtQlGhszFoMfwVdG77gQIUE6fH099zLv/GyINgzMhVPdTQw
 hBfkpOSrCZ3g4NmCWSkP6Sw+HD9xKmxyJVDsmQ5N/qoQaqw0r0g/eELNviOZ5xMWf7Q02R22Xmz
 eOOzBwJGwXe5ER7113I2wh9eQENzXImMzYL0JYSrjdAxkbzMkZPwyNe78hKxWLp7QFhgoSgpOMY
 g3A/AGGS/oJbSzItgnxFWLCzYG4AEcAn0I+9yHBUpKNOqfFmnEDnL+OvWTuDsqPp1PnUxhxz+Md
 59vVH9WgpjVbPGzkAgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0

