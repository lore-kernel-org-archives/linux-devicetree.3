Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599342;
	b=0UgHYiE5oaD4WK7jB07b5bJwp7kSPkOk4Ahk0feAaJ9mkn6F1214DtizLri/1MrTp1dC
	 AueVt75q24fMG1fjFpoI+wikfx4lbKQXX3RAYnuhqRQqohtUpqPZnXRDK8iZ09EblPSZ5
	 xLe0BB3eQH8FDVOOaQMn22btIjb17daUWdHdwbDPSGO0zk1VQw+bSTKz2ej6/1TLDVgjS
	 VE3JkTNLnipY4W/kiWZyI0WORouXYaqlzm7IV5Zllh3rSj9qdyU5eugz5HNNDYkTgHnjy
	 sU2K5yXwbKPtrD8H6yYkD9rZ4YPypG1WzwY1IhFBBvlFjnX6mKk0gEW52ksDr/ADuLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=hyQhfaLpIzoF7IwFeW60MI/bDP+AmZCt8VmzOslvovxeMVB1rl8gYepwJB7EEG9A1y6E
	 RWfqogsadSTqlUFOQA6jiuyosvy4Enzv6mC3H8J/so3X6cu28AU3Hmrfw6ak/VOCfsltr
	 B1R0Wx9mYKb+FeED5w1qQudCpJuEacQM6FT0Shfyx3UJl58zMKMtyOySdbHAdEzm2sQXW
	 Yv9rjTAj9Te/0YPsyAb50NK6vF56JiArfcwMxmMroRmDnJcFcq5eRc7kv228kCPWQx69s
	 ZgOD7++gw8JW5L+379H12ajAFmPQ6UXH+HnFysG3Jleer5nSgQl9OuflVjMB2/3xnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B00606A691
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B00606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkuC3727345
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=M9Sk4UT5J704nv/R
	fLvqv4Aq/dqLaqiTko1sf/1dKeETeaxKv7TifGaveqylu9tjdUFfXcRIpz+3bjz5
	s1WWnmY3PpvUhl8SchrRFMbPVPbHai+NufgHSw0uQEtAPIWqY5MQ6FSc7AQosmqr
	cJaxHTx/jBiDI78PbGPlJ89OPO6HCLgWHVgUlM/jtEjFN8WU4KK2gn4N4CckgM2G
	QyZkadPJHDWEis+U6RNBLHZ/hiY9a0ASy7ECWu8Ckp3psTO5xQq+LccGn5p32YHd
	jC6ZKLcDr5lskgdlsLrsRhwxkjQffV5ggzsUf/yJZfUFBIC+Jz+itm5VpORJj9zO
	4xVxBQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9kdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2698751b3a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599335; x=1798204135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=IJdpiQl7jqTCD0aoFD6CzxN1DHWBX0HKwBcQRn168f1jOBjb8imqJPBvt/r3lKAQjg
         /dYOt84b3Yk/HY1EgyVxnzxVRYigmRaD1CJSq4PCPi9WPtz2wSK1yj2CCdH5dsnIoSny
         Yf/SLNlxBTuzb9URKC8Zns3mBrgg1AQHv4eCtQRymYWYCg+SuqyQ3F17YYncTs6FdJ+R
         ZRCGQOzRVKRvWygpdtfkae6CN7dSs4AO0sDc5NxRK7n4gGuOpzlAG3lG7TMxzE3tfZsJ
         8fUCZoPZ3Hs9k0JwPpIoNeodaXEhuG1iG+RLMhbsnkVDh4Hnf8KfkC8f+2Duy3aJ9YVN
         93QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599335; x=1798204135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=2M4fo7HfXC5GW7uuUtft6zutu33H8n9Tr26H8X0/+pt+JQpyAhzu++eARbNZ7bUIy3
         V9grUDfgNSoE8VqLGKsieXdRUjV8deCBN203pFdk4s/LhPyJCjDzywImPKQqIPxrrNdH
         W3F5yPk89580rfSGT1MwlkadzRJQaohVC+exxUitj8cc36Z5UJxCHetMABOlxHVbP+0E
         iHK2l8FnPu26eqLHSjjTScKkiLuvBHy8Zkn3MgrZnL4N4PgKpeIaa3CxDI5NZajFTnW1
         PLCLvNCRpgA4LmWK/0qtjV3fLgZUW89tunXYdc2/RdLrihUBG11TDkhpHzMlyo0CKjMh
         ok3A==
X-Forwarded-Encrypted: i=1; AL+hErE+XlOudWa7+Sh9aFNjZlB7GCskEoIxNxJrNLkbrF2ylNPLF5S0KlUbuWpukTQLu0Iy0ph6pUhBqeGX@vger.kernel.org
X-Gm-Message-State: AB4q+uGlRTn+5uDgyfdPyK0Q766rM+FWWBfZc7dWoETGcJ3GGDTZo3Wz
	cQVj5FnG6P3MjdU8ZiJqm7xYXNUDeIN4YM9uz/SERzbzOBKXl1T+swZmtn+5qy+iz85JSYUVQ4Q
	JU7QTa/xd5iUmPd6YCQVYMjV9irfUbbE8pPVpRIFcLJ5wyqBDu6k97GIZwqcxRPwy
X-Gm-Gg: AZFdTZdz6BFeXekbC3LRJ0w8TMgR/6w3RuZbctbbUjPcPRMkcVaFcGq200w9pFohQXW
	2QBd27hXguJFNcK+UYCFjxKRA8MHcZuGQdTfeAyQiWPrR+rgOBoZe160lGXchAMaBtI4MxKIheL
	4FLj/b/eYsfSPIq8cReEG/7G3GynIlXDwmGCamWd8zBUuZyp4HN041WcoZsfOG5rss1byIDrD7l
	rPrkNjgNVx0a59FVBEQ//4c7IMyzwUog8B8QkQ6yGi9cB0lPd38u9Y5nzVNNmJUN0BG/GvDpE9I
	weR6ruLSOop9MWvbDAjNak60rnPeGcbb0Syrgfnt0Ms7+kejaqmsJVBG3xfKHc+PfsQUpfLVgid
	1gB+ZcB9d3q4uPmiFAVkM+jpmMppIW/odVp45a9m2bKva5K9sEXKj4IoANbTVcCF12Hr+gDP/g9
	rbq3/6vH/EeYQ=
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408729b3a.56.1797599334711;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408703b3a.56.1797599334231;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:08:53 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:32 +0530
Subject: [PATCH v7 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261218-nord-drv-dt-v7-1-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=gTh+LSLQdx/6LcHTICqQO6787FPKzMSCweMmzHZTv7DQxaEXb3LbUjhaeFLkQ/OhqEBVVnUTX
 38IvtH6tStPDp6oAGF+oa92HpjUAL34bg7lQLuMblh2DYzpEioVBfSL
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX8/MoCsZ6Dwno
 vJKcXCMD+jZ3UWrQELXa3lUQddVNAi/ONVefdInuEIEZXonKWG6e869wk1qRqzvW2U0I/RzpMre
 nqOozhAoAkuZ0rx7cyyz96c6fhkxmjCKnx0/OgbhzFxYaX4JcDCfUFXuuJ7f5TOA/uZbdqa9kYr
 HamuxDmRVh11Xj9uurvmrGy6YxQRDMTx9AsvYrasTeNKheh9JXNY/pwBGR8l5HkzBhHr4w6MjKE
 t9bw/cQCD4TWRRtJ6i7PGwmT+F4vVJ9WWZ58oQZwbj20CgUWdB3LyeUpysBq8ySPvMNi5f0eQ1M
 j/B1vDph7npTO+hBb12dm3E+EsI2klkavdL7XVrSxCXmxFrstvS8AkhBjkOd2HCM4oQ79l+v5Qx
 9wIVsLKQu7dNe97j/W51hVqKJY7Xsfs6y7CjtXZAfjmpcYwKLQL5n1/2Q4fa86N/8iejkmubAV5
 28HxkgU13/vHazuaV6A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253067 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: afJB72OynLw6hbYWns6FY2GNh9VZ_oxq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/AKPmUeSNlqn
 cj3uPPIhRgDRkEWgd6zdKnlUPOSYH6rrSyWT8OZs+vkUFau2lxcem9nNQFuNDieh44NjvWaDhiY
 8TuGxsDR1M99+768WiNbqkL/m78y9IE=
X-Proofpoint-GUID: afJB72OynLw6hbYWns6FY2GNh9VZ_oxq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

