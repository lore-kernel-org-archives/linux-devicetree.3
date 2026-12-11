Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986453;
	b=Mb/9hpINi2+fVxG6z4uloFboXtHKkhf6H7QyMRi70RlYYW2FAR9BQN5TPVSj6yBgTSt2
	 A/YuYqML2hapPgUNr9mhDSWtjh05pjAjX4XgtCg9GU4Ik/B4aXWtQeY4EezDLXshdEuuT
	 Hdi1YX1EBpjdfn4ZSvTCp7aGd/z0QGv/3lMfM4k5H0Hq+ql1qLWzAY8JBvQZlkwMrlLNz
	 0M1BXtu9pK1aUy72dFtkHTqLY4COQ+ZajSn1ZdPAt0fE78xbBKCOSMCVFeudjXjRehIC8
	 D1UQGaaC93qupUcKlmnlmEnRv7709j6Duyp2yHwGHS4bl7QLj5M0TQKJHjAL444elYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=Tosd0Z9193hzaBRzmV3IjwSKlD2MmlPBpAUUaqcF7Def4rm429UYIVR4inudxqm4TCEy
	 3MMNlUxheUUOCsOacBE0fvrIBGRVg86IPU5dA4MIgIgdb1cewQiGRvDPDgRhbYPpfxwle
	 ODvqTsGKnYTgZe+2XF2CO63iPxzvIeLErMZuMK3VZSWswSnE8dsYnZwoQzyAFQnwxJGq3
	 d0YozaydzkH+DFTm8+K5bKbjqlanMFxRxnfYwVFz4H2+Y5ijeX6QOXfdpTbYOf43FkNCX
	 tsfh49o6AtVAPwBKgP5sgUs19jkksjzEj5DgXh7BggoFC7XPLCf1Me2odbnSvPvTUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0060D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0060D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVTR2019498
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=j8TGEfhHSoSP+VaW
	sBJ/e1LvzumQkMMunICGovhsmINh2aL/UXLgGarFoK55WMGQYpESA8EHR/1VyAX2
	M9XHx5CICorNILmT8eAIW4+6eZhKrcYBlRjbvfqsi18OcVVHWqKTkicX/kvOig68
	dJB5EXrsnOn3Q6Xot77tqEkVVlwX//ui5giUDP0czF1XwQlZxkhSZYn7dbP6E8eI
	642Zngmos7FGROth+hgW8/RiC0GsWooZt62B9CQJgS8o/RvxuHpDNBp+hG9t9hYY
	CFX7gfWt3vlTzpHJb/jyQe/8g/Y5H9poh2SA1/UIpNrUTepeGNrYhkrOY3Hvfw4R
	4vTxqA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u0f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:11 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd65070d3feso385204a12.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986451; x=1797591251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=YuuleiNd3NU8SeTCTuzi3YH5jn7QiAReeMhcaDvCofqEXL6siOaIKdCXs15VegYmcq
         ZKrFoRnGtWJwLVoEF/HAwivMeBDxoo3fxzbYxNFL92IaXiUaXblaKgoAQs42e8kwJqxX
         9vMoNz1+IOJz+788/Hk77CAK+uP+FYryO7R+H+pu/6X/lTEe3gbtPs0nZwjkUHTEa8MY
         XkHA1V9DYAAyzg5q65r2I2tsSqtfNchja/WhBP3YLlyqnsUyHEQZ0QRuTDk+R4bS+xHl
         bBXu/MUqE9OjIZIECl/YcfC0JES4JRDNxa3APE+eerwk62z+ZYdUM2UiBVFCDmuqLx77
         yjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986451; x=1797591251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=vKub7Ktm6iCHKjuERKyaFdrZ/6oaHPz3Z1m0unYDsdvy1fLwLUGjONSdFWcGAE6TOA
         1LL58CSdHPd+fmm+vGKWC91YQnBpFH97Av4MykGU+gxHcwKQ5+0rdIHNdZp0S1LsBlI3
         UnAopoE1icLsWk2obcqZthZShbu9MarSibvUK6KBLv7BizqYCZNyszzfnBRgWciXBqSo
         e8Kfci2xneb66CZMMHsAjQCk2eAu9f0lDqA9TG2W2BUEtQG8mbC0WjUzHDnHXAYymeUT
         2NGvgaOXShJUucEbAsXRs/SbuRkP8A3SEIiqcqsmLUUdvpMtTbjXRELNV3nkH6sdCRQV
         fYag==
X-Forwarded-Encrypted: i=1; AL+hErG2Xe85FTtkaBEXF16TROhpBS6Hy9hopMRfVEErtZz6xc+6ygmW2QS2Anid9l+oTp+ME9hHdehLhtMv@vger.kernel.org
X-Gm-Message-State: AB4q+uGCFtGSrotA8SDKsShgI2vy7KZ7BLjjDkc/56t2NieRf4huScz/
	F+IEbJXBgOZtbcP2ildb4QGZ9/hKpzYGht5nW45lDFoD5iwsObMwE1X8rRHAb302smWA6FRHZnq
	PxvOiVszC06g6dzZh+h8eWoapZ4Jgp+EY2asSDUQXE+PpohOEVBGo9TejAD3GKzzO
X-Gm-Gg: AZFdTZe7udn7UG8XglltxW4LbtKwQI+6I0avKKKymnpJo0unOjRTIgNxriJOE4x5SAm
	NIAV7KUMOg9cyGepMBMqh7sQ1SqobceRT8c10BOEOHeX7c6iQZxlJrNHTkj2NJZQIY4tyNOkOan
	/7T/HJTkevjF1MjMfmOTRgrBgh7LN1pIe9W8WeT/GTn/EhSWPiJzrYs6q6yK8nNatVwapX+oPV6
	H332+TBmJwzsZh3VMnhG8DC/K5GnH2bnkKh6HmtKQtpTG/4ZV3A3EhfiQ3Pb915DJrxkAgDEuw2
	x3NwVHV16DAKW6nKmSgvxzesTjArgsU2soL6J3+Jd9Gtf9Te37BSejW1v/usCDKpxGelWLXlATZ
	OYPcC1mzTLZf0VscgxO8ghpOmEERoNHbKPXbh5Iz5YjmWahE/kXSBfygE+D/WJD2HXrv6NRjLfY
	U=
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736089a91.25.1796986451158;
        Fri, 11 Dec 2026 02:54:11 -0800 (PST)
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736058a91.25.1796986450676;
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:45 +0530
Subject: [PATCH v5 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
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
Message-Id: <20261211-nord-drv-dt-v5-1-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=wyHN32OxiJFW9qc2FhCg9yD0JZVS04cib3/J63OZDhCC8f8ViFp8dKNqExh481k4+ypzJppT5
 VMO5JOG/RzBAcL8T2QIJ7nt1hG2LVWrqVobf4s3sEV7N4NHriJGV0oP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX3zizID22afek
 ckEDCmbtx0JLzmDUrTsqg6MZOsiymbEjQvP74SdnzOa0S6DViw2UCGwSpYOcJT5HJr5rQ8ICmKX
 0R3o6gTEiIMbe8rmjVG4GtuFLGFU0FemvkWxQb4O+W+EZIC1ODla9GAcE/Gnk0ryC2C0YBAJGAm
 84hZ/4awdsmapvV1sa+PyFy5Ob6zJ1/lASVflXY3emEsFyag6cE4cvXcFreyOkIIuYAciGacoXI
 6+Z33oA5NG2IzWvF8aOdI60Fxuoie6KDhPZ2T6WPy81CVLn1bpWGXCcdHqdZOrlRk+zrdxo8lI0
 uIoGwF4Jb6QXqRqbCx1r4aUIYBH6t/Hy9WeZuh70sKtJwb3KNIe55aPo6yyYuPlVmg32YgXvUET
 pGDzUd76lcNTNUEoA++cB40eBa5QgLyyxIAjJgSwP5m0Ssqc2aDmuM0orlrhid70RWg2TGoUvPC
 YcCNyn/K0EiKlUZvn9Q==
X-Proofpoint-GUID: yUxZOyahrJpyF52NO8rSEbc52C2u2t3c
X-Proofpoint-ORIG-GUID: yUxZOyahrJpyF52NO8rSEbc52C2u2t3c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0iZDvJfRKFl/
 WYhW90bPk63VRJ9H3x+ALW3i7zasHHqNIU4EvtHr7p2NjJ0LEYa52fzbQofMxdVFGZwKPrdy5ls
 Kc9vBWF7eo64Mpwh0ScLO2kcvX69qsY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd653 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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

