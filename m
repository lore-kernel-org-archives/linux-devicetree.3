Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258595;
	b=mLzkdN3qGDl8j8Y1hdBz2SEhAD8xHfZdHm24EoA6LlQG9L024G9X0RIZCMu3j7DrCNah
	 iVzDm+qPxIqt+x7VUhOJkMafoZUHZWxbtsiZ0LEzQJGI8MmLsTkSKmDZWWC4zQnl+M2Y3
	 XpcjXKbLPGPi88BAG9xJIsPBTVhKp6KATimv+9kWrgXMBUAVzU8MjFScp3g6Bd224YV9J
	 Imshpb72oOONrCF8t37e0R8czmxWdkYXvceR9ManGmYA4y2iwIDverq+Fg1CZGRtCFtZh
	 d9yGJbG+M1LCkYM966p/tWe0DzxlQl8MozNXm6MDoDHNNJfY9uNwWjQo/+ETqnE+tQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
	b=SvqAaZ8V6PrU9uyrUjECHAPa07cysSpqylbyp01+rYk3R8ZHSuNr3gGNOt2rOu6/WvmT
	 M2pRsM82aiT5TYX0cZgnV6Z5sfC7zL5BVIgOb4osquOVwiNdUlK0pVxjMv72rngjbStRC
	 tmHnBCuHPthBOGzJnBKGJKdeJTUkZY4+irEfwXfouD28ykxYQybrx9LMXZy8Tu0Az0PQ5
	 2BmTr3+6zYxBg/we7V+mAqiUqrHHLGGo09GDdVHjpf2Zq5BlIVO6D5wdgBkkwcyt31O7f
	 FLpaV0Mg42K7ceJRQrKrpiIGiyxszmqiuQqfOpAyZOpI0Stxkcr7Qr+zStNGhvRJLEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86559606A33B
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86559606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjpHH2324197
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=; b=RZlscDcEmIFDoJXP
	vx5f9Oxbeebeb4BPu25iJUgexcJ37iWwXhYJimSlht3upCc5Uohhds5jpDCT7YhX
	TN5oxown+t06M+stUqQ8ujleAv2B78bw55C5cDboyuG4Fkv080EzRnpzqhf7RNXo
	8R8I9xdK4zKLvYXdlhvf9yz+tQoKDPg/2SYJNQkSaRp9EzOJMRpZiyzOSX77d/fH
	xxQkkHTb5swZSMAbKEl/DcD4ckEMcIeZsdsXr6YZ3Ow7t84WJt/2c+ZkEwlqQ6Br
	/ojNhN3ANCd7N4jI4XGKzRU+cgvfhp/BcjFJWdDAvaS9o7wp50nZTk7lDCQy2ZRM
	smcKOg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1cpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:29:54 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc3a482af7so2820200137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258594; x=1797863394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=ZAzBsjM5yTmN143IJkMPqYwLe6CsLoIVlUaOZ719gAqbKf95JMBQ+P8H6UhRNO67X2
         JOL9ZNCWCmi3uOrwYpG2cKvpJvPviWO1f22eYdboGAvK0smlZyTEkw7HuLHi4lhLKEFb
         NkrrWjU6ykfPbN67SynuO6gtepZgcjIWkuJ/TO2O3CyAvgO91FTHgLwcJUl0Ox7dNpSy
         p1sI+xk7hv5t/5FmM+pDfz13hDHE/yNE9bGqUY1q7soM4CxHHSokWDIdZqbKbhhPXZh2
         E1OxXEn56YG196242E7sqNwPS/wMiKmfhSgpqXy8kQRxAfV15NhTP3NrYdSjrcNLF1rV
         SSiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258594; x=1797863394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=njHbDEXDr0ukhjEHaDyGujwFU+4FYlEk0XvUA+InVA7mKZsO6IGkiQFkzzMvA206gV
         HZbWCRd8La15tnG+0kCH2QHvpJWvXr0AAI20dKbaYhKYIvjbzQ2kNBD6i/W/5zn2pGBe
         D2wqGE+71+QF0tQPix7mmy0Q/J83VZFCSZeKC9GzV6Q3wuoae5qJ3IoHRT6sCfnYb9ei
         ASm6CrqJKzmIWyYox84TRaQkNyfthhhW/ra/l45ykSjCAQ3r2LNNLt3T6EZ6wtdNuJpb
         hwpV9xumdfSLJ7fg7naYEuz2gYlIsZPshZQt4PkbCoGum7nWb7Lb5Jn9WJKDFm1HaG23
         xDlA==
X-Forwarded-Encrypted: i=1; AL+hErE6n046oKL6dM7acCdJ2LRjRJDrogGkF0X8BcegHM6cI3mjcsT96XUC80dDucK5e/EwN7ZIRl25alsI@vger.kernel.org
X-Gm-Message-State: AB4q+uEZDoCnRLI0CEMrIdgptK/XrPlSe5/drxbrwqilfO4MDYgrIlUj
	YGVpSTx6NtlbMllOfieeWtDAb2v+0FC2hd47y6c4x0UESwuinmFRBBI3+W7yeDD89K+X2AhWD0K
	hwoc7OGGIxNe5USXmJxi6qRZYgbba6hgvc5WJr30EgNnoYd/wvuoZo8ofVOvFgjdW6CoVH1qE
X-Gm-Gg: AZFdTZfkZ06IMS3XX4cbnzdbT7anomeUPbB792q6xIFsL5dK/oXxwTmPSRA0PurJL0i
	rDVx9LeuVdm1Hk5URZkDhFhtS8WVXi5Pjfqic8766yWrXmXGf5YtD6/0XCXyzWea32UJlIdu1tj
	VOPWgMhDnEluR/ZwJgF9uiqpW2vID2tgzl/5otH0iI9Pca0npZuqnV6OR/ieHV1eN8mgDL1Y5R3
	2L5BvR3+jI7s8bB9EbUSsORh7FDl+8tGyWI+yRsi7a++lEZcGuB2o4J+6+JICNX/XtjEFknwTyj
	fLrN0/xZKZaR6UUSZJnJgtUM4lwctYvY5P3zLtx2FGqeOSjedQatJqkyN+2JV+IJAkqwSVILAcf
	3BmOXn9+BfbVi4X2s/WrysKS6TKbj1bHZulV5hlTl2Y0e2ZJSh+DVnhiGZOroWVmZGYyVy1ulJ1
	oYEAJz3nXkGAcf
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217054137.5.1797258593879;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217042137.5.1797258593454;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:39 +0100
Subject: [PATCH v3 5/7] arm64: dts: qcom: add devicetree for the Seca Ride
 board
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
Message-Id: <20261214-seca-base-dts-v3-5-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=/hCkwb8s2/tgeSHDmBL7MEynlzCliVwqFzBMvx/ghcM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1WQq5aGBBg2EhkSDf/ougD9Hd3CNqe095M/
 HXXmJWCmaaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VgAKCRAFnS7L/zaE
 wxAkEAC5xlalIx7tSFu2VbCSdO68d4oupt+L/W0+O+AnaZUGU8MS0fVI0f2C1EV3KVSE2e4vfCf
 pFsox9SztLMe/kRiQxuAn6kyyDwlkuCiLvbAr2axgBf2e9pstc7bJ4PrSU1IU3YjneEefK9lxZ/
 E0VJ2Alpvz8/HtTPeEbPrMZW3rFIFuat2nhS35M4vIJodqpnZ2DjXH3psr5AXaI4U7yFbwaujAv
 NKZ1bI5SKKuQK1v6/p+Q+Aan0Bmk28XSVfa6Bkxv/3307szPTPGo5n/7jRCEIDdaQg3sUKg5xqt
 GbarT4pfESPoSBHaZZW653GJfCODmr8kIou87ZdQ4YhwyDrCcji7lhAZb8N15xzjrV56DaFDHuz
 cgPQX46wBnCOC86z+FGhwgTiRTC1sBVRty2otGCqI/cFJdjKb3InTv2QfkIaPoyAZL9DiKfKI9k
 0UtRbuLpyzg8JYA131hzIV8zsSdu/fJMJzlOzZdACXZlhiew0Je7MRE5e6QHtY+jzvqvR2tNuoD
 l7Qd1AqsUZZ/nJVdrGqBifnITBjqa7hBOT48fYNPLapXyIycz8TGafEZHrsEFumu6hI34QTQ1tZ
 HQaexCF6+2fIhbLNQd/QIsD77bkNolIZcAtIGOcX7YZ9Z6EKjnzROBxs6Ppgmwi1eLYpWbxiikJ
 TWsSyNdDpHAefow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: mUos-1Uc0UtBRuek1zmlXpsD8ceQJn2t
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ffd62 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=38vRfsrft_IH3SeDPnYA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: mUos-1Uc0UtBRuek1zmlXpsD8ceQJn2t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX6BfUlpg8zyd9
 xg3OE8hh6sereAQV7a2xI2bJbZeY450Ivbe6PerAOfIbXe4ElZlBw4P1xPYRn0odQU7TbXmTYgo
 KdZVb533f8EXAOe9Iy0Gq0P+CfAQbtB2o6vV64W3yoTzRvdDjCRJb38WUjjMX93tRdb0GqKgaCn
 8lnlJV7nvNSQeUgIdnZXR5FQ/STbSzp/lDk73tSulTDQzZaxl4bCYDAZFv8+0TTztbb1OHl86iP
 w8hZdga5MqLESwyoPAmLvDTsGrPiuNqlxr7c3/WJUUtVO+0+srvoiLW0q8Gh1hbrdHXsT+aCVox
 i9ubdHWzvpd4aZAHp4BAjz1ougTuZb0sVIxeXe4ypEP3anfeM0A7xj/+zWgoVWDQOsPsj6hWYC7
 tha8Ca9dNMsFJ1qUOfsYV2LyVUCpPdjj0Pq2bNm44rXzK7wE1GQ1yW2PVbSxaYWcuwOXJ+tro89
 xUSnnie8pAR7CC0Bk9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXyswo5P78X35W
 uPZmBWW2MHvDBIo3SJMCxvNDkoVGFIaso28QS4Zc4gSbO/iYbgwiC6JrYabbt1Vlw9IdMfxzkRo
 q2xqIGHlXoUZIIHAY2LpGNqXuLDuk9M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add initial devicetree for the Seca Ride board, built on the Seca GearVM
variant. Configure UART15 as the primary console and enable I2C18, SPI16
and UFS storage.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile      |  1 +
 arch/arm64/boot/dts/qcom/seca-ride.dts | 69 ++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..994b8464ec64c7c92ae11e2b59fad9b07ecd7f43 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -432,6 +432,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-huawei-matebook-e-2019.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride.dts b/arch/arm64/boot/dts/qcom/seca-ride.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2a7d85a44d392c6969bd59d99f567c443e70cd3d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride.dts
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "seca-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride", "qcom,seca";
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
+		xo-board-clk {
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
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.47.3

