Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429224;
	b=eBjsIvw0MnMcU3ihw8b3vU3xvw322CqZz9QL5UVHHeqemEG+RmCRWJr/XQzA+LzWVGob
	 ieCbIDqY5Ph3Sx/s05sC3z2qEWiS/IA3Blhd5tp7ivWS7ZGgMYlstiGoFTljWopUNajAE
	 ihjGWGUChwlPQhFuibGVwcD6aMzeEaw27aui/HxU1fMpkyaS3LTpIYhv6/U42HrzKnbqD
	 FK391kA4zB/KxyCsMhsO42kb7fy2vqIrPVrQqwhcqyJt1kHWrXbSL5oMcUgn06klcJMNG
	 B5M5MPli2N6M1QUWJU55EBPF9CItEM3hn0VZa8HksCqam4BnyX5PXgwZMwm5NaR8Jgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
	b=ehgFXZdXsrmiIhStXETdOh+3CZer88IeL8GP8mrhVMP9VbIbuhcWbzfX8JUmtcMFuc4G
	 mZ5xvcb18n+mhLBsZO7aU1NnCA06IEHiJON0VAG9Dhc7TqK5rkfVsbjr/QVx8rS/lFzPY
	 v3XYG9CaE4q27YvEIZUHl3Ds4XgWOCSvduexCTc4QPZg/nL3xQ0yk1l0oLCNExzj+5KN+
	 YlCwdcXbRDWgxibEZcXmlsVVvR4Y/bAoP00ss3zEYU5wkriXXGCehicL7PbHI+/z13zi5
	 BNbZt3A5Iv/1mdKEQ0+jsnl9qDFqqZVoEaU+INvtqCOf0F07dSVQJ6TDzNuAquQVrTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQHinHA1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7C6cZUD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F64606A32E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F64606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQHinHA1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7C6cZUD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMIw2030865
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=; b=MQHinHA1sHiqo8zc
	uVWnqth6Be+Pn531p05UxA+Tt074amNnlADRO0NnMcRbRmX4IK8SI8yt6JZG+JtG
	GiAEEGfotpmEharcZLPbXPKDIUDVLKSK2LjAYTHYEqgnDwmHTlqOvFbjY8CNRIJv
	H2K+6R4ZznxcyGW1HlhRKd4AprbfELBfBOVJVDE/wLE2NEn4KlsaeSHD+aKV5O5K
	Bqv3aW5t006pMjofq8h3Y4+rSSJYHVDmYbO0PP5y9tlZNZsW3nzcr8d1Cwn+90ZU
	Cvc5J71blU6yXyr5GJsO1EWGqqFND8wqlf9tjowwNLQIQkDavLgpSrgJWfB4vaNC
	dJcWKg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjrde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so5837001cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429222; x=1798034022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=Z7C6cZUDYD72Nm2rPc1zSbQCN7AfjpVJ9ieIMDbep8SrPR/oQFpMu24V1Bl/USK36C
         jQJTXahwGfcWhiyNNPPwwdJcaEvd0KbnyiVXGhvcCwJdwiWjWLlV+ouaaWy74Ow07iAO
         /E8wPqxEIczXhaU1il4u0M1FpGXlX31aPw1hXjIXj0E9JqlsTp4QWFiLHqxvrTLl0SAd
         6Y3wRIpSoWS5fcjv/9BrgHuqGJsOf0xItxigyXXVfQaJLdf3PNbEQWra2+4P7IJHRXEx
         EazmnxSRw6Nl6YzuOM4pGZt4d9DnnHgXVz0ddOPy8+AWvCvmkZgKUQGc2/fh5lgBj6Ua
         eWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429222; x=1798034022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=jTDkt+gFcGryHULf49iW3hudEy5vCfXSqhpPQQiKVGMvBqkmvmV9iOXsPoTEivO4PV
         7jFi2aOEDwn0op47H0zjq8Hq7qiGabRYo4KO07tkAs0WhaOIQd8L6gITbXjnlEdWw4PU
         HdM9nBcx7StNT9ibBbskNWTf7vYP0aW57kQLjMoW7Uw5VKgTCD7gh9k7JeHvz+cztd/P
         Xfr0plAbNqdJkeiMUmCrGNxLwEAXFcnG+G1/Zh06hLEZxEkiOQv14hTDene50bAGM1zm
         yCLRXd1CEzKnsXycNbySBGhjvw8Ixvk0BaPbDTGieGS66ws0p1m2zWQKq4KAMgW8YXnh
         BaWg==
X-Forwarded-Encrypted: i=1; AL+hErHRt1NLvozGJcPuL6M0o4J5HnwrH6J+tCphvzbGa1n1tPHnf++z9kfWl7chRzSL4CCj/0GOTcneTL5r@vger.kernel.org
X-Gm-Message-State: AB4q+uHWQTZA6uUfdQzZ3IkWF/pFejsi5aqDOLwrVNBQIy8fpIElLC/U
	cANoGR6bmDH0xwj4fpZmyECqgiX1WpXenUS/FZTTPoawyZFPrDDc21/JxNQ+7h1yAR2ZGgG5ilp
	UubqWEc927xzImQTSx+c1EIPBu8pxIcdU4ae3Uh/MyT85PSPC+VtivowLF6A3kzrx
X-Gm-Gg: AZFdTZe1y8oJSBaZclp4LqTRgpoLr10lF1XRmitGjlCYvNn9u/edUVA6Wrs09FxJMG0
	ouujJu+0tEWnoKQsFLCSJiQYruA591gZXdEPuu9N8tqNpOxwgGnll0thS7956IIDDEB1QSlrZFL
	6Cvj4FrUHGTdnLeeehSbp/exTRIWVSmFDTcUSf/WtbM8p/6G3zsLmtutXvTaNkaxN/FZmls8v2A
	KtdcgL+zGVVK5dyakZcMkNLARlaFxDTMRAcR/3E7jrBdxx/02EDdsxfkxBpokKNkOCiULlR+PF5
	XsXxEDadyYTYm25wqfyXDtgoLQYhu+tp8UhMLCmIJGUKQweiGFyqbRlO/Sbw5FXdQFkMiQ1Z247
	+HlDz4k4C/Siai2Qu/hLp6K8VkbXgRa6qliZ4mLR3aB7KBSrFSe5QgWLNDmtrc4fLnrh41sm2Ki
	AU9nk2vu8rTUiIrQRol9b14BwE6YbyrRnlA/pE8foeyOS4rKqNXgCrY7nxNE7vuGMnh/fHOtBQl
	g==
X-Received: by 2002:a05:622a:356:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5604604d972mr13065691cf.75.1797429221620;
        Wed, 16 Dec 2026 05:53:41 -0800 (PST)
X-Received: by 2002:a05:622a:356:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5604604d972mr13065161cf.75.1797429221071;
        Wed, 16 Dec 2026 05:53:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:15 +0100
Subject: [PATCH v4 7/7] arm64: dts: qcom: add devicetree for the Seca Ride
 Embedded board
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
Message-Id: <20261216-seca-base-dts-v4-7-2a286681f848@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5358;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh2hcEJfgkZ2T/b8kUQJ2iPkjfk5qJIeW0NZNZlln5k=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfTZIgi80RiKdI5jJyKvJZGG8PkPpeEuOyRz
 JIcs/foaVqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0wAKCRAFnS7L/zaE
 w5rjEAC5aodWEQ9fUyVI31Z4yEYKNwrVkCYZ14uSqvF5h2aN0E7prgMl5ssr19yzKcBucMUxJtD
 y24IERDC4FQYZXltYBnzQVLRRsoyYiNkyJW0qopNtieN8khj5dxCMabCnkQFf8HC0eADl+H8Zmq
 wQ5cLk5RdsAA8f1sBrN6NPb0FShgqdGAYHv0OXZ+RnbmtxADNkZQYF8nzeQpIg/YtO6GwKyY2RB
 jB6nljZCZvjXlkb22zvPEtvlGHqRbfxdhXqA0lk5R0Kyqj28SOVuRJBtpaCTPiNrtqotyPPeidG
 vd5ZL8cSGyr9pRLOcfHPCLttIgKb9ciRyruzCt2MJ3Uh2X1TOpTusP2jHc4vUsJVBoZstmI8/HE
 H3BKF/zPJRZfgM/14bhlYOmRQrnUZfzPP+syqw5wkdNkt/mxUc01HKZv24MU6uY1a1Dycs+HtAI
 JW24OYsC5uuzvWwsMmXjeGc1iMRjzk5ZAgyOD+K/EfSDj1E3UqZik3d74jHLghqy5rRERl5jcUB
 Pwf1JzGbsT00y7ewdV7V096FKG0WkPTWC4bL6osOLII7sR3CjWUlCTvUEWtK7TwaHpVbsYQczHP
 psYi/SQ57J4CfoNYVp+BoCS0qq0XZlUJgUCfVxEloYyLIKxeeNMcoGn/nKvumwSoVwGysI072FV
 CEpf0fc032Y2Mxg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 9e4U5pXWoWCG__OswvxcTBCVrZcp-qLa
X-Proofpoint-ORIG-GUID: 9e4U5pXWoWCG__OswvxcTBCVrZcp-qLa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXyCT2IGYVOflz
 varHkraeHqM3VSgMOC5ZJL9ihhpXn0Rg6FCuX9cpDAVxNgJbvdAfZQpkno9tQGslE7wi/xrgPWE
 xFdYFIO6hD5qAAsHr98vC9ncXHlI2Ec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX1lj8jDznk8z2
 pZ9Y9evbKFH9aCRdUZ598ZBmkakj2/SvR2QUg5gCI6NgY+vHKyhPNI/RbQ4qavxF80WchpXOTzZ
 TKzyy+99R9w9ebY9hCVqDTbrwT0tgLqHzGcYJN1+VjUrm1amPwxIiwM+PrpdA/oJlr6Hwjqat+0
 ix0HEAzCE72Iifu1k2b9qqo6AN5YH+jeaVA+JePh8NQD3ux1hAyINBXPIGt7db8BCSMJYvVfEg/
 gQs7r53pM+hdSfDOEov/qECGCgT2IJhxkXhrZL6sMWRQfJ1QhFGuHNyX21Gda814Nc2eV99O6qv
 6PLeAZwHTwnB+AvzUVKOG1SXmXx5RuV00GtF33n1mQiL8zRsa+4N4vhGMeOU7WYbYDQDBUQEe81
 g9t+i8OoNqe0IxBqrh+YddTqlUm75zupdNr3ltUqAZOImGOoKvwfEY0G4iIhjPkcm6fChh1RnlP
 SJCtlporFX/hRcdm/oQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2297e7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=pEJ3OFsa-j-fOqePj1EA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

Add the initial device tree for the Seca Ride Embedded board, the
non-SCMI variant of the Seca Automotive Ride board.

Enable the debug UART, UFS storage and describe the board regulators
supplied by the on-board PMICs.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |   1 +
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts | 163 ++++++++++++++++++++++++
 2 files changed, 164 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 994b8464ec64c7c92ae11e2b59fad9b07ecd7f43..a6ead942dcd5e5505bbe72832669d0b1581a24f8 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -433,6 +433,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
new file mode 100644
index 0000000000000000000000000000000000000000..7faeeb2eecb736bd3733c77ce84fcf83f4f28b36
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "seca-embedded.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride-embedded", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo_board: xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+
+		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK_A>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+	};
+
+	vreg_px11_1p25: regulator-px11-1p25 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_px11_1p25";
+		regulator-min-microvolt = <1250000>;
+		regulator-max-microvolt = <1250000>;
+		regulator-always-on;
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "H_E0";
+
+		vreg_l1h_0p9: ldo1 {
+			regulator-name = "vreg_l1h_0p9";
+			regulator-min-microvolt = <904000>;
+			regulator-max-microvolt = <904000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2h_1p2: ldo2 {
+			regulator-name = "vreg_l2h_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "I_E0";
+
+		vreg_l1i_0p9: ldo1 {
+			regulator-name = "vreg_l1i_0p9";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2i_1p2: ldo2 {
+			regulator-name = "vreg_l2i_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3i_2p5: ldo3 {
+			regulator-name = "vreg_l3i_2p5";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/seca/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&tcsrcc {
+	vdda-qref-1p2-supply = <&vreg_px11_1p25>;
+	vdda-qref0-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref1-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref2-0p9-supply = <&vreg_l1h_0p9>;
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 181 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l3i_2p5>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l2i_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1i_0p9>;
+	vdda-pll-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};

-- 
2.47.3

