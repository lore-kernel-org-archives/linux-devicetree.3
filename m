Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000163;
	b=lDgkfSXJsNhArfTN4cnQCocKaq63pQRc46Kuttf2TorSEo2hsJWTsHDj11tA0g8wGxCd
	 Zd1+GoWraYE8CXyjht88UeWG/YhFMfgo9J/DroeOVssPqUChTgi9BIjdQblY9EFnqtMAP
	 BHsKbrxyyQX367kyARozy3pVhkgMRrq8zBbHCeB1W5GbcrrfRtDm8a5Nuxv/Ujy/UkQyB
	 ZJ7Pzed+4ZwBafBiro5AWj/i75vXPrnNXfpAw7e7te1lVDAAY+siX24YdQhDbMCEPiz1O
	 u7JB4nG0IXATRKWf7fw4WlTnscDAYZ3b4xzHK1qFmztN44Mal1rUfr9dvhVq8XL+axA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GQ7YQkAFcyqdzqtoaysXoZTPWQVt3rzimM1RaEE5BIY=;
	b=aTmPzOtPaJBjQnwL+t4n/TbMCgHp/BIZO9ojeuFEyVmWOiyiJi5PRlc4Qe7alp6Srh16
	 8Y+rUIGXg6YvNk/9AIBQSVeep+x3/8B7oiy+01OWIPiAwrrmz3137IqdgtiODXx33UyCD
	 cFpRJDCY5B+smP9xiKRmfYLH/jqhmTvD9Dj4ZuDZsPKnKJ1yOqkXtXBrJRIKv1Yr0OoMT
	 D4fbXw74UKLcxqM5jJ5mHlTkX+zog0o/OUTqPrNkUe5Hdw6Ax44I/mgzsrv6HtaLiD2Uy
	 2a62uuLF56LRSWvMKXhqSCKZMEOi6EF80AVmORo1YRMfuObaPUa+jsndmMSMnw+AM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEwGenfV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uj6+9Pug;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655D4606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jEwGenfV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uj6+9Pug
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7xc130775
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:42:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GQ7YQkAFcyqdzqtoaysXoZ
	TPWQVt3rzimM1RaEE5BIY=; b=jEwGenfV0v9VdgPXLsSy/rNlmooUVrM7I/G8pI
	rojV1OZ/n35gQ/L0tB7cpzd6hBYo9pYkc5+mXT4rFwLXnuA1PD+zj9gDziZCuLwv
	QhzCLgMX0Q+kJUXJOCjTGAWzZAvAAvPql3F3llyl+kbwPazIRwqi3qSljOtnBnvj
	OaEoRq6/9YENc6E+3aNXbCAKO2NhmdntHYa46rIYJvSX+x4ppz7mmU4NmCUEywR1
	bc/xv8+MmezDfudDFMzo1uALAYNJ8tKAIofHJy6Rp42sj6Wm/z3s+HiM4IXt8rKt
	kdbE/m8KY4p3u5V9UQnxF8WVxczBecQ2+s5+GUqqZ1RtV7pQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hpcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:42:41 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2dffa1186so322353137.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000160; x=1797604960; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GQ7YQkAFcyqdzqtoaysXoZTPWQVt3rzimM1RaEE5BIY=;
        b=Uj6+9PughfQsyU5EJr1Rrflot/x1uq6qnpSjq0PYjRVkVPFHNq+GTlXu755VvGZWTy
         ijjmp0+owejjAUl8Xf4WU+OguiU21Hwno/gCfmk8A/1mwq2QyOKJbjy4jIzoWRNvlG1t
         yUQ2OdlQCiSEHuEgXKd1nI1QS1KakdrW4HchAPTSgYPGOAYN0bdYIsohcOJVRiaK9G5f
         t1oXwtf15NgB0FkOfi0KnB8L9qpbDYtuDrDZZAy2LC91DX4qj/nnOc96bV3/R4k5xgyr
         MPPmeOu/+nJ6HRpedt3icbKFZogyvmdaQ8qGRVD1s2dSB+SVlldtooB0jHCJukLgMKGu
         cPDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000160; x=1797604960;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GQ7YQkAFcyqdzqtoaysXoZTPWQVt3rzimM1RaEE5BIY=;
        b=nDk/H7ZQdZKyDCI+gFE4ElUpwnQXOBZlcr+Xr+EroI+QRKf4yyr+5Xp8Tec2qKZZpY
         rcdnNyPGMZE2aULLvj7rzzxHo4mHvmAOLtVszvIEfOiY7n1p7/S6C0zhNnIOLILf+VCN
         GIr/lyE6C6hmZTQfLReCD2XsKjKKYKHSlZh3kDDbvqgAI7bZC6j5V2nLD7BbUYbTBOg6
         3KxKLWlrJ/O2m1GiGqqv/8/NHFDsu8ZQF2dM+pprACYD+zaELoahbH+q6J9xcqq+7S91
         ZMCygR7Srzp5i/3iP0cH0LK8UZRMNC9VI9hNygFbdFoW6/eqg6myW71YBIYeADkNetj6
         Juig==
X-Forwarded-Encrypted: i=1; AL+hErE5EXoqmO9PrynwFygJIJKLCkaQqEXnbppWYKGkfrKCcx2mVnZMoE4eqcdUNz4CMaD32Z9LEyqY3+VN@vger.kernel.org
X-Gm-Message-State: AB4q+uFjSUx2534+hHvenv+JgZQhykaJRhAY31clfUouS/SjJuNe+8x4
	OFgKyHjKLWhwSbZQvjaZxR0S+BCY4RrfR50opZnZnO0ZX4HBdVn5MkR2GlsstNfGJqp6hTiXgwy
	y7VNUOlYL7jPkkYcpv+UGULmQkgpNZY1Q6ZhhLAOseKWyjsfH4uOCilqKu+DHK2/N
X-Gm-Gg: AZFdTZfSkI7spcjPKvpLg+5TW8Nsi7qD84V01apoLWaTpSXDLUW9kUIra8yRNnfvSPM
	Wh6f7cUvqYS6LrlEG05Hl+XqoCk39sQ83yCaYRFRKRUvahGG3E5OL0VGFHbUtCD/xsDiSJKpTQh
	31XcDNjFrBqttuAr5xD/X6oLkZVQVBp2pT1kjJVuINMYBmB7TZ0d+cP8ML693wwxhGsQqo4YcAn
	0noKxzz4p/po1N3/lWhu2HLNh9DBnqrm1Qi9uhDwsYJQ5ZSOplSI+ZKzovPMJ7Y2i7YdO0QAX1U
	EYz/yY/mL2toN/WdCsKcrYFTGHEO3DjPLOVgwTBNEoLozjo6gDlmcrwdMItMwpf/eVVrSNnURQb
	Nvsy7WTQrP5n6C9vRcwEIPd4v6EzE1pAOQ8Ea90Q7KiHQLaQ6zAxcu3RTqSS9K9zwAg==
X-Received: by 2002:a05:6102:5094:b0:7d0:3ed0:c61d with SMTP id ada2fe7eead31-7db72d7807emr2149908137.2.1797000160069;
        Fri, 11 Dec 2026 06:42:40 -0800 (PST)
X-Received: by 2002:a05:6102:5094:b0:7d0:3ed0:c61d with SMTP id ada2fe7eead31-7db72d7807emr2149877137.2.1797000159328;
        Fri, 11 Dec 2026 06:42:39 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm5751013f8f.59.2026.12.11.06.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:42:38 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:42:36 +0200
Subject: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe
 WiFi/BT M.2 connector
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
Message-Id: <20261211-xps13-m2-e-connector-v1-1-19e4a13d0574@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgNNFKVeRRy0Rs1gK62IIN7d4
 viG/x9IElUSdMUDUS5NGnwGlQW4bfSroM7ZwIYbYiK8j0QV7oyCLngv7gwRbWta4cnWdjSQ0yP
 Kove/7Yf3/QCBHRVPZgAAAA==
X-Change-ID: 20261211-xps13-m2-e-connector-9707e2b949a0
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6441;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pXOlQIXiTGUyvZDek5vOg9oIKhG8bop9j651G1UL96s=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrHAvcaSL8hjNrl6rJMLj6n+1aSBdc/UlmoGw5T
 zwV+NnH29GJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxwL3AAKCRAbX0TJAJUV
 Vs1WD/0UJYfrlnhSM5XFYFconfsWV+8BcM4oa5kgG438nKy31nX4OdoiRgr5o4XrbuzCx5Mg+rK
 My3E7dYYNpTEBpWaWgp0aPpS9le2NIE6Zn1g0mE3XPILmOzS/leCioOv0VlNBaQb8L3QHG2NZmw
 p6eZwN7OmjTXHQ6BTSuNgbsCJGK8lb3aNCRh5ZpY74RzOnRTXyYp1/sXp35w87/boMoSDo7zVd4
 r/oM3KiGGA8aqHvEdHFQLkyele2MxySL6qFyqPaVNwJRYGpA8uMNHHfHscgkms0y7DYTVA/NB0F
 SBaGOgcG9wFJXs2jZhZe8wWJaiC8OUx0HnmZCpLn+3ZtOz4lXBqKsfWwx5no7RtO4eTHynZpzze
 Oh/kihRK41X0/UfwIrQG0Kkc4UHTKEnFPhqlbAXs35T2LtroLmVB0F6+LD51BVQHjFZPRQJq6cg
 eKkIcHIsqFwElTZbU13iNdfUk6uhrYvn7cB9qbhzbN88ASWah90yR1mL7VL3WZvXVnyuGzMxK1k
 W3yggqG7dCNz2xtllcRZFcOAbYoYpPfGzpFeGtnKoAf4qw4LzoEYiQ+1LJCU+zM6j7KMwf4G4Uy
 ugmr6FjqhzEi15nWnfJqvwvVWCP84pLyDulO0mhcXsyZqOwPKGF/ynw99pn9v5Xeb4PzphgECss
 Yc37WWyso+aZdeA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX0EjPV2EA+I5O
 IcwRQB4Jb38gIn62qiAVzNteJYlz07XW566nxmw9wtwzvLbTbbpATKrRFcpuPTtZfv9GZnWvotl
 3BUF+Y5uhyhXAwTGUWNBjJc2joMByZApA9/3KmAvm4bpLJbUghfjaRglSYQDEZarr1myRlIaFck
 YA4XLAVdYIEVNdV+Tqa2wPX8IDJnJyolqKciCH6IFwIOSNiBFrTm3OelBwTPXFzHG5rXRpGr0yw
 9qfXWZAIHpsnHsEpKP4yUHycFaZLBgZY16N3gl6KMZet7McwG6H65K7/xAC+gg71rPo9VbsJwaS
 HfiHN8wGYPLEuRpDabbKXRuydkZvRzaH/epmehnZ72i1TlTmSdpUu+MlIUz8mOTPJ3aVcNr8Yaf
 0kNrT34Ucko/emBFSlPSbLicMbI/38d+Afg+sVlkUGoaWkZH6jtmAJJYplBJAehYop6gJF6nvUX
 abSIaifnDKBrDZg8sXg==
X-Proofpoint-ORIG-GUID: O5sQAFhWsku6gG12iOjC7polu6WS4o5w
X-Proofpoint-GUID: O5sQAFhWsku6gG12iOjC7polu6WS4o5w
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0be1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=4cW_PijW-ieVjE3o5C0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5eIa7lnvSxx8
 bWmdTq7sZNx9zGKEa4BWlZe9WGaiNmNs5l3IA1fDao2KHh64aWZvU0e2Cy0YMhV8g13UQRlPlwn
 Ikq8TEB3zvYoq9nanOQdDpLuQZPZh2Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110058

The Dell XPS 13 9345 attaches its WiFi/BT through a soldered-down M.2
LGA module, wired to PCIe4 and UART14. There is no M.2 Key E socket on
the board: the module is a shielded can soldered directly to the
mainboard, matching the M.2 1620 LGA form factor.

Describe it the same way as on the Lenovo ThinkPad T14s, with a
"qcom,pcie-m2-1620-lga-connector" node falling back to
"pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
LDOs as board regulators through the "qcom,wcn7850-pmu" power
sequencer. The pcie-m2 power sequencing driver now drives the
W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
device based on the PCI ID of the WiFi function.

GPIO117/116 are now described as the active-low W_DISABLE1#/W_DISABLE2#
signals instead of active-high WLAN/BT enables; the electrical level
that enables the radios is unchanged.

The PMU-internal LDO regulators are no longer referenced, so drop them.
Also drop VREG_WCN_0P95 and VREG_WCN_1P9, which were dummy fixed
regulators without any enable control, only used by the PMU node. As on
the other boards using the connector, the UART Bluetooth now runs at the
hci_qca default operating speed of 3 Mbaud instead of the explicit
3.2 Mbaud max-speed.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Dependencies, all in linux-next:
- commit 56b6491587cc ("Bluetooth: hci_qca: Add M.2 Bluetooth device
  support using pwrseq")
- commit 7dee769b0cbe ("dt-bindings: connector: pcie-m2-e: Add vendor
  LGA connector compatible")

Both came in through bluetooth-next. The same compatible is already
used by the X1E T14s in qcom for-next (commit 01cf0bc93cff), so there
is no merge-order concern.

Prepared with help from an LLM-based assistant.
---
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 132 ++++++---------------
 1 file changed, 38 insertions(+), 94 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
index bb7d91ed08ba..7fe2a4344496 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -290,26 +290,6 @@ vreg_vph_pwr: regulator-vph-pwr {
 		regulator-boot-on;
 	};
 
-	vreg_wcn_0p95: regulator-wcn-0p95 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_WCN_0P95";
-		regulator-min-microvolt = <950000>;
-		regulator-max-microvolt = <950000>;
-
-		vin-supply = <&vreg_wcn_3p3>;
-	};
-
-	vreg_wcn_1p9: regulator-wcn-1p9 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_WCN_1P9";
-		regulator-min-microvolt = <1900000>;
-		regulator-max-microvolt = <1900000>;
-
-		vin-supply = <&vreg_wcn_3p3>;
-	};
-
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 
@@ -465,61 +445,41 @@ sys-therm7-thermal {
 		};
 	};
 
-	wcn7850-pmu {
-		compatible = "qcom,wcn7850-pmu";
+	wifi-bt-connector {
+		compatible = "qcom,pcie-m2-1620-lga-connector", "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b_1p8>;
 
-		vdd-supply = <&vreg_wcn_0p95>;
-		vddio-supply = <&vreg_l15b_1p8>;
-		vddaon-supply = <&vreg_wcn_0p95>;
-		vdddig-supply = <&vreg_wcn_0p95>;
-		vddrfa1p2-supply = <&vreg_wcn_1p9>;
-		vddrfa1p8-supply = <&vreg_wcn_1p9>;
-
-		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
-		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
 
 		pinctrl-0 = <&wcn_wlan_bt_en>;
 		pinctrl-names = "default";
 
-		regulators {
-			vreg_pmu_rfa_cmn: ldo0 {
-				regulator-name = "vreg_pmu_rfa_cmn";
-			};
-
-			vreg_pmu_aon_0p59: ldo1 {
-				regulator-name = "vreg_pmu_aon_0p59";
-			};
-
-			vreg_pmu_wlcx_0p8: ldo2 {
-				regulator-name = "vreg_pmu_wlcx_0p8";
-			};
-
-			vreg_pmu_wlmx_0p85: ldo3 {
-				regulator-name = "vreg_pmu_wlmx_0p85";
-			};
-
-			vreg_pmu_btcmx_0p85: ldo4 {
-				regulator-name = "vreg_pmu_btcmx_0p85";
-			};
-
-			vreg_pmu_rfa_0p8: ldo5 {
-				regulator-name = "vreg_pmu_rfa_0p8";
-			};
-
-			vreg_pmu_rfa_1p2: ldo6 {
-				regulator-name = "vreg_pmu_rfa_1p2";
-			};
-
-			vreg_pmu_rfa_1p8: ldo7 {
-				regulator-name = "vreg_pmu_rfa_1p8";
-			};
-
-			vreg_pmu_pcie_0p9: ldo8 {
-				regulator-name = "vreg_pmu_pcie_0p9";
-			};
-
-			vreg_pmu_pcie_1p8: ldo9 {
-				regulator-name = "vreg_pmu_pcie_1p8";
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
 			};
 		};
 	};
@@ -1097,19 +1057,10 @@ &pcie4_port0 {
 	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
 
-	wifi@0 {
-		compatible = "pci17cb,1107";
-		reg = <0x10000 0x0 0x0 0x0 0x0>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
-		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
-		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
 	};
 };
 
@@ -1448,17 +1399,10 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
 &uart14 {
 	status = "okay";
 
-	bluetooth {
-		compatible = "qcom,wcn7850-bt";
-		max-speed = <3200000>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-xps13-m2-e-connector-9707e2b949a0

Best regards,
-- 

Abel

