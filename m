Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155187;
	b=PG96WtgOR+U+TDHQSjZ9gEAmRhvWQ+mru995q+jX9vnvGdpkWWOxs7Y2ubvHrLMqpimw
	 1oeNSMH3Yyevdp7/s136s/GCW/Xc/QH5U33Ftw4z4DXaQhx1QcOy42qGwdxP/UYPkV0Ke
	 1vdd1DDp36eHQY4TqAgfjcWMBzB7W5j0uiNGYAWEsBHcJjtNk1mwNX1K/h1cxgfa6YPDz
	 Ygibh5xKQGZwWok4fvK+iG7pAOd18S9AHIV1ppU6jmHj0VXYlxuJ//FMS3nFHEUoFkb0e
	 9cnL14fG8DBuaHD/P+H8eSP3ijW0VCRXn8RijHhlY3dzW4cXmmPXTtupaHtn2QeyvqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
	b=noLtL2jNi/MdGrkielC917Nx43L8a5vAaPRvFVXEJ6/0q517sBgtPbzq9EUNfO2GiAO0
	 LeTGv4dL6Tt+izPpyz0vFUN9+7zU7tLorEuST81PPapeD3+cOEiFXAXpq7wKPE0YDSkdz
	 MM7DLqkEoLLCdSQMxFg3BSa5JsqG7AHVjGXzPwoV6+Jqu0fDsUIQv7/WoFEbgcRY0lmeS
	 7YpKtkRKpQZcnb4w6/TOK3WlI9YJGU9FDAL0jwq6GpLfzx/2ysu65Ys4Y95YcQwSCn0XK
	 vBiz5lDK7cU0tnm+9EKSzlrTLNIOuyff+TwXBG457H5mhqzBtCUl8cIZ3gAElEwvC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cDIbCNiS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Al5WuugS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C7B606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 19:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C7B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cDIbCNiS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Al5WuugS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JelWJ3566395
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 19:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=; b=cDIbCNiS6dP5HmiW
	XGsHLi7AeEC/UrwdYjaJGuuGtJCMnSTGtLdEDBq2YuWzuo5j/wu421mPmq00oQjZ
	NYT1lopCc8K+c8GwVU7UlSLqQa2IlR3Be9vaNlvc6RbquAjYl9xzpQ1f+ymbYZc6
	Z665b1GKvKnnBgrYDqB/FDw2ntGKNaECD2AMjRVjnSFTlqaL3HHTB5HhtwJCXZN8
	xEPtEExfzUuRzzlSVX6HcTBv3JtwGH7uhVEKQZPRZ8F8j9qpwajV7Kw4DaQjAi8Q
	eNYeipXuCt9/8DDFv0zuwH/moY2RjkAfsdY2unYfAmzM7YMSPNnI6oIA/upHFoWD
	vNkulQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky82h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:59:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so13504848eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155186; x=1796759986; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=Al5WuugSLkmg/GHd0KN5Q+rMfIeIA/NAwc6CwYqnLBxt4+lV6o0TdsXKI+A5KLRZGu
         LqtipKwnIl6PaGTAtcCtz0ot6UYxH1ZdqnKiUMT73fcDSeHX8jRVOiVp2gYiC7tUcbr0
         vfKGosRwU5a0mEiZWueYNLV76xNwT/A/ZgU/KT8i/cvsbAbjLbd6AMU585cmX9VLAXWl
         bvwUdQecpVL2lyCNn7vkxObCQl3xuLXNdMK3/01q3Y4IcqUw/jBmkfT3ym5/vAd1lLau
         fhS3rS331nWCNy4MBr0MzWvr+k9chyKqV7jlTjrcmG0YW59xTidBKsfDglb+OaAVcPYV
         n4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155186; x=1796759986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=W2VjZBKiO5C0++4gjhtfV+kfACRN4o4BFFepDBidbmcf6162Ijel01VWRfHW+rOhif
         he2QQ8GQA3HlZOfn+K7e4gHuKGx73UHuKsBRSa5VNXM633NciUtANLZ62ghfjWYWoTv+
         laW+QB8W3+1SMQj70a6N74jSOiO0rZGnavUc77xJyqlOYLdYPh1xrJZpGyd6qjZZSpJ7
         ore+aXmJkuH2GLzKw7TwKM8sfCxAbMhnoXLRtBtkW0Sb/Z6wdJcqsz0MhQIpOTwcHbvw
         BxMVDOrN69kg6ja0K/AGqMJsgJ5NlfzJKhlJVVpwYSIz6rOLVy+4LipB3JEr02CXLnP1
         Ix/Q==
X-Forwarded-Encrypted: i=1; AL+hErGQ5+PHsAgbZdPdKqssAep8XPcj0UQhS09ZxOWGmKUh667VHD8iN0UPxVbFiHBeZ/C2mxnbt5mh1I3G@vger.kernel.org
X-Gm-Message-State: APuU4Z+1fQxEonZdez7+WMF7a/QE2idhBTVk4Ss4QvqWmO7MHp56LZVh
	Btmq8da6Q5HKszwfnDAQA3jctq+VFCbOc2JtEJqtdypVm/hVcXyi8PLMNeJdKLCyJb/XxMHdzVj
	tNkT92y4giGkpnigXCDtsUeZbOpUV9Mva1CnJe0Sl7qFP/Cq8MyQxPNyBYWKyu19D
X-Gm-Gg: AZFdTZfKxvnmnggDPO1Os7HQinAbfpbyWrIEJuDuXvQr6l4hwGizpm7fgjt9ViF29PM
	9OgCdd+Dajd0dAp3JbxNt3lzeixmPUghwssPapfBnXOoxOJ7swZWbaInozW3MPN563liE90VVd2
	U/q+xB6V6R4cBGNQsiP2SvsC2LHuWaCy8BX0quUOQzQBQSK1Urf/jTBeLnYIAyU7jAv3OlLhfBA
	eJcTZvgor4ZNatR+lmlxDOcru+bGZSK9SAHmaFQwgah64cZZ5w3UCP4M15AA9CsCU/hvqy/WvMa
	Mv9KjLY3cR0vw6JNsPUWJs2JLktHQnusy91TMEGpFcwfcw4tU+gR+bG4o/42Ww6+CFKPVLwyNFm
	g0tL/GMIZm3Eg01yXr7/FGmaz1Ku7T6AMd49tEvBQ7oRTMJRI5yu4+ySGmJ2bo6mbCOAEud8qSS
	FF//0=
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111205eec.17.1796155185502;
        Tue, 01 Dec 2026 11:59:45 -0800 (PST)
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111177eec.17.1796155184858;
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:11 +0530
Subject: [PATCH v2 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=1378;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ofEnJXk8zVv3rkhXQ1sEjBCLQV0XcK1Qk6iT0A2oP3A=;
 b=a+b6ij9oYtuD6pfJX17TDiis7TNOFyQYz4SGqY+BNk8pfJJqqhoi6IbQoORX4i2DErVTUsS2n
 fmb7iug6+WzBNeEzkaeqOfER4VuMbJsyOQg2EAKbhyKzFxxtOixmTzl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f2732 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX1/0r1lq3dK78
 Kwgv2dG31vkkBJjhVcHLxh6BJZYbzeh6fh1WPpl4zp/vORWSoaqMvPfn+zLevME565z4XH+/1CX
 24VxWSg1R55jBYIXkA0N9jcp3Wn1YUc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX/w39T0MM4EVy
 /0tMRWj2YjIvO97Hj3Hds99LkBixHQsFpJC0La/zs69TCADfR0pnrs/PxfGVmPklXPRLzDthCvV
 wWayerdpEb80w+nhQZSQzAmETpI7YPTUo/X6x012GFpgbxpvJsm6VALwy7lP0PYt3quPGtrenUj
 fDexalYZYoOUQ6nnQTfXYHIjw89vo9osrfCYZVA6bfs9iIUxNBOPWrr3JdSjy7Tt5VzhZpb4SCD
 IYDxq2c2p5bTxA7fpuiVwSXgX7aTSl8XMF9nnmnPBi7mFcrnsZA2ePnN84uQZNxGpIfBOJsPpEa
 4ZpXnY6Z8e/nj8mdQORASd7EQN20M7eWAJff+JZXDN0s+UBACeAc3LFxwNd0jPltAQRCYMJ7H8M
 WRYu1DCXreicJN8GoRb1ZzsLvC7vVQBxWAmQki5Qh/bS2BQGKcDugnMs4JF7fOnFuphBGQZ+OAN
 ZPwmSiDn2hFU2c+w2Jg==
X-Proofpoint-ORIG-GUID: erRG0MwGJOCkBjCiyRphHrixAU8m9KFf
X-Proofpoint-GUID: erRG0MwGJOCkBjCiyRphHrixAU8m9KFf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I have picked up the review tags from v1. Please let me know if you'd
like for me to drop them.
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

