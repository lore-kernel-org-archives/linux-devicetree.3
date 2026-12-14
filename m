Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262961;
	b=M1dZV5DFUGf9h4WZRWITZ8WZn5zpih701DNLtCLFRH3Z/afSN329mBB2r5j49bt++42+
	 tYK43TyxxN/Myb2rQ7U690VExpxEC6yyNd+WN0UC4utt4paoArkb/V63r6x+Lz2DJes1X
	 SPL7SNSWhCt0knLz+9KQ7G7Wf8pYSnBUVJB+cF4fzTrXcg8RsgCitHJawkDJLjTCtY3yj
	 empqKB9PJbVEMhm34Pv87spwC8JPJ10nV5A3RK+ZUO7Jwo3FhZDOiPpgfTQD+p+zvCFzL
	 nqL23dL3PVk7tig9tQrRq5h+xBRJSttUpvUerOgmoH/j0tOsF6s1rLPZ5SGoOghU1bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
	b=Kx2K0UxrXoSO4vE6JW+D31t97LZDx3fb8KSy/l8ki9EQHbvOYsCbXgexfTQc5qRW2mZo
	 iBMKfLxRb3/ILWOMAH92gMYe82aHZE2b5NHwnltV5YNS6eRB5CjrE1gYrMYtTadi1gRGR
	 ZGYHHJ7mn61vWwfF9ZVdrgM4RinRdSGQYPyPQklTPDYtaFrfqSaohdYURjLCiauPVJfdC
	 VKdcPtH+Z3jPeWaRLBrMB3xk6vUc0hELxpzZbkrCOPK3zbDhN76pz7F57phf+wzBEB+rF
	 6d8zbWHvi1kkxyIZmsBOj++z/f3V1afrciLoCx9mLnSlTANW9Dbw1mjU2eTW32d6K7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMwdiFWm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpg7DzEW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1501F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1501F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMwdiFWm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpg7DzEW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjocK1411701
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=X7tWRlNHDmfn69lUH/wo8v
	9fVKCcd91eTy9Ww/liaFc=; b=OMwdiFWmfLnKuJ5SY/3wa7oiM6SmIV7CFjsWYE
	LlmO00ujnOf30PJkZ9ca9+cAAkqZe4lCuhyinrZIeW4y5Vd3iZKNJTANLhe9xISH
	NWb+UhL9W+2BPnE2gecaoYPGRjVFyoEoJmMtF6rugotmfNbXzDGEZ3f15m+Z6yui
	5XTP+LyrdCk+rr9DHb/eiFmteslrFArVf6yfLRW0+5XNpd3epO018XVVSMgtKgC+
	KSPUSMTZUr0cx50wJJUvnxmBSQkoxLKNSfrZoS5SkYr4YTXvM+vExXhekQEULIgK
	FkQufPmm88NaHTAnW/0Oitxc5TBnzLp+ei61BDQ8djzMn1eg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs1w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:42:40 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9806756ea40so2812265241.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262959; x=1797867759; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
        b=Vpg7DzEWsxuyBywGQWgitrbNyVOQZ3kiAYTa8HCCNgTi2jc0GtNvOXI3yCcJaDtl/h
         aSV4JRvkEuDF9zuKxknggUojemkvJFBhPyfGclBPZ5AS/EcGpigIotlDl3p8o6Ri+uyc
         EkNkXDvWNUFSCH11tGoNb1xC5tAU9GdKeKtfZdCatCQ5QmYO/MGHTj8nMSAJdT8IrIbt
         UYmnYOOlitEdjGEVeaBmS/CXJwadmD817QUklwqv8+6JCaxrmzpq9RnVKJiMy6CrMSqD
         j9P57JmqmCyNyc05ZwAty/N4Gjb1nCTajVljQUCBROjsPjzaPHWC5dtyoFG0N5M/EFYw
         nt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262959; x=1797867759;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
        b=2NhqAYS75Gm1xj5hHPJaN9aD9Oj9CPcyx25P+xCi6Egz2TxupH/3ON4s31L9XjXCmH
         v7nYBOs3YlCNNdGkidGKg5/kQGlZxs/z4Qddw+LT+7G19D975S6n4yIWI6NTlOEYqKUb
         tWG7CIkczdHAHUsj3qDGkJ0OUAO/Qfy/7PgY2HImSSL3RyemkyTTR235DtDcZ64Y8aQJ
         QC3JeopA0UJjnCNjWeaRd57nRfWHYPoBgfI9SHOoZ/L8r//WujhgCKkEZdZxiz88nr9z
         tht6zZ8sLytWVfdZDWoJl17n0BR6nNC7uELaOvgZF09vDuSBLO+TSvd5oCziCfTnujKA
         Qoqg==
X-Forwarded-Encrypted: i=1; AL+hErF9GfZ3raFl/pfg6lLQa1sW5g2RCMucPTaWo5pVnIm9ichpAvx562GEzKioz48Ce1FwiYT7NHmSHdbm@vger.kernel.org
X-Gm-Message-State: AB4q+uG2sPX4+T9fhcK/PXjX+cZXXU3PprSQfnuGN+OY5+F1Zzk4eg6S
	EmSybDGPlhFaBX6kljsVjo0lNjA15Fyn50nHt+MmjCC2vGggJDGJakYD7NQ0zMd4AoECWTY4w+T
	w4c0aRjBc3YYPLoM9GUT1WEtNiHdfhlz7d6QkOPoivMClCTV3bC7AiY99k3sLaZVa
X-Gm-Gg: AZFdTZeqiaI+snqf1gJ7BP5xcCgTnAKFkJjPYRc9/yx8Nrpj9Bf6w+OVBIUHsWK2nMt
	FcNoOx9xsGOmjDJpoT5OzWINkDZuSYMVlBlTB9+fJi0y+8r81Cm3xwTvqE0E7dWU3Wwqnc8paCA
	UrB6WUi7dw4sVyhJJQB+dUYXYzVXqfLxN5TS/gTWIgZjx2ylHyElxbDnNerdeuGnfJX8xwhJdT+
	iMHrYY/filsIReEQTo5dkrcSdrsXmQNwvMtyXVuTntoGwblYptRUw+A0yY2WkkBnL+AiY791dkO
	P4P7eH60LbvqHlVbHrZCmKGty4443ZGMJeZ8nb3U+nqFV7XWh1CYjVlWoofTNqAZnQ5cix+tJZ5
	003VbddpRChjjN76Qc7MccYdDntqUF8k7A1gs+Ei2Ck2cycRPJcNOI3mT3LtDIq+Ly9qLt56csf
	PBu59BI7Y4Dd8Xtaiin5f+euW6D15gwYA0Sbu/dTaIz9DmN1HsUb6rWkzk1RYa2LSFxKF955JTm
	w==
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id ada2fe7eead31-7db8e1dc4eamr3509152137.26.1797262959299;
        Mon, 14 Dec 2026 07:42:39 -0800 (PST)
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id ada2fe7eead31-7db8e1dc4eamr3509126137.26.1797262958859;
        Mon, 14 Dec 2026 07:42:38 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1747629f8f.19.2026.12.14.07.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:42:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:42:36 +0100
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: document the Seca
 compatible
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
Message-Id: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGsOIGsC/x3MQQqAIBBA0avIrBNUMqGrRAsZx5qNiRMRRHdPW
 r7F/w8INSaBWT3Q6GLho3TYQQHusWykOXWDM26yzo5aCKPOUc5WUWPymHLwwSQHPamNMt//bln
 f9wNTv8PUXgAAAA==
X-Change-ID: 20261214-seca-fastrpc-cd5cdf7570d2
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1239;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=WaM0NlwSOuxjx7yQb40cKjhQupHohVxcEJxj3LGEaoY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA5tJq297m6T1Lnb4cxGmwB9HOsS+XaMJhCHM
 NwTC2sDy/mJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAObQAKCRAFnS7L/zaE
 wxa1D/9BazDcDTF1vMeyUlDqBFgErRGwMXDDEo8qAwM+h+TxOIsqRvwSifcEyWKfHBJTZZyiEwx
 CKQz909QKkcfkcuO9fZw1Q1XAXRwGuTGm1fl0/yuHwRcCHlG75AdvGlcZEEeUuDmLsw4y/+NcPW
 OY8fbpTX/48RA5EOAOPMhx2qTqy14UXJlXcqedKq8BpMfa+DbKBqPdeg8kL4/leDwHbvZxY4+Uv
 hkTcvgFzSaF6+06yqE0nOo33YZ4DfW6+QmoS2tXabRoqEI73rWxbvb/usnUVmICKY7qJjnKM9zH
 hj3TUrzJZpVVI8h4UEUV0YLiDN8xDBVmeiuvGR72jp1jcg5u7gVzUxPSLMxS4CA4HT8pk76P/UQ
 HpE8Xq+e3JSOQGS829tFyFCzCejEwjPou662H8owTHUZgedbr/IIJUWPULbUuuiDwJjkmOHwvQP
 aVbKpEHOn0RV6TkI0wIhCGzRJgWbwplDnYaLVouF+X18hTDgTZLy9MvAb9Wo+J3CseXbCY0dFZC
 60TZjkU74xanHTptNTKerkJY+6v8WFtO0zMRHMt+d1DcD3ptMaQL/XGma1tzl4j3v/zhjH7uGBO
 2DuRtRR69STMPSFVp48SNmMe/yyoPPQugogPa913CXwB1ExMkJjPIW5TZDm5Y4R8hdpmJFnXPIx
 wnd11LHd3fQ1/NA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9NEGqCZ1v6TZ
 d+ONBmfcn7yYn8eeFqkF8wQcMqXmWS4Yhwe6Xc13xkSo4tzTXZdTjgrhPBa3HPvCayQkBFJPT5v
 gbjc/kz3SpdI1P1mCIhl2CzxKSvaOfQ7PGej/emHzj0QiT0LANFyeJEUSJ0islpeyZ0yl5LtasY
 RgGodD1OJpHzdHKFAlz6prBrqaAY0/QPh8zXeajCHzL/eeDeqvlHWV9PCZ0UNXj6g/J6mhMAJZr
 6DXtyYFzHBa/rChJiMDHiPPZ/A8YmaCwbkHecRupm/23uwICw4cLaYYtUOMNuWzS+En7pSq5wr8
 OHUfc7ep2V64kYkOGD7MK1Esslte/mSNIEu3VXmyAhfGn8wFycXzzANPjoe9Gf7YGljsz4aiEIQ
 clBWeJmX97vfbugZT4Bw0yX71n3cYcLLJiXVS2TVn9xqBMDYyMzeaT8RdovMJjLbitk8KacC8Sb
 G+FW+mRkcL6EwLlv3cw==
X-Proofpoint-GUID: Pq7aA3sriWt7GT_kQdK6WreNamg_hCMi
X-Proofpoint-ORIG-GUID: Pq7aA3sriWt7GT_kQdK6WreNamg_hCMi
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200e70 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VrhwwvcxYFQpEoXUakcA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX3OO9iFIzkP+5
 z1iRJ2LXI7NWNLjHpDPwjmTVIdNP5W7BELFWrLIp1O0LP+J34YyY3gASQqjOaXI+rKo/tTXD/jy
 EwsgC1BkFnyt/wh9l93yS23TyoGtodg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The Seca compute DSPs expose a FastRPC channel compatible with the one
on Kaanapali, same as Nord.

Add qcom,seca-fastrpc with the Kaanapali fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6db0e95475dba3a8fb4bdccedfa4ea2d4a5ccabf..2af5dd29f57ebc6961e4505ce25da3249a0d7c4b 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -28,6 +28,7 @@ properties:
               - qcom,hawi-fastrpc
               - qcom,maili-fastrpc
               - qcom,nord-fastrpc
+              - qcom,seca-fastrpc
           - const: qcom,kaanapali-fastrpc
 
   label:

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-fastrpc-cd5cdf7570d2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

