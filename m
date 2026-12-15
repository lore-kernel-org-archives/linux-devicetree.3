Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360318;
	b=CZ/Gxlh3p9t6UsMj7v64E+Xl0UHfUTFIwCYPXmqmHJNRN+o5V2FB/4GqvnH0Q158XSor
	 nqtOBk9kN+GH4yAxpi0498uwmZ2qgj2+lAdpZWVlg6XqXkuLEBjc93U3e+lte7pX+y9nd
	 kLDLva7Pj2ObNu7aZq8ENgyiIVYk7z8LcqFcwTJoQNFWt2cmiLovnYMhFEnzj775l0UWy
	 r7iUZOzrWXLljAGFt6OkPNtyINJ9byzWZWsIdSCWJHgUAZ4JraZmgcehCMs2tE/Kgm8Ys
	 unVwpIFDm1z8FRC4/36WpjRQ2RQFSfUQNjXTEt1heLXZp6cCR6Us9lbz5QafasA0i9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=uaEITeAkDuwvSBaItlW/eYz5At9WeagGuJrlCbC12SVu2ibHIUl5xxWjOCg+3Z1zufsG
	 LGBI4hVCae1OQvhfPrFyUr6ujHzla0zBCLUgs0weZEL7XRX7p6CRxJbHKcbfev7D/+n6D
	 kWWgauoya1W2NvscjgycP0wbR0PlSnIYT49ls3x6nuoiUYJSWDptG4kYNpEhAtGUjwuhp
	 WZaI8JJyae3VNG5NnUFTp1eS54F0iCMRXul1LRmNu+bRLNi2r6R13cczM1p6VW8Vs18Ol
	 YkZ83Ma1izc6+a9n0cqn3YFPffi7zGyn1/AucraXSzZe1uUK/DVZJwPclcZNM4twK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E96606A33A
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E96606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKDk1406946
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=Jt7GyROe5LRT9ny7
	Su6VltpEHfyEIJRm54DENZxL7q6ZvP9+XBwuMreaNKkQlkPiHBMrg/AitqPkFtyZ
	Aw+XHOCoPFDXj1r8y+Y0zL7ELx/1INMRugjvYXzplNwtv1vnk0ckhrICTcN+0zAi
	u0FhXWqLjmulypQsSRylFJJSI3KbY/yBpntRhfbLorLqNcCulyongaZdlukdYdp+
	ToEi/LF+Mo7DwZQn6FM1Y21LNHsLnSrqFt90aYpVvgvVQUMLGcdZV7sD5n6GQmu6
	4KB9nNHdfoo0eMkb+h+sSkdoh9DywvmWHCGJzE4Z0oXq56YmxzgknGu+2DcHJizb
	13lFMQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bcw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e6eed6e76so26296821cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360316; x=1797965116; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=X7GzbOUwzFsu6AAiohERec3KivxzkEAIh00Z2X4cf0elUl6lkQmjpvYxlSc3ZO1hy9
         kLGjUd1Nwgh4EjsHHh/4pZ+X+BWUBznUX6G3kyhe+A/Up2/7gYX8H/jlKY046Op7vuyP
         IpcRMNKNplHPIK+vENMZAYws5zsok1tYKzHjxVVP260MRTDeXSWl6AzZkzpNVTi8gWBd
         KYMZNd1jMhFrFNAD8Mbwkoyc16wgmyrYYzDbuOLhMDQTjFuNXwmDkspzoWSsS/oxZ6RW
         TShtDOl5h+xXhInoDyPrO/u+i+RMf0S0feAHdvb1ckppUJ9G+KakDFcEAzO8n0JAX8dK
         HOGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360316; x=1797965116;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=aWam3QwGln/dtzqSs3D4A7/xxT0yLrA5atFWRt7AXa+Mzs37raJvs6gqfye1lVZxW3
         O1Kh0cLKgb18udjPeAxvy4DBKf6v85vGsg8KA/8hyiPXPfvadhhyKy+1jQqVT/WZzx0R
         vIfXvBGipG44IVb2skvZl6UxEQzutTtkdQWxuUpifdoksjcLWCh1VUMFT+ptPOFqFx3z
         E12xiTOZ/i+PEs3PUYLMW+lZHk8nVWPgWkwlFYFFEyN/kJq5pOMdhlrFr5kDOpmcVPGJ
         mzTlNjIzpQ/eWx2rikSQL7JPIfqL24bxIg8YtCr1D0yR58j/LsgW3qDZyep8qIWOwD8u
         o3dQ==
X-Forwarded-Encrypted: i=1; AL+hErH2T6EroppaXs5ozsf+uAJQx0Yy0Xo3/a8te8cTEMEyGLQj6Emweab43CiNjSqm+XNZcHQrRaTdLWiw@vger.kernel.org
X-Gm-Message-State: AB4q+uFUCvJukTp9DtAazFU2MzaOaUZCkCruPsaHWsT0FGcMa1OIKc1P
	n9/RyNKIDsU+CZAN0ka8izKoiYI6GTtARKkoSJK9L3QiNL0pwVS6O4aFe7Eg1+AKjMmcW6YygrL
	8QtrxNl/uZ03uC7viexSWZmUn5HlZRK5zU6bLpmJZ/xeMxRZ2I2QPD/Fd1F2oOFiX
X-Gm-Gg: AZFdTZep2iD4KW3ZfgbkVAgUjyjiyqcFdo63xMXntMlCODo6WWnraYILxttT4U6Nz0+
	fO2goP0OQYHVDx/FckOJ/wRS+wZNr+H70DJhG+TyImhmw1x/bgBtc0J9tICC+nZWB+j3V9mBIp+
	bGWMfar71XyghrkYYxTVz9Xj+lPu7RPAksbT9OYPNyK0qF2OfjSyxiIpNJTzjfqK01xsvuPQKpJ
	Am2a3qYUTBY5fx1b86Ifz0pU8seyAU+/BcMAn3ZBJHs8wJsYxAafAAin5kshmeI95RHxlC0L0UT
	xufpcYOr5d0dkmqcpX71HQJGbx1SWAA7PO2XBJQLQi4LOXIpqsAZ3h8oPw+wsEuSCf5rAFCkgWj
	AmWpSfOp43fwf9Z8EOFWFnPWewfE9Ir4DzSRdJnfUYhkVTZzBDW4chZeLIo0lE4iV0bAqM3ogSq
	r/stZZbHplqTar/fApQpJP8ctx4XotByJfVyf/hpLfbYYAIUssMRDdntLHbdANhDlmgka2eNsf
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3721651cf.58.1797360316079;
        Tue, 15 Dec 2026 10:45:16 -0800 (PST)
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3720951cf.58.1797360315460;
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:04 +0200
Subject: [PATCH v2 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
 as the ULPI child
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-1-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq14RBGSftMWRQIVOvqEfUklOEHBxqzzLxZt
 Fy3U2LYHpSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1XgPB/9T64/CDHiPYdyYLqOmiqBeM1qBMyRqL2kAYxpYznJ242q7G2tzLch6LvOSrHX5yFVxAE0
 QNlvQZ7kKlfXxBx+00aGM+/TTZty0s8KREsCO2JAOEN2LiT5VF6VdrT3aHEZgHpkpCvGuvlQtAQ
 SbQZDUqKDnB09gFbfn+LsoowAFs5wVs3/0JzJx2iuX56gHCVq821IyixFfZ6AxqroYtuYE2CszI
 xGet7N5K2t2ZD66uInBy02a+J+Qi1GqKAHSV8NOI2BgA0A+ya4aJiaBXyKJTAC8v+vE0a70X+gi
 iCF08J/sSw4dyi2M58PanoELTf0I0lERWcq2QK6S7ZSGAwjF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9PjQPI6h6Jq9
 OMcYjVoSRZj2FdM0qaziwa5gZJDjryun+ZAzDJY6vFPBkH7XxF0gg7UdTY2TApLG0udeeuw/iQ3
 gomKZSNVANBNikClS0isE3xK7z1efJDwHiBAg9dvkZlJEYP7sEQFsqVDNL19MIUQKcw7zADu6sJ
 YupmRgAHrQAh1YYl+Y6KqpAjXpT7I/vZL1undCf5+8mlkKkhZ8S9fg9eOsLCI7LKxWwRFyrRUCG
 UNUJR1gaAkegglzBsI/IuU43xgYGiBnp96HkNhL5J4Vjo1wpLmp4rzD/13IYusmdapui3Fp0KaO
 qXp77t/ieK6nipk0B0iecHM//zEEP6NOA4Eesg46L3udeYvDAJuHRpHV1o8ymU0FbINsDWxh94J
 qQTJXkqPRYY8GTukpRdHcLS799MlSTbMKllcBAIhb2dfYTHF49Rx0kCXeUuspNLXVp7gmC3yTKc
 M48FdrwcGUkIMYPkVVA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218abd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+w1oEuzT6WuN
 RUFqtanXVpoaFW3pDfyGHiTyf24ojWpXvSrAg9VgB3Z+zO7URYWRxSozQjdfzc/ralgyPoZ7Ob7
 4FZV9K+pndPfUzAddWDY9TpnurY2scc=
X-Proofpoint-ORIG-GUID: jgI2viKUWTJOQy5lSrj5ZK-sgVcyakic
X-Proofpoint-GUID: jgI2viKUWTJOQy5lSrj5ZK-sgVcyakic
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

The Qualcomm HSIC USB PHY (qcom,usb-hsic-phy.yaml) is a ULPI device: its
driver is a ulpi_driver, so the PHY node must be a child of the chipidea
controller's ulpi node. The ci-hdrc-usb2 schema however hard-codes the
ULPI phy child to the qcom,usb-hs-phy.yaml schema, so any HSIC
controller instance fails validation with bogus clock/reset/compatible
errors.

Allow the ULPI phy child node to match either the HS PHY or the HSIC
PHY schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 18f828e4d6df..54c8fd070b12 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -83,7 +83,9 @@ properties:
       "^phy(-[0-9])?$":
         description: The phy child node for Qcom chips.
         type: object
-        $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+        oneOf:
+          - $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+          - $ref: /schemas/phy/qcom,usb-hsic-phy.yaml
 
 required:
   - compatible

-- 
2.47.3

