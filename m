Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263026;
	b=POdtzsyAnEQ2sYRpLqCx8W2tneUUdkr/ySCP0qys7YTDS9FxUYFuJyTTfhnQSY1F2xhr
	 v7UcUokn55iR7BdN2AzwukZ5ubsxIH8wkKqCZ/RxNEnY0apL7GxL2WdU+w2Nzm6lqC1rg
	 bfIUdpyxfO7FaAqgIjFxZQdoBvzjzh2U+Hrw/k0Z745wkdN1qik+vfAUK+/UTVvb2a7SL
	 UV8l6WAssZcMC9vl5gE+9+G9RLkftRgDIvoArCOc6sdCQmYx6ileFKp15UOzMfKw9KWjk
	 nYIqp2lC7gd0BASAPR3i9EpSP1A69yI2apbCNdRUiP8pr5NLJIPAmK8byITcU6bHdxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
	b=zQX3RY8FgDAQQUpoSKLBkJdgs5vgIper1WC7EeWDx5NeCROQvqBd3+7rGZLTC7+qgUoX
	 QwXndxLlBynZo1oq6G5SQ909gvfXTWLR8MwHzYxPmuOwODO+DEiEJiUtLmtmx4oHrFttN
	 8qA05UWebKDptgeR5fEyR32dvWb39S6YBWDIDV4HOd9X8Q/GhBZZ/P48vttQR/LLmkEX5
	 74Wl+Siobj772o3RhJZ4S5U2iU4nQ5V+ymOAm6u7h8QIdGtEgzekpR2uylsxYTUPMeX24
	 dOHs5aimCWvIeJg+3n77ArAWrBuoL7SQq1q7yyLBENJdNy3l6eP6N46PS2KbPWb8DNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D62606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrdI3671822
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=A+/3UqgjR2SBTe5WWFmoIJ
	p0acWVV7/O/RypnFDhA+o=; b=gVWKWncPMeq30pqbr5et6RpH0kvkumAjz/R8n/
	twgnM2GWwOktsqdl9b5a8An+XFoOtkTsQgVc1A5a1PeOx8wc/W+m9QuGAWgjX2r/
	uD/0YfUdtuwyUsCF0MlnYY8zHOukNzORPD3ac6lLHBuhFUruEm1B9vWutoju3A7y
	QRapn+DbCgkVK22kAmQ6GovVsiUtcYC1ZFZdWa01L+TXTpkxpx13WqYVSdSx8Di2
	O1y+as016WfQ/sXgjCuslRybVicsSUqVSMa0BKgJqdriqmC0kT1e5TbksuA5Y2wE
	BkridtlmWxWBIAn7EQrUCc6dCKLfDoUUj2tR9M1kRVmo/e3A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks3vt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:43:44 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso306157137.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263024; x=1797867824; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=UtCKnXXTaBawcY1ehYDPXOs4BTwaxNQ9E47robMmoi/hpem+2lXLcHNDwVM/107CWl
         jTFT6npE3j/veWUdX0NMg+PvWwRlXhorFgEntDO/xw2oroUd6R7iwWFTyVAc4k4ZNTXR
         sZ5xYSqOT4kDT8D8IibKrWE+VzPRXfRa9SqbkJU0rtYtIZTBGA3lYkI3101BijjbWfS4
         X3mnZVziaV47dzYICMi/zB83YW+L4mCdrr75m5dfLQbfW8CE0qCoWUpo1WuFwr3hy5y9
         z9UhbKQcegSXat3j21zYyGZSk+CspVoDZ4wBEUMK8URRIEbwI3SJM9XNBPRsMv4LZ1+/
         2XrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263024; x=1797867824;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=Hx5p+6LYUGLHpQ4K5xNCdAlETQiIsVJFYPpFG/xQjFRvjmAUG2qs9mW0Jztpdtq/22
         VADdXlLPDVxk0gDEdcjmTW/yZnwQLJVhjUrW3tYMadgZRkRxlGb9wuuVoTMhfLwRuYLg
         iRzUhkAWfFelYrpBvJuWI1j2TtogyVLi9wkYpS/4FPOz96cutSsnEgog6qONNtPD+8i4
         fEaCtTs8ZhIAJijJy7+iW/EaZ9l7UHkhOvjNkEenpoNHuwY7kk82E/PRz5vVTajPIprG
         181iOMoP1XhsoVNW6tCwGi0SXpAH5esd0b5jhIsp+2ZOV6xXNuvYFp6xP6om4Zaoij2W
         dR0A==
X-Forwarded-Encrypted: i=1; AL+hErFICCCiNdlJul8i/G/+5NeTU5Gksf2NjebkhTZ7x8kuR49zWsKOlxM3+yBGGV2ObJkdpGAsd/c/woka@vger.kernel.org
X-Gm-Message-State: AB4q+uHNUjUMyPEBvUurQPy+a+JaIfOKqefMVmlLbKJR361uKNG+lF+f
	BXBU3q7Cq3CxgT4a0v6u+W8c4puZTeiJfmK0ybAQBFdNEpCjR4MZ4WIhZUDIwKmy7Dy1Cue6FbY
	n6tBPWNLfpbXUqWUTYO4/jtsDSDATy92T5GuQQNmZWQ3O2jErDH4rG5LG/BqPljjh
X-Gm-Gg: AZFdTZeuUJkg05ChamWUOZu8LbMI3hinYFPzrlWlIFvUbS2nMNNJNi2TleoCqaux74i
	yDVMtNRMV0u++TNpxBAEMkv6fPmMNUCIy/7KZtwuZS5jeHL2KgqKbgXETk9SG8sYCKtQKG164Io
	98CAgRfK13MwD+4M2+7lLqDvxk1xZssnar+Eb9Gt1cJMz7kBTG2UXwv8zzROaHVKFIrEbwIIL1l
	xYJitCSakFYLvGvRKQKawg5VGWUwYzMJ2YdncfhCfk+9NFnCAriBDK1PBts79uDyjFBadfggab4
	bklQu4yDrPg2qkZmsySw/DCXhXAej8dAgJPyiuOdcnaVqTkYzSbVydj3OZO/DXxereIH2UfACmu
	Govo0G+6kLpAEkNy/rX7HCy0aR365I2evQ+jH8mvjx9wpb2FvDDn/d0PXqOFBu5QbqfbRjMAXo6
	1WdAFRopiWnjxim3v6lVcYlO1EhvLdak89CIslmzYHgac7RXx1scarj6cQUuS3Ru5gI8ZfFJvmk
	Q==
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474432137.17.1797263024263;
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474418137.17.1797263023708;
        Mon, 14 Dec 2026 07:43:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: usb: document the Seca DWC3 and the
 Type-C PD controllers
Date: Mon, 14 Dec 2026 16:43:38 +0100
Message-Id: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKoOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3SRTw6QkkxSLFCPDZCWg8oKi1LTMCrBR0bG1tQA
 rU0PEWgAAAA==
X-Change-ID: 20261214-seca-usb-b51bb4d8d21c
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eGW2t5RtDnhK2J/Aot1xEVO+nSZrB1Vit32drwBdpKQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tjOTac8m6wlgzvdTyCiduwfjOtOK/TkhHp
 jswDPPJBJWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w6ELD/9Xr0OVY3ahErKVsrqYPCDS0arIC45qWXrCkeENl4crWM6lAqBi+S/S6LgGUpecx/mBjrh
 3pK6mo4yUZnkBEpC+0RGKM4n1CAadVEogMeslEBIzDQGQxAG5q8bHBs8re//nD3e23x3mwAJj2C
 XXrx/NznwoxwQl6l94ejBCauWSgv1VOLEOgj5LwtClNUPnFECvlXXSk4Ky1J8pJj5vaclX1eAxV
 GIwOLcfOU43DcJ7Cvi5pykkYzZ1Coi4LL84E4h+skj4NIc7f3jbmEnEkShRgp/7TjV/cJhI+CAC
 bfPf/rNpPLk2tZEsIqcO2PVR92YBXr2Ub0sukY3LAG42M0dia1dCiL7Z8fd/mXZSZEARfSahlCs
 KA/a05Oo5+biYxBVa8HHOTmbcThSQYhhQoSAVxX/Dmt8YEZv01t9eVOgRvIoibGu8OeayxF3DRD
 Ip7oYDS2csnRtDvq1u/nsNK/zMRs7uF1ikXoBYCiSlHch5dVVrMt+LbEqdvJn3mfENs0xDjHmHm
 W9k4cfYN/axQisqkYXDTt/KdsqM6Sw0acds1myqHZMznxfi9iQJf4xr+45L/N0RxSE5zvrBIrLw
 eCYPcMpSQb05WUjLMJdx0V9pbG7CyPOSCK+mPKKDzfDR3d0D467EJVtjTaFZw1WmJNDeFhMPqgR
 2LSHmy5Rni4BiCA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX035qiYa4NOv1
 cRAg32Vp8TA95sEQf44ebBN9F5LzR9HgqAuz/F7WMuUyBIZ9kUAY0w6BWGSF1R1PwfR+/dr6qgQ
 Cs8oFA9EAmHc9rbOAEz88JeUlM51/WnaSKnSWlZlHKBXEUw3e9vt/vjrYKYG3qz4bX6Dz3jqo7U
 Q1CbIvdkitUmDprp17kSF/zYDT528wOtJMRrXLyXM2qxAyPEHueelBqjtRhYBL6hkKXZuQRPjOe
 f2GmTWCiFxo/E8mHCpOqIdRUchOluZC/UDBuLfVJ0z6Qq0OaqLCp9Y2selIdKiOC2j1mpvs2wxg
 hUuFEWJiYZt8AuyhTsOEleT2Qg79pMbSdZwjqtT7NIlTV62BMLUZr8ANViEa2bIdHSA1gDLORIl
 xH0tx+ok2dtNHI9YrGs5jtIp+KERGUBcaccnnQccZMIvLSzeGNKws6fxY6akhc1xedmzy6krGCH
 fkY3EFVjhsj21hPuCKA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200eb0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 1v97CGmDChRz4dhaLd_tYs0rBhPooDlT
X-Proofpoint-ORIG-GUID: 1v97CGmDChRz4dhaLd_tYs0rBhPooDlT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9Wn0B7jfy+5q
 l74YEzQYALREQ7MB3xL0zmz4rtzqV+bsgxKDuYD0nJSi7T32vDeP0emxKIFaIl97687+YAqWKs0
 aU3fQJXDjgKPnT/XRlRzHWgRsS3p5BM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

This documents the DWC3 controller on Qualcomm Seca platforms as well as
the Cypress CYPD6239 dual-port Type-C controller that the Seca reference
platform - Seca Ride SX - uses.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: usb: cypress,cypd4226: document the cypd6239
      dt-bindings: usb: qcom,snps-dwc3: document the Seca DWC3 controller

 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml   |  3 +++
 2 files changed, 10 insertions(+), 5 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-b51bb4d8d21c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

