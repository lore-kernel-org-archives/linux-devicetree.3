Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429209;
	b=vZDKYP9KRu8hGaMSBEHndH0rev9d8gCjnk3pYcc+sVe0ylaJcw/nlC2mi8i83XVOkg5a
	 xpbg8I55chjDgNwE2uZM4ozWuxMhCtod1MhLY6FfR+c4uORgJAC5uSmf6CKw/b05300dz
	 1akTHjJJGV3aPxpOVK7jVPSq2/eWqjbOgogAg7SMKOjo/pCMvOVjPjHKadpO/LAXX2dJu
	 VdMoGL+LaYGAQE1NiFJb6gwWbcjNVpYLfATYaOvIDes4CndaLr+qbxrEPDNZVzP3DAh1V
	 GxQ9pKJ8wF/oZLFQTdwcXCfOm+GpUYRFIJHqVQpau/HigLruhXtoVfmX38pEy1/isYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
	b=mTRQRuTopnzsJPuUVF4vt7JfPkvyqnDeqMuHbdTa+G24HH5UhLnflM3w5fsplyiAetHv
	 JByObJ3BMOmEBDEEX+0kuIpa9VOGkTi0lKzbUSStdit+OYqDk1qe9ius4TTioyhn6c4vK
	 Z9GyywcmtrQo/zlYnRjyaJLyZ2WOMe6LHwB15M7khtHBGsdU1ZUKAf83CvNG44O5JG7Jr
	 JN1E+tGD1PkNYWPZ0VjpMn+EtmGXqSkAhD1YKFBQp09NHrBB2M9W7qjsa8MqRYbMeB95L
	 B76NhmNtvhWjc4CGpQtHLNhUnxxUJ/Afo+aymCmi+dzVXauVof50bHueIhIjFs6J/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC0E606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKq91405473
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=; b=HlggfccUasHTGgpQ
	5ulCqJUQ2y4zwYcocvBzLXDCWQL8WWIvJRoa1NRtskvKdc+1hEUmMaNjIBOOCJrf
	W4QYI5JQ7qBG/aJagazafzQH7zE+cpysdxXxpXFk3HAMmVuHMLWrGVgUm/JQhgTk
	/3zgnSaMCTL0CUCsL5RwUOOd0v57o5INKJN52wlxMCVw8gtcXqwnRZLziwO39d+v
	3PIGHbZ37SGFe93k02Gb+f+YysOukM0E0onUcUDWa9qqCPYrYG5yyD/WtD8sT0mN
	HOTOqTDscT3+MzJ+jn3hehPPgmFv0UDn5dvJX4BevfYtihWmhF1hm+YU2jCWOMPn
	43u4tQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5c0sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so26012721cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429208; x=1798034008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=ilG72+086swX8Pk32bVkv0WoXJ978HizpUcx4LwnfYjv/Rj0Usg0VlWdOTrpgi4vGC
         Y/uZDtA9S+OVMe8gCF7T1u4pbCz2nF3e5SZ3eg9RI4EahB4fpeoDOJcvdUr8SfkXw+cO
         gtulW3d8R6HhoRYyeJ7fWVDqW+cWLgObPDd9S3B0BIfvZMvQxFosNeaZd58g0tHVifZE
         hnNOxA1zkS9YNKRlFoTj6zh4bctzG075e7zwow9BPMRvYBP7APOfVIB6CrMB5pOJ2koP
         vZIZPwfR6LUdVKJdwValfDYxmKdAKMgmI1PjvmwBPclOORmFfb9RUmlTc5TKJ0mDc8IU
         8Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429208; x=1798034008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=DtPYEV6T3eoUbY4zXRNghKDyMc6tjuaR35o4fqk8IBY72j2WVuro2nQoV9VH4hmila
         h9un7FQ6IDIJrMSzxnEZBOA628rrAI177AhUXXPK8ZlY+q1EU8O6ca90v8nsUENEaWkQ
         3mEWZqx28LsU0uxlgdyvex487nXaxocZ3rP3/TObmzeBd0F0s0dq7mRLjgc0gDGs5Dd2
         A/gfc0jrYKt60k3QJ8xNq9HsXT7ZxfwKHXw+fsn/nTYg7HN1D35D4yDHWO4sqrJAfTTe
         wfhvkTN94dwKuWFF6buGZOQi7BRGzwQmB0gA0uq0LQFNl4kZsXKdf92zebkGbVhvy3Bx
         jk5A==
X-Forwarded-Encrypted: i=1; AL+hErFhBYalqlIDIhhyaWjplXAiJFZ1y7qUY72xP6Zdvq2QAayLA6bl7RbL7TylZ4y+ZQGTZ89kmvI51upe@vger.kernel.org
X-Gm-Message-State: AB4q+uHPzIvCUmKsf0snJBcCBxXRo5gtxtSUt9vnyjGffaLE7x+TsUzg
	LfjowH0ZFXKv92FmSUB3mRJeLHomsoN0UouytizI9zlq7VZDESi41ZKqCDuOJpGfU/vVWWef1V4
	PEiu4TEMS2dgxDEomo0SwX2UAp9GCqydbBT6SV7qpoHGT4dd+gCaZ7BT3fEvKAbJv4xKx3l/T
X-Gm-Gg: AZFdTZdr2CQ63sPhro16PR2Jlgb7esUEsPM/gwiEqaR0thBfT7m7mzG6DDvbsbvrtSq
	NpMYs6imezOAnQh1j/ofd/7J7bE32aqRql68hTUqLylkQoEWT/FcVHCRyhF0kwKMv6/Top8g1W0
	Se503dVg/6yI9n5z952j4uHEteJkKA7VJ+KsiYgCuuR1oP+DZY/XyCat6OQJcyEMKT9qK2esG+D
	Fk3oOqTGU+ONkakwsATO0nnsqlCvt14/KpnMSwjw2P1/DH2e71Ey/Nl8xN6DA6YZihspLZI1Wne
	+aZxRthyeVfMV5EPB1OnldGE5iP+Z77uVHJmXUADLHFZp9ODdY3SoxXw1CNsUDixwhPGkeK/SNJ
	C3ra7R6NeDnY9MiGXiAZrn6GNaXo5UzqtsOEYGWYiJcGU6THFhndTjnYp0ZyNcEcX+vDxv2Bra4
	oWynNLmoBI/zYgS8zUbzxQG2Bf+Wqx0rAiJqgWWYjeZERjQkDbDWDoTG3HKoVGK7d8OBfkgNBmq
	w==
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43615031cf.42.1797429207831;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43614491cf.42.1797429207224;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:09 +0100
Subject: [PATCH v4 1/7] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261216-seca-base-dts-v4-1-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1799;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vL+sZmlm9BcJgGS14cozkrZzkCQXR/ZvwXCxgz7k0Hw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSvB4z3g1jd1b5lWBz1u8XI1abUT/Tvkb3S
 XZmQ4zSk0WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w1hQD/4vDR6Cq/hUgovMY3ESO3jd7DuizyjEgEHQlfyZjgPYwLNgHzxVSwRX4tnb+Dcfshynv7Y
 9c+1PPmL1OS7ENEVtOHCfd1VjIaCuDfu4YqT33nR6nzimJf8GlNMHJKhWSFzIma8v2aZYZDcJrd
 /cRy31/MvtzDBvVHfzCp98aOD6iGRWmiTK9ti/EqpMGzuiegYrWL2KfJVPV9Ia0yQXA7MFor71t
 +woidvOT4LskAZF5T8zVCKvN2ym5yGZ94dYHf/NKkPnT+SriqmZYlqSi3YD0UyNXmUl/OJ8o863
 G9FIj/clOZOFEsdBrpxpaNWfmygPxBkQiz2jr6FAL+GnJ8rhJ209j4yzjPi+GPsFe6ulnm28Btf
 6UY8wh3/Zj1acUzy8jsZX+8chIHtMxNRqa4c12BXkcedBD65JB99+V73bNq4HQhKI3FFFvS1haF
 9S8ScMzf8yLauvfS83yNvSvRMkrgSe31/K0mAGG0cAF7TCFbn2jQBBvmAwUyhlVD0q5VadNDBsf
 0ESNyGRQphBldp7uJY/dDDsUmCxKR5UTxJ2H0//OQXgWogbMfFhjCk8xNUFCLyFdsC9phnhrWpl
 mAvpsAdhTKlhGJyaDOCDBbs+LKSnqssF+PJsljoPLKuFNIOCsWGCtNRi/923/pr3v7yWqurk/7r
 vjb6d43cs/EFBEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXwewvPyl8TZgf
 SUC46ghdSz1iulhDmo96hFqbaS19Qi6bGVUEYA4N6cOZPnGnG9YQJSXNy2rcaWsYSNmHqAWJqUy
 NYzm58TKDdKDK3Q5PsFNvB/l1VuA40M=
X-Proofpoint-GUID: MHrwmvGqm7RGZfBJOZl-QA2-D-2KagUh
X-Proofpoint-ORIG-GUID: MHrwmvGqm7RGZfBJOZl-QA2-D-2KagUh
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2297d8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX3ZhVQE+zr1FU
 OlHmHUVS2jSeExd6LTNYGwhwhBPrL1NptogaB3Cr6U7p38Z/vyQtwTX7BAp5jKepzG4RtbIxN3Y
 ZMHE+CKME04A6ALlzd8KfrXrfTQfanST755FUI2AVw/RiiaLrXuv3SjRjF3kwmdI2mLZywrBbsl
 MdSIYAme7Udu+nq4mNw3tw85w9EcL8TmubBHA6Sr7sn5ER9lkd+41dXgmDEn9238jSPUKhdIW7b
 +Oli9C7Tnruuf5r50X5fxzb4iJznSVOVR6HnWon78lK4cocyjbveI7AnDv2wJdlCa7LyvvcBVBf
 YEu3tScTVibBVaDm8tus+kcEFvlDGLbzh/xrIeZw8JnU7lYzxQkUpG02cBRfmQxtp0riLjnSkCk
 9rGzP4IWCQq64CgCrWtav93mNWijkfZb3TWpapxS9XqM4hMoZgLz5k0G1iX/hZGFJGO3kpUQMkh
 25RbgM3hHONh/EKfEJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

